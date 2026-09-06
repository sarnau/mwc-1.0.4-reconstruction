# cc2's pass scheduler and variant encoding

Read out of CC2.PRG. This is the piece that was missing when multi-site merge
outcomes could not be predicted.


## Provenance

Everything below was read from CC2.PRG's disassembly at the addresses given,
unless a passage says otherwise. Where something is inferred, unverified, or
superseded it is marked inline — including several corrections to earlier
versions of this file, kept rather than overwritten so the reasoning survives
with the conclusions.

Claims sourced from outside the binary (a reconstruction's behaviour, a
third-party report) are labelled as such at the point they appear. Do not
promote them to facts about the compiler.

## The scheduler (TEXT 0x00174A)

    0x00174A  setup: 0x0018EA, 0x00342A, 0x000804

    0x00175C  ROUND TOP: clear the change flag at 0x00007D4C
    0x001762    0x0009A0    contains "label deleted"        (0x000ACA)
    0x001768    0x000BEE    contains "jump to a jump"       (0x000C8C)
                                     "cond jump over jump"  (0x000CE8)
                                     "jump to next insn"    (0x000D14)
                                     "extra jump"           (0x000DF4)
    0x00177C    0x000648    only if byte 0x00007D45 & 0x10  -- EMPTY STUB, see below
    0x001790    0x000FA0    CROSS JUMP        } both skipped entirely
    0x001796    0x001082    COMMON SEQUENCE   } if byte 0x00007D47 & 0x04
    0x00179C    0x000B38    contains "dead instruction deleted" (0x000BD6)
    0x0017A2  repeat from ROUND TOP while 0x00007D4C is non-zero
    0x0017AA  finish: 0x002E90

Two consequences:

- **cross jump runs before common sequence, every round.** Cross jump gets
  first refusal; common sequence only decides a competition cross jump could
  not act on. So for several identical tails the winner is usually cross
  jump's rule (the copy adjacent to the target label), not common sequence's
  (the earliest jump).
- **Everything re-runs while anything changed.** Each round starts from the
  layout the previous round produced, so "which copy is first" and "which copy
  is adjacent to a label" both move between rounds. This is why source-order
  changes are non-monotonic: they perturb round one, and the effect compounds.

This also relocates three of the four passes previously listed as unread —
they are not separate passes but live inside 0x0009A0, 0x000BEE and 0x000B38,
at known scheduler slots.

## The variant string is hex (setvariant, 0x004714)

`argv[1]` is a **hex string**, not a letter set. Each character is one hex
digit (`0`-`9`, `A`-`F`); each *pair* fills one byte starting at
**0x00007D44**, high nibble first, for up to 6 bytes / 12 digits:

    chars 0-1 -> 0x7D44      chars 6-7  -> 0x7D47
    chars 2-3 -> 0x7D45      chars 8-9  -> 0x7D48
    chars 4-5 -> 0x7D46      chars 10-11-> 0x7D49

Bits are OR-ed in, never cleared, and parsing stops at the first NUL or
non-hex-digit, leaving later bytes zero.

Known bits:

| Byte | Bit | Variant chars | Effect |
|---|---|---|---|
| 0x7D45 | 0x04 | 2-3 | report the optimiser counters (`-VSTAT`) |
| 0x7D45 | 0x10 | 2-3 | calls 0x000648, which does nothing (see below) |
| 0x7D46 | 0x02 | 4-5 | one-pass: write the object directly, no temp file |
| 0x7D47 | 0x04 | 6-7 | **skip cross jump and common sequence entirely** |

## The useful consequence: turn tail merging off

Setting bit 0x04 of the fourth byte disables both tail-merge passes, so cc2
emits the instruction stream **as the merger received it**. An 8-digit variant
whose last pair is `04` does it — e.g. `00000004`, or the driver's usual
variant extended to 8 digits with `04` in chars 6-7.

That converts "why did it pick that copy?" from inference into a diff: compile
once with merging off to see the pre-merge stream, once normally to see the
result. It also isolates whether a discrepancy is in code *generation* or in
*merging* — if the merging-off streams already differ, the merge passes are
not the cause.

Not yet established: which variant the driver passes cc2 by default. `cc.c`
builds it into the `ccflags` string (CC.TTP BSS 0x00005604) and hands it to
every pass; the mapping from the driver's `-V` switches into these hex digits
has not been traced.


## Selecting among N identical tails

> **Retraction.** An earlier version of this section claimed a "unified rule"
> ending in *the last arm wins when a copy is adjacent to the exit label*, and
> presented a five-case table as though all five were verified. One row — a
> multi-arm message dispatch said to keep its last arm — was **inference from
> a second-hand report, not read from the disassembly**, and it was wrong.
> Reading that function directly shows the surviving copy is neither the first
> nor the last arm but a **middle** one. The generalisation is withdrawn.
> What follows is only what the code supports.

### What common sequence actually does (0x001082)

The earlier phrasing "the earliest jump to the label wins" was too loose.
The scan is a nested loop:

    a4 = first node
    while a4:
        if a4 is an unconditional jump to a label a5:
            a3 = a4->next
            while a3:
                if a3 is an unconditional jump to the same a5:
                    merge(a4, a3)        # a4 = keep, a3 = victim
                a3 = a3->next
        a4 = a4->next

`a4` is fixed while **every** later jump to the same label is tried against
it. `merge()` returns 1 when it declines (barrier or mismatch), and the caller
treats that as "carry on", so a non-matching pair simply advances `a3`. Only
when `a4` is exhausted does `a4` advance.

So the keeper is:

> the **first** unconditional jump to that label **whose predecessor matches
> some later jump's predecessor** —

not the first jump to the label outright. If the earliest jump's preceding
code matches nothing, it keeps nothing, and a later jump becomes the keeper.
That alone can produce a middle winner, with no appeal to iteration order or
to a second relocation pass.

### Why arm order is the wrong thing to count

