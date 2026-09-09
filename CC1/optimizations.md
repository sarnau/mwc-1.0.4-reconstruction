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

## 4a. `asr` or `lsr`? — read out of the tables, with one surprise

The intermediate stream has **one** right-shift operator, `O_RSH` (0x1D). The
machine space has two, `asr` (63–65) and `lsr` (66–68). The split is made in
cc1's selector, in three separable decisions:

**1. Direction comes from the `opcodetab` row, not the rule.** `<<` and `>>`
**share the same 16 rules** — index entries 8 and 9 both point at 0xCBDA —
and so do `<<=`/`>>=` (42 rules at 0xBCB4). A shift rule never knows which
way it shifts; the macro op `C9`/`CA` reads `opcodetab[op − 0x14]` and the
row supplies the mnemonic. Row 8 (`<<`) is `3C 3C`; row 9 (`>>`) is
**`3F 42`** — column 0 = 0x3F `asr`, column 1 = 0x42 `lsr`.

**2. Signedness comes from the rule, keyed on the LEFT operand's type.**
`p_ltype` is a 1-based index into `typeclass[36]` (0x00CE7C), tested against
`typeinfo[left->n_type].t_bit` where `t_bit = 1 << sizecode`. For the `>>`
rules:

| rules | `p_ltype` | class | left operand | macro entry | column op |
|---|---|---|---|---|---|
| 0, 2 | 10 | 0x0004 | **S16** | 0xB0E4 | `SZSELF, OPC0` → **asr** |
| 1, 3 | 7 | 0x0010 | **S32** | 0xB0E4 | `OPC0` → **asr** |
| 6, 8 | 9 | 0x0008 | **U16** | 0xB0EA | `SZSELF, OPC1` → **lsr** |
| 7, 9 | 16 | 0x0020 | **U32** | 0xB0EA | `OPC1` → **lsr** |
| 4, 5 / 10, 11 | as above | | count in a register (`rmode` 7) | 0xB0E7 / 0xB0EE | same split, operand `CF` |

The macro pool is tail-merged, so the programs *look* identical past the
entry: each entry emits its column op and then jumps (`F4`/`F5`) into a
shared tail. Reading the bytes after the jump gives nonsense — follow the
jump. Selection is first-fit, but S16/U16/S32/U32 are disjoint classes so
no ordering question arises here.

### The trace, byte for byte `[V]`

Everything above is reachable from the shipped bytes. Here is the full path
for `signed >>` and `unsigned >>` — pat record → macro program → shared tail —
so the `asr`/`lsr` split can be checked without running cc1.

**The rules.** Scanning `struct pat` (0x00B19A, 14 bytes each) for the
value-producing right-shift rules (`p_goal` 35) gives twelve records. Their
`p_ltype` (offset +7) and `p_macro` (offset +0xA) are:

| rule | `p_ltype` | left | `p_macro` | note |
|---|---|---|---|---|
| 480, 482 | 10 | S16 | `0x00B0E4` | right operand in memory/immediate |
| 481, 483 | 7  | S32 | `0x00B0E4` | **same program as S16** |
| 484 | 10 | S16 | `0x00B0E7` | count in a register (`p_rmode` 7) |
| 485 | 7  | S32 | `0x00B0E7` | |
| 486, 488 | 9  | U16 | `0x00B0EA` | |
| 487, 489 | 16 | U32 | `0x00B0EA` | **same program as U16** |
| 490 | 9  | U16 | `0x00B0EE` | count in a register |
| 491 | 16 | U32 | `0x00B0EE` | |

So the whole `asr`-vs-`lsr` decision is already made in the table: the signed
classes point at `0x00B0E4`/`0x00B0E7`, the unsigned ones at
`0x00B0EA`/`0x00B0EE`. (This corrects the parenthetical in the table above:
S16 and S32 use the *identical* program — `SZSELF` in it picks `.w` vs `.l`
from the result type — they are not "with `SZSELF`" versus "without".)

**The asr program** (`0x00B0E4`, following `F4`/`F5`/`F3` jumps). The jump
arithmetic is read straight out of `macro()` in `CC1/text2.asm` — `F4 JMP16`
(arm at `0x0026BC`) = `pc := 0xA91E + (lo|hi<<8)`; `F3 JMP8` (`0x002688`) =
`pc := 0xA91E + n`; `F5 JBACK` (`0x0026A4`) = **`pc := (address of the F5
byte) − n`**. (The arm computes `pc − 1 − n`, but the fetch loop at
`0x002628` has already advanced `pc` one byte past the `F5` opcode, so it
resolves to *F5-address − n*, one byte lower than a naive `A+1−n` reading —
see the note below.)

```
0xB0E4  F4 JMP16 -> 0xAF58
0xAF58  EF  SZSELF          size := p's type  (.w for S16, .l for S32)
0xAF59  C9  OPC0            emit opcodetab[>> − 0x14][0] = row9 col0 = 0x3F = ASR
0xAF5A  CD  RIGHT           operand: the shift count
0xAF5B  D0  NREG1           operand: the result register
0xAF5C  F3  JMP8  -> 0xA92E ── shared tail ──
0xA92E  D8  IFBRANCH        (skips unless goal is a branch)
0xA92F  E8  CMPOP0
0xA930  D4  LABARG
0xA931  DE  ENDIF
0xA932  C8  END
```

**The lsr program** (`0x00B0EA`):

```
0xB0EA  EF  SZSELF          size := p's type
0xB0EB  F4 JMP16 -> 0xAF6F
0xAF6F  CA  OPC1            emit row9 col1 = 0x42 = LSR
0xAF70  F5 JBACK n=22 -> 0xAF5A   (0xAF70 − 0x16)
0xAF5A  CD  RIGHT           operand: the shift count   ┐ rejoins the asr
0xAF5B  D0  NREG1           operand: the result register┘ program here
0xAF5C  F3  JMP8  -> 0xA92E ── same shared tail as asr ──
        …  C8 END
```

The two programs differ in exactly one emitted byte — `C9`(→0x3F asr) versus
`CA`(→0x42 lsr). The lsr program emits its opcode at `0xAF6F` and then
`F5`-jumps **back into the asr program at `RIGHT` (`0xAF5A`)**, so both paths
emit the same shift-count and destination operands and fall through the same
tail at `0xA92E`. This is the tail-merge in the flesh, and it is why linear
reading fails: the byte after `CA` at `0x00AF70` is `F5` (the jump back), not
the continuation of the lsr instruction — read straight through and you would
decode the asr program's operands as if they belonged to `lsr`, or (getting
the `F5` target off by one) drop the shift-count operand entirely.

> **Verified against `CC1/text2.asm`.** TEXT ends at `0x00A072`
> (`unlk a6 / rts`) and the DATA base is `0x00A074`, so every address in
> these traces (`0xA91E` pool, `0xAF..`/`0xB0..` programs, `0xD120`
> opcodetab) is data, and the interpreter that walks them is the code above.
> The dispatch is confirmed too: `0x002668` does `op − 0xC9`, bounds it with
> `cmpi.w #$2c` (45 ops) and indexes the table at `0x00A2A0`. This
> cross-check corrected an earlier `F5`-target off-by-one in the lsr trace
> (it had landed on `NREG1`, silently dropping `RIGHT`).

The register-count variants (`0x00B0E7` asr, `0x00B0EE` lsr) are the same
story one operand over: they emit the column op then `CF` (`RREG2`, the count
register) and `JBACK` into the identical tail.


**3. Width comes from `SZSELF`** — the node's own type through `sizeop`
(0x0073A8): byte-sized → opcode + 1 (`.b`), word-sized → + 0 (`.w`), anything
else → + 2 (**`.l`**). So `asr.l`/`lsr.l` means the *result* type is 32-bit
(S32, U32, pointer).

### The surprise: a widened 16-bit operand always gets `asr.l`

Rules 12–15 are the **widening** shifts — `p_type` 1 (32-bit result) with a
16-bit left operand — and they do not split by signedness at the shift:

| rule | left | program |
|---|---|---|
| 12 | S16 | `ext.l d0` then `SZSELF, OPC0` → **`asr.l`** |
| 14 | U16 | `swap d0 / clr.w d0 / swap d0` (zero-extend; all three on `NREG1`) then jump into rule 12's tail → **`asr.l`** |

The unsigned case zero-extends and then uses **asr**, not lsr. It is correct —
a zero-extended value has bit 31 clear, so `asr.l` and `lsr.l` agree on it —
but it means **`lsr.l` never appears for a widened `unsigned short`.** If you
see `swap/clr.w/swap` followed by `asr.l`, the source operand was unsigned
16-bit despite the arithmetic shift.

**Verified, byte for byte `[V]`.** Rules 12–15 are pat records 492–495
(`p_goal` 36, `p_type` 1, 16-bit left operand), `p_macro` `0xB0F3`/`0xB0F9`
(S16 mem/reg count) and `0xB100`/`0xB107` (U16 mem/reg count). The sign-extend
program and the zero-extend program with `F5` targets computed as
*(F5 address) − n* (verified against `CC1/text2.asm`, §4a trace):

```
rule 12  S16  @0xB0F3          rule 14  U16  @0xB100
  0xB0F3  70  ext.l  NREG1        0xB100  72  swap   NREG1
  0xB0F4  D0  NREG1               0xB101  D0  NREG1
  0xB0F5  EF  SZSELF              0xB102  51  clr(.w) NREG1
  0xB0F6  F4 -> 0xAF0A            0xB103  D0  NREG1
  0xAF0A  C9  OPC0  -> asr        0xB104  72  swap
  0xAF0B  CD  RIGHT (count)       0xB105  F5 n=17 -> 0xB0F4  (0xB105−0x11)
  0xAF0C  D0  NREG1               0xB0F4  D0  NREG1   ← operand of the 3rd swap
  0xAF0D  C8  END                 0xB0F5  EF  SZSELF  ── rejoins rule 12 ──
                                  0xB0F6  F4 -> 0xAF0A  →  asr.l, RIGHT, END
```

Two details the trace pins down. First, the `F5` at `0xB105` lands on
`0xB0F4` — the `NREG1` that in rule 12 is `ext.l`'s operand — and there it
serves as the **third `swap`'s** operand before the two programs merge into
the shared `SZSELF`/`asr.l` tail. (With the naive `A+1−n` reading it would
land on `SZSELF` at `0xB0F5`, leaving the third `swap` operandless — the same
off-by-one the §4a `asr`/`lsr` trace corrects.) Second, `SZSELF` sees the
node's own type, `p_type` 1 = 32-bit, so the emitted shift is `asr.l` in both
programs — the unsigned one included.

