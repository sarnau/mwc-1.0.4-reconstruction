# cc2's two relocating arms, and what actually decides tail-merge grouping

Written to answer three questions from the Bard's Tale reconstruction. Every
predicate below was re-verified against `CC2/text2.asm` while writing this,
not quoted from notes. Node field offsets, confirmed at the cited addresses:

    n_next +0x00   n_prev +0x04   n_type +0x08   n_sym +0x0C
    n_addr +0x10   n_nops +0x16   n_target +0x18  n_op +0x1C
    NT_LABEL = 2   NT_LPTR = 9    NT_JUMP = 0x0B  OP_BRA = 0x61
    &nodehead = 0x7E52

## First, a correction

I previously told you cross jump "prefers the copy adjacent to a jump target."
That is wrong, and the word *prefers* is what makes it wrong. **There is no
preference and no tie-break anywhere in this machinery.** Two passes each have
a fixed, unconditional survivor. Discard the earlier phrasing.

---

## Q3 (answered first — it subsumes Q1): the entry test of each arm

Both arms live in `jumps()` (0x000BEE) as links in a fall-through chain over a
single node `n`. 4a is tested first; if it does not fire, control reaches 4b.
Only one can fire per visit — a firing arm does `goto restart`.

### Arm 4a — 0x000D1C — loop rotation

All of these must hold:

1. `n->n_type == NT_JUMP && n->n_op == OP_BRA`  (0x000D1C, 0x000D26)
2. `lab := n->n_next` is not the sentinel and `lab->n_type == NT_LABEL`
   (0x000D30-0x000D42) — **the branch is immediately followed by a label**
3. Scanning `p` forward from `lab->n_next` (0x000D48):
   - `q :=` the first `p` with `p->n_type == NT_LABEL && p == n->n_target`
     (0x000D5C, 0x000D66)
   - then, after `q` is set, the first `p` with
     `p->n_type == NT_JUMP && p->n_op == OP_BRA && p->n_target == lab`
     (0x000D86, 0x000D94, 0x000D9E)

Effect: the block `[q .. p->n_prev]` moves to before `lab`; `n` ends up after
it; `p` is deleted.

There is **no `isafter` test** — the geometry is forced by the scan direction:
`q` is found forward of `lab`, and `p` forward of `q`, so `p -> lab` is
necessarily a **back edge**. That is the loop.

> **Signature in the input stream:** an unconditional BRA whose *very next
> node* is a label, plus a later unconditional BRA *back* to that same label.

### Arm 4b — 0x000E0C — forward splice

All of these must hold:

1. `n->n_type == NT_JUMP && n->n_op == OP_BRA`  (0x000E0C, 0x000E16)
2. `isafter(n, n->n_target)` (0x000E26) — target strictly forward of `n`
3. `q := n->n_target`; `p := q->n_prev`  (0x000E34, 0x000E38)
4. `p->n_type == NT_JUMP && p->n_op == OP_BRA` (0x000E3C, 0x000E46) —
   **the target label's immediate predecessor is an unconditional branch**
5. `isafter(q, p->n_target)` (0x000E54) — `p`'s target strictly forward of `q`

Effect: `lab := p->n_target`; the block `[q .. lab->n_prev]` moves up to `n`'s
slot; `n` moves down to just before `lab` and is **retargeted** to `lab`
(`n->n_target = lab`, `n->n_attr = lab->n_attr`, increfc/decrefc); `p` deleted.

`isafter` (0x000ED6) is a literal forward walk of `n_next` from `from` to `to`,
returning 0 if it reaches the sentinel first. Purely positional.

> **Signature in the input stream:** a *forward* unconditional BRA whose target
> label is immediately preceded by *another forward* unconditional BRA.

Note 4b does **not** require `n->n_next` to be a label. That is the cleanest
discriminator between the two arms.

---

## Q1: which arm hoisted the dispatch

