# cc2's peephole optimiser, one entry per transform

Read out of `CC2.PRG`. The ten counters `stats()` reports are the complete
inventory of what cc2 changes — with the finding that **two of the ten are
dead** (see the last section).

Node fields used throughout:

    n_next +0x00   n_prev +0x04   n_type +0x08   n_attr (label id / opcode)
    n_target +0x18   n_op +0x1C   n_refc
    NT_LABEL = 2   NT_LPTR = 9   NT_INSN   NT_JUMP = 0x0B   NT_SEG = 23
    OP_BRA = 0x61  &nodehead = 0x7E52

## The schedule (0x00174A)

    do { changed = 0;
         delabel();                 /* 0x0009A0  label deleted            */
         jumps();                   /* 0x000BEE  transforms 1-4b          */
         if (vflags2 & 0x10) nullpass();      /* 0x000648 - empty stub    */
         if (!(vflags3 & 0x04)) {
             crossjump();           /* 0x000FA0  cross jump               */
             commonseq();           /* 0x001082  common sequence          */
         }
         deadcode();                /* 0x000B38  dead instruction deleted */
    } while (changed);
    finish(); layout(); epilogue();

Every transform sets `changed`, so the whole set re-runs to a fixpoint. Two
consequences that bite constantly: **`delabel` runs before everything each
round**, and **`deadcode` runs last**, so `jumps()` sees dead code the first
time round and only stops seeing it on the next iteration.

`jumps()` is a **fall-through chain over one node `n`** — an earlier link can
change `n` and so disqualify a later one in the same visit. Order matters:
1, 2, 3, 4a, 4b.

---

## 1. label deleted — `delabel`, 0x0009A0, bump at 0x000ACA

Three phases in one function.

**Phase 1 — zero and pin.** Every label's `n_refc` is set to 0. A label
*outside* segment 0 is pinned immediately (`refc++`). Inside segment 0 it is
pinned only if its next node is an `NT_LPTR` or an `NT_INSN` whose opcode is
in `0x73..0x77`. Each label is also cached in `labhash[n_attr & 0x3f]`.

**Phase 2 — retarget, and coalesce label RUNS.** For every `NT_JUMP`/`NT_LPTR`
it finds the target label, then

    while ((m = lab->n_next) != &nodehead && m->n_type == NT_LABEL)
        lab = m;
    n->n_attr = lab->n_attr;  lab->n_refc++;  n->n_target = lab;

i.e. it walks *forward over adjacent labels to the last one in the run* and
retargets there. This matters because `merge()` **builds** such runs — every
successful merge step splices a fresh label before the same kept
instruction — so this phase collapses them and hands the refcount to one.

**Phase 3 — delete.** Any label still at `refc == 0` is unlinked.

`findlabel` (0x000ADC) backs phase 2: the 64-bucket cache holds *one node per
bucket*, not a chain, so it is a one-deep hint and a miss falls back to a
linear walk of the whole list.

> This is the transform that makes the fixpoint *grind*: the barrier a merge
> left behind at depth 1 is gone by the next round, so the next round folds
> one step deeper. See `relocating-arms.md`, addendum 2.

---

## 2. dead instruction deleted — `deadcode`, 0x000B38, bump at 0x000BD6

Starts from a node that does not fall through, which is either

- an unconditional branch (`NT_JUMP` with `n_op == OP_BRA`), or
- an instruction of **class 0x15** — and only opcode `0x74` has that class,
  so exactly one instruction in the table is treated as not falling through
  (0x000B88). An `NT_LPTR` run is skipped forward first.

then deletes forward until a barrier: **`NT_LABEL` (2), a type-8 node, or a
segment change (`NT_SEG`, 23)**.

**Because it stops at any label, a live label inside dead code protects
everything after it** — the same barrier that limits tail merging.

---

## 3. jump to a jump — `jumps` transform 1, bump at 0x000C8C

Chase the target chain. From `q = n->n_target`, walk `p`:

- `p` is a label → `p = p->n_next`, keep going (skip label runs);
- `p` is an unconditional `bra` with target `r`, and `r != 0`, `r != q`,
  `r != p->n_prev` → `p = r`, keep going;
- otherwise stop.

Then **`p = p->n_prev`** and, if that differs from `q`, retarget: `decrefc(q)`,
`increfc(p)`, `n->n_attr = p->n_attr`, `n->n_target = p`.

