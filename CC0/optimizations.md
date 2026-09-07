# cc0's optimisations

Read out of `CC0.PRG`. Third of four; see `CC1/optimizations.md`,
`CC2/peephole.md`, and `CC3/optimizations.md`.

**cc0 has exactly one optimisation: constant folding.** Everything else it
does is parsing, type analysis and lowering. It emits **unlowered** expression
trees, so it makes no code-generation choices at all.

The consequential thing about cc0 is not what it optimises but what it
*destroys*: `if`, `while`, `for`, `do` and `switch` are all reduced to jumps
and labels before cc1 exists. That is why source-level control-flow shape is
a lever and why cc1 can have no loop optimisation — see GUIDE.md section 4.

---

## 1. Constant folding — `fold`, 0x0041A2, 630 bytes

45 arms through the jump table at DATA 0x00A45E, covering ops 0x14..0x40 —
exactly the operators cc3 names. The arms are `add sub mul div mod and or xor
lsl asr`, then ten unfoldable assignment ops, then the six relationals in
cc3's order (`== != > >= <= <`), then `not compl neg`, then `&& ||`.

**Returns 0 (no fold)** when either operand is not an `N_ICON`/`N_LCON`, or
when the operator has no arm: all ten assignment ops, the unsigned
comparisons, deref, addr, `?`, `:`, the increments, `,` and Call.

Everything is computed **in 32 bits**. The result is an `N_LCON` of `TY_LONG`
if *either* operand was an `N_LCON`, else an `N_ICON` of `TY_INT` holding the
low word.

The multiply, divide and modulus arms **call out to libc** — 0x0098EE,
0x0098AA, 0x009924 — because the 68000 has no 32x32 multiply. Compile-time
arithmetic in this compiler runs through the same helpers as run-time
arithmetic.

### It runs BEFORE the conversion table, and that is the whole story

`binop()` (0x0030CC) calls `fold()` at step 4, and consults `cvttab` at
step 5. **Anything folded never sees `cvttab` at all.** Three consequences,
all read rather than inferred:

1. **The result type comes from the operand node KINDS, not their types.**
   `1+2` is int; `1+2L` is long; and `(long)1+2` — where the cast leaves an
   `N_ICON` under a `Cast` node rather than an `N_LCON` — **is not folded at
   all**, because the Cast is in the way.
2. **A comparison of two long constants folds to a LONG constant.** The
   comparison arms reach the shared result builder without clearing the long
   flag, and `binop()`'s "a comparison yields int" at 0x003800 is downstream
   of the early return. So `1L==2L` leaves cc0 as `long 0`. `&&` and `||`
   *do* clear the flag (0x0043F6) and always fold to int; `!` goes through
   the shared path, so `!0L` folds to **long 1**.
3. **Folding has its own signedness rule**, simpler than `cvttab`'s. The
   32-bit widening of each operand is decided by `grablval()` from the
   node's own `e_type`: `unsigned char`, `unsigned short`, `unsigned int`, or
   any node carrying a derivation list, zero-extend; everything else —
   **`char` included** — sign-extends.

### Refusal rules, exactly

- An `N_ICON` **with** a derivation list is not folded; an `N_LCON` with one
  **is**. The tlist test at 0x0041C2 and 0x00423A sits only under the ICON
  branch.
- `/` and `%` by zero are diagnosed (`"divide by zero"`, `"zero modulus"`) as
  a **`warning()`, not an error**, and the fold is abandoned — the expression
  survives to run-time.

## 2. `?:` with a constant condition — the dead arm is dropped

Handled *before* the switch (0x0041E6), which is why `?` has no jump-table
arm. When the condition is constant, `fold()` checks that the right operand
is a `:` node and returns its left or right child directly. **The dead arm
never reaches cc1.**

This is cc0's only dead-code elimination of any kind.

## 3. `sizeof` — folded at 0x0030D4

Folded in `binop()` at step 1 and returns immediately, before operand decay
and before the legality bits are consulted.

## 4. Enum constants — folded in `symnode()`

`symnode()` sets `s_flags |= 4` and folds a class-`SC_ECONST` symbol to an
`N_ICON` of its `s_value` (0x003B62). Classes with no arm produce
`identifier "%s" not usable` and an `N_ICON` as recovery.

---

## What cc0 does NOT do

**No statement-level dead-code elimination.** A constant loop or branch
condition is *not* examined. `while (0) { ... }` still emits
`outrecord(22, breaklab, e)` — the jump-if-false record — followed by the
whole body and a jump back; the `while` handler at 0x007178 tests nothing
about `e` beyond `truthcheck()`. The cleanup happens two passes later, in
cc1's folding and cc2's `deadcode()`.

**No short-circuit restructuring, no strength reduction, no reassociation,
no common-subexpression work, no selection.** cc0 emits unlowered trees; the
first pass that can even represent a machine instruction is cc1.

**It does not sort switch case keys.** An earlier version of these notes said
it did; `cc0.c` carries the correction at the point it was withdrawn — cc0
never calls `qsort`, and `casecmp` is cc1's, at CC1 0x0005F4.