Three machine-opcode numbers fall out and extend the number space in
`CC1/cc1-tables.md` §12.3: **`0x70` = `ext`** (fixed `.l`, ≥ 0x57 so not
size-adjusted), **`0x72` = `swap`** (likewise fixed), and **`0x51` = `clr`**
(word base of the `clr.w`/`.b`/`.l` triple `0x51`–`0x53`, sitting just below
`0x54` = `tst.w`).


### Where else a right shift comes from

* **Strength reduction** (`§4`): `x / 2ⁿ` → `>>` **only when unsigned**, so
  that path yields **lsr only**. A signed `/ 2ⁿ` stays `divs`. Hence an
  `asr` in output never came from a divide: it is an explicit `>>` on a
  signed operand, or —
* **Signed bit-field extraction** (`getfield`, 0x006C68): `O_LSH` to the top
  then `O_RSH` with the field's signed type → `lsl` then **asr**. An unsigned
  field is `O_RSH` by the offset then `O_AND` with the mask → **lsr** then
  `and`.
* **cc1's constant folder** (`foldconst`, 0x00165E) does `lv >>= rv` on a
  `long` — **always arithmetic (ASR)**. `grabnval` zero-extends U8/U16
  constants first, so 16-bit unsigned folds come out right; a **U32 constant
  with bit 31 set folds arithmetically**, i.e. with signed semantics
  — see §4r, which settles that both folders are type-blind. *(Decided from
  the fold code, not emulator-bound.)*
* **cpp's `#if`** (`CPP/optimizations.md`): `>>` is `asr` on 16-bit signed.

**`unsigned char >> n` is `lsr`** — resolved. cc0 promotes `unsigned char`
to `uint` (U16 unsigned), not to `int`, and the `>>` node takes the left
operand's type (`CC0/integer-promotion.md`). Plain `char` promotes to `int`,
so `char >> n` is `asr`.

## 4b. `divs` or `divu` — or neither: read out of the tables

Same three decisions as the shift, plus a fourth the 68000 forces.

**The hardware constraint comes first.** `divs`/`divu` are **32 ÷ 16 → 16-bit
quotient (low word) + 16-bit remainder (high word)**. So cc1 uses them only
when the **result is 16-bit**: every `/` and `%` rule has node class
`S16+U16` and a 16-bit divisor (`right = S16+U16`). A 32-bit result never
reaches these rules at all (below).

**Direction/operation from the `opcodetab` row.** Row 3 (`/`) and row 4 (`%`)
are both **`65 66`** — column 0 = 0x65 `divs`, column 1 = 0x66 `divu`; rows 13
and 14 (`/=`, `%=`) the same. `%` differs from `/` only by a trailing `swap`
to bring the remainder down from the high word.

**Signedness from the rule, keyed on the LEFT operand's class** — and the
rule also supplies the widening of the dividend to 32 bits, which is where
the signedness actually shows in the code:

| op | rule | left class | program |
|---|---|---|---|
| `/` | 0 | S32 \| Ptr (already 32-bit) | `divs` |
| `/` | 1 | **S16** | `ext.l d0` then **`divs`** |
| `/` | 2 | **U16** | `and.l #$FFFF,d0` then **`divu`** |
| `%` | 0–2 | as above | same, then **`swap d0`** |
| `/=` | 0 | S16 | `move.w`, `ext.l`, `divs`, `move.w` back |
| `/=` | 1 | U16 | `clr.l`, `move.w`, `divu` |
| `/=` | 3 / 4 | S8 / U8 | `move.b`, `ext.w`, `ext.l`, `divs` / `clr.l`, `move.b`, `divu` |
| `/=`, `%=` | 2, 5, 8 | Fld8 / Fld16 / Fld32 | column 1 — **`divu` / `vrdiv`** regardless (fields are divided unsigned) |

(`LCON1` is `lcons[0]` = 0xFFFF; the traces are from the macro pool with
backward jumps resolved as `target = F5addr − n`, per `c = *pc++` at 0x0022E8.
The zero-extend before `divu` is the recognition signal: `and.l #$FFFF` or
`clr.l/move.w` in front of a divide means the dividend was unsigned.)

**32-bit operands never divide inline.** `xform()` sets `needcall` when the
result is 32-bit (`typeflags[t] & 0x01`) and `op` is in `MUL..REM`, and hands
the node to `modxfun()` (0x006698), which **builds the helper's name** from
`typeletter[]` (`"iuiulvfdbiippp"` by sizecode — `'l'` = S32, `'v'` = U32)
and the operation suffix:

| result type | operand by address | operand by value |
|---|---|---|
| S32 `/` `%` `*` | **`lldiv` `llrem` `llmul`** | `lrdiv` `lrrem` `lrmul` |
| U32 `/` `%` `*` | **`vldiv` `vlrem` `vlmul`** | `vrdiv` `vrrem` `vrmul` |

> **CORRECTED.** This table first listed only `lrdiv`/`vrdiv`/`lrrem`/`vrrem`
> as the plain-divide helpers, copied from `rtname[]`. Compiling
> `emulation/T6.C` with the real toolchain shows `long / long` → **`jsr
> lldiv`**, `unsigned long / unsigned long` → **`jsr vldiv`**, and
> `long * 3` → `jsr lrmul`. The **first** letter is the signedness
> (`typeletter[]`: `l` S32, `v` U32). The **middle** letter is not — it is
> `memarg()`'s verdict on the *operand* (0x006966): `l` = passed by address,
> `r` = by value, the same convention as the float helpers in
> `FLOAT-ABI.md`. A widened constant is a value, hence `lrmul` for `* 3`.
> `rtname[]`'s six are exactly the `r` forms because the compound-assign
> rules push both operands as values; `LIBC.A` carries both families.

The compound `/=` and `%=` on longs have their own rules (6–8) that inline
the call — `move.l right`, `move.l left`, `jsr <helper>`, `add #8`
(`icons[0]`) — with `RTSYM3`/`4`/`5`/`6` (`lrdiv`/`vrdiv`/`lrrem`/`vrrem`)
chosen by the left class exactly as the word rules choose their column. **A
`jsr` to any of these twelve is a long divide/remainder/multiply, and the
first letter is its signedness.**

**Verified, byte for byte `[V]`.** `ruleindex[56]` (`0x00CCE4`, indexed
`(op−0x14)*6`) gives `/` (op 0x17) → 3 rules at pat #360, `%` (op 0x18) → 3 at
#363, `/=` (0x21) and `%=` (0x22) → 9 each at #91/#100. Disassembling all of
them (F5 backward jumps as *A − n*, confirmed against `CC1/text2.asm`, §4a):

* `/` rule 0 (`S32|Ptr`, ltype class 31) emits `divs` with no widening; rule 1
  (S16) prefixes `ext.l` (`0x70`); rule 2 (U16) prefixes `and.l #$FFFF`
  (`0x2C` + `LCON1`=`lcons[0]`=`0x0000FFFF`) then `divu`. `%` adds a trailing
  `swap` (`0x72`). All four funnel through the **same shared tail at
  `0xAF5A`/`0xA92E` the shift programs use.**
* `/=` rules 3/4 confirm the byte forms: S8 = `move.b / ext.w (0x6F) / ext.l /
  divs`, U8 = `clr.l / move.b / divu`. The field rules (2, 5, 8) all take
  column 1 (`CA`), i.e. `divu`, and the 32-bit field (rule 8) calls `vrdiv`
  (`RTSYM n=4`). The long rules 6/7 are `move.l right / move.l left / jsr
  lrdiv|vrdiv (RTSYM n=3|4) / add #8` — and `#8` is `icons[0]`, the two-long
  argument pop. This is exactly the `r`-form/`add #8` shape the CORRECTED note
  predicts.

Two machine-opcode numbers fall out (added to `CC1/cc1-tables.md` §12.3):
**`0x2C` = `and`** (word base of the `and.w`/`.b`/`.l` triple `0x2C`–`0x2E`)
and **`0x6F` = `ext.w`** (fixed byte→word extend, the step before `0x70`
`ext.l` in the S8 path).


### Consequences for reading MWC output

* **`divu` by a power-of-two constant never appears.** `simpl` (0x000D94 arm)
  rewrites an *unsigned* `/ 2ⁿ` to `>>` and `% 2ⁿ` to `& (2ⁿ−1)` before
  selection. So a `divu` in output means the divisor was **not** a
  compile-time power of two.
* **`divs #2`, `divs #4` … do appear**, because a signed `/ 2ⁿ` is correctly
  *not* reduced (an arithmetic shift rounds toward −∞). A `divs` by a power
  of two therefore tells you the operand was signed.
* `divs` ⇒ signed 16-bit result. Preceded by `ext.l` ⇒ the left operand was
  `int`/`short`; not preceded by an extension ⇒ it was already `long` (or a
  pointer). `divu` ⇒ unsigned 16-bit result, and the preceding `and.l #$FFFF`
  or `clr.l`/`move.w` says so.
* `swap` immediately after a divide ⇒ `%`, not `/`.
* **Constant folding** goes through 32-bit *signed* arithmetic in both front
  ends — cc0's `fold()` calls the **signed** libc helpers `ldiv_`/`lmod`
  (0x0098AA/0x009924), cc1's `foldconst` calls the signed divide at 0x0096D4
  — after `grabnval` zero-extends U8/U16 constants. So unsigned 16-bit
  constant divides fold correctly; an unsigned **32-bit** constant divide
  folds with signed semantics (§4r). *(Decided from the fold code.)*

**Resolved:** cc0 promotes `unsigned char` to `uint` (U16), so `uc / n`
reaches these rules as U16 and is **`divu`**; plain `char` promotes to `int`
(S16, `divs`). See `CC0/integer-promotion.md`.

## 4c. `muls` or `mulu` — and the pointer-scaling exception

`opcodetab` row 2 (`*`) and row 12 (`*=`) are **`67 68`**: column 0 = 0x67
`muls`, column 1 = 0x68 `mulu`. The 68000's `muls`/`mulu` are **16 × 16 →
32**, so unlike divide there is no widening of the operand; the *result* is
what widens.

**Four `*` rules, keyed on the LEFT operand's class:**

| rule | node (result) | left | program |
|---|---|---|---|
| 0 | S16+U16 | **S16** | `OPC0` → **`muls`** |
| 2 | S16+U16 | **U16** | `OPC1` → **`mulu`** |
| 1 | **S32+U32+Ptr+Ptb** | S16 | `OPC0` → **`muls`**, 32-bit result used as is |
| 3 | **S32+U32+Ptr+Ptb** | U16 | `OPC1` → **`mulu`** |

Rules 0/2 are the ordinary `int` multiply. Rules 1/3 are the hardware's
16 × 16 → 32 used for a 32-bit result — and they have a producer only
because of one bit.