Three details a simulator must get right.

* **It does not restart.** Transform 1 retargets `n` in place, bumps
  `changed`, and **falls through to transform 2 on the same node** (the
  cached `t` is unchanged). Transforms 2, 3, 4a and 4b all restart from the
  head; this one does not.
* **It applies to `NT_LPTR` as well as `NT_JUMP`** (0x000C0C/0x000C14).
* **It collapses stacked labels inside the walk.** The chase starts at
  `p = q`, and `q` is a label, so the first step always skips it; it keeps
  skipping every adjacent label, then backs up one — landing on the **last
  label of the run**. So a `bra L178` in front of `L178: L154: L153: L152:`
  is retargeted to `L152` *during* `jumps()`, before `delabel` gets its next
  turn. Refcounts move live via `decrefc`/`increfc` — **and `decrefc`
  unlinks the label the moment its count reaches zero** (0x000984
  `subq.w #1,$14(a5)` / `bne` / `jsr delnode`). So the orphaned labels of a
  stacked run vanish *as T1 retargets past them*, in-walk, and `q->n_prev`
  for a later 4b test in the same walk is already whatever preceded the run.

  > **CORRECTED.** This note first said the orphaned labels "are not deleted
  > here — only `delabel` phase 3 does that". Wrong, and my own `decrefc`
  > transcription said so. The Bard's Tale session's simulator forced it with
  > three object facts (a back-edge label gone after 4a; a `bne/bra/lab`
  > triple fused with the middle label already absent; `combat_round` only
  > reproducing with in-walk unlink). `delabel` phase 3 is the *second*
  > deletion path, for labels that lose their last reference between walks.

* **Deleting a jump cascades.** `delnode` (0x000904) calls `rehome`, then
  **if the node is `NT_JUMP` or `NT_LPTR` with a target, `decrefc`s that
  target** (0x000938) before unlinking — so a T2/T3/4a/4b deletion can take
  the target label with it in the same call. This is why 4a and 4b do their
  pointer splice first and the refcount traffic last: 4b's `increfc(lab)` at
  0x000EAA precedes `delnode(p, lab)` at 0x000EC2, so `lab`'s count is net
  unchanged and it is never unlinked mid-splice. A simulator that orders
  these the other way deletes its own anchor.

And the `r != p->n_prev` guard stops the chase following a branch to its own
successor, which transform 3 exists to delete.

---

## 4. conditional jump over a jump — `jumps` transform 2, bump at 0x000CE8

    bcc L ; bra M ; L:      ->      b!cc M ; L:

**Adjacency is strict**: the `bra` must be `n->n_next` and the label must be
`q->n_next`, with `n->n_target == p`. The condition is inverted through
`revcc` (0x0007C0, a ten-word table), written onto the *surviving* `bra`
node, and the conditional branch is deleted. Restarts the walk from the head.

This is the only transform in cc2 that changes an instruction's *operation*
rather than its target or its position.

---

## 5. jump to next instruction — `jumps` transform 3, bump at 0x000D14

    if (t == NT_JUMP && n->n_target == n->n_next) delnode(n, n->n_next);

**No opcode test**, so this removes a redundant *conditional* branch as well
as an unconditional one. Restarts the walk.

Note the ordering consequence: a jump whose target equals its successor is
eaten here and never reaches 4a, which is why a `bra` whose `n_next` and
`n_target` are the same label is not a loop-rotation candidate.

---

## 6. extra jump — `jumps` transforms 4a and 4b, single bump at 0x000DF4

Two **block relocations**, fully documented in `relocating-arms.md`:

- **4a, 0x000D1C — loop rotation.** Requires `n->n_next` to *be* a label and
  a later unconditional `bra` back to it. No `isafter` test; the scan
  direction forces the back edge.
- **4b, 0x000E0C — forward splice.** Requires a forward `bra` whose target
  label is immediately preceded by *another* forward `bra`. Fires on **every
  `switch` statement** — cc0 and cc1 supply all four of its entry conditions
  unconditionally — and turns MWC's "jump forward to a dispatch parked after
  the case bodies" into "dispatch first, fall into it".

**The counter cannot distinguish them.** There is exactly one increment
instruction, at 0x000DF4 in 4a's tail, and 4b reaches it by branching into
that tail at 0x000EC2 → 0x000DEC. So a nonzero `extra jump#` says a
relocation happened, never which arm did it.

---

