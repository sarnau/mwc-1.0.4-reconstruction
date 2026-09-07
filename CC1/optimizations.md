# cc1's optimisations, one entry per transform

Read out of `CC1.PRG`. Companion to `CC2/peephole.md`; between them they are
the complete list of what this compiler changes.

**The unit of optimisation is ONE expression tree.** `gen()` (0x0006DE) is
called per expression from the record loop, and everything below runs inside
that call. cc1 never sees a loop, a branch or a basic block — cc0 has already
lowered the statement grammar to jumps and labels, and cc1 receives one tree
per expression-bearing record. That single fact explains every absence in the
last section.

    simplify(p, goal)               0x000918
        simpl(p, goal, 0)           0x000978   rewrite loop, 56 arms
            pass0(p)                0x001298   constant folder + re-associator
        walk(p, pass1)              -> commute()  0x006CD8
        walk(p, pass2)              0x00118A
    then trymatch()/the selector    0x0007D6, 0x002AD8..0x004E14
    with pickreg()                  0x002E72

`simpl` is a **rewrite loop, not a pass**: most arms end in `goto again`, so a
rewrite is re-examined from the top. `pass0` runs at the head of every
iteration.

---

## 1. Constant folding — `pass0`, 0x001298

- **`-(double constant)`** is folded by flipping the IEEE sign bit in place
  (0x0012A8): `*(char *)&p->n_left ^= 0x80`.
- **Floats are otherwise never folded.** `typeflags[n_type] & 0x08` (set for
  exactly type codes 6 = F32 and 7 = F64) returns immediately. So integer
  arithmetic folds and floating arithmetic does not — apart from that one
  negation.
- **A cast or conversion of an `L_ICON`/`L_LCON`** becomes a fresh constant of
  the target type (0x0012EE), `lconst()` or `iconst()` chosen by
  `typeflags & 0x01`.
- Leaves (`n_op < 0x14`) return unchanged.

## 2. Re-association — `flatten`, 0x001526, driven from `pass0`

Collects a maximal same-operator, same-type subtree into two arrays —
`ops[20]` and `leaves[20]`, both sized exactly 20, which is how the frame
tiles (`link` displacement 0xBA = 12 saved + 20 + 20 pointers + 14 scalars).
Overflow is `fatal("associative expression too complex")`.

**The associative set is exactly `+ * & | ^`** (the test at 0x00136C is
`op != O_ADD && op != O_MUL && op != O_AND && op != O_OR && op != O_XOR`).
Anything else — **`-` included** — gets one attempt at `foldconst()` on that
single node and stops.

> **WITHDRAWN, and why it was wrong.** An earlier version of this note said
> `(x - 0x2f) - 1` is not re-associated and therefore "compiles as two
> subtractions". **It does not** — it folds to `x - 0x30`, measured on real
> hardware by the Bard's Tale session.
>
> The reason is twenty lines further down the *same* `simpl` arm I had
> quoted, at **0x000F30**: cc1 canonicalises **`x - c` into `x + (-c)`**
> whenever the right operand is an `L_ICON` and either its type is not
> unsigned or its value is >= 0 —
>
>     p->n_op--;                                   /* 0x15 SUB -> 0x14 ADD */
>     p->n_type = 2;                               /* the sum is retyped S16 */
>     *(short *)&r->n_left = - *(short *)&r->n_left;
>     goto again;
>
> so by the time `pass0` looks at the tree there is no `SUB` left. Both
> subtractions become additions, `O_ADD` **is** in the associative set,
> `flatten` collects the leaves and the constants fold to `-0x30`.
>
> **The lesson is about reading, not about cc1:** I quoted the `x-0`
> identity from the top of this arm and stopped, then reasoned about `SUB`
> from the associative-set test alone. The arm rewrites the operator before
> that test is ever reached. Finish the arm.

So the associative set genuinely is five operators — but **subtraction of a
constant never reaches it as subtraction**, which makes the set effectively
cover `-` by a constant too. Subtraction of a non-constant is not
re-associated.

Leaf ordering is a stable insertion with two exceptions that stop it moving
address arithmetic (0x0015FC): the walk back stops if the incoming node is
`O_ADDR` and the resident leaf has `n_op >= 5`, or if both are `O_IND`. So
`&x` and `*x` leaves keep their relative position while ordinary leaves are
re-ordered around them.

## 3. Algebraic identities — `simpl` arms

| pattern | result | site |
|---|---|---|
| `x & 0` | `0` | 0x000E9C arm |
| `x+0`, `x-0`, `x\|0`, `x^0`, `x<<0`, `x>>0` | `x` | same arm |
| `*&x` | `x` | 0x000D64 |
| `&*x` | `x` | 0x000D3C |
| `- -x`, `~~x` | `x` | 0x000B84 |
| cast/conv whose operand already has the same type code **and** width word | operand | 0x000C6A |

The last one is why two source spellings differing only in an explicit cast
produce byte-identical output: table 0x00A0E8 slots 45 and 46 (`Cast` 0x41
and `Conversion` 0x42) hold the **same address**, and nothing in the arm ever
looks at `n_op` except to copy it.