In the function examined, the arms are **not** the only unconditional jumps
to the shared exit label — there is at least one more, from unrelated code,
sitting immediately before the surviving arm's block. Counting *arms* and
reasoning about "first arm" or "last arm" therefore does not line up with what
the scan sees, which is the sequence of **jumps to that label**, arms and
non-arms alike.

### The experiment that settles it per function

With the merge passes switched off (see the variant table above), the
pre-merge stream is directly observable. For a given exit label:

1. list every unconditional jump to it, in stream order;
2. for each, note the instructions immediately preceding it;
3. the keeper should be the first one whose predecessors match a later one's.

That is a check against the code rather than a guess about arm order, and it
does not need any further reading of cc2.

### What remains genuinely unexplained

Whether cross jump or common sequence claimed the competition in that
function, and why, has **not** been established — only the two rules and
their order (cross jump first, each round) have. Do not read the middle-arm
outcome as evidence for either until the pre-merge stream has been looked at.


## Where the adjacency mechanism applies, and where it cannot

### Confirmed case

A three-return function whose kept copy sits immediately before the epilogue:

        bra.w   <back into the body>
        clr.w   D0          <- kept copy, adjacent to the exit
        unlk    A6
        rts

A reconstruction of it was brought to an exact match by making that `return`
the function's textually last statement, with the valid path branching back
into the body ahead of it. The counters moved exactly as the mechanism
predicts: **before**, 2 common sequences / 0 cross jumps; **after**, 0 common
sequences / 1 cross jump. Cross jump took the competition off common sequence.

That counter flip — common sequence dropping to zero while cross jump becomes
non-zero — is the **signature** of the adjacency mechanism engaging. It is
worth checking for on any attempted fix of this shape.

### Structural precondition

Step 1 requires an arm's jump to target the *very next node*, so that
jump-to-next-instruction can delete it. That is only possible if the shared
target sits **after** the arms — an epilogue, or a tail block near the end of
the function.

**If the shared target is a loop top, the mechanism can never apply.** Every
arm is necessarily *after* the target, so no arm can be emitted immediately
before it, no jump-to-next fires, and cross jump has nothing to act on. Such
competitions fall to common sequence by construction, and no amount of source
reordering will change that. Do not attempt the adjacency lever on a loop-top
target.

### A trap when comparing merge outcomes

One examined function has a loop-top shared target, and the original keeps a
**middle** arm — which neither rule predicts.

The first attempt to compare that was invalid: the reconstruction's
**pre-merge** stream differed from the original's post-merge stream by a
stray `clr.w`, a `beq`-versus-`bne` with a misplaced block, and a widening
seam. Two mergers fed different streams can legitimately keep different
copies.

Those differences were then reconciled — the block relocated, and two
`return 0;` sites routed to a genuine shared tail — leaving only the
(expected) unmerged arms and the widening seam, the latter positioned well
after the arms and so unable to influence them. The anomaly **survived** that
reconciliation: same apparent inputs around the arms, and the original still
keeps the middle arm.

So it is a better-posed question than before. It is still not a fully valid
comparison, for a reason that cannot be engineered away:

> **The original's pre-merge stream is unobservable.** Merging-off can be run
> on a reconstruction, never on a finished binary. What reconciliation
> establishes is that the reconstruction's *pre-merge* stream matches the
> original's *post-merge* stream outside the merged region. That is necessary
> but not sufficient: any difference in the original's pre-merge stream that
> its own merge then erased is invisible to the comparison.

Concretely, if the original's first arm had carried one extra instruction in
its tail before merging, the post-merge comparison could not show it — and the
nested scan would then predict the middle keeper correctly, because the first
candidate would match nothing and the scan would advance.

The practical ordering still holds, and is what closed the function: **run
with merging off first**, reconcile everything outside the merged region, and
only then reason about which copy survives. Just do not promote the residue to
a rule failure, because the last unverifiable step cannot be closed.

### The operand comparator is the wrong tool for this

For the record, since it is easy to reach for: a differing *keeper* is a
**selection** question, not a comparator question. The tails in the case above
merge perfectly well — cc2 simply picks a different one. Reading the operand
comparator at 0x000444 would not address it. That read is only indicated when
two tails believed identical **refuse to merge at all**.


## 0x000648 is an empty stub

Corrected: an earlier version of this file called the optional pass at
0x000648 "a thunk". It is not a thunk, it is a **no-op**:

    000648  link.w  a6, #$0
    00064C  unlk    a6
    00064E  rts

So variant bit **0x10 of byte 0x7D45 has no effect** in this build, despite
being set in the default variant. Presumably a pass that was compiled out or
never finished. Do not look for behaviour behind that bit, and do not expect
clearing it to change anything.

## The block mover: confirmed as cc2's "extra jump" pass

*Entry conditions read from the binary; the splice semantics inferred from the
pointer operations and not traced end to end.*

**Confirmed by experiment.** Dumping cc1's output with cc3's dump mode (see
`../CC3/intermediate-format.md`) showed cc1 emitting three blocks at the very
end of a function, immediately before the epilogue — exactly where the
original program has them. In cc2's output one of those had moved from
position 337-of-390 to 167-of-355. **cc1 emits them correctly; cc2 relocates
them.**

### Entry conditions (TEXT 0x000D1C - 0x000DFA)

The arm requires, in order:

- `a5` — the node the outer scan is on — must be a **jump** (type 11) whose
  opcode **is** `0x61`, i.e. **unconditional** (0x000D1C, 0x000D26);
- scanning forward, a **label** (type 2) that `a5` targets, remembered
  (0x000D60-0x000D70);
- then a later **unconditional jump** (type 11, opcode `0x61`) whose target
  matches the node held in `a4` (0x000D7E-0x000DA4);
- then the splice: `next`/`prev` rewritten across the remembered label, `a5`
  and two locals (0x000DA6-0x000DE2), the unlink helper called, and the
  **"extra jump"** counter (0x00007E76) bumped.

So the shape it consumes is a block delimited by *[label]…[unconditional jump
back]* being **hoisted to the site of an unconditional jump that reaches it**,
eliminating both jumps — which is why the counter is named for extra jumps.

### The load-bearing condition