## 7. cross jump — `crossjump`, 0x000FA0, counter passed at 0x000FD2

For every unconditional `bra` with a resolved target:

    merge(keep = n->n_target, victim = n)

so the **survivor is the code before the target**, wherever that is.
`merge()` returning 0 (allocation failure) abandons the pass silently.

## 8. common sequence — `commonseq`, 0x001082, counter passed at 0x0010DE

For every unconditional `bra` `first` whose target is a label, and every
later `bra` to that same label:

    merge(keep = first, victim = later)

so the **survivor is the earliest branch in node-list order**. The
requirement at 0x0010B4 that the target actually *be* a label is what stops
this pairing two branches whose targets have been deleted underneath them.

**Cross jump runs first, every round** — it gets first refusal, and common
sequence only settles competitions cross jump could not act on.

### The shared engine — `merge`, 0x001104

Walks *backwards* from both positions by `n_prev`, and on each agreeing step
plants a label at the kept position and rewrites the victim **in place** as
`bra` to it. Barriers are `{sentinel, NT_LABEL, NT_LPTR}` on **both** sides,
with `keep` tested *before the victim is even stepped*. `sameinsn` (0x000FF4)
compares type; for JUMP/LPTR the target label id and the op; for `NT_INSN`
the opcode, `n_nops`, then `sameoperands`.

There is **no CFG anywhere in this** — no successor, predecessor or liveness
notion. It is the doubly linked list and nothing else.

---

## 9 and 10. Two counters that are DEAD

`stats()` reports ten. Only **eight** exist as transforms.

| counter | address | references in `CC2.PRG` |
|---|---|---|
| `instruction# simplified` | 0x00007E80 | **one** — the read in `stats()` at 0x0014B6 |
| `instruction# deleted` | 0x00007E82 | **one** — the read in `stats()` at 0x0014CA |

**Nothing increments either.** Both always report zero, on every input. They
are vestigial — almost certainly transforms that existed, or were planned, in
Coherent's own cc2, whose declarations and report lines survived into the
Atari port without the code.

> **If you are hunting a local-rewrite peephole, this is why you cannot find
> it.** "instruction simplified" and "instruction deleted" are exactly the
> names you would give immediate folding, addressing-mode combining or `tst`
> elimination. cc2 *reports* both and *implements* neither. **Every one of
> the eight live transforms works at label, jump or block level**, and the
> only one that touches an instruction's operation at all is branch
> inversion through `revcc` (§4), which changes a condition code and nothing
> else.
>
> **Consequence for diffing:** an in-place instruction *replacement* — a
> different opcode, a different immediate, a different addressing mode —
> **can never be a cc2 peephole.** It came from cc1's selection (499 rules,
> first-fit) or from the source. See `CC1/optimizations.md`.

Verified by listing every reference to all ten counter addresses in the
disassembly: the other eight each have an increment site (six `addq.w #1`,
two passed by address to `merge`) plus their read in `stats()`; these two have
the read alone.

> Method note: the first run of that sweep returned **zero** references for
> all ten counters, which is impossible given `stats()` reads them. The
> pattern was `"\$$a"` inside a double-quoted shell string, where `$$`
> expands to the shell PID. A search that returns nothing for a case you know
> exists is evidence about the search — `BRIEF.md`'s own rule, earned again.

---

## Not counted, but part of the same phase

`layout()` (0x001B14) chooses branch *sizes* after the fixpoint settles,
through `relax()` (0x001CAE): `bra.s` where the displacement fits in a byte,
`bra.w` where it fits a word, and a **`jmp abs.l`** (conditional:
`b<!cc>.s *+8 / jmp abs.l`) beyond that or across segments — widths only
ever increase. It reports nothing, so branch-size churn is invisible in the
counters. It is what makes the stranded jump after a switch dispatch 2 bytes
in a small function and 4 in a large one. The full account, including the
dump mode's reversed-sense bug on the far conditional, is
`CC1/optimizations.md` §4g.

---

## For anyone building a jumps()/merge simulator — the verified rule set

