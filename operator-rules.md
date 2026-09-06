# Operators vs. cc1's selection rules

**Generated** by joining cc3's `opname[]` (the operator *names*) with cc1's
rule index at DATA 0xCCE4 (the *patterns* available for each). Both tables
have 56 entries covering operator codes **20..75**, because cc0 encodes an
operator as `opname` index + 0x14. See `CC1/pattern-table.md`.

Read this as **how many different code shapes cc1 can select for each
operator**. A high count means many special cases, so the emitted code
depends heavily on operand form; a dash means the operator never reaches
the pattern matcher at all.

| code | operator | rules | rule list | note |
|---|---|---|---|---|
| 20 | `+` | **29** | 0x0c37c | shares with 21 |
| 21 | `-` | **29** | 0x0c37c | shares with 20 |
| 22 | `*` | **4** | 0x0c512 |  |
| 23 | `/` | **3** | 0x0c54a |  |
| 24 | `%` | **3** | 0x0c574 |  |
| 25 | `&` | **3** | 0x0c59e |  |
| 26 | `\|` | **3** | 0x0c5c8 |  |
| 27 | `^` | **7** | 0x0c5f2 |  |
| 28 | `<<` | **16** | 0x0cbda | shares with 29 |
| 29 | `>>` | **16** | 0x0cbda | shares with 28 |
| 30 | `+=` | **82** | 0x0b19a | shares with 31, 57, 58 |
| 31 | `-=` | **82** | 0x0b19a | shares with 30, 57, 58 |
| 32 | `*=` | **9** | 0x0b616 |  |
| 33 | `/=` | **9** | 0x0b694 |  |
| 34 | `%=` | **9** | 0x0b712 |  |
| 35 | `&=` | **34** | 0x0b790 | shares with 36 |
| 36 | `\|=` | **34** | 0x0b790 | shares with 35 |
| 37 | `^=` | **36** | 0x0b96c |  |
| 38 | `<<=` | **42** | 0x0bcb4 | shares with 39 |
| 39 | `>>=` | **42** | 0x0bcb4 | shares with 38 |
| 40 | `==` | **28** | 0x0ca52 | shares with 41, 42, 43, 44, 45, 46, 47, 48, 49 |
| 41 | `!=` | **28** | 0x0ca52 | shares with 40, 42, 43, 44, 45, 46, 47, 48, 49 |
| 42 | `>` | **28** | 0x0ca52 | shares with 40, 41, 43, 44, 45, 46, 47, 48, 49 |
| 43 | `>=` | **28** | 0x0ca52 | shares with 40, 41, 42, 44, 45, 46, 47, 48, 49 |
| 44 | `<=` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 45, 46, 47, 48, 49 |
| 45 | `<` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 44, 46, 47, 48, 49 |
| 46 | `+>` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 44, 45, 47, 48, 49 |
| 47 | `+>=` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 44, 45, 46, 48, 49 |
| 48 | `+<=` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 44, 45, 46, 47, 49 |
| 49 | `+<` | **28** | 0x0ca52 | shares with 40, 41, 42, 43, 44, 45, 46, 47, 48 |
| 50 | `*@` | — | — | never pattern-matched |
| 51 | `&@` | — | — | never pattern-matched |
| 52 | `-@` | **3** | 0x0ccba | shares with 53 |
| 53 | `~@` | **3** | 0x0ccba | shares with 52 |
| 54 | `!@` | — | — | never pattern-matched |
| 55 | `?` | — | — | never pattern-matched |
| 56 | `:` | — | — | never pattern-matched |
| 57 | `++@` | **82** | 0x0b19a | shares with 30, 31, 58 |
| 58 | `--@` | **82** | 0x0b19a | shares with 30, 31, 57 |
| 59 | `@++` | **24** | 0x0bb64 | shares with 60 |
| 60 | `@--` | **24** | 0x0bb64 | shares with 59 |
| 61 | `,` | — | — | never pattern-matched |
| 62 | `Call` | — | — | never pattern-matched |
| 63 | `&&` | — | — | never pattern-matched |
| 64 | `\|\|` | — | — | never pattern-matched |
| 65 | `Cast` | **73** | 0x0c654 | shares with 66, 73, 74 |
| 66 | `Conversion` | **73** | 0x0c654 | shares with 65, 73, 74 |
| 67 | `Field` | — | — | never pattern-matched |
| 68 | *(null)* | — | — | never pattern-matched |
| 69 | `=` | **82** | 0x0bf00 |  |
| 70 | *(null)* | — | — | never pattern-matched |
| 71 | `Init` | — | — | never pattern-matched |
| 72 | `Arglst` | — | — | never pattern-matched |
| 73 | `Leaf` | **73** | 0x0c654 | shares with 65, 66, 74 |
| 74 | `Fixup` | **73** | 0x0c654 | shares with 65, 66, 73 |
| 75 | `Blkmove` | — | — | never pattern-matched |