**Verified, byte for byte `[V]`.** `ruleindex[2]` (op 0x16 `*`) points at
pat #356 with count **4**. Disassembled (F5 as *A − n*): rules 0 and 1 (left
`S16`) both use `p_macro` `0xAF6D` → `OPC0` = **muls**; rules 2 and 3 (left
`U16`) both use `0xAF6F` → `OPC1` = **mulu**. The pairs differ only in
`p_type` — 2 (16-bit result) for rules 0/2, 1 (32-bit result) for rules 1/3 —
and run the *same* program, because `muls`/`mulu` already produce 32 bits;
nothing is widened. The `OPC0` byte at `0xAF59` and the `RIGHT`/`NREG1`/`JMP8`
tail at `0xAF5A`/`0xA92E` are the very bytes the shift (`asr`) and divide
(`divs`) programs share — `OPC0` emits `opcodetab[node_op − 0x14][0]` at run
time, so one body serves `<<`, `*` and `/`. `opcodetab` rows 2 (`*`) and 12
(`*=`) are both `67 68`.

The pointer-scaling exception is confirmed straight out of `typeflags[14]`
(`0x00D268`, §3.2): `S32`=`0x11`, `U32`=`0x15`, `Fld32`=`0x01`, `Ptb`=`0xC5`
all carry bit `0x01`, but **`Ptr`=`0x80` does not** — so a `Ptr`-typed
scaling multiply fails `xform()`'s `needcall` test and reaches rule 1/3
instead of a helper call.


**A genuine `long` multiply never uses `muls`.** `xform()` sets `needcall`
for any `*`/`/`/`%` whose node type has `typeflags & 0x01`, and hands it to
`modxfun()`. Measured on `T6.C`: `long * long` → `jsr llmul`, `unsigned long
* unsigned long` → `jsr vlmul`, and even **`long * 3` → `jsr lrmul`** — the
special case at 0x006xxx widens the short constant to S32 in place *so that*
the helper sees two longs, rather than using `muls`.

**The exception is pointer scaling, and it is a one-bit accident.**
`typeflags[]` is `S32=0x11, U32=0x15, Fld32=0x01, Ptb=0xC5` — bit 0x01 set —
but **`Ptr = 0x80`, bit 0x01 clear.** cc0 lowers `p + i` to
`p + (i * sizeof *p)` and wire-types that multiply **Ptr** (a node with a
derivation list becomes Ptr regardless — `cc0.c`, `fixtree` (b)). So the
scaling multiply skips `needcall`, reaches selection with a 32-bit result
class, and matches rule 1 or 3. Empirical, in cc1's own code at 0x000720:

    move.b  $2(a5),d0        ; a sizecode, S8
    ext.w   d0
    muls.w  #$a,d0           ; x 10 = sizeof(struct typeinfo)   <- rule 1
    movea.l d0,a0
    adda.l  #$d1c8,a0        ; &typeinfo[n]

A signed index gives `muls`, an unsigned one `mulu`, and the 32-bit product
goes straight into an address register.

**Powers of two never multiply at all.** `mulreduce` (§4) rewrites `x * 2ⁿ`
to `x << n` for **both** signednesses, tried on *either* operand for `*`,
plus `x*0` → `0` and `x*1` → `x` (`pass0`, 0x001476). So array-of-`int`,
`long` and pointer indexing is `lsl`; `muls`/`mulu` scaling appears only for
element sizes that are not a power of two — 10, 12, 14, 22 …

### Recognition rules

* `muls.w` ⇒ the left operand's type was signed 16-bit (or a signed index);
  `mulu.w` ⇒ unsigned.
* `muls`/`mulu` followed by `movea.l`/`adda.l` or used as a long ⇒ **pointer
  scaling** (rules 1/3), the element size being the immediate. Followed by
  `move.w` ⇒ an ordinary `int` product.
* `jsr llmul`/`lrmul`/`vlmul`/`vrmul` ⇒ a real `long` multiply, first letter
  the signedness — and if the source had `long * <small constant>`, expect
  the `r` form with the constant pushed as a long.
* `lsl` where you expected a multiply ⇒ the multiplier was a power of two.
* Six `mulu.w` in **every** binary (ME 0x007700–0x007712 and the same in all
  ten others) are the bundled libc's own long-multiply routine — the classic
  three-`mulu` 32 × 32 — not compiled user code. Subtract them before
  counting.

## 4d. `ext.l` or `and.l #$FFFF` — the widening idioms, and why there are five

Widening is a **conversion**, so it lives under `Cast`/`Conversion` (index
entries 45 and 46 point at the *same* 73-rule block at 0xC654 — cc1 never
distinguishes an explicit cast from an implicit conversion) plus the inline
widenings that `/`, `%`, `>>` and the compound ops carry in their own rules.
The rule keys are the source class (`p_ltype`), the destination class
(`p_type`), **where the operand is** (`p_lmode`: 7 = already in a data
register, 20 = in memory) and **what the parent wants** (`p_goal`, via
`goalclass[]`: 1 = *into an address register*, 2 = *into a data register*,
0 = for effect, 3 = push). That last one is what makes `ext.l` optional.

### Sign-extend, S16 → 32

| where the operand is | parent wants | rule | code |
|---|---|---|---|
| in a data register | data register | 27 | **`ext.l dN`** |
| in memory | data register | 22 | `move.w mem,dN` then **`ext.l dN`** |
| either | **address register** | 20, 25 | **`movea.w src,aN` — no `ext.l` at all** |
| inside `/` `%` `>>` `*=` … | (operator) | op rules | `ext.l` inline before the operator |

The address-register case is the one worth knowing: `movea.w` sign-extends
in hardware, so a `short` index added to a pointer, or a `short` stored into
a pointer, never shows an `ext.l`. Absence of `ext.l` next to an `aN` does
not mean the value was already long.

### Zero-extend, U16 → 32 — three idioms, chosen by rule

| where the operand is | parent wants | rule | code |
|---|---|---|---|
| in a data register | data register | 28 | **`swap dN / clr.w dN / swap dN`** |
| in memory | data register | 24 | **`clr.l dN` then `move.w mem,dN`** |
| either | address register | 23, 26 | zero-extend in a *scratch data register* by one of the two above, then `move.l dX,aN` — because `movea.w` would sign-extend |
| **dividend of `/` or `%` only** | (operator) | `/` r2, `%` r2 | **`and.l #$FFFF,dN`** |

Scanned across all 499 rules (walking each rule's reachable macro program,
F5 = `A − n`): **`and.l #$FFFF` (pool byte `0x2C` = `and.l` + `LCON1` =
`lcons[0]` = `0x0000FFFF`) occurs in exactly two — `/` rule 2 (pat 362) and
`%` rule 2 (pat 365).** `swap/clr.w/swap` occurs in 18 rules and `clr.l`+`move`
in 9. So **`and.l #$FFFF` in MWC output means "unsigned
16-bit dividend about to be `divu`'d"** and nothing else; every other
unsigned widening is one of the other two. (Why the divide rules differ is
not decidable from the table — same 6 bytes, `and.l #imm` is 4 cycles slower
than `swap/clr/swap`; different rule author, most likely.)

### Byte → word — the integer promotion of `char`

| source | in register | from memory |
|---|---|---|
| S8 | **`ext.w dN`** (rule 16) | `move.b mem,dN` then `ext.w dN` (14) |
| U8 | **`and.w #255,dN`** (`ICON3`, rule 17) | `clr.w dN` then `move.b mem,dN` (15) |
| S8 → 32 | — | `move.b`, `ext.w`, `ext.l` (18) |
| U8 → 32 | — | `clr.l dN` then `move.b mem,dN` (19) |

And **narrowing to `char` is the same instructions**: a cast to `char` in a
register is `ext.w` (rule 34), to `unsigned char` is `and.w #255` (35) —
because cc1 keeps chars in word registers, "truncate to 8 bits" is "re-extend
from the low byte". Narrowing 32 → 16 is a bare `move.w` of the low half
(rule 29, via `MOD2` on a memory operand), or nothing at all in branch
context (rule 31, `tst.w`).

### One rule that does not match the others — flagged, not asserted

**`(unsigned long)short` extends by where the short SITS, not by its
signedness — a genuine defect, decided from the rule table.** Rule 21 is the
**only** rule that zero-extends a short to `unsigned long`, and it requires
the operand **in memory**: destination U32-specifically, source S16, lmode 20
→ `clr.l dN` then `move.w mem,dN`. It sits before rule 22 (all-32-bit,
`move.w`+`ext.l`), so first-fit gives a memory short the correct zero-extend.
But **no register-operand rule zero-extends**: scanning the lmode-7
(register) rules for an S16 source, rule 25 (goal 1, into an `An`) bare-moves
and **rule 27 (goal 14) `ext.l` sign-extends**, and there is nothing before
27 that clears the high half. So:

    (unsigned long)s , s in memory     -> clr.l / move.w  -> 0x0000FFFF  (correct)
    (unsigned long)(short expr) , in a register -> ext.l  -> 0xFFFFFFFF  (sign-extended, WRONG)

Both are reachable by ordinary source: a `short` *variable* is loaded from
memory (rule 21, correct); a `short`-valued *expression* like
`(unsigned long)(x + 1)` leaves its result in a register (rule 27,
sign-extended). This is **decided from the rule table** — not emulator-bound.
The only thing a hardware run adds is a concrete instance; *which* of the two
a given source line hits is register allocation, not a further unknown about
the compiler. A signed `char`/`short` cast to `unsigned long` therefore
cannot be relied on to zero-extend unless the value is in memory.

### Verified, byte for byte `[V]`