**`a5` must be an unconditional `bra`.** A block reached by a *conditional*
branch is never a candidate: the arm rejects it at 0x000D26 before looking at
anything else.

That matches the observation from the field exactly — an original program
reaches such blocks by `beq.w`/`bcc.w` and keeps them in place, while a
reconstruction reaches them by `bra` and has them hoisted.

It also explains why rewriting the **source** branch sense produced
byte-identical output: cc1 normalises both spellings, so the reaching jump was
unconditional in the intermediate stream either way. The lever has to change
what **cc1 emits**, not how the source is spelled — and with the dump mode
that is now directly checkable: dump cc1's output and look at whether the
reaching jump is conditional or unconditional, instead of inferring it from
cc2's output.


Reconstructions of this compiler's output run into a "block mover": MWC
relocating a block that the original keeps elsewhere, in a way that source
restructuring does not reach.

The code immediately before the **"extra jump"** counter increment (0x00007E76,
at 0x000DF4) is doing extensive doubly-linked-list surgery — rewriting `next`
and `prev` across several nodes and two locals (0x000DC2-0x000DE2) before
calling the unlink helper at 0x000904 and bumping the counter. Deleting a
redundant jump would not need that; **relocating a run of nodes would.** So
this pass is a candidate for the block mover, and it would give that
phenomenon an address rather than leaving it an unnamed force.

Two consequences if the reading holds:

- It lives inside 0x000BEE, which the scheduler runs **unconditionally**.
  There is no variant bit to switch it off, unlike the tail-merge passes.
- It operates on cc2's linear instruction stream, not on cc1's IR — which
  would matter, because it changes *where* to look for influence over the
  decision.

**Cheap test, requiring no disassembly:** the counters already report "extra
jumps". Compile an affected function and check whether that count is non-zero.
Non-zero is evidence the relocation is cc2's; zero would point back at cc1.

Note against this reading: on one affected function, rewriting the source
branch sense produced **byte-identical** output, which is consistent with the
decision being made in cc1 before cc2 ever sees the stream. So treat the two
possibilities as open, and let the counter decide.


## Why the fold loses to the block mover: same-iteration disqualification

The three passes inside 0x000BEE are **not** independent arms arbitrated per
node. They are a **fall-through chain** operating on one node `a5`, and an
earlier link can change `a5` in a way that disqualifies a later one.

The head of the pass (0x000BEE):

    0BEE  a5 = first node
    0C06  cache a5->type in a local
    0C0C  proceed if type is 11 **or 9**            (no opcode test on a5)
    0C1C  a4 = a5->+18                              the target
    0C26  walk: skip label nodes; while the node reached is an unconditional
          jump (type 11, opcode 0x61), follow its +0x18 onward
    0C6A  if the final destination differs from a4:
    0C70    release the old target, incref the new one
    0C88    **a5->+0x18 = final destination**       <-- a5 IS RETARGETED
    0C8C  bump the jump-to-a-jump counter
    0C98  ...and FALL THROUGH into the fold test, on the same a5

The fold then asks (0x000CC4) whether `a5->+0x18` equals the label sitting
immediately after `a4`. If jump-to-a-jump has just retargeted `a5` somewhere
else, that test fails and **the fold cannot fire** — not because the block
mover outranked it, but because its precondition was destroyed one instruction
earlier.

### The disqualifying shape

For a stream of

    cmp   #k, d0
    bne   L7
    bra   L8            <- L8 is the trailing block
    L7:   bra  L5       <- a BARE unconditional jump

`bne L7` is type 11, so jump-to-a-jump takes it, walks through `L7:` (a label,
skipped) to `bra L5` (unconditional, so followed), and retargets the `bne`
past L7. The fold's "does the conditional target the adjacent label?" test now
fails. The scan advances, reaches `bra L8` — unconditional — and the block
mover arm claims it, hoisting the block inline and eliminating both jumps.

Where `L7:` holds **real content** instead of a bare jump, the walk at
0x000C32 stops immediately, `a5` is never retargeted, the fold fires, the
conditional is inverted onto the surviving jump, and the block stays where it
is, reached conditionally — which is what an original binary showing
`beq.w <block>` looks like.

### The lever this implies — CONFIRMED

To keep such a block in place, the path following the conditional must **not**
be an immediate unconditional jump. A bare `goto` there produces the
`L7: bra L5` shape that arms jump-to-a-jump and forfeits the fold.

**Verified by experiment**, with cc1 dumps on both sides of the change:

    baseline   ... bne L7 / bra L8 / L7: bra L5
               -> jump-to-a-jump retargets the bne past L7, fold cannot fire,
                  block mover hoists the block into the jump site

    variant    ... bne L7 / bra L8 / L7: jsr ... / clr d0 / bra L1
               -> fold fires: "beq L8 / bra L20015", blocks stay at the end
                  and are reached conditionally

The second form matched the shipped binary's shape at that site. Two further
points from the same test:

- **A single instruction at the target label is enough** to stop the walk at
  0x000C32. It does not need to be a substantial block — one `jsr` sufficed.
  The stopping condition is exactly as stated above.
- **The duplication is free.** The variant duplicates a short tail, which
  looks like it should cost instructions; cross jump and common sequence
  collapse the duplicate back into a jump. So the two source spellings
  converge on the same object code — but only the duplicated spelling
  survives jump-to-a-jump with the fold intact.

### Incidental note on type 9

This arm accepts `a5` of type **11 or 9** (0x000C0C / 0x000C14), and follows
`+0x18` for either — further evidence that type 9 is jump-like and carries a
target. Its exact meaning is still unverified.


## Two levers against the block mover, and both are its entry conditions

The mover's arm needs three things (0x000D1C-0x000DA4), and denying **either
of two** of them prevents the relocation. Both denials are reachable from
source, and both are confirmed on a function taken to an exact match.

Restating the conditions with `a5` = the node the scan is on:

    a5 is an unconditional jump (type 11, opcode 0x61)      0x000D26
    a4 = a5->next                                            0x000D30
    ...a label that a5 targets, remembered as the block start
    ...a later unconditional jump whose target is **a4**     0x000D9A
       i.e. the block ends by jumping back to the node
       immediately after the jump that reached it

