# cc2's tail-merging / dead-branch passes

Read out of CC2.PRG. This covers the passes whose `-VSTAT` counters read
"cross jump#", "common sequence#", "jump# to a jump", "conditional jump# over
a jump", "extra jump#" and "jump# to next instruction".

Located by finding the writes to the ten counter words in BSS: each pass
increments its own counter, and the two tail-merging passes pass their
counter **by address** to one shared routine, which is the selection logic.


## Provenance

Everything below was read from CC2.PRG's disassembly at the addresses given,
unless a passage says otherwise. Where something is inferred, unverified, or
superseded it is marked inline — including several corrections to earlier
versions of this file, kept rather than overwritten so the reasoning survives
with the conclusions.

Claims sourced from outside the binary (a reconstruction's behaviour, a
third-party report) are labelled as such at the point they appear. Do not
promote them to facts about the compiler.

## The instruction node

A doubly linked list of nodes. Fields used by these passes:

| Offset | Meaning |
|---|---|
| +0x00 | `next` |
| +0x04 | `prev` |
| +0x08 | node type |
| +0x0A | attribute compared by the instruction comparator |
| +0x0C | cleared when a node is turned into a jump |
| +0x14 | label reference count (label nodes) |
| +0x16 | byte attribute, compared for ordinary instructions |
| +0x18 | jump target (node pointer) |
| +0x1C | opcode; `0x61` is the unconditional jump |

Node types seen: **2 = label**, **11 = jump**, **12 = ordinary instruction**.
Anything else reaching the comparator raises the internal error `xeq`.
`0x00007E52` is the list head sentinel.

> **Correction.** An earlier version of this file called type 9 "conditional
> jump" and type 11 "unconditional jump". Reading the jump passes at
> 0x000C98 disproved that: **type 11 covers all jumps**, and it is the
> opcode at **+0x1C** that distinguishes them — `0x61` is the unconditional
> jump, anything else is a condition code. Type 9 also carries a +0x18
> target and acts as a merge barrier, but its exact meaning is **not
> verified**; do not rely on the old label.

One consequence for the comparator at 0x000FF4: for a jump it compares the
*condition code* at +0x1C, never the destination at +0x18. So two `bne`s to
**different** labels still compare equal.

## The selection rule

Both passes call **`merge()` at TEXT 0x001104**:

```
merge(keep, victim, short *counter)
```

- **cross jump** (caller 0x000FA0, site 0x000FD2) scans the list forward.
  On finding an unconditional jump (type 11, opcode 0x61) with a non-null
  target, it calls `merge(jump->target, jump, &n_cross_jump)`.
- **common sequence** (caller 0x001082, site 0x0010DE) finds a *second*
  jump aimed at the same target and calls `merge(other_jump, this_jump,
  &n_common_seq)` — the two-paths-converge case.

`merge()` then, in a loop from 0x001114:

1. Step **backwards** on both chains: `keep = keep->prev`,
   `victim = victim->prev`.
2. Stop (return 1, "no more") if either side reaches the sentinel, a
   **label (type 2)** or a **type 9** node (meaning unverified — see the
   correction above).
3. Stop if `sameinsn(keep, victim)` (0x000FF4) says the two differ.
4. Otherwise `getlabel(keep)` (0x000F36) — return `keep` itself if it is
   already a label, else **allocate a fresh label node and splice it in
   immediately before `keep`**.
5. Unlink `victim`'s original content and rewrite the node in place as a
   jump: `type = 11`, `+0x18 = the label`, `+0x1C = 0x61`, `+0x0C = 0`,
   `+0x16 = 0`, `+0x0A` copied from the kept node. Release the victim's old
   jump target first if it had one.
6. `(*counter)++`, and bump the global change flag at **0x00007D4C**.
7. Repeat, absorbing as many preceding instructions as keep matching.

### So which duplicate tail wins?

**It depends which of the two passes fires, and they disagree.** There is no
size heuristic, loop-nesting test or cost model in `merge()` — the winner
falls out of what each caller passes as `keep`.

**cross jump** (caller 0x000FA0) calls `merge(jump->target, jump)`, so `keep`
is the jump's destination. Walking back from there, the surviving copy is the
one lying **immediately before the target label**.