A peer session (Bard's Tale) built a merge-off simulator over a cc3 dump of
cc2's input and drove it to **95 of 95 functions reproducing cc2's object
order exactly**, with every one of cc2's own counters matching to the digit
(jump-to-jump 73, cond-over-jump 80, jump-to-next 47, extra jump 69, dead
instructions 27). The object was the arbiter throughout, and it corrected
this document twice on the way. The rule set that got there:

1. **`decrefc` unlinks at zero, in-walk** (§3 above). Deleted jumps decref
   their targets in T2, T3, 4a, 4b and `deadcode`. Without this: 74/95.
2. **4a/4b: splice first, refcount/delete last.** Deleting first unlinks the
   anchor label mid-splice.
3. **`deadcode` walks the live list.** A snapshot walk follows a killed
   `bra`'s stale `n_next` into reachable code.
4. 4a geometry: the block *including its trailing labels* goes before `lab`;
   `n` takes `p`'s slot after the body. A naive `[block][n][lab]` loops.
5. `isafter` strict; T1 no-restart with in-walk collapse to a run's last
   label; T2/T3 conditions exact; round order as in "The schedule".

### merge, for the same purpose

Runs **after `jumps()` and before `deadcode()`** in each round — cross jump
first, then common sequence — and **every successful step sets `changed`**,
so a merge forces another full round.

**`sameinsn` (0x000FF4).** Types must match. For `NT_JUMP`/`NT_LPTR`: the
target label id (`n_attr`), and for jumps the op. For `NT_INSN`: the opcode
(`n_attr`), then `n_nops`, then **`sameoperands` (0x000444): all ten bytes
of every operand — `o_mode`, `o_sym`, `o_disp` — compared exactly, no
masking, no tolerance.** Same variable through two addressing modes: not
equal. Two distinct symbols with equal values: not equal.

**`merge(keep, victim, counter)` (0x001104).** Loop:

    keep = keep->n_prev;   if sentinel / NT_LABEL / NT_LPTR -> return 1
    victim = victim->n_prev; same test                       -> return 1
    if (!sameinsn(keep, victim))                             -> return 1
    keep = getlabel(keep);   if 0 -> return 0 (abandon the whole pass)
    rehome(victim, keep->n_next)
    if victim is JUMP/LPTR with a target: decrefc(victim->n_target)
    victim <- { type NT_JUMP, attr = keep->n_attr, sym 0, target = keep,
                op OP_BRA, nops 0 }         /* rewritten IN PLACE */
    (*counter)++; changed++

Note the keep-side barrier is tested **before the victim is stepped**, and
`NT_SEG` is *not* a barrier (a type mismatch stops it anyway).

**`getlabel(n)` (0x000F36).** If `n` is already a label: `increfc`, return
it. Otherwise allocate a fresh label, `n_attr = newlabel()` (20001 upward),
`refc = 1`, and **splice it immediately before `n`**. Every successful step
therefore plants a new label in front of the surviving instruction; the next
step's `keep->n_prev` lands on the node *before* that label.

**Keep rules, fixed, no tie-break.**
`crossjump`: for every unconditional `bra` `n` with a resolved target, in
list order, `merge(n->n_target, n)`. `commonseq`: for every unconditional
`bra` `first` whose target is a label, in list order; inner cursor `later`
from `first->n_next` to the end, every `bra` to the same label:
`merge(first, later)`. Both cursors are plain `n_next` walks over the live
list; a rewritten victim is now a `bra` to a *new* label and never
re-matches.

---

## The simulator, reader-side: what the fixpoint looks like, and what the object corrected

Material supplied by the Bard's Tale session that built and validated the
simulator (merge-off 95/95, 5/5 counters; merge-on 95/95, 7/7 counters).
Quoted rather than paraphrased where it is theirs.

### The shape of the fixpoint — `apply_status_effect`, per round

    MERGE-OFF
      round 1:  T1=11  T2=3  4a=3  4b=2  dead=5   labdel=21
      round 2:  4b=1
      round 3:  quiet — converged

    MERGE-ON
      round 1:  T1=11  T2=3  4a=3  4b=2  crossjump=6  commonseq=3  dead=13  labdel=27
      round 2:  T1=1   T3=1  dead=1  labdel=4
      round 3:  quiet — converged

**`jumps()` does almost everything in round 1.** Round 2 is a single
trailing 4b (merge-off), or — merge-on — the labels the merge planted being
coalesced by `delabel` phase 2 at the top of the round, which lets one more
T1 and one more T3 fire. That is the label-barrier grind, one step deeper
per round, seen in counters. (Their `labdel` counts in-walk unlinks *and*
phase-3 deletions, so it reads high against cc2's single figure; not a
behaviour difference.)

### The three corrections, in the order the object forced them

Two were to this document's reading; the third was the builder's own bug.
Recorded that way, in their words:

> **a. 4a geometry** *(this document's reading).* Object fact: the kill loop
> must become `beq L151 / add $1,-2(a6) / bra L149`. My first
> `[block][n][lab]` reading made an infinite loop and deadcode ate the
> increment. Correct: the moved block (trailing labels included) goes before
> `lab` and `n` takes `p`'s slot AFTER the body, so the body falls into
> `bra test`.
>
> **b. `decrefc` unlinks at zero, in-walk** *(this document's reading; it was
> transcribed correctly in `cc2.c` and mis-remembered from `delabel`).*
> Three object facts: `refresh_all_cast_rows` keeps L929 and drops L927 after
> 4a's back-edge delete; `apply`'s `bne L150 / L10008: bra L151 / L150:`
> fuses to `beq L151` with `add` right after, which needs L10008 gone before
> the walk reaches the `bne` in round 1; and `combat_round` only goes exact
> with it. 74/95 → 95/95.
>
> **c. `deadcode` must walk the LIVE list** *(the builder's bug, not the
> reading).* Object fact: a stale-snapshot walk followed a killed `bra`'s
> `n_next` into reachable code and deleted `apply`'s POSSESS `beq` — that
> single bug was the entire `apply` + `combat_choose_actions` residual.
> General lesson for the next builder: never walk a snapshot in list-surgery
> code.

### What it settled, per function

| function | verdict from the simulator |
|---|---|
| `apply_status_effect` | placement **closed at 6**; the 6 are content — the `return 1` spelling and a two-copy cross-jumped wiped tail |
| `combat_choose_actions` | **reclassified** — frame + convergence first, then an enumerable arm search. Span check: both `link -26`, both save d3 (the earlier "one `movem` d3 register variable" was a diff-position artefact of the layout, not a missing regvar — struck); the real frame difference is one surplus `-N(a6)` slot at −26. Join count: fall-through 37 = 37, multiply-targeted **15 vs 13** — two surplus shared labels, the same shape as `spidergod`. So the inline-arm search is premature until those two rungs are satisfied, which is exactly why the naive arm negation cascaded +46: it was operating on the wrong rung |
| `combat_round` | placement, plus `item` at `-2(a6)` and one `ext.l` |
| `spidergod` | label convergence — joins 73 = 73, multiply-targeted 17 vs 21 |

None finished; the all-at-once arm reconstruction is the remaining work, and
the simulator makes each attempt a stream edit rather than a build.

**And one lever it disproved, which is the other half of its value.** The
top-of-function arm negation on `combat_choose_actions` (put `scroll_delay`
inline, the big block in the `else`) had measured 43 → 89 in a real Hatari
build. Modelled directly in the cc2 input stream and simulated: **45 → 91 —
identical.** So the +46 was never a build cascade or a measurement artefact;
it is cc2's genuine fixpoint for the negated source. The naive arm-inline
lever provably does not reach the program's layout on that function, and its
residual is a **global-fixpoint difference, not a sum of local arm choices**.
Reaching it is a *search* — but a bounded one, and the ladder bounds it. cc2
is deterministic, its input is cc0's output, and cc0's output is fixed by
source *structure*, so the candidates are source structures, not streams, and
the determinants are the ladder's three rungs. Applied to this function the
bound gives a precise diagnosis (see the verdict above): frame and join count
both differ, so the arm search is premature and the +46 was a lever applied
on the wrong rung. Once span check and join count match the program, the
search collapses to inline-arm assignments alone — one per `if`/`else`, few
enough to enumerate through the simulator rather than guess. In the builder's words: the tool's value is proving
un-reachability cheaply as much as finding wins — it killed in seconds a lever
that had cost a Hatari build each to reject.

### Where the code is

**Preserved, durably, in the Bard's Tale repository** at
`recreated/tools/cc2sim/` (commit `adc27a2`): `cc2sim.py`, `compare.py`,
`streamlab.py`, `validate.py` and a README that names this file as the
authoritative spec and the code as the instrument. That copy is on its
owner's real disk, independent of any scratchpad and of any decision about
this tree. **It is not in this tree.** Whether a copy also lands here, next
to `cc2.c`, remains a decision for the owners of both sessions. Either way,
the spec above plus "For anyone building a simulator" is sufficient to
rebuild it — the builder did so from those alone.