### Lever (a): keep the fold alive

Covered above. If the conditional's target label holds a bare unconditional
jump, jump-to-a-jump retargets the conditional, the fold is forfeited, and the
surviving unconditional jump becomes the mover's `a5`. Give that label real
content and the fold fires instead — the block is never claimed.

### Lever (b): give the block no terminating jump

The block must **end** with an unconditional jump back to `a4` (0x000D9A). A
block that ends by **falling into the epilogue** has no such jump, so there is
nothing to match and the mover cannot take it, even if everything else lines
up.

Observed in the field: an original binary's copy of a shared tail sits
physically last and ends `... / clr.w D0 / unlk / rts` — no terminating jump.
The reconstruction wrote that tail *once below an if/else*, which gives it a
label and a jump out of it, and that jump is exactly what makes it eligible.
Spelling the tail out in each arm, with the last arm left textually last,
produced the original's layout: cc1 emits the arms in order, the merge passes
collapse them onto the terminal copy, and the surviving copy has no exit jump.

So the two levers are complementary, and both are about **denying the mover its
input**:

| Lever | Denies | Effect |
|---|---|---|
| (a) no bare jump at a conditional's target label | the fold's forfeit | block never claimed |
| (b) no terminating jump on a shared tail | condition at 0x000D9A | block cannot be moved if claimed |

### Source-level scan

Two spellings are suspect on sight, and both were the actual defects on the
function that went exact:

- any `if (c) goto A; goto B;` — the second `goto` becomes the bare jump that
  arms jump-to-a-jump;
- any tail written **once below an if/else** — it acquires a label and an exit
  jump, making it movable.

### Caveat: the counter understates the number of source sites

Denying one fold can release **several** blocks — fixing one site was observed
to un-hoist a second site's block as a side effect, before that second site
was itself corrected. The mover's victims come in chains, so an "extra jump"
count is a lower bound on how many source sites are involved, not a census.


## Is there more than one block mover? (No, within the optimisation loop)

A survey of every site in cc2 that writes a node's `next` (+0x00) or `prev`
(+0x04) pointer, cross-referenced against the scheduler map:

| Site | Writes | Verdict |
|---|---|---|
| 0x000BEE | 14, both | **the relocation** — the extra-jump splice at 0x000DA6-0x000DF4 |
| 0x000904 | 2, both | unlink one node (`prev->next`, `next->prev`) — deletion |
| 0x000F36 | 4, both | `getlabel` inserting a **new** label node — insertion |
| 0x0009A0 | 1, next only | the label-deleted pass — unlink |
| 0x00154C | 3, prev only | `generate()` appending while building the list |
| 0x000804 / 0x0018EA / 0x00342A | both | called from the scheduler's **setup** (0x00174A-0x001756), before the round loop begins |
| 0x003510 | 5, both | **not instruction nodes** — see below |
| 0x00390A | 4, both | `assemble()`, pass two, after the loop — unread |

### 0x003510 is bookkeeping, not relocation

`merge()` calls it at 0x001180, which made it the load-bearing unknown: if the
mergers moved nodes, block placement would have two causes. They do not. The
function takes its two arguments through an accessor at 0x0034D2 that returns
**the address of a chain-head field**, then unlinks one entry from the first
chain and installs or merges it into the second. The pointers it writes belong
to an *auxiliary* list hanging off nodes, not to the instruction list.

So when `merge()` deletes a victim's instructions it **re-homes their attached
records** onto another node. Sensible, and invisible in the instruction stream.

### The consequence

**Within the optimisation loop there is exactly one mechanism that moves
existing instruction nodes: the extra-jump splice in 0x000BEE.** Cross jump
and common sequence rewrite a victim *in place* as a jump and re-home its
bookkeeping; the label-deleted and dead-instruction passes only unlink;
`getlabel` only inserts.

That means block-placement differences are, in principle, **all** attributable
to that one splice. It justifies grinding source sites rather than hunting for
another mechanism.

> **But not "all reachable by denying it".** An earlier version of this
> paragraph said so, and a measurement refuted it. Disabling the splice
> globally (see the patch below) made **every** affected function *worse* —
> one nearly four times worse — and degraded a dozen functions that had been
> exact. The original's blocks are moved too, and a good reconstruction
> already reproduces most of those moves correctly.
>
> So the residue is not "our splice fires where theirs did not". It is a small
> number of sites where the two **disagree**, buried inside a large number
> where they agree. At most sites the move is correct and must be kept. The
> levers deny the splice *at one site*; they are not a global policy.

**One caveat, honestly.** `assemble()` (0x00390A, 1468 bytes) is unread. It
runs *after* the loop and its job is span-dependent branch relaxation, so block
movement there would be surprising — but it is not ruled out. If a placement
difference ever resists both levers *and* the cc1 dump shows the block already
correctly placed on entry to cc2, that function is where to look next.


## Nothing gates the block mover, and how to disable it anyway

### No variant bit reaches it

Two findings, both from scanning rather than assumption:

- The scheduler calls **0x000BEE unconditionally** (0x001768). Unlike the
  tail-merge passes, which are skipped on `0x7D47 & 0x04`, there is no test.
- Scanning every reference to `0x7D44`-`0x7D49` (the six variant bytes) shows
  **none inside 0x000BEE-0x000ED6**. The only flag traffic in that whole
  function is two increments of the change flag at `0x00007D4C`. The splice's
  entry tests at 0x000D1C and 0x000D26 read the node's cached type and its
  opcode field — nothing settable.

**Also worth knowing: the bytes adjacent to the variant are not variant.**
`setvariant` writes exactly six bytes, 0x7D44 through 0x7D49. The nearby
`0x7D4A` (word), `0x7D4C` (the change flag) and `0x7D4E` (long) are runtime
working state written by the compiler itself, not settable from `argv[1]`.
Anyone extending the variant map should stop at 0x7D49.