**common sequence** (caller 0x001082) scans forward for the *first*
unconditional jump to a given label (`a4`), requires that target to be a label
(type 2), then scans on for a *later* jump to the same label (`a3`) and calls
`merge(a4, a3)`. So `keep` is the **earliest** jump to that label, and the
surviving copy is the one before it — effectively "first occurrence wins".

For a function with several identical return tails that difference is the
whole story:

- If one copy sits **immediately before the epilogue label**, cross jump can
  merge into it and that copy survives, wherever it sits in the function.
- If no copy is adjacent to the epilogue label, cross jump cannot fire at all
  (its comparator will not match a jump against a `clr`), so only common
  sequence runs and the **earliest** copy survives instead.

Which case you land in is decided by **basic-block ordering** — whether the
function's last emitted block ends in a return tail or in a jump.

## Consequences worth knowing

- **Merging stops at labels and at jumps.** A label between the two tails
  blocks the merge from extending past it, because something else could jump
  into the middle. Inserting or removing a label changes how far a merge
  reaches.
- **A merge can create a new label**, drawing a fresh number from the label
  allocator (0x004376). So a merge that fires perturbs label numbering for
  everything after it.
- **The comparator ignores jump targets.** For type 11 it compares only
  `+0x0A` and the opcode at `+0x1C`; for type 9 only `+0x0A`. Two jumps to
  *different* labels therefore compare equal and can be merged.
- **The optimiser iterates to a fixpoint.** Every merge bumps 0x00007D4C, so
  the passes re-run until nothing changes. The outcome depends on pass order
  and on how many rounds run, not on a single sweep.


## Worked example: the same function, two winners

A reconstruction of one function compiled with MWC 1.0.4 kept its canonical
`clr d0` mid-function, while the original program keeps it at the trailing
validation block. Both were compiled from structurally identical validation
blocks (same constants, same frame offsets), and the reconstruction's counters
read "2 common sequences, 0 cross jumps".

The original's function tail runs: two range compares branching to a `clr`,
then `subi`, then a `bra` back into the body, and only then

        clr.w   D0
        unlk    A6
        rts

The `clr` is **adjacent to the epilogue and falls through into it**, so the
epilogue's predecessor is a `clr` — cross jump can merge into it, and that
copy wins.

The reconstruction's tail instead ends with a `bra` to a loop label and then
the epilogue. Nothing is adjacent to the epilogue, so cross jump cannot fire
— which is exactly why its counter read 0 — and common sequence keeps the
earliest copy, which is mid-function.

So the fix is not to fight the optimiser. It is to make the function's last
emitted block end in the return tail: arrange for a `return` to be the
textually last statement, with the validation block ahead of it jumping back
into the body.

### Seeing which pass fired, without -VSTAT

