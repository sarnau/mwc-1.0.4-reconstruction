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