### A one-byte diagnostic patch

Since nothing gates it, the pass can only be disabled by patching. The splice
arm is the **last** link in the fall-through chain, so a single branch flip at
its entry disables it and leaves the other three jump transforms
(jump-to-a-jump, conditional-jump-over-a-jump, jump-to-next-instruction)
running normally.

    TEXT 0x000D22 :  bne.w  $E0C        66 00 00 E8
    patch to      :  bra.w  $E0C        60 00 00 E8

    file offset = 28 (header) + text address
                = 0x1C + 0xD22
                = 0x000D3E        change 0x66 -> 0x60

Verified against the file: offset 0x000D3E holds `66 00 00 E8`, and
0xD22 + 2 + 0xE8 = 0xE0C, the arm's own "no match" target. So the flip makes
the arm unreachable via its normal exit rather than jumping anywhere new.

No relocation entry is affected — the change is to an opcode byte, and branch
displacements are not relocated.

**Self-check — the obvious one is WRONG.** I predicted the "extra jump"
counter at `0x00007E76` would read 0 after patching, on the grounds that its
only increment is at 0x000DF4 inside the disabled arm. **It does not.** In the
field it still reported 7.

The increment is indeed unique, but the code path is not: **0x000EC2 branches
straight to 0x000DEC**, entering the shared unlink-and-count tail below the
branch that was flipped. So `0x000BEE` contains **at least two** transforms
that both count as "extra jump":

- the **0x000D1C arm** — the relocating splice, with the pointer surgery at
  0x000DA6-0x000DE2. This is what the patch disables.
- the **0x000E0C arm** — reached when the splice arm's tests fail. It also
  requires an unconditional jump (0x000E16), then applies a predicate at
  0x000ED6, releases the target and unlinks, sharing the same tail. A plain
  redundant-jump elimination rather than a relocation; the predicate itself is
  unread.

So the counter aggregates two different transforms and cannot distinguish
them. **Use the output instead:** a correct patch changes the emitted assembly
substantially (570 lines on one real module). If the assembly is unchanged,
the patch did not take.

**What it is for, and its limits.** With the splice off, every block sits
where cc1 put it, so diffing that output against a target binary isolates the
blocks the *target's* splice moved, and diffing it against a normal build
isolates the ones yours moved. The difference between those two sets names the
source sites to fix, instead of inferring them one at a time.

It is a **diagnostic instrument only**: patch a copy, never build with it. The
output is not equivalent code — the whole point is that transformations the
real compiler performs have been suppressed.


# Second pass over CC2.PRG — corrections and closures

Everything in this section was read out of the disassembly at the
addresses given. It is appended rather than merged so that the earlier
reasoning, including where it went wrong, stays visible.


## assemble() is read, and it does NOT move code

The caveat at the end of "Is there more than one block mover?" — that
`assemble()` (0x00390A, 1468 bytes) was unread and block movement there
was "not ruled out" — can now be closed. It is ruled out, on two
independent grounds:

1. **There is no instruction list left when it runs.** `layout()`
   (0x001B14), the last thing the scheduler does per function, walks
   the list emitting each node and **frees it immediately**:
   0x001BFE pushes `a5` to the allocator's free routine at 0x004A08
   after emitting, then advances to the saved successor. By the time
   `main()` reaches `assemble()` the doubly-linked list is gone.
2. **What assemble() actually walks** is (a) the 64-bucket symbol hash
   at 0x00007D52 and (b) a flat byte stream of typed items read back
   from the temp file. Its whole body is four phases: lay out six
   segments in the object file, write a 22-byte record per symbol,
   translate items into code bytes plus relocation records, and patch a
   48-byte header. Full transcription is in `cc2.c`; the object format
   is in `cc2-tables.md`.

The survey table earlier in this file lists `0x00390A | 4, both |
assemble(), pass two, after the loop — unread`. **That row is a false
positive.** The four writes are to `+0x00`, `+0x04` and `+0x08` of the
12-byte *area descriptors* at 0x00007E84 (length, virtual base, file
offset) and to the object header at 0x00007F98. None of them is a node
pointer. Offset-based pattern matching found them because area
descriptors happen to have fields at the same offsets as `next` and
`prev`.

**Span-dependent branch relaxation is in pass one, not in assemble().**
`"sdi"` is raised at 0x001CE0, `"sdibump"` at 0x001DB4 and
`"reach, disp=%D"` at 0x00200A — all inside the scheduler's finish
sequence (0x0017AA / 0x0017B0 / 0x0017B6), before a single byte reaches
the temp file. `relax()` (0x001CAE) iterates to a fixpoint widening
branches, and `sdibump()` (0x001D90) slides every following label and
instruction in the same segment along. Branch width lives in the node's
`+0x16`: 0 = 8-bit, 1 = 16-bit, 2 = long form. Growth amounts are
+2 for width 1, +4 for a `bra` going long, +6 for a conditional going
long — that last is why an unreachable conditional in MWC output shows
up as a reversed short branch over a `jmp`.


## THE BIG CORRECTION: the extra-jump pass has two relocating splices

> **Retraction.** This file concludes, under "The consequence", that
> **"within the optimisation loop there is exactly one mechanism that
> moves existing instruction nodes: the extra-jump splice in
> 0x000BEE"**, meaning the arm at 0x000D1C. That is wrong. There are
> two, and both are inside 0x000BEE.

The second one is the arm at **0x000E0C**, which this file previously
described as "a plain redundant-jump elimination rather than a
relocation; the predicate itself is unread". Reading it out:

```
0E0C  a5 must be type 11
0E16  a5->op must be 0x61                    an unconditional jump
0E20  isafter(a5, a5->target)                the target must lie FORWARD
0E34  a4 = a5->target
0E38  a3 = a4->prev
0E3C  a3 must be type 11
0E46  a3->op must be 0x61                    also unconditional
0E4E  isafter(a4, a3->target)                its target L also forward
0E60  L = a3->target
0E66..0E94   SIX writes to next/prev
0EA6  increfc(L);  decrefc(a4)
0EC2  bra 0xDEC -> delnode(a3, L); n_extra_jump++
```