## 4. Strength reduction — `mulreduce` 0x001090, `log2const` 0x00123E

`log2const` returns `n` for a constant `2^n`, else -1: requires `isconst`,
`v >= 1`, and `v & (v-1)` clear.

| pattern | result | gate |
|---|---|---|
| `x * 0` | `0` | — |
| `x *= 0` | `x = 0` (`n_op` → 0x45) | — |
| `x * 2^n`, `x *= 2^n` | `x << n`, `x <<= n` (`n_op += 6`) | — |
| `x / 2^n`, `x /= 2^n` | `x >> n`, `x >>= n` (`n_op += 6`) | **unsigned only** |
| `x % 2^n`, `x %= 2^n` | `x & (2^n - 1)`, `&=` (`n_op += 1`) | **unsigned only** |

The multiply is tried on **both** operands for `*` (commutative) and on the
left only for `*=`. The divide and remainder gate is
`n == 0 || (typeflags[type] & 0x04)` — bit 0x04 is unsignedness — so a signed
`x / 2` is **not** reduced, which is correct (arithmetic right shift rounds
the wrong way for negatives) and is a useful recognition signal: a signed
divide by a constant power of two in MWC output really is a `divs`.

## 5. Canonicalisation — `simpl` arms

- **Comma hoisting** (0x0009DA, 0x000A24): `(a,b) OP c` → `a, (b OP c)`,
  rebuilding the node as a `COMMA` (0x3D). Both operands are tried, **left
  first**.
- **Cast distribution**: down the right spine of a comma chain
  (`(a,b)CAST` → `a,(b)CAST`) and into both arms of `?:`
  (`(c?a:b)CAST` → `c?(a)CAST:(b)CAST`).
- **Postfix in void context becomes prefix** (0x000C98): `n_op -= 2` when
  `goal == 0`.
- **Float/double `++`/`--` are rewritten as arithmetic**: `++x` → `x += 1`,
  and `x++` → `(x += 1) - 1`. Integer and pointer `++`/`--` survive as their
  own node kinds all the way to the matcher. Gate is `typeflags & 0x08`.
- **`notnode`** (0x001102): a condition used as a *value* becomes `p ? 1 : 0`
  with both constants type 2 (S16). Applied for `!`, `&&`, `||`, and for
  every comparison whose goal is not 9 (branch).
- **Misplaced `:`** (0x000B22): warns, then rewrites `n_op` to comma and falls
  into the comma arm — recovery by evaluating both halves for effect.

## 6. Operand swapping — `commute`, 0x006CD8

A 30-entry table at DATA 0x00A4CE indexed by `n_op - 0x14`. **Fifteen slots
swap and fifteen return** — dumped and counted:

    swap: 0, 2, 5, 6, 7          (+  *  &  |  ^)
          20..29                 (all ten comparisons)
    ret : 1, 3, 4, 8..19

which is exactly the commutative set, and the clearest single confirmation
that `n_op - 0x14` is cc3's `opname` index.

> **CORRECTED.** `cc1.c` said "exactly ten slots go to the try-to-swap arm"
> and then listed fifteen indices. The index list was right; the count was
> wrong. It is 5 + 10 = 15.

The rule, after looking *through* any `O_CONV`/`O_CAST` for `n_mode`:

    if (lmode == 0 && rmode == 0)  swap if l->n_cost > r->n_cost
    else if (lmode & 0x0800)       swap
    else if (rmode & 0x4000)       swap
    else if (rmode & 0x20000)      swap
    else if (lmode && !rmode)      swap

So it is **addressing-mode-class driven**, with complexity (`n_cost`) only as
the fallback when *neither* side is addressable. `n_cost` is maintained
bottom-up as the max over children.

## 7. Selection — the rule table

499 rules x 14 bytes at DATA 0x00B19A, with a 56-entry index at 0x00CCE4
indexed by `opcode - 0x14`; the macro byte-code pool at 0x00A91E is
interpreted at TEXT 0x0022E8 through a 45-entry op table at 0x00A2A0.

**Selection is first-fit, not least-cost** — `matchtree()` takes the first
rule that matches, so **rule order is the entire cost model**. See
`CC1/pattern-table.md` and `CC1/selection-determinism.md`.

## 8. Register allocation — `pickreg`, 0x002E72

Scans the 17-entry table at DATA 0x00D000 (12 bytes each) from the **highest
index downwards, stopping at index 2**, so `a7` (0) and `a6` (1) are never
candidates. Returns -1 when nothing is free.

Allocation is **per expression**. There is no allocation across statements,
and no liveness information exists to support one.

When `pickreg` fails, the operand is spilled through a four-step fallback:

1. poolable constant (`mode & 0x10013800`);
2. addressing expression (`mode & 1`) — load its **base** only;
3. load the whole operand into a data register;
4. failing all that, hoist it into the store list (`addstore`).

---

## What cc1 does NOT do