`ruleindex[45]` (`Cast`, op 0x41) and `[46]` (`Conversion`, op 0x42) both point
at pat #379 with count **73** — one shared block, cast and implicit conversion
indistinguishable. Disassembling conversion rules 14–35 (pat #393–414) confirms
every row of the tables above:

| rule | pat | disassembled | claim |
|---|---|---|---|
| 14 | 393 | `move.b LEFT / ext.w` | S8 mem → word ✓ |
| 15 | 394 | `clr.w / move.b LEFT` | U8 mem → word ✓ |
| 16 | 395 | `ext.w` | S8 reg → word ✓ |
| 17 | 396 | `and.w #255` (`0x2A`+`ICON3`=`icons[2]`=`0xFF`) | U8 reg → word ✓ |
| 18 | 397 | `move.b / ext.w / ext.l` | S8 → 32 ✓ |
| 19 | 398 | `clr.l / move.b LEFT` | U8 → 32 ✓ |
| 20, 25 | 399, 404 | `move.w LEFT` into An, **no ext** | S16 → An (movea.w in hw) ✓ |
| 21 | 400 | type **U32**, lmode 20, `clr.l / move.w LEFT` | the memory-only zero-extend ✓ |
| 22 | 401 | `move.w LEFT / ext.l` | S16 mem → 32 ✓ |
| 23, 26 | 402, 405 | zero-extend in `LREG2` scratch, then `move.l LREG2` into An | U16 → An ✓ |
| 24 | 403 | `clr.l / move.w LEFT` | U16 mem → 32 ✓ |
| 27 | 406 | `ext.l` (goal 14, reg) | S16 reg → 32, **sign-extend** ✓ |
| 28 | 407 | `swap / clr.w / swap` | U16 reg → 32 ✓ |
| 29 | 408 | `move.w MOD2 LEFT` | narrow 32 → 16 (memory) ✓ |
| 31 | 410 | `IFBRANCH / tst.w` | narrow in branch context ✓ |
| 34 | 413 | `ext.w` | cast to `char` ✓ |
| 35 | 414 | `and.w #255` | cast to `unsigned char` ✓ |

The defect is confirmed structurally: rule 21 (the sole S16→U32 zero-extend) is
`p_lmode` 20 (memory) and sits at pat 400, ahead of rule 22 (pat 401); the only
register-operand S16 rules reachable for `goal` 14 are rule 27 (`ext.l`,
sign-extend) with nothing clearing the high half before it. A register-resident
signed short cast to `unsigned long` therefore hits `ext.l` and sign-extends.


### Recognition rules

* `ext.l` ⇒ signed 16-bit widened to long in a data register. `move.w`+`ext.l`
  ⇒ the source was in memory.
* `movea.w` ⇒ a 16-bit *signed* value going into an address register, already
  widened by the hardware. Never preceded by `ext.l`.
* `swap/clr.w/swap` ⇒ unsigned 16-bit widened in a data register;
  `clr.l`+`move.w` ⇒ the same from memory; either followed by `move.l dX,aN`
  ⇒ an unsigned index reaching a pointer.
* **`and.l #$FFFF` ⇒ an unsigned 16-bit dividend, and a `divu` follows.**
* `ext.w` ⇒ `char`; `and.w #255` ⇒ `unsigned char` — for both widening *and*
  narrowing.

## 4e. `cmp` or `tst` — decided in `emit()`, emitted by the operand

`tst` is not chosen by the comparison; it is what is left when `emit()` has
**removed** the comparison. Three layers, read in order.

### 1. `emit()` drops any comparison against literal zero (0x002164)

In branch context (`goal == 9`), for `p` a comparison whose right operand is
`isconstval(…, 0)` and whose left is not a `?:`:

    if (cmp == O_ULE) cmp = O_EQ;      /*  x +<= 0   is   x == 0  */
    if (cmp == O_UGT) cmp = O_NE;      /*  x +>  0   is   x != 0  */
    p = p->n_left;                     /* the comparison node is GONE */
    ...
    goal = cmp - 0x1B;                 /* 13..22 = "branch on cmp"  */
    macro(p, goal, lab);               /* emit the OPERAND under it */

So `x == 0`, `x != 0`, `x > 0`, `x >= 0`, `x < 0`, `x <= 0` and `if (x)` /
`if (!x)` all reach the emitter as **the operand `x` with a branch goal**, and
the comparison operator survives only as the condition code in the goal
(`negcmp[]` at 0x00D25E inverts it when `sense` is false). If the operand is
itself a comparison, `!`, `&&` or `||` — `(a < b) == 0` — the switch at
0x00220C re-enters with the sense flipped for `==`/`<=`/`+<=` and unchanged
for `!=`/`>`/`+>`, so a boolean compared with zero never costs an
instruction.

**Consequence, measured across all eleven binaries:** of **2,149** `cmp`/`cmpi`
instructions in compiled code, **exactly 0 are against `#0`** (ME 193, CC0 420,
CC1 380, … all zero). A compare against literal zero is *always* a `tst`, or
nothing — there is no `cmp #0` / `cmpi #0` in any MWC-compiled function.

### 2. The `tst` itself comes from the operand's rule

`if (x)` arrives from cc0 as a **0x49 wrapper** around `x`. Index entries 53
(0x49), 54 (0x4A), 45 (`Cast`) and 46 (`Conversion`) all point at **one
73-rule block** at 0xC654 — so the truth wrapper is matched against the
conversion rules, and the ones with a branch-condition goal are:

| rule | operand | code |
|---|---|---|
| 43, 44, 45 | 8/16/32-bit, in **memory** | `tst.b/.w/.l mem` (`SZLEFT`), then Bcc |
| 41 | pointer, in memory | `tst.l mem`, then Bcc |
| 49, 50 | 16/32-bit, **in a register** | `tst.w/.l dN`, then Bcc |
| 31, 38, 39 | narrowed value, in a register | widen (`ext`/`and`) then `tst` under `IFBRANCH` |
| **47** | any, condition **`+>=`** | **`bra`** — unsigned ≥ 0 is always true |
| **48** | any, condition **`+<`** | **nothing** — unsigned < 0 never branches |

Rules 40–51 carry only the **six signed** condition bits in their goal
class; the four unsigned ones are all disposed of before this point (two
remapped in `emit()`, two by rules 47/48). Note `tst` **directly on a memory
operand** (43–45): MWC does not load a variable to test it.

**When there is no `tst` at all:** an operator in branch context supplies its
own flags. Every arithmetic/logical rule ends `IFBRANCH CMPOP0 LABARG ENDIF`
— macro op `D8` skips that tail unless `goal >= 13` — so `if (a - b)`,
`if (a & b)`, `if (x++)` are `sub`/`and`/`addq` followed immediately by the
Bcc. `tst` appears only when the operand is a leaf or a conversion.

### 3. `cmp` is one rule block for all ten operators; `cmpi`/`cmpa` are cc2's

Index entries 20–29 (`==` `!=` `>` `>=` `<=` `<` `+>` `+>=` `+<=` `+<`) point
at **one 28-rule block** at 0xCA52. None of those rules emits `tst`, and every
one emits opcode **24, plain `cmp`** — the rule chooses only the *operand
form* (which side is in a register, `MOD2` to take the low word of a memory
long, a zero-extend of a 16-bit side against a pointer, `ext.l` of a signed
side against a pointer) and `CMPOP0` supplies the Bcc from
`opcodetab[goal + 7]`. Signed vs unsigned is in the **branch**, never in the
`cmp`.

`cmpi` (27) and `cmpa` (30) are **not** emitted by cc1. They are the
`+3` immediate form and `+6` address-register form of cc2's addressing-mode
rewrite (`opcode-space.md`), applied when the source operand is a constant
or the destination is `aN`. Sample counts, `emulation/*.s`: `cmpi` 22, `cmp`
4, `cmpa.l` 2, `tst` 12.

### The redundant `tst` — evidence that no peephole exists

On a 68000, `move` sets N and Z, so `move.w x,d7` followed by `tst.w d7` is
redundant. In ME, **33 `tst`s follow a `move.w`, and 22 of those test the
move's own destination**:

    00013A  move.w  $a(a6),d7
    00013E  tst.w   d7

Nothing removes it. That is the "instruction simplified" peephole whose
counter cc2 reports and never increments (`CC2/peephole.md` §9–10), seen
from the other side. **A `move` immediately followed by a `tst` of the same
register is normal MWC output**, not a sign of an intervening statement.

### Recognition rules

* `tst` ⇒ the source compared something with **literal zero**, or tested it
  directly (`if (x)`, `while (p)`). `tst` on a memory operand ⇒ the variable
  was not otherwise needed in a register.
* `cmp` / `cmpi` / `cmpa` ⇒ a comparison against a **non-zero** value or
  another variable. `cmpi #0` never appears.
* An arithmetic instruction followed *directly* by a Bcc ⇒ the source tested
  the operator's result (`if (a - b)`), not a stored variable.
* `bra` where a condition was expected ⇒ an unsigned `>= 0`; a missing branch
  ⇒ an unsigned `< 0`.
* The Bcc, not the `cmp`, carries signedness: `bhi`/`bcc`/`bls`/`bcs` ⇒
  unsigned operands.

## 4f. `lea` or `pea` — the same address, two goals; and why statics get neither

`&` has **no rule of its own**: `O_ADDR` (0x33) is index entry 31 with zero
rules. An address-of is not selected as a node; it is an *ingredient* of an
effective address, folded by `addrmode()` (0x0056DC) into the operand of
whatever instruction consumes it. So `lea` and `pea` come from the rules of
the **parent** — and only six rules in the 499 carry either:

| rule | shape | goal | code |
|---|---|---|---|
| `+` r0, `-` r0 | `An ± word-constant` | **push** | **`pea d16(An)`** |
| `+` r1, `-` r1 | `An ± word-constant` | **→ address register** | **`lea d16(An),Am`** |
| `=` r1, r56 | pointer `=` `An ± const` | effect | `lea d16(An),Am` then `move.l` |

**Same address expression, and the goal alone decides**: on its way to the
stack it is `pea`, on its way to a register it is `lea`.

### Why `&local` fits those rules, and `&static` never does

`xform()` (0x005ED4) rewrites every frame-relative leaf into an explicit
indirection through the frame pointer:

    leaf(auto, off)   ->   *@( reg(a6) + off )

so `&local` is `&*(a6 + off)`, `simpl` collapses `&*` (0x000D3C), and what
remains is a `+` node with an `An` leaf on the left and a word constant on
the right — precisely the six rules above. Hence **`pea -N(a6)` /
`pea N(a6)`** for `&local` and `&param` as call arguments (68 of ME's 74
`pea`s), and `pea d16(An)` for `&p->member` / `&a[k]` with the base in a
register (the other 6).

A **static** never gets there. `addrmode()`'s `O_ADDR` case (0x005720)
resolves the child and then, unless its `c` flag says "an address is wanted,
not a value", rewrites the operand to **immediate**
(`*fp = (*fp & 0xFFC0) | 0x3C`). So `&global`, an array name, or a string
literal reaches the stack as **`move.l #sym,-(a7)`** — never `pea`:

    pea     8(a6)              ; &param   (a double, by address)
    move.l  $L9,-(a7)          ; "format" — immediate, not pea
    move.l  $_stderr_,-(a7)    ; &stderr  — immediate, not pea
    jsr     fprintf_

Measured in ME: `pea abs.l` **0**, `lea abs.l,An` **0**. (all 4 of ME's `lea d16(pc)` sit in the bundled libc (>= 0x005E96), not in compiled code.)

### The other `lea`: it is usually not an address computation at all

The most frequent `lea` in MWC output is **`lea N(a7),a7`** — `adjstack()`
(0x0071AA) popping call arguments:

    n in 1..8   ->  add.w #n,a7        n in -8..-1  ->  sub.w #-n,a7
    otherwise   ->  lea   n(a7),a7

25 of ME's 45 `lea`s are that. The remainder are the address-register goal
above: `lea d16(a6),An` (6 — `&local` into a pointer) and `lea d16(An),Am`
(9 — `p + const` into a pointer).

### When an argument is passed by address at all — `memarg()` (0x006966)

For a runtime helper the operand goes **by address** (the `l` name form,
§4b) when it is a memory reference of the expected type — `r->n_op == O_IND`,
or absolute memory (`n_mode & 0x08000000`) — and by value otherwise. A
by-address operand is then `&r`, which lands in the rules above: `pea` for
a frame slot (`pea 8(a6)` before `jsr ilcmp` in `FACTOR.s`), `move.l #sym`
for a static. So the `l`/`r` letter in `ilcmp`/`drdiv` and the
`pea`-vs-`move.l` in front of it are the same decision seen twice.

### Recognition rules

* `pea d16(a6)` ⇒ `&local` or `&param` as a call argument — or a `double`
  going to a float helper by address.
* `pea d16(An)` ⇒ `&p->member` / `&a[const]` as an argument, base already in
  a register.
* `move.l #sym,-(a7)` ⇒ the address of a static, an array, or a string. It
  is **not** a value being passed; MWC never `pea`s a static.
* `lea N(a7),a7` ⇒ popping N > 8 bytes of arguments. Not an address.
* `lea d16(a6),An` / `lea d16(An),Am` ⇒ the *same* expressions as the two
  `pea` rows, assigned to a pointer variable or used as a base.
* `lea d16(pc),An` ⇒ hand-written library assembly; cc1 has no pc-relative
  form.

## 4g. `bra` or `jmp` — cc1 never chooses; cc2's `relax()` and `doswitch` do

Three separate sources, and only one of them ever turns a `bra` into a `jmp`.

### 1. cc1: every transfer to a label is `bra`, and `jmp` has exactly one job

`emitjump()` (0x004FE4) emits machine opcode **0x61, `bra` to a label**, for
every unconditional transfer cc0 lowered — `goto`, `break`, `continue`, loop
back-edges, the `if`/`else` skip, the `switch`'s jump to its dispatch. cc1
**never** emits a `jmp` to a label.

Opcode **0x62, `jmp <ea>`**, is emitted at exactly two sites, both in
`doswitch()` (0x005467, 0x005498): the **`jmp (a0)`** that dispatches a
`switch` through its table, in both the dense jump-table and the sparse
`dbeq`-search forms. Measured in ME: all 7 `jmp (An)` in compiled code are
preceded by `movea.l (a0),a0`, the table fetch. **`jmp (An)` in MWC output
is a `switch`, always.**

### 2. cc2: `relax()` widens, and a `bra` that cannot reach becomes a `jmp`

Branch width lives in `n_nops` on an `NT_JUMP`: **0** = 8-bit (`bra.s`),
**1** = 16-bit (`bra.w`), **2** = long. `relax()` (0x001CAE) is a fixpoint
that only ever widens:

    d = target - (n_addr + 2)                   /* Bcc is PC+2 relative */
    same segment:   |d| > 127   -> width 1      (+2 bytes)
                    |d| > 32767 -> width 2      (bra: +4, conditional: +6)
    cross-segment:  width 2, immediately
    then sdibump() every later node in that segment by the growth,
    and repeat until nothing changes.

Width 2 is emitted by `encode()` (0x00206E) as

    bra      ->  jmp abs.l                       (6 bytes)
    b<cc>    ->  b<!cc>.s *+8 ; jmp abs.l        (8 bytes)

with the condition reversed **arithmetically** — `w ^= 0x0100` on the
instruction word, since 68000 condition pairs differ in bit 8 — because
`revcc()`'s only caller is the jump-over-jump fold in `jumps()`.

So **`bra.s` vs `bra.w` is decided here, not by the assembler** (`as` does no
relaxation at all — `AS/optimizations.md`), and a `bra.w` means the 8-bit
form did not reach at the final layout.

**Two things worth knowing about the long form:**

* **No compiled function in the eleven binaries ever needed it.** Every
  `jmp abs.l` present — 6 per binary, 4 in ME — is a hand-written libc thunk
  (`lea.l x(pc),a0 / jmp y.l`), in the bundled libc, not compiled code. The
  width-2 arm is reachable (a function over 32 KB, or any cross-segment
  branch) but has no instance in MWC's own output.
* **The dump mode gets it backwards.** `putrecord()` (the cc3 `-S` path)
  emits the far conditional as `b<cc>.s Lnext / jmp target / Lnext:` with
  `op + 0x23` — the *same* condition, not the reversal — so it branches
  around the `jmp` when the condition is TRUE. `CC2/cc2.c` FINDING L1. The
  object is right; **a relaxed conditional in a cc3 dump shows the wrong
  sense.**

### 3. as: no relaxation, no rescue

`as` assembles `bra`/`bcc` as 16-bit always and `.s` as 8-bit always, and
diagnoses out-of-range rather than growing. So on the `-S` → `as` path a
branch that needs 32 bits is an assembly error, and a `bra.w` in `.s`
output is whatever cc3 printed for cc2's width, unchanged.

### Recognition rules

* `jmp (An)` ⇒ a `switch` dispatch; the preceding `movea.l (a0),a0` is the
  table fetch, and the `bra` after the `jmp` is the stranded arm-4b jump
  (`GUIDE.md` §4).
* `jmp abs.l` in compiled code ⇒ a branch that could not reach — far or
  cross-segment. Not seen in any of the eleven binaries.
* `b<cc>.s *+8` immediately followed by `jmp abs.l` ⇒ one relaxed conditional
  with the sense **inverted** by cc2; read the `jmp`'s target as the branch's
  real target and the `bcc` as its negation.
* `bra.b`/`bra.w` ⇒ cc2's `relax()`, by reach alone. `bra.w` where `.s`
  would have reached does not occur from the object path.
* ME, for scale: `bra.b` 417, `bra.w` 81, `bcc.b` 981, `bcc.w` 59, width-2
  in compiled code 0.

## 4h. `movem.l` or `move.l` — MWC never saves a register with `move.l`

`movem.l` is not a rule's output at all. It is synthesised by **cc2** from
cc1's tag-10 record `{frame size, register mask}`, in exactly two places, and
the rule is short: **if the mask is non-zero, one `movem.l`, whatever the
count; if it is zero, nothing.** There is no single-register `move.l` form.

### The prologue and epilogue, verbatim from cc2

    link    a6,#-framesize            putword(0x4E56); putword(-framesize)
    [tst.w  $80(a7)]                  only if vflags4 & 0x01 — a stack probe
    movem.l <mask>,(a7)               if (framemask) putword(0x48D7)
      ...
    movem.l -framesize(a6),<mask>     if (framemask) putword(0x4CEE)
    unlk    a6                        0x4E5E
    rts                               0x4E75

Note **`(a7)`, not `-(a7)`**: the save area is already inside the frame.
`readframe()` (cc2) adds it — `framesize += 4` for every set mask bit — so the
`link` displacement is cc1's `maxframe` (the autos) plus 4 × the number of
saved registers, the registers sit at the *bottom* of the frame, and the
epilogue restores from `-framesize(a6)`, which is the same address `(a7)` had
after the `link`. `putnode` in cc1 itself: two registers, no autos,
`link a6,#-8 / movem.l d7/a5,(a7)` … `movem.l -8(a6),d7/a5`.

### Measured, ME's 149 compiled functions

| registers saved | functions | most common masks |
|---|---|---|
| 0 | 41 | *(no `movem` at all)* |
| **1** | **31** | **`d7`** (25), `a5` (6) — still `movem.l`, never `move.l` |
| 2 | 24 | `d7/a5` (17) |
| 3 | 24 | `d6-d7/a5` (9), `d7/a4-a5` (7) |
| 4–7 | 26 | up to `d5-d7/a3-a5` |

Every `move.l …,-(a7)` that follows a `link` is an argument push, not a save.

### What goes into the mask, and why it is `d7` first

`doepilog()` (cc1) emits `savedregs & 0x38F8` — bits for **d3–d7 and a3–a5**.
That is the callee-saved set: d0–d2 and a0–a2 are scratch, a6 the frame
pointer, a7 the stack; `pickreg` stops at index 2 and never touches a6/a7.
Two things feed `savedregs`:

* **`register` variables**, allocated by **cc0** (`allocreg`, 0x00029A) from
  the *top* of each pool — `a5, a4, a3` for pointers, `d7, d6, d5, d4, d3`
  for scalars — and reported in the tag-10 mask cc1 ORs in (`doframe`).
* **cc1's own temporaries**, from `pickreg` scanning `regtab` index 16 down
  to 2 — `fpac, d0, d1, d2, d3 …` and `a0, a1, a2, a3 …` — i.e. from the
  *scratch* end upward; every node's `n_flags` is ORed into `savedregs`, so
  a temporary enters the mask only if allocation climbed into d3+/a3+.

Hence the two pools are consumed **from both ends** (the DB range-C finding,
here stated by both compilers): `d7` is the first `register` variable, `d3`
the last temporary to become callee-saved. A mask of exactly `d7` means one
scalar register variable and no temporaries that survived a call; `d7/a5`
means one scalar and one pointer register variable.

### Recognition rules

* `movem.l <list>,(a7)` after `link` ⇒ the callee-saved registers this
  function touches; count them and add 4 each to get the autos' size from the
  `link` displacement.
* `link` with no `movem` ⇒ a function that uses only d0–d2/a0–a2 — 41 of
  ME's 149.
* Registers named from the **top** (`d7`, `a5`) ⇒ `register` declarations in
  the source, in declaration order; from the **bottom** (`d3`, `a3`) ⇒ cc1
  temporaries that had to live across a call.
* `move.l dN,-(a7)` is **never** a register save; it is a pushed argument or
  value.
* `tst.w $80(a7)` right after `link` ⇒ the compilation used the stack-probe
  variant bit; not a source construct.

## 4i. `jsr` or `bsr` — there is no `bsr`

**MWC never emits `bsr`.** Measured across all eleven binaries: **0 `bsr`
against 6,517 `jsr`**, and 0 in cc3's `-S` output. `bsr` is index 99 in the
shared opcode table — it is there because the table is one numbering shared
with cc3 and `as` — but nothing in cc1 or cc2 produces it, and `relax()`
widens only `NT_JUMP` nodes (branches), never calls.

### What cc1 emits — `outcall()`, 0x007002, two conventions

**Native** (every ordinary C call): arguments pushed **right to left**, then
`putcallop()` — tag 12, opcode **0x64 `jsr`** with the callee as its single
operand — then the **caller** pops the argument area with `adjstack()`
(`addq`/`subq` up to 8 bytes, `lea N(a7),a7` beyond).

**Alien** (only under the `-VALIEN` variant bit, and only for a symbol in
segment 8): room for the result is reserved on the stack *first*, arguments
go **left to right**, the call is opcode **0x74**, the **callee** pops, and
the result is fetched with `move.w/.l (a7)+,d0` (`emit_ww(0x21/0x23, 0x1F)`).
A Pascal/GEM convention, with the symbol renamed by `alienname()` (it drops
the last character). Not seen in any of the eleven binaries; mentioned so a
`move (a7)+,d0` after a call is recognisable if it ever is.

### What cc2 encodes — `jsr <ea>`, and the `<ea>` is the whole story

`encode()` class 14 (0x002724) covers `jmp`, `jsr` and `pea` together: it
checks the operand is a control-addressing mode (`eatab[ea] & 0x40`) and
emits it. So the form of the call is just the form `genadr()` gave the
callee:

| callee | operand | code |
|---|---|---|
| a named function | symbol | **`jsr abs.l`** (0x4EB9) + a relocation record |
| a function pointer | register | **`jsr (An)`** (0x4E90), preceded by the `movea.l` that loaded it |

Census: `jsr d16(An)` **0** and `jsr d16(pc)` **0** in all eleven — cc1 never
builds a displaced or pc-relative callee, because `fixleaf()` (0x002AD8)
forces anything not directly callable (`n_mode & 0x0C004000` clear) into a
register first.

ME's 51 compiled `jsr (An)` are all `movea.l <static>,a0 / jsr (a0)` — calls
through the `term` vector of function pointers — which is the shape to expect
for any `(*fp)()`.

### Why it matters for reading and for matching

* **Every call is absolute**, so every call carries a 7-byte external
  relocation in the object and is resolved by `ld` — which is exactly the
  "2 bytes of slack per resolved external" in `LD/optimizations.md`. A
  function with *n* calls contributes 2*n* bytes to that tail.
* **Every call is 6 bytes** (`4EB9` + long), never 4 (`bsr.w`) or 2 (`bsr.s`).
  Branch-distance reasoning that works for `bra` does not apply to calls.
* A `bsr` in a binary that is otherwise MWC output ⇒ hand-written assembly
  (`as` accepts it) or a different compiler. None of MWC's own libc thunks use
  it either — they are `jmp abs.l`.

### Recognition rules

* `jsr abs.l` ⇒ a direct call to a named function; the name is in the
  relocation, not the code.
* `movea.l …,aN / jsr (aN)` ⇒ a call through a function pointer.
* `jsr` followed by `addq #n,a7` (n ≤ 8) or `lea n(a7),a7` ⇒ the argument
  pop; n is the pushed byte count. `jsr` followed by neither ⇒ a call with no
  arguments.
* `jsr` followed by `move (a7)+,d0` ⇒ the alien convention (`-VALIEN`).
* `bsr` ⇒ not cc1/cc2 output.

## 4j. `addq` or `add` — cc2's rewrite, after cc1 has put the sign back

`addq` is not a rule's output. cc1 emits **one** opcode for every add and
one for every subtract, and cc2's `encode()` rewrites it by arithmetic on
the opcode number. But the sign of the constant is decided in cc1, by a pass
that undoes §4a's canonicalisation, and that is what makes `subq` appear.

### 1. cc1 emits `add` / `sub`, never the quick form

Every `+ - += -= ++ --` rule ends in `OPC0`/`OPC1`, and `opcodetab` rows 0
and 1 are `00 00` / `0C 00` — plain `add` and `sub`. Scanned across all 499
rules, the quick opcodes (9–11, 21–23) occur in exactly **one**: the
struct-copy byte loop in `=` rule 0 (`addq #1` on both pointers, `dbf`).
`adjstack()` pushes opcode 0 or 0x0C by hand (0x0071C4 `clr.w -(a7)`,
0x0071EA `moveq #$C`). So a `+ 3` reaches cc2 as `add #3`.

### 2. `pass2` restores `x − c` — so cc2 never sees a negative immediate

§4a showed `simpl` rewriting `x − c` into `x + (−c)` (0x000F30) so that
`flatten` can re-associate. After `simpl` returns, `simplify()` runs
`walk(p, pass2)`, and **`pass2` (0x00118A) is the exact mirror**:

    if (op is O_ADD or O_ADDA) and right is a signed L_ICON < 0:
        p->n_op++;                     /*  +  -> -,   +=  -> -=  */
        negate the constant; prepass(r);

So `x − 3` leaves cc1 as `sub #3`, not `add #−3`. Measured in ME: **0 `addi`
with a negative immediate**, and its 74 `subq`s are mostly
`move.w x,dN / subq #n,dN` — `y = x − n`. `FACTOR.s` shows the same from the
other side: `c − '0'` prints as `subi $48` (decimal 48), a `sub` with a
*positive* constant. Unsigned constants are left alone by both rewrites.

### 3. cc2 rewrites the form — `+3` then `+6`

`encode()` (class 1, 0x002222) sends an immediate source to **`+3`**
(`add` → `addi`), then class 2 (0x00232C) decides:

    if not cmpi, and the operand is not a label or symbol address,
       and 1 <= v <= 8            ->  +6  : addi -> addq   (class 4)
    else if destination is An     ->  +3  : addi -> adda
    else                                     addi / subi

Note the order: the quick check comes *first*, so `add #4,a7` becomes
`addq.w #4,a7` even though the destination is an address register (class 4
refuses only the `.b` form with an `An`). `cmpi` is excluded — there is no
`cmpq`. `moveq` is the opposite case: cc1's rules choose it directly (mode
classes 21/22, `−128..127`) and cc2's class 16 has **no** `move` → `moveq`
rewrite.

### 4. The census, and where the `addq`s actually are

ME, compiled code: `addq` **462**, `adda` 92, `subq` 74, `add` 71, `sub` 28,
`addi` 15, `subi` 10 — and every `addi`/`subi` immediate is > 8 (48, 15, 12,
256, 64, …): the rewrite never misses. Of the 462 `addq`s, **332 have `a7` as
destination**: they are `adjstack` popping ≤ 8 bytes of arguments after a
call. 81 are on data registers, 36 on memory, 13 on other `An`.

### The `cc -S` output is cc2's, not cc1's — a correction

cc3's `doinstr()` prints `itab[opcode].i_name` **verbatim**; it rewrites
nothing. Yet `cc -S` output prints `addq $8,a7` where `adjstack` emitted
opcode 0. The only way that opcode reaches cc3 as 9 is through cc2's
`encode()`, whose `retry` loop rewrites `n->n_attr` **in place** during
`layout()`'s sizing pass — before `putrecord()` dumps the node in pass 1. So
**`cc -S` runs cc2 in dump mode (`D23402000000`, `vflags1 & 0x02` at 0x7D46)
and cc3 prints cc2's output** — post-peephole, post-relaxation, post-rewrite.

**Proof from the sample `.s` files themselves:** they contain labels
`L20001`, `L20002`, … (`T3A.s`, `T8B.s`, `FACTOR.s` and six others). Those are
minted by cc2's `newlabel()` = `++codelimit` from 20000
(`CC2/relocating-arms.md`), so their presence in `cc -S` output is direct
evidence cc2 ran on the stream cc3 printed. (`T.s`'s `jmp (a0)` is followed by
a case label rather than a stranded `bra` only because it is the *sparse*
`dbeq`-search dispatch, whose default comes from the sentinel — the stranded
`bra` is the *dense* jump-table form's signature, §4g.) To see cc1's output,
run cc3 on cc1's file directly, as the Bard's Tale session did to dump cc2's
*input*. `CC3/optimizations.md` and GUIDE §3a said "viewer for cc1's output";
corrected.

### Recognition rules

* `addq`/`subq #n` ⇒ the immediate was 1..8, and it was written that way
  (or as `−n` with a binary minus — `pass2` made them identical). `addi`/
  `subi` ⇒ the immediate was > 8. A **negative** immediate on an `addi` does
  not occur.
* `addq #n,a7` after a `jsr` ⇒ argument pop of n ≤ 8 bytes; `lea n(a7),a7`
  ⇒ more than 8.
* `subq #n` vs `addq #n` tells you the sign the *source* used after
  normalisation — `x − 3`, `x -= 3` and `x + (−3)` are indistinguishable.
* `moveq` ⇒ cc1 chose it (a constant in −128..127 into a data register);
  `move #imm` to a data register with a small constant does not occur.

## 4k. `clr` or `moveq #0` — MWC never writes `moveq #0`

Measured across ME's compiled code: **276 `clr`, 0 `moveq #0`** (and 0 in the
samples). Every `moveq` in the output loads a *non-zero* constant. Zeroing is
always `clr`, and the reason is first-fit rule order.

### The two rules, and why `clr` always wins for zero

In the shared wrapper block (truth `0x49`, value `0x4A`, `Cast`, `Conversion`
— one 73-rule block), the register-load rules for a constant are, in order:

    r7   lmode 18 (0x40 const-0 | 0x10 hard)   SZSELF clr NREG1      -> clr.X dN
    r8   lmode 18                              SZSELF clr NREG1
    r9   lmode 21 (0x400 -128..127 | 0x10)     moveq LEFT NREG1      -> moveq #n
    r10  lmode 22 (0x10000000 byte>=0 | 0x10)  moveq LEFT NREG1

The constant **0** satisfies *both* the `clr` requirement (mode bit 0x40,
"constant 0", set by `prepass`) and the `moveq` requirement (0 is in −128..127
and ≥ 0). Because r7/r8 precede r9/r10 and `matchtree()` is **first-fit**
(`CC1/pattern-table.md`), a zero constant matches the `clr` rule first and
never reaches `moveq`. `SZSELF` gives the width, so it is `clr.b/.w/.l` by the
node's type. That is the whole mechanism — no special case for zero anywhere;
it falls out of rule ordering plus the fact that `clr` needs a *tighter*
constant class than `moveq` and is listed first.

### To memory, `clr` is the only option

`clr` addresses memory directly; `moveq` cannot. So `x = 0` for a memory `x`
is **`clr.X x`** (155 of ME's 276 `clr`s are to memory or the stack), a
push of a zero `int` argument is **`clr.w −(a7)`**, and only the
register-destination case ever had a choice to make — which, per above, also
goes to `clr`. The `=` assignment rules confirm it: their `moveq` arms
(r48–r55) all take `RIGHT` (a non-zero source constant) into a register, never
a zero.

### Note the flags are equivalent, so this costs nothing

Both `clr` and `moveq #0` set Z=1, N=0, V=0, C=0, so choosing `clr` loses no
condition-code behaviour. (The 68000's `clr` does a dummy *read* of its
destination first — a hardware quirk that matters only for read-sensitive
memory-mapped I/O, never for RAM or a register.)

### Recognition rules

* `clr.X dN` ⇒ a zero written to a register — MWC's form, **not** `moveq #0`.
* `clr.X <mem>` ⇒ `x = 0` to memory; `clr.w −(a7)` ⇒ a zero `int` argument
  pushed.
* `moveq #n` ⇒ a **non-zero** constant in −128..127 loaded into a data
  register; a small non-zero initializer or `x = n`.
* `moveq #0` ⇒ **not cc1 output** — hand-written assembly or another compiler.
* `move.w #0,…` / `move.l #0,…` ⇒ also not cc1: a zero never takes the general
  immediate move either, the `clr` rule outranks it too.

## 4l. Which `Bcc` — and where the signed/unsigned split is made

The ten comparison operators map one-to-one to ten `Bcc`s, and the choice is
`opcodetab[op − 0x14][0]` again (§4e/§4j) — but the *signed vs unsigned* half
of it is decided in **cc0**, not cc1.

### cc0 picks the signed or unsigned operator

`binop()` at 0x0037E2: `if (CV_UNSIGN && O_GT <= op <= O_LT) op += 4`, turning
the four ordered relationals into their unsigned twins when either operand
promoted to unsigned (`CC0/integer-promotion.md`):

    >  ->  +>      >=  ->  +>=      <=  ->  +<=      <  ->  +<

`==` and `!=` are unaffected — equality has no signedness. So by the time cc1
sees the tree, the operator already *is* signed or unsigned, and cc1 only
looks it up.

### cc1 maps operator → `Bcc`

`emit()` hands `macro()` a goal of `cmp − 0x1B` (§4e), and `CMPOP0`
(`putbyte(12); putbyte(opcodetab[goal+7][0])`) emits the branch. The table:

| operator | `Bcc` | | operator | `Bcc` |
|---|---|---|---|---|
| `==` | `beq` | | `+>` (unsigned `>`) | `bhi` |
| `!=` | `bne` | | `+>=` (unsigned `>=`) | `bhs` |
| `>` (signed) | `bgt` | | `+<=` (unsigned `<=`) | `bls` |
| `>=` (signed) | `bge` | | `+<` (unsigned `<`) | `blo` |
| `<=` (signed) | `ble` | | | |
| `<` (signed) | `blt` | | | |

### Two involutions cc1 applies to the operator first

* **`negcmp[]` (DATA 0x00D25E)** inverts the *sense* — used when `emit()`'s
  `sense` is false (`if (!cond)`, the false-branch of `if`/`while`): `beq↔bne`,
  `bge↔blt`, `bgt↔ble`, `bhi↔bls`, `bhs↔blo`. It is the value-level twin of
  cc2's `revcc` (which flips the *encoded* condition; `revcc`'s only caller is
  the jump-over-jump fold — §4g).
* **`swapcmp[]` (DATA 0x00D254)** swaps the *operands* — used by `commute()`
  when the constant or the addressable side has to move left: `>↔<`,
  `>=↔<=`, `bhi↔blo`, `bhs↔bls`. Sense preserved, operands reversed.

### Recognition rules

* `bgt`/`bge`/`ble`/`blt` ⇒ a **signed** comparison; `bhi`/`bhs`/`bls`/`blo`
  ⇒ an **unsigned** one (an `unsigned`/pointer operand, or an `unsigned char`
  — §4a). `beq`/`bne` say nothing about signedness.
* The branch you see is the *inverse* of the source test: cc0 jumps around the
  inline then-arm on the condition being **false** (§9), so `if (a > b)`
  emits `ble` (skip when not-greater). Read the Bcc, negate it, and that is
  the source condition.
* `bcc`/`bcs` are `bhs`/`blo` under other names — a carry test from an
  unsigned comparison or an add/subtract, never a signed `<`.

## 4m. The `-I` and `-A` forms — one rewrite, six families

`addi`, `subi`, `cmpi`, `andi`, `ori`, `eori` (the `-I` immediate forms) and
`adda`, `suba`, `cmpa`, `movea` (the `-A` address-register forms) are **never
emitted by cc1**. cc1 emits the base opcode (`add`, `and`, `cmp`, `move` …);
cc2's `encode()` rewrites it by arithmetic on the opcode number — the same
`+3`/`+6` machine documented for `add` in §4j, here stated once for all of
them.

    +3   source operand is #imm     ->  the -I form   (add -> addi, and -> andi)
    +6   destination is an An        ->  the -A form   (add -> adda, move -> movea)

The grid is laid out so those offsets land on the right opcode
(`opcode-space.md`): each family occupies consecutive `{word,byte,long}`
triples with the base, `-I` and `-A` forms three apart. `encode()`'s class
arms apply the rewrite (`class 1` → +3/+6, `class 16` `move` → +6 for `movea`,
`class 2` `addi` → +6 for `addq` when 1..8, §4j). The seven table holes are
the forms the 68000 lacks (`adda.b`, `suba.b`, no `cmpi`-to-quick since there
is no `cmpq`).

### What that means in ME's numbers

| base (cc1 emits) | `-I` (imm) | `-A` (→An) |
|---|---|---|
| `move` 1724 | — | **`movea` 858** |
| `cmp` 154 | `cmpi` 193 | `cmpa` 40 |
| `add` 71 | `addi` 15 | `adda` 92 |
| `sub` 28 | `subi` 10 | `suba` 6 |
| `and` 0 | `andi` 60 | — |
| `or` 1 | `ori` 59 | — |
| `eor` 0 | `eori` 4 | — |

Two things worth reading off it:

* **`movea` is the most common `-A` rewrite by far** (858) — every load or
  computation of a pointer or `long` into an address register. A bare `move`
  to an `An` never appears; it is always `movea`.
* **`and`/`or`/`eor` almost never appear in base form** (0/1/0) — their
  `-I` forms dominate (`andi` 60, `ori` 59), because C's bitwise operators are
  overwhelmingly used with a *constant* mask, and most of those come from
  bit-field access (`dofield`, cc1) rather than source `&`/`|`. A base
  `and`/`or` between two variables is rare.

### Recognition rules

* `addi`/`subi`/`cmpi`/`andi`/`ori`/`eori` ⇒ the second operand was an
  immediate constant; the base operator was `+`/`−`/comparison/`&`/`|`/`^`.
  `cmpi #0` never occurs (§4e — it is `tst`).
* `adda`/`suba`/`cmpa`/`movea` ⇒ the destination (or, for `cmp`, the compared
  register) is an **address register** — pointer arithmetic, a pointer load,
  or a pointer comparison.
* `andi`/`ori` on a value just loaded ⇒ very likely bit-field extraction or
  insertion, not a source `&`/`|`.
* None of the ten is a cc1 rule; all are cc2 rewrites of a base opcode, so
  their presence tells you the *operand form*, never a source-level choice.

## 4n. `swap` or a rotate — MWC never emits a rotate

**MWC emits no `rol` or `ror` at all, and no `roxl`/`roxr` from compiled
code.** C has no rotate operator, cc1 recognises no rotate idiom, and the
numbers bear it out: across all eleven binaries, **every** `rol`/`ror`/`roxl`/
`roxr` is in the **hand-written libc** — 0 in any compiled function. `swap`,
by contrast, is a genuine cc1 idiom with three specific sources.

### `rol`/`ror` do not even have an opcode

cc1's intermediate opcode space has a five-mnemonic shift block —
`lsl asr lsr roxl roxr` (indices 60–74), no `rol`/`ror` slot anywhere. And
**no cc1 rule emits `roxl`/`roxr` either** (scanned all 499: zero). So the
rotates that appear in the binaries were assembled by `as` from library
source, not generated:

* `ror.w #8` / `rol.w #8` — the byte-order swap in libc's PDP-11 long-order
  conversion (one routine per binary that does it).
* `roxr.l #1` / `roxl.l #1` on `d2`/`d0` — the shift-through-carry in libc's
  64-bit divide/multiply helper, at exactly one site per binary.

A `rol`/`ror`/`roxl`/`roxr` in a disassembly is therefore a **libc marker**,
not compiled C.

### `swap` comes from three idioms, all in cc1's rules

`swap` (opcode 0x72 = index 114) exchanges a data register's two 16-bit
halves. cc1's rules emit it for:

1. **Unsigned 16→32 zero-extension** — `swap dN / clr.w dN / swap dN` clears
   the high half (§4d). The register-source zero-extend.
2. **The remainder of `%` / `%=`** — `divs`/`divu` leave the remainder in the
   high word, so `%` is the divide followed by `swap dN` to bring it down
   (§4b). All 3 of ME's compiled `swap`s are this.
3. **A widened `unsigned short` before a shift** — the `swap/clr.w/swap`
   zero-extend inside the widening shift rules (§4a).

So a bare `swap` is never a rotation of data — it is one of these three
mechanical steps, and *which* one is set by its neighbours: `clr.w` beside it
⇒ zero-extension; a `divs`/`divu` before it ⇒ a remainder.

### Recognition rules

* `rol`/`ror`/`roxl`/`roxr` ⇒ **hand-written libc**, never compiled C — a
  reliable marker of the library boundary.
* `swap` next to `clr.w` (as `swap/clr.w/swap`) ⇒ an **unsigned** value
  widened 16→32 in a data register.
* `swap` right after `divs`/`divu` ⇒ the **remainder** of `%`/`%=` being
  fetched from the high word.
* `swap` alone is never a `<<16`/`>>16` the source asked for; MWC would use
  `lsl`/`lsr` (or `ext.l`/`clr.w`) for those. It is always halves-exchange in
  service of one of the three idioms above.

## 4o. A zero test used as a VALUE — there is no `Scc`, so it branches

§4e is the *branch* context (`if (x)`, `while (p)` — goal 9). This is the
other half: a comparison, `!`, `&&` or `||` used as a **value** — `y = a < b`,
`return x != 0`, `f(!p)`, `n = (c && d)`. The 68000 has `Scc` (set a byte to
0/−1 on a condition), the natural branchless way to materialise a boolean —
but **MWC never uses it.** Verified three ways: cc3's full 137-entry `itab`
has no `Scc` mnemonic (its only `s`-instructions are the `sub` family and
`swap`), cc2's `optab` has no `Scc` word, no cc1 rule emits one, and **there
are zero `Scc` instructions in any of the eleven binaries — not even the
hand-written libc**. So a boolean cannot be materialised branchlessly on this
toolchain; it goes through a `?:`.

### `notnode` turns the boolean into `cond ? 1 : 0`

`simpl` at three arms — `O_NOT` (0x000B68), `O_ANDAND`/`O_OROR` (0x000C6E),
and the ten comparisons (0x000FA8) — when the goal is **not** 9, calls
`notnode` (0x001102):

    p = mknode(O_QUEST, cond, S16, 0);      /* cond ? 1 : 0 */
    p->n_right = mkcolon(iconst(1), iconst(0));

and re-simplifies. So `!x` becomes `x ? 1 : 0`, `a < b` becomes
`(a < b) ? 1 : 0`, both S16. The condition inside is then emitted in
**branch context** — reusing all of §4e (a zero test is `tst`, a non-zero
compare is `cmp`, the `Bcc` carries the sense/signedness, §4l).

### What it compiles to

    y = (x != 0);            tst.w   x
                             beq.b   L1        ; branch on the FALSE sense
                             moveq   #1, dY
                             bra.b   L2
                        L1:  clr.w   dY        ; the 0 arm is clr (§4k)
                        L2:

The two arms are exactly **load 1** and **load 0** — `moveq #1` / `clr` — and
the `clr` confirms §4k (never `moveq #0`). A store target works too: one of
ME's is `moveq #1,d0 / bra / clr.w $8e14.l`, the boolean going straight to a
memory variable. Five of these materialised booleans in ME's compiled code.

### How to tell it from an `if`

The shape `<cond-branch> / moveq #1 / bra / clr` looks like a two-arm `if`,
but the arms give it away: **an `if`'s arms are arbitrary code; a materialised
boolean's arms are precisely `moveq #1` and `clr` (load 1, load 0)** with a
tiny `bra` between them. If you see a conditional branch whose two
destinations do nothing but load 1 and 0 into the same register, the source
used a comparison/`!`/`&&`/`||` **as a value**, not as an `if` condition.

### Recognition rules

* `moveq #1,dN / bra.b / clr.X dN` (or `… / moveq #0`) around a short
  conditional branch ⇒ a **materialised boolean** — `y = a<b`, `return x!=0`,
  `!p` as a value. Not an `if`.
* The condition preceding it obeys §4e/§4l exactly: `tst` for a zero test,
  the `Bcc` inverted (cc0 branches on the false sense), signed vs unsigned
  from the operand.
* There is **no branchless boolean** anywhere in MWC output — `Scc` is
  absent from the tables, from every rule, and from all eleven binaries incl
  libc. A 0/1 value always costs a branch and two loads.
* `&&`/`||` as a value get the same treatment; as an `if` condition they are
  short-circuit branches (§4e, `emit()`'s `O_ANDAND`/`O_OROR` arm).

## 4p. A struct or array copy — a byte-by-byte `dbf` loop, always

`struct a = b`, passing a struct by value, or `return aStruct` is lowered by
`mkblkmove` (0x006442) into `(Ptb)&dst = (Ptb)&src` with `n_val` = the byte
size (`Ptb` = type 13, a "pointer-to-block"). The `=` rule 0 for a `Ptb` node
emits a **byte-by-byte** copy loop:

    move.w  #size, d0
    bra.b   L1              ; post-tested
L2: move.b  (src), (dst)
    addq    #1, src         ; addq #1 on BOTH pointers
    addq    #1, dst
L1: dbf     d0, L2

**It is always `move.b`, one byte at a time, regardless of size or
alignment.** There is no word/long copy for an even, aligned struct, and no
`movem` block move — a 100-byte struct assignment is a 100-iteration loop of
single-byte moves. So the cost of copying a struct is linear in its byte size
with a large constant, and the loop shape is identical for a 2-byte struct and
a 2000-byte one (only the `#size` immediate differs).

The two pointers advance with `addq #1` (not `(src)+`/`(dst)+` auto-increment
in the rule, though cc2 may fold the address form later). The loop is
post-tested: the initial `bra` jumps to the `dbf`, so a zero-size block copies
nothing.

### Recognition rules

* `move.w #N,d0 / bra / move.b …/ addq #1 …/ addq #1 …/ dbf d0` ⇒ a **struct
  or array copy** of N bytes — a `struct` assignment, by-value argument, or
  struct return. N is the `sizeof`.
* A struct copy is **never** `movem` or a word/long loop — if you see a
  register-block move or a `move.l` loop, it is not a MWC struct copy.
* The same shape with the size in a register rather than an immediate ⇒ a
  variable-length block (rare; MWC uses it for `Ptb` of computed size).

## 4q. A `switch` — three dispatch shapes, chosen by density

`doswitch` (0x00502A) picks one of three shapes from the (already
ascending-sorted, §cc0) case list. `lo`/`hi` are the lowest/highest keys,
`range = hi − lo`, `ncase` the count.

### 1. One or two cases — a compare chain (`ncase < 3`)

    tst.w   d0            ; or  cmp.w #v,d0  for a non-zero key
    beq     Lcase
    …                     ; one tst/cmp + beq per case
    bra     Ldefault

No table. `case 0` is `tst` (§4e). This is what a 1–2 case `switch` looks like
— indistinguishable from an `if`/`else if` chain, because it *is* one.

### 2. Dense keys — a jump table (`range > 0 && ncase*3 >= range`)

When the cases fill at least a third of their span:

    [sub.w #lo,d0]        ; normalise to 0-based (add.w if lo<0; omitted if lo==0)
    cmp.w  #range,d0
    bhi    Ldefault       ; unsigned range check (§4l)
    asl.w  #2,d0          ; x4 for long entries
    movea.w d0,a0
    adda.l #Ltab,a0
    movea.l (a0),a0
    jmp    (a0)
    Ltab: .long Lc0, Lc1, …   ; one entry per value in [lo..hi], holes -> default

The `asl #2 / movea / jmp (a0)` is the dense-switch signature. The table lives
in **segment 2 (`.shrd`, shared/read-only data)** — dispatch tables are pure
data.

### 3. Sparse keys — a `dbeq` linear search (otherwise)

    movea.l #Ltab,a0
    move.w  #ncase,d1
    bra.b   Lloop
Lback: addq.w #4,a0
Lloop: cmp.w  (a0)+,d0
    dbeq   d1,Lback       ; found (eq) or ran out (d1 -> -1)
    movea.l (a0),a0
    jmp    (a0)
    Ltab: .word v0 .long Lc0  .word v1 .long Lc1  …  .word v0 .long Ldefault

The `cmp (a0)+ / dbeq` loop is the sparse-switch signature. Note the **dead
sentinel**: one extra `{value, label}` pair duplicating the *lowest* key
(`cases[0]`) with the default label, so a run that falls off the end lands on
`{something, default}` — the pair whose target is `default`. (This sentinel is
the one whose relation to `getnode()` was settled in the `putnode` work; the
duplicated key is `cases[0]`, the lowest.)

### The decision, and what it tells you

    ncase < 3                     -> compare chain (shape 1)
    ncase*3 >= range (and range>0)-> jump table   (shape 2)
    otherwise                     -> dbeq search   (shape 3)

So **the shape reveals the case values' shape**: a jump table means the keys
were dense (≥ 1/3 fill) — consecutive or nearly so; a `dbeq` search means they
were sparse — scattered constants. Both put their table in `.shrd`, both end
in `jmp (a0)` (§4g), and the stranded `bra` after that `jmp` is cc2's arm-4b
relic (§4g). The keys are always ascending because cc0 sorts them, so the
table order is not the source order.

### Recognition rules

* `asl.w #2,d0 / movea / adda #tab / jmp (a0)` ⇒ a **dense** `switch` (a jump
  table); the case values are consecutive/near-consecutive from `lo`.
* `cmp.w (a0)+,d0 / dbeq d1,…/ jmp (a0)` ⇒ a **sparse** `switch` (a linear
  search); the values are scattered. The `{word,long}` table lists them
  ascending with a default sentinel.
* a short `tst`/`cmp #v` + `beq` chain ending in `bra` ⇒ a 1–2 case `switch`
  (or an `if` chain — they compile the same).
* the dispatch table is always in `.shrd`; its order is **ascending by key**,
  not source order.

## 4r. Constant folding is type-blind — unsigned constants fold as signed

Both constant folders — cc0's `fold()` (0x0041A2) and cc1's `foldconst()`
(0x00165E) — **compute in signed 32-bit `long` and never consult the
operands' signedness.** Neither takes a type/sign argument; each reads the
two constant values and applies one fixed operation:

    /  %  *   -> the SIGNED libc helpers  (cc0: ldiv_ lmod lmul at
                 0x0098AA/0x009924/0x0098EE; cc1: 0x0096D4 etc. — the divide
                 at 0x0096D4 negates both operands to |x| then corrects the
                 sign, which is a signed divide, not an unsigned one)
    >>       -> arithmetic (ASR): `lv >>= (short)rv`
    > >= <= < -> signed `long` comparison

**So a fully-constant subexpression that is unsigned in the source folds with
signed semantics for the seven sign-sensitive operators** `/ % >> > >= <= <`.
The others — `+ - * & | ^ << == !=` — give the same bits either way, so they
are unaffected. Worked examples (all fold at compile time):

| source constant expression | folds to | unsigned answer |
|---|---|---|
| `0x80000000UL / 2` | `0xC0000000` | `0x40000000` |
| `0x80000000UL >> 1` | `0xC0000000` | `0x40000000` |
| `0xFFFFFFFFUL % 10` | `0xFFFFFFFF` (−1) | `5` |
| `0xFFFFFFFFUL > 1` | `0` (false) | `1` (true) |

**Scope — narrow, and decidable without running anything.** The fold fires
only when *both* operands are constants (`grabnval` requires `N_ICON`/
`N_LCON`). A variable operand never folds; it goes through `cvttab` and gets
correct unsigned run-time code — `x / 2U` is a real `lsr`/`divu` (§4a/§4b),
`x > 0x80000000U` a real unsigned `bhi` (§4l). Only a constant-÷-constant (or
shift/compare) whose intended type is unsigned is wrong, and only in the top
half of the 32-bit range (16-bit unsigned constants are zero-extended by
`grabnval` first, so they fold correctly).

This was previously flagged "not tested on hardware / emulator-bound." It is
neither: the fold code is transcribed, the shift is literally `>>` on a signed
`long` (ASR), the comparisons are signed C, and the divide helper at 0x0096D4
provably sign-corrects. No branch on the unsigned-type flag exists in either
folder. Whether the original K&R front end *intended* value-preserving
constant folding is a separate question this does not answer; what the code
does is type-blind signed folding.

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