The six pointer writes move the whole run `[a5 .. a3]` to sit
immediately before `L`:

```
before:  X  a5:bra a4   B...   a3:bra L   a4:...  C...  Lp   L
after:   X  a4:...  C...  Lp   a5:bra L   B...  [a3 deleted]  L
```

`X` used to fall into `bra a4`; now it falls into `a4` directly. `Lp`
used to fall into `L`; now it falls into `a5`, retargeted to `bra L`.
`B` is relocated, and `a3`'s `bra L` becomes a jump to the next
instruction and is deleted. Correct, and it moves a block.

**Where the earlier survey went wrong.** It counted "0x000BEE: 14
writes, both" and attributed all fourteen to the 0x000D1C splice. Eight
of them are that splice (0x000DB0, 0x000DBA, 0x000DC0, 0x000DC2,
0x000DC6, 0x000DD4, 0x000DD8, 0x000DE2); the other six are this arm
(0x000E6A, 0x000E74, 0x000E76, 0x000E7A, 0x000E88, 0x000E90). 8 + 6 =
14. The count was right and the attribution was not — exactly the
mistake the brief warns about: a region was treated as one path because
its writes were counted in aggregate.

### Consequences for the one-byte diagnostic patch

The patch at 0x000D22 (`bne.w $E0C` → `bra.w $E0C`) disables **one of
the two** splices. The other is at the branch's own destination and
keeps running. So:

* The observation that the "extra jump" counter still read 7 after
  patching is explained more fully than by the shared tail alone: the
  second arm was still **both counting and relocating**.
* The patch is still useful, but it is not "blocks stay where cc1 put
  them". To disable both, also flip the entry test of the second arm —
  `bne.w $EC6` at **0x000E12** (file offset 0x1C + 0xE12 = 0x000E2E) —
  to `bra.w $EC6`, or equivalently the one at 0x000E1C. Neither has
  been tried; treat the addresses as read but the patch as untested.
* Any conclusion drawn from the patched build about *which* blocks the
  optimiser moved is a lower bound, not a census.

### And the first arm is a swap, not a hoist

For completeness, the 0x000D1C arm's splice (0x000DA6–0x000DE2) reads:

```
before:  X  a5:bra a3   a4:label  B1...Q   a3:label  B2...Pp   P:bra a4
after:   X  a3:label  B2...Pp   a4:label  B1...Q   a5:bra a3  [P deleted]
```

The two runs are exchanged; `a5` survives at the bottom as the back
edge; `P` is deleted. That is **loop rotation**: "jump to the test, test
at the bottom, jump back to the body" becomes "test first, fall into
the body, branch back to the test". The earlier description — a block
"hoisted to the site of an unconditional jump that reaches it" — has
the right effect on placement but the wrong mechanism, and the wrong
mechanism predicts the wrong entry conditions if you reason forward
from it. The entry conditions listed in this file are correct; the
splice is a swap.


## The predicate at 0x000ED6 is a forward-ordering test

```
int isafter(NODE *from, NODE *to)
{
    NODE *p = from;
    do { p = p->next; if (p == &head) return 0; } while (p != to);
    return 1;
}
```

Nothing more. Both uses are the second arm insisting that a jump goes
*forward*, which is what makes its splice safe.


## The two remaining optimiser passes

**0x0009A0, "label deleted".** Not a deleter — it is the entire label
resolution step, and it re-runs every round. Zero every label's count;
give a label a pre-existing reference if the segment is not 0 or if the
next node is an `lptr` or an instruction with opcode 0x73..0x77; cache
it by `labno & 63`; then for every jump, resolve its label number,
**advance over any run of adjacent labels to the last one**, write that
label's number back into the jump, count the reference and set the
target pointer; finally delete every label left at zero.

The step that matters for reproducibility is the adjacent-label
collapse. Two labels next to each other are aliased to the second, the
first loses all its references, and it is deleted in the same pass. So
**label numbering is not stable across rounds**, and a merge that
invents a label can silently renumber another one. That is the
mechanism behind the `L1xxxx`/`L2xxxx` observation in
`tail-merging.md`.

**0x000B38, "dead instruction deleted".** Find a node that cannot fall
through, then delete everything after it up to the next label. Two
things cannot fall through: an `lptr` node (type 9), optionally followed
by a run of further `lptr`s and of instructions whose optab class is
0x15 — which is opcode 0x74 and nothing else — and an unconditional
branch. Deletion stops at a label (type 2), a type 8 node, or a segment
change (type 23).

Note the barrier set is the *same idea* as the merge barrier but not
the same set: dead-code stops at 2, 8 and 23; `merge()` stops at 2 and
9. Do not carry one across to the other.


## Three more variant bits, and a correction to F_ONEPASS

Grepping every `move.b $7d4X.l, d0` in TEXT (28 sites) and reading the
mask that follows gives three bits this file did not have:

| Byte | Bit | Effect | Read at |
|---|---|---|---|
| 0x7D45 | 0x40 | gates something in the diagnostic printer 0x0045A0 | 0x0045B0 |
| 0x7D46 | 0x01 | area 3 goes with area 2 rather than area 4, and `segcode[3]` becomes 3 rather than 4 | 0x00391A |
| 0x7D46 | 0x80 | gates two arms of the epilogue emitter | 0x002F12, 0x002FF8 |
| 0x7D48 | 0x01 | gates two arms of the prologue emitter | 0x002ECE, 0x002FB0 |

0x7D44 and 0x7D49 are parsed by `setvariant` and **never read anywhere
in TEXT**.

> **Correction to the table above in this file.** `0x7D46 & 0x02` is
> labelled "one-pass: write the object directly, no temp file". It is
> not. `endgen()` writes the item stream's terminator only when the bit
> is *clear* (0x0038FA); every symbol-defining arm of `generate()`
> echoes its record only when the bit is *set*; and `layout()` calls the
> record writer at 0x000650 instead of the encoder at 0x001E2E when the
> bit is set (0x001BDA). So the bit selects a **dump mode**: cc2 stops
> after pass one and writes back a *record* stream in cc1's own
> vocabulary, and produces **no object file**. Do not build with it.
> As a diagnostic it is excellent — it is the pre-assembly stream, at
> the point after all optimisation and after branch relaxation.