No common-subexpression elimination. No loop-invariant hoisting, no
induction-variable work, no unrolling, no loop transformation of any kind. No
inlining. No cross-statement register allocation. No least-cost selection.

**The reason is structural, not an omission to be worked around:** cc1 is
handed *one expression tree at a time*, from a record stream in which cc0 has
already reduced `if`/`while`/`for`/`switch` to jumps and labels. There is no
representation of a second expression, let alone of a loop, anywhere in the
pass. `struct node` has no liveness or availability field.

Anything that looks like a loop optimisation in MWC output came from **cc2's
arm 4a** (loop rotation, `CC2/peephole.md` §6), which is a block move on a
linked list and equally innocent of any loop concept.

## There is no way to turn any of it off

Unlike cc2 (`0x7D47 & 0x04` skips tail merging, `0x7D45 & 0x04` reports
counters) and cc3 (`0x02` dumps the record stream), **cc1 has no
variant-controlled behaviour at all** beyond the `-VALIEN` alien-linkage bit.
0xD65E, 0xD660, 0xD662 and 0xD663 are written by `setvariant` and never read.
cc1's optimisation is unconditional and unobservable — no counters, no dump.

---

## 9. Branch context (goal 9) — the branch sense is not cc1's to choose

The recurring question from the Bard's Tale byte-match work — "can a source
rewrite flip an emitted `beq`/`bne` to match the program?" — is answered by
reading the branch path end to end across all three passes. **The sense is a
deterministic product of cc0's lowering, cc1's `emit()`, and cc2's fusion, and
cc1 itself never makes a choice.** [V]

**Stage 1 — cc0 hardwires "jump if false".** `statement()`'s `if` arm
(`CC0/cc0.c`, case 0xAB) is unconditionally

    l1 = nextlabel();
    outrecord(22, l1, e);        /* tag 22 = jump to l1 if e is FALSE */
    statement();                 /* the then-block, emitted INLINE */
    ... putlab(l1);

Tag 22 is jump-if-false, tag 21 jump-if-true — and **only `do`'s back-edge
uses 21** (`outrecord(21, l1, e)` at 0x0070BE). `if`, `while` and `for` all
use 22 at the top; `while`'s and `for`'s back-edges are an unconditional
`putjump(contlab)`, not a 21. *(Corrected from "`do`/`while` back-edges" —
read out of the three handlers at 0x0070BE, 0x007178, 0x0073B8.)* cc0 never inspects the
condition's operator to pick a sense: the then-block is always inline and the
branch always skips it when the condition is false.

**Stage 2 — cc1 renders the operator, purely.** `emit()` (0x001F92) in branch
context (`goal == 9`) folds `x == 0` / `x != 0` down to a test of `x` itself,
then `if (!sense) cmp = negcmp[cmp - O_EQ]` (negcmp[] at DATA 0x00D25E) and
emits `goal = cmp - 0x1B`. Selection is a pure function of the tree
(`selection-determinism.md`), so given cc0's fixed false sense the emitted
opcode is fixed by the operator alone:

    if (x == 0) { T }   ->  bne  (skip T when x != 0)
    if (x != 0) { T }   ->  beq  (skip T when x == 0)

**Stage 3 — cc2 re-inverts bare-goto arms.** When the then-block is a lone
`goto B`, cc0 emits `bcc l1 / bra B / l1:` with `l1` adjacent, and cc2's
conditional-jump-over-jump pass fuses that to `b!cc B`. So for a bare-jump
then-block the stage-2 opcode is flipped back regardless of how the source was
written. (This is why rewriting `if ((f()) == 0) { return K; } goto B;` as
`if ((f()) != 0) goto B; return K;` is a **no-op**: the first form yields `bne`
at stage 2; the second yields `beq l1 / bra B` which cc2 fuses back to `bne B`.
Measured neutral on combat_round, find_last_able_member, 2026-09-07.)

**The consequence.** To flip an emitted branch *while preserving semantics* you
must change **which arm is inline** — because cc0 always jumps-if-false around
the inline arm. Where the then-block is inline real code (so cc2 cannot fuse),
matching the program's sense therefore means negating the `if`/`else` and moving
the whole arm. In a large function that moves every block after it and cc2's
block scheduler re-lands on a different fixpoint (measured +46 on
combat_choose_actions when its top `if (scripted==0 && !party_can_act()) {BIG}
else {scroll_delay}` was negated to put scroll_delay inline — the top matched
the program exactly and the rest of the function scrambled).

**So a branch-sense diff in a large function is an epiphenomenon of block
layout, not an independent, source-reachable bug.** The locally-fusable sites
(bare-goto then-blocks) cc2 decides deterministically regardless of source;
the inline-arm sites can only be flipped by moving blocks, which perturbs the
global layout fixpoint. This closes the old open caveat in
`selection-determinism.md` ("which ordering cc1 picks is decided in cc1's `if`
codegen, which is unread"): cc1 picks nothing — cc0's fixed jump-if-false and
cc2's layout do.