First, a structural fact that reframes it: **`jmp (A0)` can never be `n`.** Both
arms require `n->n_op == OP_BRA`, and a jump-table dispatch is not that opcode.
So the dispatch did not move on its own account — it was a **passenger** inside
a relocated block. Both arms move exactly one block earlier (4a moves `[q..p)`
before `lab`; 4b moves `[q..lab)` into `n`'s slot), and in both the displaced
material lands *after*. So "dispatch hoisted, guard pushed to the tail" is
consistent with either arm on shape alone.

**The discriminator, on your cc2 input dump:** find the unconditional BRA
immediately preceding the hoisted block. Then look at the node right after it.

- next node is a **LABEL**, and a later BRA targets that label → **4a**
- otherwise, check whether the BRA's **target label is immediately preceded by
  another BRA**, both forward → **4b**

My prior is **4b**, because 4a needs a back edge and you are describing a guard
plus a switch, not a loop — but that is a prior, not a reading of your stream.
The test above settles it in one look, and the lever in the last section
settles it without any reading at all.

---

## Q2: what decides which identical tails merge

### The survivors are fixed

- **`crossjump` (0x000FA0):** for every unconditional BRA `n` with a resolved
  target, `merge(keep = n->n_target, victim = n)` (0x000FDC).
  Survivor = the code **before the target**.
- **`commonseq` (0x001082):** for every unconditional BRA `first` whose target
  is a label, scan forward for each `later` BRA to the *same* label and call
  `merge(keep = first, victim = later)` (0x0010D6-0x0010E4).
  Survivor = the code **before the earliest branch in node-list order**.

### "Adjacent" means `n_prev`, textually

`merge` (0x001104) walks strictly `keep = keep->n_prev` and
`victim = victim->n_prev`. There is **no CFG, no fall-through, no successor
notion anywhere** in `merge`, `crossjump` or `commonseq`. It is the doubly
linked node list and nothing else. So: textually previous in the node list.

And there are **no ties to break** — `commonseq`'s outer loop is first-wins by
list position, `crossjump` is per-branch.

### The thing that actually produces uneven grouping: the label barrier

This is the part I do not think you have, and it is the answer to "why 3, but
grouped differently."

`merge` stops on `NT_LABEL` or `NT_LPTR` **on either side**, and it tests
`keep` *before it even steps the victim* (0x001122 vs 0x001136). Crucially,
`merge` itself **plants a label** at the kept position on every successful step
(`keep = getlabel(keep)`, 0x00116A).

So the first victim merged into a tail leaves labels behind that **block every
later victim from merging as deep into that same tail.**

Worked, for your five `clear_requester(); print_line_delay(X); goto LAB;`
sites, whose tails are `move.w #X,-(a7); jsr pld; addq.w #2,a7; bra LAB`:

- `merge(A,B)`: folds `addq` (planting L1 before `addq_A`), then folds `jsr`
  (planting L2 before `jsr_A`), then compares `move.w #Xa` vs `move.w #Xb`,
  which differ → stop. **Depth 2.**
- `merge(A,C)`: step 1 folds `addq` and plants L3 before `addq_A`. Step 2 sets
  `keep = L3->n_prev`, which is **L1** — a LABEL → **stop. Depth 1.**

The second and later victims merge one instruction *less* deep than the first.
That asymmetry, not a preference rule, is what splits 5 into uneven groups.

### But it is a fixpoint, not a single decision

All of it runs inside (0x00174A):

    do { changed = 0;
         delabel(); jumps();
         if (!(vflags3 & 0x04)) { crossjump(); commonseq(); }
         deadcode();
    } while (changed);

`delabel()` at the top of the *next* iteration drops labels that lost their
references — reopening barriers — and `deadcode()` removes the branches
stranded by the previous round. So the final grouping is the fixpoint of
repeated rounds.

I can state every rule in that loop exactly, and I have above. I cannot tell
you from static reading which three of your five survive, because that is the
output of iterating this to convergence on your specific stream. Use the
levers instead — they turn it into one run each.

---

## The levers: cc2's variant string

`argv[1]` of cc2 is a **hex string** (setvariant, 0x004714). Each pair fills a
byte from 0x00007D44 upward, high nibble first, **OR-ed in, never cleared**:

    chars 0-1 -> 0x7D44    chars 4-5 -> 0x7D46    chars 8-9   -> 0x7D48
    chars 2-3 -> 0x7D45    chars 6-7 -> 0x7D47    chars 10-11 -> 0x7D49

Your driver passes `D23400000000`. Two bits matter here:

| Variant | Effect |
|---|---|
| `D23400040000` | **0x7D47 \| 0x04 — skip `crossjump` and `commonseq` entirely** (0x001782) |
| `D23800000000` | **0x7D45 \| 0x04 — report the optimiser counters** (0x34\|0x04 = 0x38) |
| `D23800040000` | both |

With merging off, cc2 emits the stream **as the merger received it**.

### Three runs that answer all three questions

1. **`chest_encounter` with `D23400040000`.** If the 2 wrong disappear, it is
   merge grouping (Q2). If they persist, it is `jumps()`.
2. **`apply_status_effect` with `D23400040000`.** The hoist is in `jumps()`,
   which this flag does *not* disable — so the dispatch hoist should
   **survive**. That confirms the attribution without reading a single record.
   If it vanishes, my Q1 analysis is wrong and I want to know.
3. **The 18 polarity sites with `D23800000000`.** A nonzero `extra jump#` means
   a relocating arm fired.

### Two caveats on the counters

- **Both relocating arms bump the same counter** (`n_extra_jump`, 0x00007E76,
  at 0x000DF4 and in 4b). The counters can tell you *that* a relocation
  happened, never *which arm*. Use the shape tests above for that.
- They are BSS shorts reported by `stats()`. I have **not** verified whether
  they reset per function; assume per compilation unit until you check.

---

# Addendum: after the two experiments came back

Both predictions confirmed on Hatari (variant `D23402040000` vs control
`D23402000000`): `apply_status_effect`'s hoist survived merge-off with MATCHING
unchanged at 584 and `extra jump#` at 68 in both runs, so it is `jumps()`;
`chest_encounter` went MATCHING 355 -> 357 with merge off, i.e. the program's
entire instruction sequence is present pre-merge and the whole 2-instruction
gap is grouping.

Two facts I did not have when I wrote the above, both from reading `delabel`
(0x0009A0) and `sameinsn` (0x000FF4) properly.

## delabel coalesces label RUNS — this is why the fixpoint grinds deeper

`delabel` runs at the **top** of every iteration and does three things:

1. Zeroes every label's refcount. A label outside segment 0 is pinned
   (`refc++`); inside segment 0 it survives only if a jump reaches it, or if
   the next node is an `NT_LPTR` or an `NT_INSN` with attr 0x73..0x77.
2. For every JUMP/LPTR it finds the target label and then
   **walks forward over adjacent labels to the LAST one in the run**:

       while ((m = lab->n_next) != &nodehead && m->n_type == NT_LABEL)
           lab = m;
       n->n_attr = lab->n_attr;  lab->n_refc++;

3. Deletes every label left at refc 0.

`merge` builds exactly such runs — each successful step splices a *new* label
immediately before the same kept instruction, so repeated merges into one tail
stack up L1, L3, L4, L5 in front of it. Step 2 retargets every jump to the
**last** of that run and step 3 deletes the rest.

**Consequence:** the barrier that stopped victim *k* at depth 1 is gone by the
next iteration, so the next round folds one step deeper. The fixpoint does
**not** wash out the starting order — it grinds down in list order, one step
per round, with the same site anchoring throughout.

## sameinsn is what sets the depth

`sameinsn` compares `n_type`; for JUMP/LPTR the target label id and the op; for
`NT_INSN` the opcode (`n_attr`), `n_nops`, then `sameoperands`. So for the five
`clear_requester(); print_line_delay(X); goto LAB;` tails the walk is:

    bra LAB   <- starting point, never compared
    addq.w #2,a7      same  -> folds
    jsr _print_line_delay  same opcode + same operand -> folds
    move.w #X,-(a7)   operands DIFFER -> stop

Maximum depth is 2 for every one of the five. The differing immediate is the
floor, and nothing in the fixpoint can push past it.

## Q4: yes, source order steers it

Three order-sensitive mechanisms, in the order they run each iteration:

- **`crossjump` runs FIRST.** Survivor = the code before `LAB_0001f854`
  itself. That is sensitive to where the label sits, **not** to the five
  sites' order among themselves.
- **`commonseq` runs second.** Survivor = the **earliest** of the five in
  list order = earliest in **source** order. This is the steerable one.
- **The label barrier** makes the first victim fold deepest; `delabel`
  reopens it next round.

So the anchor is the first site in source order, and reordering changes which
tails become victims.

**The concrete move.** The program makes one 3-way merge at 0x1FA86 fed by
0x1F984, 0x1FA7A and 0x1FB9E, leaving two singles; ours leaves 0x1F984 out.
`commonseq` anchors on the earliest site, so put **the site whose tail the
program keeps first in source order** and the intended feeders after it.

**Diagnostic for a site that refuses to merge at all.** The barrier is tested
on the victim side too (0x001144). A tail whose walk-back immediately hits a
label folds at depth 0 and stays a single. If 0x1F984 is a join point with a
label sitting inside its tail region, that alone explains why it is left out —
worth checking before reordering anything.

## Q5: which BRA is n, which is p — and one thing you can rule out now

General answer to the C question: **`p` immediately preceding a label means the
statement textually before that label ends in an unconditional transfer of
control** — a `goto`, a `break`, a `continue`, a `return` compiled to a branch
to the epilogue, or the implicit jump at the end of an `if` arm that has an
`else`. And `q` is a label at the head of the block that *contains* the
dispatch; the dispatch itself is never `n`, since `jmp (A0)` is not `OP_BRA`.

**What you can rule out without compiling: q is not LAB_000140f6.** You
describe it as reached by fall-through from the guard. If the guard is
`if (g_monster_special != MATK_POSSESS) goto LAB_0001459c;` then the node
immediately before LAB_000140f6 is that **conditional** branch — `NT_JUMP` but
with a `bcc` op, not `OP_BRA` (0x61). Arm 4b tests `p->n_op == OP_BRA` at
0x000E46 and would fail. So restructuring around LAB_000140f6 is the wrong
target, which is very likely what the two regressions were.

**Do not restructure again on a guess.** The predicate is mechanical, so run it
on the dump you already have. Over cc2's *input* for the function, list every
`NT_LABEL` (index, id) and every `NT_JUMP` with `op == OP_BRA` (index, target
id). Then:

    for each bra n, with q = target(n):
        if index(q) <= index(n): skip            # isafter(n, q) fails
        p = the record immediately before q
        if p is not a bra: skip                  # p->n_op == OP_BRA fails
        if index(target(p)) <= index(q): skip    # isafter(q, target(p)) fails
        -> this n is the firing site; lab = target(p)

The **first** such `n` in list order is the one that fires, because `jumps()`
restarts its walk from the head after every change. That table is ~30 lines;
if you send it I will name `n`, `p`, `q` and `lab` outright.

---

# Addendum 2: naming the firing that hoists the dispatch

`apply_status_effect`, cc2 input: 666 records, 45 labels, 28 `OP_BRA`, 21
conditional jumps; dispatch at #624, guard read at #292.

The question "which firing moves the dispatch" is answered by computing each
arm's **moved block** from the pointer writes and asking which one contains
#624. Both arms move exactly one block into `n`'s slot:

- **4a**: `[q .. p->n_prev]` → `n`'s slot, then `[lab .. q->n_prev]`, then `n`
- **4b**: `[q .. lab->n_prev]` → `n`'s slot, then `[n .. p]`

| arm | n | moved block | size | contains #624 |
|---|---|---|---|---|
| 4a | #83 | `[#86..#137]` | 52 | no |
| 4b | #176 | `[#650..#663]` | 14 | no |
| **4b** | **#291** | **`[#615..#634]`** | **20** | **YES** |

Displacement of #624 under each firing in isolation:

    4a #83    unaffected
    4b #176   624 -> 638   DOWN 14   (wrong direction)
    4b #291   624 -> 300   UP 324

and both 4b firings push the guard read down (#292 -> #306 / #312), which is
the measured direction: dispatch up, guard to the tail.

**So the firing is 4b at n=#291, q=@#615, p=#614 (`bra L162`), lab=L162@#635.**
The residual 300 vs the measured 270 is later rounds of the fixpoint; the
direction and the magnitude both match, and no other candidate moves #624 up
at all.

## Two corrections to the candidate list

**#176 is the wrong target.** Its moved block is `[#650..#663]`, which does not
contain the dispatch, and it moves the dispatch *down* 14. The `return target;`
at #649 is therefore **not** the trigger for the displacement being chased.
Changing it would be a third regression.

**#153 probably never reaches 4a.** If `n->n_target == n->n_next` (both L148),
then transform 3 at 0x000CF8 — `t == NT_JUMP && n->n_target == n->n_next` —
fires *earlier in the same fall-through chain* and deletes the jump outright.
4a at 0x000D1C never sees it. Worth re-checking whether #153's target and next
are the same label.

**Why the first firing is not the hoisting firing.** 4a at #83 fires first
(lowest index), but its net effect is small: the writes give
`X → q(#86) … #137 → lab(#84) → #85 → n(#83) → #139…`, so `[#86..#137]` moves
up by **three** positions while `[#84,#85,#83]` lands after it. A loop
rotation displaces almost nothing. Firing order and displacement magnitude are
unrelated.

## What to change, ranked

4b@#291 needs all four of `n`, `p`, `q`, `lab`. Breaking any one entry test
stops it:

1. **Remove `n` — the surgical one.** `n` is the *unconditional forward branch*
   at #291 to the switch's entry label `q`@#615. With no `OP_BRA` targeting
   `q`, 4b cannot fire there at all. #291 sits immediately before the guard at
   #292, so it is the jump that skips the guard block — most likely the
   terminating jump of an `if` arm, or an explicit `goto`.
2. **Make `p` not an `OP_BRA`** — let the code immediately before the switch's
   entry label fall through into it, or end in a conditional branch.
3. **Make `isafter(q, target(p))` false** — `p` targets L162@#635, after
   `q`@#615. If L162 preceded the switch, the test fails.
4. **Make `isafter(n, q)` false** — needs `n` after `q`, which is a bigger
   restructure than (1).

Note this **confirms the earlier ruling-out**: `q` is L10009@#615, not
LAB_000140f6, whose predecessor is the guard's *conditional* branch.

---

# Addendum 3: 4b fires on EVERY switch, and that is the correct layout

## The proof that it is intrinsic

Two unconditional emissions, one in each front-end pass.

**cc0, the `switch` statement (0x0072xx, `cc0.c` ~5814):**

    outrecord(16, 0, e);        /* switch expression */
    ...
    breaklab = nextlabel();
    statement();                /* the whole switch body */
    putjump(breaklab);          /* <-- UNCONDITIONAL, no guard of any kind */
    ...
    putbyte(17);                /* the dispatch record */
    ...
    putlab(breaklab);           /* the end label, AFTER the dispatch */

**cc1, tag 16 (`cc1.c` ~590):**

    lab = newlabel();  swstack[swdepth++] = lab;
    gen(p, 7, 0, 0);            /* the selector into d0 */
    emitjump(lab);              /* <-- UNCONDITIONAL jump to the dispatch */

and tag 17 emits the dispatch label with `outlabel()` and **no branch of its
own** before it.

So for every switch statement, without exception:

| 4b needs | supplied by | conditional? |
|---|---|---|
| `n` = forward `OP_BRA` to `q` | cc1 tag 16 `emitjump(lab)` | **no** |
| `q` = a label | cc1 tag 17 `outlabel()` | **no** |
| `p = q->n_prev` is `OP_BRA` | cc0's `putjump(breaklab)` | **no** |
| `isafter(q, p->n_target)` | `putlab(breaklab)` comes *after* tag 17 | **no** |

**All four entry tests hold for every switch cc0 compiles. 4b fires on every
one of them. No C-level shape avoids it** — not case order, not `default:`,
not the join point. `n` cannot be removed (tag 16 always emits it) and `p`
cannot be made a non-branch (cc0 always emits it, even when the last case
already left, which is why an unreachable `bra` sits there).

## But the result is the normal layout, not a pessimisation

Working the pointer writes on the real indices — X=#290, n=#291,
cases=#292..#613, p=#614, q=#615, dispatch+table=#616..#634, lab=L162@#635:

    after:  #290 | q #615 | #616..#634 | n(#291, retargeted to L162)
                 | #292..#613 | L162 #635

i.e. **selector, dispatch, then the case bodies.** The guard (#283..#286) is
*before* `n`, so it stays ahead of the dispatch. 4b turns MWC's
"jump forward to a dispatch parked after the case bodies" into
"dispatch here, fall straight into it" — which is what any sane code
generator emits, and it leaves **guard-then-dispatch**.

So 4b is not a defect, and if the shipped binary was built by this same cc2
its switches went through the same transform.

## This also explains the orphan `bra` after every `jmp (a0)`

The former `n`, retargeted to `breaklab` and stranded after the dispatch, is
**exactly** the unreachable `bra` documented in `GUIDE.md` as the dead `bra`
after every sparse switch (2 or 4 bytes by distance, not the "six" that
note originally claimed). It is the switch's original forward jump, relocated
by 4b and left unreachable because the dispatch now falls in from above. That
independently explains both the count (27 of 31 decodable dispatches) and why
it always targets the end of the switch — and the 4 exceptions should be
switches where one of 4b's tests failed.

---

# Addendum 4: when to stop, and how to tell placement from content

The dispatch turned out not to be the cause of `apply_status_effect`'s 13 —
the record index the hunt started from was a mis-identification (#292 is a
case label, not the guard read), and 4b is exonerated. Two things worth
keeping from how it ended.

## `extra jump#` is the stopping criterion

That function reports **`extra jump#` = 68**, unchanged with the merge passes
disabled. 68 firings of the two relocating arms means the final block
placement is the fixpoint of 68 interacting block moves, each of which
restarts `jumps()` from the head of the list. Nothing local in the source
steers that predictably.

**So a large `extra jump#` is a reason to bank a placement residual rather
than chase it.** It is cheap to read (variant chars 2-3 `| 04`) and it
answers "is this worth another compile?" before any compile is spent. Both
restructures that regressed were attempts to steer a fixpoint of this size
with a one-statement change.

## Labels numbered 20001+ are cc2's, not cc1's

`newlabel()` (0x004376) is `return ++codelimit`, with `codelimit` starting at
20000, so any `L200xx` in a listing is a label **cc2's optimiser invented** —
`getlabel()` from a successful `merge()` step, or 0x000702. `L20020` means
cc2 had already created twenty of them in that unit.

This does **not** contradict a merge-off run that leaves MATCHING unchanged:
labels are not instructions, so relabelling that region changes the listing
without changing the matched instruction count.

## Partitioning a diff before deciding to bank

cc2 **relocates whole blocks; it does not invent or delete instructions, and
it does not rewrite one instruction into a different one.** So for each hunk,
search the *whole* of the other side for the same instruction sequence:

- **present, but elsewhere → placement.** Bank it if `extra jump#` is large.
- **absent entirely → content.** A source-level difference, fixable
  independently of placement, and not subject to the fixpoint argument.

Worked on the `apply_status_effect` hunks: a hunk reading
`beq / moveq #1` on one side against `bne / jsr party_wiped_out / move #255`
on the other cannot be placement — no cc2 pass turns `moveq #1` into
`move #255` or introduces a call. That one is source content. The test costs
no compiles and stops a placement argument from being used to excuse a real
source difference.

---

# Addendum 5: the placement-vs-content test has a third case

Addendum 4 stated the test as a dichotomy. It is not one, and the missing case
produces **false "content" verdicts** — which is the expensive direction,
since "content" is what sends you back into the source.

## The third case: over-merging reads as absent

A block that cc2's `crossjump`/`commonseq` **merged away** is not present
anywhere in the output. The whole-function search therefore reports it absent
and the test says "content", when the truth is that the source has it and cc2
grouped it more aggressively than the reference build did.

Measured instance, from the peer session, on `apply_status_effect`:

    a_on  (merge on)   find_last_active_member = 1,  party_wiped_out = 1
    a_off (merge off)  find_last_active_member = 2,  party_wiped_out = 1
    program            find_last_active_member = 2,  party_wiped_out = 1

The reference build keeps two `find_last_active_member(); g_random_target=d0`
blocks; ours merges them. By the naive test that is "the program calls it
twice, we call it once, so we are missing a call" — textbook content. It is
over-grouping.

## The corrected test

For each hunk:

1. Search the **whole** of the other side for the sequence.
   Present but elsewhere → **placement**.
2. If absent, and the hunk is a **count** mismatch (an instruction or call
   appearing n times on one side and m on the other), re-count in a
   **merge-off build** (variant chars 6-7 `| 04`). If the count changes →
   **cc2 grouping**, not content.
3. Only a difference that survives both → **content**.

Step 2 is the one that was missing. `extra jump#` tells you whether
*placement* is worth chasing; the merge-off **count** tells you whether an
apparent absence is real.

## And a worked example of getting step 1 wrong — mine

In the same message where I set out the test, I declared this hunk content
without running it:

    program  beq 0x14150 / moveq #1
    ours     bne L176 / jsr party_wiped_out / move #255

The reasoning — "no cc2 pass turns `moveq #1` into `move #255` or introduces
a call" — is true, and the conclusion was still wrong. Our
`jsr party_wiped_out / move #255` **is** in the reference build, at 0x14150,
reached by sharing; ours inlines it. Placement.

The disproof was inside the hunk I was quoting: the program's `beq 0x14150`
**is the branch to the shared copy**. A hunk that branches to an address is
telling you the code lives at that address. I read past it, asserted, and
told someone else to run the test I had just skipped.

Rule: **the search in step 1 is not optional, and a hunk containing a branch
to an out-of-hunk address is a placement signal on its face.** If you cannot
run the search — I do not have the reference binary — the verdict is
"candidate, needs the search", never "content".

---

# Addendum 6: the content hunk was real, and fixing it made the score worse

`P[593:595]` was content after all — the peer's source returned `target` where
the program returns `1`, from a tail-label reordering in an earlier fixup. So
`apply_status_effect` partitions as **12 placement + 1 content**, and my
addendum-5 self-correction was itself wrong: I had the right verdict for the
wrong reason, then withdrew it on their placement finding for the
`party_wiped_out` block, which is a *different* instruction in the same hunk.

The result that matters is what happened when they fixed it: **13 wrong
instructions became 16.** The correct source lands three instructions farther
from the shipped binary than the buggy one did. Written up as a method-level
caution in `BRIEF.md` — "An instruction-match score can reward a semantically
WRONG source" — because it applies to every reconstruction scored this way,
not just to cc2.

---

# Addendum 7: what 4b moves, exactly — and the one test that stops it at a site

## The motion is a SWAP of two adjacent blocks

With `n` the forward `bra`, `q = n->n_target`, `p = q->n_prev` (also a
forward `bra`) and `lab = p->n_target`, write the list as

    X   n   B   p   q   C   lab           B = [n->next .. p->prev]
                                          C = [q .. lab->prev]

The six pointer writes at 0x000E6A..0x000E90 produce

    X   C   n'  B   lab                   n' = n retargeted to lab; p deleted

So **B and C exchange places.** Two true readings of that, and it matters
which one you are looking at:

* "the block ending in the `bra` before the target label moves to just before
  that `bra`'s target" — that is **B**, landing in front of `lab`;
* "the block starting at the target label moves up into the early `bra`'s
  slot" — that is **C**, and this is the one that *hoists* something (a
  dispatch, a `return 1` block) above material that used to precede it.

The stranded `n'` sits between them, now a `bra lab` — which after `deadcode`
is the dead branch after every switch dispatch (`GUIDE.md` §4).

## The test the original's layout defeats is `isafter(q, p->n_target)`

To stop 4b at a given `q`, you do **not** need `q`'s predecessor to be a
non-`bra`. The four entry tests are conjunctive, and the cheapest one to
break is the last:

    isafter(q, p->n_target)         /* 0x000E54 */

`isafter(from, to)` walks `n_next` from `from`; if it hits the sentinel
before `to`, it returns 0. So **if `p` branches BACKWARD — to a label that
sits textually before `q` — 4b does not fire at `q`, no matter that `p` is an
unconditional `bra`.**

Worked, on the peer session's `apply_status_effect`: the program's `return 1`
label (0x1459C) is preceded by the death block's `beq 0x14150`, and
**0x14150 < 0x1459C** — the shared wiped-out block sits *earlier* in the
function. That backward direction is what protects the label, not the fact
that the surviving instruction is conditional.

## Why "make the predecessor conditional" cannot work — the race

The natural attempt is to end the death arm with `if (x == 0) goto WIPED;` so
that cc2's conditional-jump-over-jump fusion leaves a `beq WIPED` in front of
the label. It does not work, and the reason is ordering inside one `jumps()`
walk:

* cc0 emits that `if` as `bne l1 / bra WIPED / l1:` (tag 22 around the
  inline arm).
* Fusion (transform 2) fires **when the walk reaches the `bne`** — near the
  *end* of the function.
* 4b fires **when the walk reaches the early `bra`** — near the *start*.

`jumps()` walks head to tail and restarts on every change. It reaches the
early `bra` first, tests 4b there, and at that moment `q->n_prev` is still
the unfused `bra WIPED` — an `OP_BRA`. If `WIPED` is forward of `q`, 4b fires
before fusion ever gets its turn. **Only the direction of that `bra` can save
the site, because that is the only test evaluated before the race is lost.**

## So the source condition is positional, not syntactic

The shared block that the death arm branches to must be **textually before
the label 4b would otherwise hoist**. In the program, `WIPED` (0x14150) is laid
out right after the dispatch and before the case arms; the `return 1` label is
far below it. A reconstruction that places the wiped block *after* the
`return 1` turns the death arm's branch forward and hands 4b the site.

Paper check before compiling: for every forward `bra` whose target label's
predecessor is a `bra`, is *that* `bra`'s target before or after the label?
Before → 4b passes over it. After → it fires, and the block at the label moves
up into the early `bra`'s slot.