---

# Third pass — corrections and closures

Appended, not merged, for the same reason as the second-pass section.


## THE BIG CORRECTION THIS TIME: cc2 does not print its diagnostics

Every claim in this file and in `tail-merging.md` that quotes a cc2
diagnostic as something a *user* sees is wrong for seven of them, and
it is worth stating before anything else because it changes how you
read the binary's strings.

`0x0046DA` was named `error()` in `cc2.c` — "the non-fatal companion"
of `fatal()`, modelled as printf-style. Its twelve instructions:

```
0046DE  move.l  $8(a6), d0      ; the one argument
0046E2  subi.l  #$0, d0         ; RELOCATED — the immediate at text
                                ; 0x46E4 is in the .PRG relocation
                                ; list, so this subtracts the load base
0046EA  ext.l   d0              ; keep the low 16 bits, signed
0046EC  fatal("Internal compiler error: %p", d0)
```

It takes **one pointer**, converts it to a load-independent offset, and
**dies**. It is fatal, and its argument is never printed as text. The
seven call sites (0x000178, 0x000276, 0x00097C, 0x000F20, 0x00104A,
0x001838, 0x001A88) all push a message string that is never shown. So
a redefined global symbol does not produce

```
    global symbol "foo" redefined
```

it produces

```
    cc2: Fatal error: Internal compiler error: 720e
```

where 0x720e is that string's DATA address. The `%d` in `"bad
temporary file opcode %d"` never reaches a terminal and neither does
the opcode: the arm at 0x001830 pushes the opcode word *before* the
format string, and it is simply ignored.

The strings are real and remain the best names for the conditions.
They are just not printed. **[V]**

### And three quarters of the diagnostic family is dead code

```
    0x004508  error(fmt, ...)    diag(…, 0, 0); errcount++
    0x00452C  warning(fmt, ...)  diag(…, "Warning", 0)
    0x00454E  strict(fmt, ...)   diag(…, "Strict",  0)
    0x004570  fatal(fmt, ...)    diag(…, "Fatal error", 1); exit(2)
```

Only `fatal()` has callers — the other three appear in no
`funcmap.txt` row. So cc2 has exactly two ways to complain, `fatal()`
and `ierror()`, and `ierror()` calls `fatal()`. **cc2 never continues
after a diagnostic**, `errcount` (0x00007890) is never incremented, and
`main()`'s `if (errcount) exit(1)` can only ever see zero. **[V]**

`diag()` itself (0x0045A0) is transcribed in `cc2.c`. It understands
exactly `%d` (word), `%p` (long, as hex) and `%s`; anything else after
a `%` is printed literally and consumes no argument — which is why
`"reach, disp=%D"` prints the letter D and never the displacement.


## setvariant is transcribed — and it is upper-case only

`0x004714`. Two hex digits per byte, high nibble first, six bytes into
0x7D44..0x7D49. The digit conversion is `c - '0'`, a further `- 7` if
that is ≥ 10, then a range check against 16. `'A'`–`'F'` work;
`'a'`–`'f'` land at 42, fail the check, and **abort the whole parse
silently**, as does any character below `'0'`. Nibbles are ORed in.

The practical note in "The variant string is hex" above is unchanged,
but add: **write variant strings in upper case**, and a typo truncates
the variant rather than being reported. **[V]**


## Scheduler setup slot 2 (0x00342A) is the line-number attacher

This file lists the setup sequence as three opaque slots. Slot 2 is now
read and it is not opaque: it is `attachlines()`.

Line numbers are collected during record reading into a small hash of
"dn" records — the allocator's own failure string is `"newdn"` —
keyed by instruction node, each holding an **ascending list of source
line numbers**. Before slot 2 runs, everything sits in bucket 0 as a
plain LIFO list attached to whatever node happened to be current.
Slot 2 takes the whole list out and re-files each record under a real
instruction: it walks forward from the provisional node until it
reaches a node of type 7, 8, 11 or 12 **in segment 0**, then files it
by hash, merging if that node already has a record.

Two consequences: **line numbers only ever attach to code in segment
0**, and a source line whose statement produced no instruction is
carried forward onto the next one rather than dropped. **[V]**

`0x003510` — which this file called "bookkeeping, not relocation" from
its call graph alone — is `rehome()`, and that is now read out rather
than inferred. It moves a deleted node's dn record onto its heir,
merging if the heir has one. It touches nothing but the dn hash. **[V]**

### …and none of it survives into an object file

`0x0038BE` and `0x0038C6` are both `link a6,#0 / unlk a6 / rts` —
**empty**. 0x0038BE is the non-dump arm of `emitpseudo()` (0x003270)
and of the uncalled `emitlines()` (0x0035B0); 0x0038C6 is the non-dump
arm of `emitnothing()` (0x002E08). So on the path that actually
produces an object file, every line number this machinery collects is
handed to a routine that does nothing.

**MWC 1.0.4 object files carry no line-number information.** The
machinery is intact and wired to a stub. The only way to see the
numbers is the dump variant, which writes them back as record opcode
26 (0x003250) — and record opcode 26 is *not* one of the twelve
`generate()` handles, so the dump output is not re-readable by cc2
itself. **[V]**


## Two more name corrections in `cc2.c`

* **0x00317C is not `setline()`.** It is `space(n)`: reserve n bytes.
  In bss it moves the location counter; elsewhere it emits n zero bytes
  **one item per byte**. Record opcode 6 is `.space`, not a line
  directive. Nothing in cc2 sets a line number from record 6.
* **0x0044EE is not `reserve()`.** It is `ungetc(c, infp)`. The
  record-opcode-12 arm pushes the opcode byte *back* so that
  `readnode()` can read it again.
