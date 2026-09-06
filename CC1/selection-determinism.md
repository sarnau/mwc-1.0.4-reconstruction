# Is cc1's instruction selection reachable from source shape?

The practical question behind this: cc1 has no flag that disables an
optimisation and no dump mode, so if its output depends on anything other than
the tree cc0 hands it, that dependence is unreachable and unobservable. If it
does *not*, then every remaining lever lives in **cc0's tree construction**,
and the search space for source-shape work is correspondingly smaller.

## Method

For each function in the selection path, every absolute address it references
was classified as DATA (static tables, read-only in practice) or BSS (mutable
state), and reads separated from writes. A function that reads no BSS cannot
carry information between nodes.

    DATA  0x00A074 - 0x00D554     static tables
    BSS   0x00D554 - 0x00D8B0     mutable state

## Result

| Function | DATA read | BSS read | BSS written |
|---|---|---|---|
| `match()` 0x002F40, 1098 bytes — the pattern matcher | 5 tables | **0** | **0** |
| 0x003B5E, 2908 bytes — the selection core | 11 tables | 2 words | the same 2 words |

**The pattern matcher is a pure function** of the node it is given and three
static tables (`0x00A354`, `0x00D1C8`, `0x00D25E`). It reads no mutable state
at all, so which pattern fires is determined entirely by the subtree in front
of it. **[V]**

> **Correction: "five tables" was wrong — two of the five are not tables.**
> `0x00A840` is the string `'call not ofs'`, passed to the diagnostic routine
> 0x79B6. `0x00C707` is an *immediate word* stored into a node field
> (`move.w #$c707, $10(a5)` at 0x003220) — it was mistaken for an address
> because it looks like one. The count came from grepping operands for
> DATA-range constants without checking how each was used.
>
> **The conclusion below is unaffected and is now much better supported:** the
> patterns themselves have since been found — 499 rules at DATA 0xB19A with a
> 56-entry index at 0xCCE4 — and they, and all five mask tables behind them,
> are static DATA too. See [`pattern-table.md`](pattern-table.md). Selection is
> still a pure function of the tree, and the function is now visible.

The only mutable state anywhere in the selection path is **two words at
0x00D77E and 0x00D780**. Every reference to them in the whole binary — 25 sites
— fits one shape: initialised together at 0x00075C, set with `or.w`, cleared
with `and.w`, combined into a register with `or.w $D77E,d7 / or.w $D780,d7`
just before pattern matching, and **saved to locals and restored around
subtree evaluation** (0x0007EC/0x000854, 0x003D30/0x003D40, 0x00460A,
0x00469E).

That is a **register-in-use bitmask pair** — a busy set consulted when picking
a register, preserved across a recursive descent. **[S]**, inferred from the
access pattern rather than transcribed.

## Answer

**Selection is determined by the tree.** There is no hidden input: no
environment, no flag, no file, no state that is not itself a function of the
traversal. So the hypothesis holds — **every remaining lever lives in cc0's
tree construction**, and source-shape work should target what distinctions
survive cc0 rather than anything in cc1.

## One nuance that explains a class of diffs

The allocator masks are **saved and restored around subtrees, not reset**. So
an earlier sibling's allocations are still visible when a later sibling is
selected. Selection is therefore deterministic given the whole tree, but **not
local**: two textually identical subtrees in different positions can legitimately
select different registers.

If you have been reading "the same expression compiled differently over there"
as evidence of a spelling difference, this is the other explanation — and the
distinguishing question is whether the *pattern* differs (tree shape, so
source-reachable) or only the *register* (allocation history, so reachable only
by changing what precedes it).