Labels the passes invent land in a high numeric range: a two-function control
test produced `L20001` and `L20002` around merged tails, and a larger compile
also showed `L10003`. Ordinary labels are `L1`, `L2`, ... So a synthesised
`L1xxxx` / `L2xxxx` in the `.s` output marks a spot where a pass rewrote
something, readable straight from the assembly. (Observation from output; not
traced to the allocator's code.)


## The three jump passes

All three live in one list-walking function (body from 0x000BEE) and share the
change flag at 0x00007D4C. `a5` is the current node.

### jump to a jump — counter 0x00007E74, at 0x000C8C

Follows a jump whose destination is itself a jump, and retargets it at the
final destination: releases the old target (0x000962), increfs the new one
(0x000F06), copies +0x0A and sets `a5->+0x18` to the resolved node.

### conditional jump over a jump — counter 0x00007E78, at 0x000CE8

Requires **three consecutive nodes**, and the shape is exact:

    a5   type 11, opcode != 0x61     a conditional jump, targeting a3
    a4   type 11, opcode == 0x61     an unconditional jump   (a5->next)
    a3   type 2                      a label                 (a4->next)
    and a5->+0x18 == a3

It then inverts a5's condition (0x0007C0), writes the inverted code into
**a4**'s opcode field, deletes a5 (0x000904), and restarts the scan.

So `bcc Lx; bra Ly; Lx:` becomes `b!cc Ly`. **Adjacency is strict**: the
unconditional jump must be the immediate next node, and the label the one
after that. *Anything* in between — an intervening label most commonly —
makes `a4->type != 11` fail and the transform cannot fire.

That is the label-barrier effect in concrete form. A sequence like

    bne.s L7
    L8:            <- a live label, something else branches here
    ...
    L7:
    bra   L5

leaves the `bne.s L7` in place permanently, because the node after it is a
label rather than the `bra`.

### jump to next instruction — counter 0x00007E7A, at 0x000D14

If `a5->+0x18 == a5->next`, the jump is deleted (0x000904). Note it checks
only type 11 and **not** the opcode, so it removes redundant conditional
jumps as well as unconditional ones.

### Still unread

"label deleted" (0x000ACA), "dead instruction deleted" (0x000BD6) and
"extra jump" (0x000DF4) — counter sites located, bodies not read.


## sameinsn() in full (0x000FF4)

There is **no** loose or attribute-level matching anywhere in it.

    types must be equal, else 0

    type 11 (any jump):
        compare +0x0A
        if opcode == 0x61 (unconditional) also compare +0x1C
        -> equal

    type 12 (ordinary instruction):
        compare +0x0A
        compare +0x16 (byte)
        tail-call the operand comparison at 0x000444

    anything else: internal error "xeq"

So type-12 nodes are compared on both attributes **and** a full operand
comparison. Nothing matches on a narrower notion such as "sets the Z flag".

## Why a merged tail can start with a conditional branch

This is worth spelling out, because the result looks impossible at first.

Type 11 is **not** a merge barrier — only type 2 (label) and type 9 (meaning
unverified) are. So
`merge()` will happily absorb a *conditional* branch into a shared tail, as
long as both copies compare equal.

Consider two sites that both end with the same three instructions:

        <flag-setting instruction, different at each site>
        beq   Lexit
        moveq #5,D4
        bra   Lexit

Both `bra Lexit`s are unconditional jumps to the same label, so common
sequence pairs them and `merge()` walks backwards:

    bra Lexit   vs  bra Lexit     type 11, opcode 0x61, +0x0A equal  -> match
    moveq #5,D4 vs  moveq #5,D4   type 12, attributes + operands     -> match
    beq Lexit   vs  beq Lexit     type 11, condition at +0x1C equal  -> match
    tst.b g     vs  andi.w #k,D0  different                          -> STOP

The merge boundary therefore falls **between each site's flag-setter and the
`beq`**. The victim's whole three-instruction tail is deleted and replaced by
a single jump to the first node of the kept tail — which is the *other* site's
`beq`.

Read back from the object code that looks like one site jumping into the
middle of an unrelated test to borrow its condition codes. It is not. Each
site still executes its own flag-setting instruction; only the branch and what
follows are shared. The transform is sound because **`bra` does not touch the
CCR on the 68000**, so the flags set at the jumping site are still live when
the shared `beq` reads them. cc2 is relying on that.

The practical consequence: this shape **is** reachable from C. It does not
require expressing "share a branch instruction". It requires only that the
code *following* the two tests be textually identical, so that the tails
merge; the branch sharing is then produced automatically. What is not
expressible is the merge itself — but that is the optimiser's job, not the
source's.


# Second pass: the "Still unread" list is now empty

All three addresses listed under **Still unread** have been read, and so
has the operand comparator that `sameinsn()` tail-calls. Details and the
transcriptions are in `cc2.c` and `pass-scheduler.md`; summarised here
because they change what this file says about barriers and about labels.

## 0x000444 — the operand comparator

```
int sameoperands(NODE *a, NODE *b)
{
    struct operand *p = (char *)a + 0x1E, *q = (char *)b + 0x1E;
    int n = a->+0x16;                 /* the operand count */
    if (n == 0) return 1;
    do {
        if (p->mode != q->mode) return 0;      /* word at +0 */
        if (p->sym  != q->sym)  return 0;      /* long at +2 */
        if (p->disp != q->disp) return 0;      /* long at +6 */
        p += 10; q += 10;
    } while (--n);
    return 1;
}
```

**All ten bytes of every operand, compared exactly.** No masking, no
canonicalisation, no tolerance. The operand is
`{ unsigned short mode; struct sym *sym; long disp; }`, where `mode`'s
low six bits are the raw 68000 effective-address field and its top four
bits say what followed it in the input stream.

What this means in practice, and it is worth knowing before reaching for
this function to explain a failed merge:

* Two references to the **same** variable through **different**
  addressing modes never compare equal.
* Two references to **different** symbols never compare equal, even if
  the symbols end up at the same address.
* `sym` is a raw pointer, so the comparison is identity of the symbol
  table entry, not of the name. Since `glookup`/`llookup` intern, that
  is the same thing.
* Conversely there is nothing loose anywhere: if two instructions differ
  at all in any operand, they will not merge, full stop.

`pass-scheduler.md` already warns that a differing *keeper* is a
selection question and not a comparator question, and that reading this
function would not address it. That still holds — this read confirms it
rather than changing it.

## 0x0009A0 — "label deleted", and why label numbers move

It is the label **resolution** pass, not just a deleter, and it runs
first in every round. The part that matters here: when it resolves a
jump's label number it **advances over any run of adjacent labels to the
last one** (0x000A74–0x000A8A) and writes that label's number back into
the jump. The earlier labels then have no references and are deleted in
the same pass.

So a merge that calls `getlabel()` and splices a fresh label in next to
an existing one does not leave two labels: the next round collapses them
and one number disappears. The observation in this file that a merge
"perturbs label numbering for everything after it" is correct, and this
is the mechanism.

## 0x000B38 — "dead instruction deleted", and its barrier set

Find a node that cannot fall through, delete everything after it up to
the next label. The non-fall-through set is: an **lptr** node (type 9),
optionally extended over a run of further type-9s and of instructions
whose optab class is 0x15 (opcode 0x74 only); and an **unconditional
branch** (type 11, opcode 0x61).

Its barrier set is **type 2, type 8 and type 23** — *not* the same as
`merge()`'s type 2 and type 9. Do not carry one across to the other.

The fact that a type-9 node is what stops fall-through is the strongest
evidence yet about type 9's meaning, whose "exact meaning is not
verified" caveat still stands: it is a node that terminates a run of
straight-line code and carries a target, it is created by `readinsn()`
when the opcode's class is 0x17, and its record in the stream is guarded
by the tag word 0x4039. Consistent with a return / end-of-function
marker; **still not verified**, and the caveat should stay.

## 0x000DF4 — "extra jump"

Read; and it turns out there are **two** transforms behind that counter,
both of which relocate blocks. See `pass-scheduler.md`, "THE BIG
CORRECTION".

## Node fields learned since

Additions to the field table at the top of this file, all **[V]**:

| Offset | Meaning |
|---|---|
| +0x0C | pointer to the *symbol table entry* for this node's label — a `struct sym`, not a node. Read by `relax()` (0x001CD8) and `sdibump()` (0x001DAC). |
| +0x10 | long: the node's assigned location counter value |
| +0x14 | word: for a label, the reference count (as documented); for an instruction or a branch, **the segment number** |
| +0x16 | for an ordinary instruction, the operand count (as documented); for a branch, the **branch width**: 0 = 8-bit, 1 = 16-bit, 2 = long form |
| +0x1E | the first operand, ten bytes, then ten bytes per further operand |

The overload of +0x14 and +0x16 by node type is real and is the source
of two things that look like contradictions if you assume one meaning:
`sameinsn()` comparing +0x16 for type 12 is comparing operand counts,
while `relax()` writing +0x16 for type 11 is choosing a branch form.

Node types now named: **2** label, **9** lptr, **11** any branch (the
opcode at +0x1C says which; 0x61 is `bra`), **12** ordinary instruction,
**23** segment change (the new segment is in +0x0A).


---

# Third pass — where the invented labels come from

## `L2xxxx` is not a convention, it is a counter

"Worked example: the same function, two winners" and the notes on
`merge()` inventing labels observe that optimiser-created labels appear
as `L2xxxx` while cc1's own are small, and attach no mechanism to it.
The mechanism is four instructions at **0x004376**:

```
    short codelimit = 20000;               /* 0x000081D8 */
    int newlabel(void) { return ++codelimit; }
```

`main()` sets 0x000081D8 to 20000 before `generate()` runs — `cc2.c`
calls that variable `codelimit`, which is a misnomer: it is not a limit,
it is the counter's seed. So the first label the optimiser invents in a
compilation unit is **20001**, and they run consecutively from there
across the whole unit, not per function. Four call sites:
`getlabel()` and `putrecord()` among them. **[V]**

That makes the label number a usable ordinal. If you are comparing two
builds of the same file, an invented label's number tells you how many
labels the optimiser had already created before it — which is a cheaper
signal than `-VSTAT`'s counters and is per-site rather than per-run.

## Caution carried over from the third pass

`increfc passed non label` and `decrefc passed non label` are **never
printed**. Both go through 0x0046DA, which does not print its argument;
see the correction at the top of the third-pass section of
`pass-scheduler.md`. What you would actually see is
`cc2: Fatal error: Internal compiler error: 75b3` (or `759a`), and it
is **fatal** — `cc2.c` modelled 0x0046DA as a non-fatal `error()` and
that is wrong. A node-type violation in the reference counter kills the
compile.


---

# Fourth pass — the merge family is transcribed, and one rule here is wrong

`getlabel()` (0x000F36), `crossjump()` (0x000FA0), `sameinsn()` (0x000FF4),
`commonseq()` (0x001082) and `merge()` (0x001104) are now written as C in
`cc2.c`. The selection rule, the barrier set, the backwards walk and the
in-place rewrite of the victim are all confirmed exactly as this file
describes them. Three things are not.

## RETRACTION: `sameinsn()`'s jump rule

This file states, under "`sameinsn()` in full":

```
    type 11 (any jump):
        compare +0x0A
        if opcode == 0x61 (unconditional) also compare +0x1C
```

and concludes, under "Consequences worth knowing", that "**the comparator
ignores jump targets** ... Two jumps to *different* labels therefore compare
equal and can be merged."

Both are wrong.

The test at **0x00102A** is `cmpi.w #$b,d7`, and `d7` holds the **node type**,
loaded at 0x001004 — not the opcode. `0x0B` is 11, the jump type. So the rule
is "if the type is 11, also compare +0x1C", which for a jump is always. **The
opcode is compared for every branch, conditional or unconditional.** The 0x0B
appears to have been read as if it were the `bra` opcode 0x61.

And `+0x0A` on a jump **is its label number** — `delabel()` writes the
resolved label back into it at 0x000A8A, which this file's own second-pass
section describes. So the comparator compares the destination first and the
condition second. Two `bne`s to different labels differ at +0x0A and **do not**
merge.

What survives: a type-9 `lptr` is compared on +0x0A only, with no opcode test,
exactly as stated.

The worked example under "Why a merged tail can start with a conditional
branch" is **unaffected** — both copies there branch to the same `Lexit`, so
they compare equal under either rule. It is only the general claim that has to
go.

## `merge()` can fail, silently

`getlabel()` returns **0** if its `alloc(0x1E)` fails (0x000F68 → 0x000F94),
without calling `nospace()` — the one allocation site in cc2 that does not
report. `merge()` turns that into `return 0` (0x001178), and both callers
treat a 0 return by **abandoning the entire pass** (`crossjump` 0x000FE8,
`commonseq` 0x0010F4). So under memory pressure the tail-merging passes stop
part-way with no diagnostic and the compile continues, producing correct but
unmerged code. Nothing else in cc2 behaves this way.

Note also the return convention: **1** means "stopped normally", **0** means
"could not allocate". This file's step 2, "Stop (return 1, 'no more')", is
right; the 0 case was not known.

## The heir passed to `rehome()`

Step 5 of the loop is called with `rehome(victim, keep->n_next)` (0x00117C),
not `rehome(victim, keep)`. Since `keep` has just been replaced by
`getlabel()`'s label, `keep->n_next` is the surviving **instruction**. So a
victim's line-number records land on code, never on a label — which matters
because `attachlines()` will not attach to a label either.