**499 distinct rules** in 20 lists (0xB19A..0xCCE4, 14 bytes each). 15 of the 56 operators have no rules; 21 share a list with another operator.

---

## What this table says about cc1

### Fifteen operators never reach the pattern matcher — for two different reasons

`*@` (indirection), `&@` (address-of), `!@`, `?`, `:`, `,`, `Call`, `&&`, `||`,
`Field`, `Init`, `Arglst`, `Blkmove` and the two encoding holes have **no rules
at all**. Fourteen of them are handled structurally, by dedicated code in the
tree walker, before selection ever happens.

That is an architectural statement worth having: **control flow and structure
are not pattern-matched.** Short-circuit operators, the conditional, the comma,
calls, aggregate initialisation and block moves are each compiled by hand-written
code. The rule engine exists for *value-producing arithmetic and assignment*.

> **`!@` (54) is the exception, and its reason is different: the node is never
> built.** Reading cc0 shows **`!x` is emitted as `x == 0`** — the `!@` operator
> has an `opflags` entry, a fold arm and a cc3 name, and cc0 **never constructs
> it**, verified exhaustively over all 17 `binop()` call sites. So cc1 has no
> rules for it because nothing ever arrives, not because something else handles
> it.
>
> This matters for reading the table: a zero here means "cc1 does not
> pattern-match this", which is **not** the same as "this cannot occur". For
> `!@` the operator is vestigial in the whole pipeline; for the other fourteen
> the nodes are built and consumed elsewhere. The check was run against all
> fifteen — only `!@` is never constructed.

### Cast and Conversion share a rule list — with Leaf and Fixup

Codes 65, 66, 73 and 74 all point at the same 73 rules at 0x0C654. This is the
third independent confirmation, and the first at the *data* level, that **cc1
does not distinguish `Cast` from `Conversion`**. cc0 makes the distinction
(bit 0x1000 of `cvttab`) and cc1 discards it — previously shown by the two
opcodes sharing a handler, now also by them sharing a rule list.

### The 68000's missing instructions are visible in the counts

| operator | rules | why |
|---|---|---|
| `+` `-` | 29 | addressing modes, `addq`, `lea`, address arithmetic |
| `*` | 4 | the 68000 has no 32-bit multiply |
| `/` `%` | 3 | and no 32-bit divide |
| `&` `\|` | 3 | one instruction, few special cases |

Three rules for `/` is not poverty of effort — it is that most cases become a
call to `lrdiv`/`vrdiv`, the long-arithmetic helpers in `LIBC.A`. The rule count
tracks how much the instruction set actually offers.

### Increment is compiled as compound assignment

`++@` and `--@` (57, 58) share their 82 rules with `+=` and `-=` (30, 31).
Prefix increment is not a separate code shape; it is `x += 1` with the same
selection. Postfix (`@++`, `@--`) has its own smaller list of 24 — it needs the
old value kept.

Plain `=` has its own 82-rule list, separate from the compound assignments.

### Unsigned comparison is a different operator, not a flag

Codes 46-49 are `+>`, `+>=`, `+<=`, `+<` — MWC spells unsigned comparison with a
leading `+`. So the signed/unsigned decision is made in **cc0** (`cvttab` bit
0x0800) and reaches cc1 as a *distinct operator code*, not as a modifier.

All ten comparisons nevertheless share one 28-rule list. So the rules select the
*shape* of the compare, and the condition code itself must be derived from the
opcode elsewhere — the opcode-remap table at 0xD25E and the macro byte-code are
the candidates. **[S]** — the mechanism has not been read.

### For anyone matching cc1's output

The rule count is a direct measure of **how much the emitted code depends on
operand form**. For `&` or `|` (3 rules) almost any source spelling gives the
same instructions. For `+=` or `=` (82 rules each) the code is highly sensitive
to what the operands are, so a byte-for-byte mismatch there is far more likely
to be a *tree-shape* difference from cc0 than a cc1 problem — and per
`selection-determinism.md`, cc1 has no state that could explain it.