* **0x001984 is not `mknode()`** in the narrow sense. It is the record
  reader for the whole vocabulary, dispatching through the 29-entry
  table at 0x006F98 that `jumptables.txt` labels "pass two / temp
  reader". It is not in pass two at all — its two callers are
  `generate()`'s record-opcode-12 arm (0x0017DE) and the prologue
  emitter (0x001906), both in pass one.

That last one **corrects `jumptables.txt`'s labelling of the two
29-entry tables.** cc2 has two record dispatch tables not because it
has two passes, but because it reads records in two **contexts**: once
at top level, where a record can be a whole-program directive, and once
inside a function, where it must become a node. The clean result is
that **a node's type is its record opcode** — 2 label, 6 space, 8
(payload-less), 9 lptr, 11 branch, 12 instruction, 13 the 0x7CC2
record, 20 align, 23 segment change. Every node type the earlier passes
named falls out of the record vocabulary directly.


## Record opcode 10 documents the calling convention

`readframe()` (0x0005FE) reads a frame-size word and a register-mask
word, masks the mask with **0x3CFC** and adds 4 per surviving bit.
0x3CFC is d2–d7 and a2–a5: MWC 1.0.4's callee-saved set on the 68000.
a3 *is* saved; d0/d1/a0/a1 are scratch. **[V]**


## Still not written as C, after this pass

96 of the 115 call targets below 0x00484E have bodies. Of the 19 that
do not, these are the ones this file cares about:

| Address | Size | What |
|---|---|---|
| 0x000BEE | 744 | `jumps()` — described in prose here, including both relocating splices; never written as C |
| 0x002E90 | 564 | the function epilogue emitter |
| 0x000804 | 256 | setup slot 3 — writes next *and* prev, so it builds list structure |
| 0x0018EA | 154 | setup slot 1 / prologue — calls `readnode()` and `plainseg()` |
| 0x0030C4 | 184 | slot 0x0017B6, after `layout()` |
| 0x001E2E | 2692 | `encode()` — but its emit primitives, its addressing-mode helper `emitea()` and both its dispatch tables are now read |


---

# Fourth pass — `0x000BEE` and `0x000804` are transcribed

Both are now written as C in `cc2.c`. This section records only what the
transcription changes or confirms; the prose above stands otherwise.

## THE BIG CORRECTION is CONFIRMED: two relocating splices

Simulating the pointer writes reproduces both before/after pictures in that
section exactly.

* **0x000D1C arm**, eight writes at 0x000DB0, 0x000DBA, 0x000DC0, 0x000DC2,
  0x000DC6, 0x000DD4, 0x000DD8, 0x000DE2, then `delnode(P, a4)`. Starting from
  `X a5:bra a3 / a4:label / B1... / Q / a3:label / B2... / Pp / P:bra a4` the
  writes yield `X / a3:label / B2... / Pp / a4:label / B1... / Q / a5:bra a3`
  with P unlinked. Loop rotation, as this file's second-pass note says — and
  `Q` is precisely `a3->prev`, the node the splice saves in `-8(a6)` at
  0x000DA6.
* **0x000E0C arm**, six writes at 0x000E6A, 0x000E74, 0x000E76, 0x000E7A,
  0x000E88, 0x000E90, then `increfc(L)`, `decrefc(a4)`, `delnode(a3, L)`.
  Starting from `X a5:bra a4 / B... / a3:bra L / a4:... / C... / Lp / L` the
  writes yield `X / a4:... / C... / Lp / a5:bra L / B...` with a3 unlinked.
  It moves a block.

8 + 6 = 14, matching the survey's count for 0x000BEE, and the attribution in
the correction is right. **The retraction stands: there are two mechanisms
inside the optimisation loop that move existing instruction nodes, not one.**

One detail the correction did not have: the second arm also copies the new
label's number into the jump (`a5->+0x0A = L->+0x0A`, 0x000E9E) before
`increfc`/`decrefc`. Without that the node's label number and its target
pointer would disagree until the next `delabel()` round.

## Two cycle guards in the jump-to-a-jump walk

The walk at 0x000C26 is described here as "skip label nodes; while the node
reached is an unconditional jump, follow its +0x18 onward". It has two
conditions that stop it that this file does not mention, both at 0x000C4C–
0x000C5E: the followed target must be **non-null**, must **not equal the
original target** `a4`, and must **not equal the followed jump's own
predecessor**. The last is the `L: bra L` guard — without it a self-loop
would hang the compiler. And when the walk stops it steps **back** one node
(0x000C66), so the answer is the *last label* of a run rather than the code
after it.

## `0x000804` is the segment hoister, not a list builder

The survey table lists it under "called from the scheduler's setup, before
the round loop begins" with no verdict beyond "writes both next and prev".
Read out, it has two phases:

1. **Hoist.** Find each pair of consecutive `NT_SEG` (type 23) nodes and move
   the run between them **inclusive** to the front of the list, keeping a
   moving insertion point so successive blocks land in order behind each
   other. cc1 emits a literal or a static initialiser inline as
   `[seg D] ... data ... [seg T]`; this collects every such excursion at the
   head of the function, leaving the text stream as one contiguous run. That
   is why no peephole pass in the round loop ever has to step over a segment
   change — `delabel()` and `attachlines()` track a running segment only for
   the leading block.
2. **Peephole the segment changes.** Of a run of adjacent `NT_SEG` nodes only
   the last survives, and a survivor naming the segment already in force is
   deleted too. Phase 1 creates this work itself, by making block *n*'s
   closing "back to text" adjacent to block *n+1*'s opening "to data".

So it **is** a block mover, but it runs **once, before the round loop**, and
it moves only whole segment excursions. It cannot account for any of the
placement differences the rest of this file is about, which are all inside
segment 0.

**Caveat worth recording.** The inner scan at 0x000830 has no sentinel test.
The list head at 0x00007E52 has type 0 (BSS; nothing in TEXT writes
0x00007E5A), so an excursion that is never closed makes the scan wrap the
circular list and stop on the opening node itself, degenerating to a one-node
move. It terminates; it is not what was meant. cc1 is trusted to close every
excursion.
