# cc0's expression tree: first structural facts

Everything else known about CC0.PRG is its keyword table (`cc0tok.h`). This
file records the first facts about its **expression tree representation**,
found while looking for the conversion-insertion decision. It is a foothold,
not a map: the decision itself was **not** located.

## Node kinds 0x41 and 0x42 are wrappers

The intermediate stream carries two adjacent node kinds that cc3's dump prints
as **`Cast`** and **`Conversion`** — one opcode byte apart, 0x41 and 0x42.
Both are *wrappers*: they sit above the expression they convert.

Layout, from the accessors:

| Offset | Meaning |
|---|---|
| +0x00 | node kind (word) |
| +0x02 | type code (word) — the `U8`/`U16`/`U32` in the dump |
| +0x0C | the wrapped operand (pointer) |

## Two functions read off directly

**0x003A68 — see-through-wrappers zero test.** Walks down through any chain of
0x42 and 0x41 nodes via `+0x0C`, then asks whether what it reaches is a
constant zero: node kind 1 with a zero word at `+0x0C`, or node kind 2 with a
zero long. Returns 1 or 0.

Two useful facts fall out of it: kinds **1 and 2 are constants** (word-sized
and long-sized respectively, with the value inline at `+0x0C`), and cc0 has a
notion of "ignore conversions when asking what this really is".

**0x003AB6 — constructor for kind 0x42.** Stages a node in locals, writing the
kind word first and then copying three arguments in (a word and two longs)
from `+0x0C`, `+0x0E` and `+0x12` of its own frame.

## What was NOT found, and the honest scope

The open questions are what decides **zero-extend-at-load versus
extend-at-use** for an unsigned byte operand, and whether a shift's signedness
can come from anywhere other than the operand's type after conversion. The
first is the same decision that inserts the spurious `Conversion U16` in the
environment-sensitivity finding (see `../CC2/matching-mwc-output.md`).

Answering either means finding cc0's **usual-arithmetic-conversions** routine,
and that in turn means mapping cc0's type representation — the type codes, how
types are attached to nodes, and how two operand types are combined. That is a
survey of a 220-function parser, not a bounded read.

The question is narrow. The search space is not. Estimating otherwise was the
error in offering this read as "bounded".

## Field evidence bearing on it

Nineteen source spellings, measured on the authoritative build path, give a
**three-way** split and none of them is what the shipped program contains:

| Declaration | Expression | Result |
|---|---|---|
| unsigned byte | arithmetic conversion to long | zero-extend **at load**, unsigned shift |
| unsigned byte | explicit cast | zero-extend **at use**, signed shift |
| signed `char` | *any of four spellings* | **sign**-extend at load, signed shift |
| *(shipped program)* | — | zero-extend at load, **signed** shift |

The sharpest datum is the third row: under a **signed** declaration the
expression form stops mattering entirely. So the declaration's signedness
dominates the widening choice, and the arithmetic-conversion lever exists only
for unsigned operands.

Which means the program's combination — a zero-extending load with a signed
shift — is most likely a **latent inconsistency in cc0**, where the load
sequence and the shift's signedness are decided in different places. It is not
reachable from any source spelling tried, and a prediction that a signed
declaration would reach it was tested and **failed**.


## Qualification on "not reachable"

All nineteen spellings behind the table above compile under **both** MWC and a
modern compiler. None was K&R-only.

The original source demonstrably uses at least one construct that modern
compilers reject outright — a **cast used as an lvalue**, removed from GCC in
4.0 with no flag to restore it, and needed to reproduce a pointer-increment
fusion elsewhere in the same program. So the space searched here was the
**modern-compatible subset**, not the whole language cc0 accepts.

This site should therefore be recorded as **unreached, not unreachable**, until
old-form spellings have been tried. The same qualification applies to any
conclusion of the form "no source spelling reproduces this": what is normally
meant is "no spelling a present-day compiler also accepts", which is a much
weaker claim.

Where such a construct is needed, the workaround is a macro switched on
`__GNUC__` — MWC does not define it, so the preprocessor hands the old form to
cc0 and an equivalent to the checking compiler.

---
---

# Second pass: the type representation and the conversion decision

Appended, not rewritten — everything above stands, and this section says
where it was right, where it was incomplete, and what has now been read.
Confidence markers as in `../BRIEF.md`. Companion files: `cc0.c` (the
reconstruction) and `cc0-tables.md` (every table, with counts and index
expressions).

## Status of the questions the first pass left open

| Question | Now |
|---|---|
| cc0's type representation | **found and fully decoded** |
| the usual-arithmetic-conversions routine | **found**: `binop()`, TEXT 0x0030CC, driven by `cvttab[13][13]` at DATA 0x00AD96 |
| what decides widening-at-load vs widening-at-use | **answered**: `cvttab` bits 0x0100 / 0x0080, see below |
| whether a shift's signedness can come from anywhere but the operand's type | **answered: no.** Read at 0x003758 |
| the rest of the node kinds | mostly enumerated; kind 4 is still unaccounted for |

## Corrections to the first pass

**The node is 20 bytes, not "at least 13", and `+0x10` is a real field.**
`talloc(0x14)` at eighteen sites. Layout, from `wrap()` (0x003AEC),
`symnode()` (0x003B50) and `settype()` (0x003D74):

| Offset | Field | Notes |
|---|---|---|
| +0x00 | `e_op` | leaf kind (1..19) or operator code (>= 0x14) |
| +0x02 | `e_type` | cc0 type code; rewritten to the wire code at output time |
| +0x04 | `e_tlist` | derivation list (pointer/function/array layers), NULL for a plain scalar |
| +0x08 | `e_x` | tag block for an aggregate, aux otherwise |
| +0x0C | `e_left` | left child; **also** the inline value of a constant leaf |
| +0x10 | `e_right` | right child; **also** the symbol pointer of a leaf, **also** the pointer-arithmetic scale constant of a Conversion node |

So the first pass's "+0x0C = the wrapped operand" is right, and it is just
`e_left` — a Cast/Conversion node is a unary node like any other.

**`+0x02` is a *word* holding a byte-sized code.** `symnode()` copies it
from `SYM.s_type`, which is a `char` (0x003BA4: `move.b $5(a5),d0; ext.w
d0`). Same value, one is just widened.

**"Type code" needs qualifying.** The word at +0x02 is cc0's *internal*
type code while the tree is being built, and is **overwritten** with a
different encoding by `fixtree()` (0x0005D0) immediately before the node is
written out. The value cc3 prints as `U8`/`U16`/`U32` is the second
encoding, not the first. The first pass read the dump and therefore saw the
second; the conversion machinery uses the first. The two are related by
`wiretype[]` at DATA 0x00A7F2.

## The type representation [V]

A type is a **triple** `(short base, TLIST *chain, long x)`, carried
identically in a symbol (`s_type`, `s_tlist`, `s_x`) and in a node
(`e_type`, `e_tlist`, `e_x`), and always copied as a unit.

The 19 base codes, their sizes and their promotions are tabulated in
`cc0-tables.md` §1.1. The two facts that matter here:

* the codes are **ordered by machine width**: 1-2 are one byte, 3-6 are two,
  7-9 are four. `samesize()` (0x000712) is nothing but range tests over that
  ordering. `int` is **two bytes**.
* code **7 is "pointer"**, and `etype()` (0x003F2A) returns 7 for *any* node
  with a non-NULL `e_tlist`, whatever its base code. So the conversion table
  needs only 13 rows and 13 columns to cover the whole language: every
  pointer, decayed array and decayed function is row/column 7, and every
  struct, union and enum — complete or not — collapses to 13.

The chain cells are 8 bytes, `{next, kind, dim}`; kinds are
0 pointer, 1 function, 2 array, 3 **flexible array** (the MWC `[]`
extension). Three decay steps run on both operands at the top of `binop()`:
`unflex()` 0x0039DA rewrites kind 3 into kind 0 *in place*; `arraydecay()`
0x003EB4 turns kind 2 into an `&@` node over a pointer type; `funcdecay()`
0x003E60 does the same for kind 1. The left operand skips the function
decay for `&@` and `Call`.

## The conversion decision [V]

`binop(op, l, r)` at TEXT 0x0030CC, 2 318 bytes, the largest function in
cc0. Transcribed in `cc0.c`. The core is:

```
    lt  = etype(l);                    /* after decay */
    rt  = etype(r);                    /* 0 for a unary op -> set to lt */
    opf = opflags[op - 0x14];          /* DATA 0x00AD26 */
    ... operand legality checks, all from opf ...
    if ((folded = fold(op, l, r)))      return folded;
    cvt = cvttab[lt-1][rt-1];          /* DATA 0x00AD96 */
    if (samesize(op, lt, rt))  cvt &= ~0x11C0;
    template.e_op   = 0x42;            /* Conversion */
    template.e_type = cvt & 0x3F;
    if (cvt & 0x0600) { dom = (cvt & 0x0200) ? l : r;
                        template.<type,tlist,x> = dom-><type,tlist,x>;
                        if (cvt & 0x01C0)
                            template.e_right = mkicon(eltsize(dom)); }
    if (cvt & 0x0100)  l = wrap(l, &template);     /* convert the LEFT  */
    if (cvt & 0x0080)  r = wrap(r, &template);     /* convert the RIGHT */
```

**That is the whole answer to "where does the widening go".** It goes on the
operand, in the tree, in the front end, with the type the table gives. No
later pass chooses; cc1 and cc2 receive a tree that already says which
operand is widened and to what. The two bits are:

* **0x0100 — wrap the LEFT operand** (0x00373A)
* **0x0080 — wrap the RIGHT operand** (0x0037BE)

and 0x0040 is the same decision in an assignment context (0x003694), with
0x1000 selecting a `Cast` (0x41) instead of a `Conversion` (0x42)
(0x0036B0). Full bit layout in `cc0-tables.md` §2.1.

### It reproduces the field evidence

The three-way split measured empirically and tabulated above falls straight
out of the table. Take `x << n` with `n` an `int` (type 5):

| Declaration of `x` | `cvttab[lt][int]` | flags | what `binop` does |
|---|---|---|---|
| `char` (1) | 0x0105 | `L` | `Conversion int` on the left; result **int** → **signed** shift |
| `unsigned char` (2) | 0x0986 | `R L U` | `Conversion uint` on the left; result **uint** → **unsigned** shift |
| `(long)uc`, i.e. a `Cast` node, so `lt` = 8 | 0x00C8 | `A R` | left **not** wrapped — the widening stays inside the Cast, i.e. *at the point of use*; result **long** → signed shift |
| `uc` combined with a `long` operand, `lt` = 2, `rt` = 8 | 0x09C9 | `A R L U` | `Conversion ulong` on the left, i.e. widened *at the load*; result **ulong** → unsigned shift |

Those are, in order, rows 3, 1 and 2 of the field-evidence table above. The
first pass's measurements and this table agree exactly, which is the
strongest confirmation available that the reading is right.

### A shift's signedness cannot come from the count [V]

The second open question is answered flatly at 0x003758:

```
    if (op == '<<' || op == '>>') {
        if (!cvtok(int, rt))  r = mkconv(r, int, 0, 0, 0);
        template.<type,tlist,x> = l-><type,tlist,x>;   /* AFTER l was wrapped */
    }
```

The shift count is converted to `int` on its own and the result type is
re-read from the *left* operand after its own conversion. So a shift's
signedness is exactly the signedness of `cvt & 0x3F` for the pair
`(lefttype, counttype)` and nothing else. The count's type is invisible to
it.

### On "zero-extend at load with a signed shift"

The shipped program's combination is a zero-extending load with a signed
shift. Nothing in `cvttab` produces it directly: **there is no entry in the
table whose left type is unsigned (2, 4, 6, 9) and whose result type is
signed.** Verified by inspection of all 169 entries — the `uchar`, `ushort`,
`uint` and `ulong` rows yield only 6, 9 or 11.

What the table *does* allow is the third row above: a `Cast` to `long` over
an unsigned-char operand. That leaves cc0's output as
`Cast long ( <U8 load> )` — a signed 32-bit type wrapping an unsigned
8-bit leaf, with **no** Conversion node — and how that is loaded and shifted
is then cc2's business, not cc0's. So the first pass's guess that this is
"a latent inconsistency where the load sequence and the shift's signedness
are decided in different places" is now localised: cc0 decides the
signedness (from the Cast's type) and cc2 decides the load width (from the
leaf's type), and cc0 emits a node that carries both. That is consistent
with the first pass's measurement that an explicit cast moves the widening
"to the point of use".

This is **not** a claim that the shipped site is reachable — the first
pass's "unreached, not unreachable" qualification stands, and testing it
means dumping cc1's output for a `(long)` cast over an unsigned char
member, which cc3's dump mode can do.

### A second, checkable prediction

`samesize()` can only cancel a conversion for `=`, `Cast` and the ten
comparisons, and even then only when both types are in the two-byte class
3..6 or the four-byte class 7..9. **The one-byte types 1 and 2 are never in
any class.** So:

* `int i; unsigned u; i |= u;` — `cvttab[int][uint]` = 0x0946, `CV_CVTL`, but
  `|=` is not one of the three operators `samesize()` handles, so a
  `Conversion uint` is emitted around `i`, widening nothing;
* `unsigned char uc; unsigned u; uc |= u;` — `cvttab[uchar][uint]` = 0x0946,
  `CV_ASGCVT` set, and `samesize()` cannot cancel it because type 2 is not
  in 3..6, so a `Conversion U16` is emitted around an operand that already
  *is* `U16`.

The second is the shape of the spurious `Conversion U16` recorded in
`../CC2/matching-mwc-output.md`. Both are one `cc3 D23400000000` dump away
from being confirmed or refuted.

## Node kinds

`e_op` is one number space shared by leaves and operators; the test used
throughout is literally `e_op >= 0x14` (0x0006A0, 0x003266).

**Operators are cc3's `opname[]` index + 0x14** [V], established by decoding
the 45-arm constant folder (jump table DATA 0x00A45E, index `op - 0x14`,
bound `cmpi.w #$2c`), whose arms appear in exactly cc3's order: add, sub,
mul, div, mod, and, or, xor, lsl, asr, ten unfoldable assignment ops, then
`== != > >= <= <` in that order, four unfoldable unsigned comparisons, then
neg, complement, logical-not, then `&& ||`. Hence:

`0x14 +` `0x15 -` `0x16 *` `0x17 /` `0x18 %` `0x19 &` `0x1A |` `0x1B ^`
`0x1C <<` `0x1D >>` · `0x1E..0x27` the ten compound assignments ·
`0x28 ==` `0x29 !=` `0x2A >` `0x2B >=` `0x2C <=` `0x2D <` ·
`0x2E +>` `0x2F +>=` `0x30 +<=` `0x31 +<` (unsigned comparisons) ·
`0x32 *@` deref · `0x33 &@` address-of · `0x34 -@` · `0x35 ~@` · `0x36 !@` ·
`0x37 ?` `0x38 :` · `0x39 ++@` `0x3A --@` `0x3B @++` `0x3C @--` ·
`0x3D ,` `0x3E Call` `0x3F &&` `0x40 ||` ·
**`0x41 Cast` `0x42 Conversion` `0x43 Field`.**

So the first pass's "0x41 and 0x42, one opcode byte apart, printed as Cast
and Conversion" is explained: they are not special node kinds at all, they
are ordinary operator codes that happen to be the last three in cc3's
table. `0x43 Field` is confirmed independently by
`"cannot apply unary '&' to a bit field"`, which tests `e_op == 0x43`
(0x0031F8).

Five codes above `Field` exist only inside cc0 and never reach cc1 — which
is why cc3's `opname[]` stops where it does:

| Code | Use | Evidence |
|---|---|---|
| 0x44 | `sizeof` | folded to a constant on entry to `binop()` (0x0030D4); keyword token 68 in `cc0tok.h` |
| 0x45 | plain `=` | the lexer maps `'='` to 0x45 (char table DATA 0x00B676); `opflags[0x45]` carries `OF_ASGOP` |
| 0x46 | type-check-only wrapper: `binop()` returns its left operand untouched | 0x00381E; used at 0x003454 to type-check a single call argument |
| 0x47 | initialiser | built at 0x0059DC, written with record tag 0x12 = cc3's "initialization expression" |
| 0x48 | argument-list separator | a `,` parsed in argument context is retagged 0x48 (0x00296A) |

**Leaf kinds.** Codes 1..19 are leaves; 1..3 are constants and 4..19 are
lvalues (the lvalue test at 0x003266 rejects `e_op <= 3`, and accepts
`e_op < 0x14` otherwise, plus `0x32` and `0x43`).

| Kind | What | Where the value lives | Conf |
|---:|---|---|---|
| 1 | `int` constant | word at `+0x0C`; `e_type` = 5 | [V] |
| 2 | `long` constant | long at `+0x0C`; `e_type` = 8 | [V] |
| 3 | floating constant | **8 bytes** at `+0x0C`; `e_type` = 11 (`double`) | [V] 0x002AF8 |
| 4 | *unaccounted for* | — | — |
| 5 | static / absolute | segment word at `+0x0E`, offset at `+0x10` | [V] |
| 6 | named external | segment word at `+0x0E`, `SYM *` at `+0x10` | [V] |
| 7 | register variable | register number at `+0x0C` | [V] |
| 8 | auto | frame offset at `+0x0C` | [V] |
| 9 | argument (?) | word at `+0x0C` | [S] |
| 10..19 | *unaccounted for* | — | — |

Kinds 1, 2, 3 are numerically the same as the lexer's literal token codes
1, 2, 3, which is not a coincidence — `unary()`'s dispatch table (DATA
0x00A320) uses those tokens as keys.

The `+0x0E` field used by kinds 5 and 6 is a **segment number** in cc3's
`segname[]` numbering: `newsym()` (0x001490) initialises `SYM.s_seg` to 6,
and cc3's `segname[6]` is `"any"`. Independently confirmed by
`"cannot apply unary '&' to an alien function"`, which fires when kind 6's
`+0x0E` equals 8 — and `segname[8]` is `"alien"` (0x00321A).

Note that this means a leaf node's `+0x0E` and `+0x10` overlap `e_left` and
`e_right`. A leaf has no children, so the space is reused.

## Pointer arithmetic is lowered inside cc0 [V]

Not previously known, and it changes what one should expect to see in a
dump. When `cvt` says "take the result type from an operand" *and* any of
the three conversion bits is set, `binop()` builds `mkicon(eltsize(dom))`
and parks it in the Conversion node's `e_right` (0x003586-0x0035A6).

`fixtree()` (0x0005D0), run on every expression immediately before it is
written, then rewrites that node into real arithmetic:

* a Conversion **to** a pointer (`e_tlist` set, child's clear) becomes
  `e_op = 0x16` — a **multiply** — with `e_type = 9` (`ulong`), and a
  `char`/`uchar` child first gets its own `Conversion int` (0x0005FA);
* a Conversion **from** a pointer (`e_tlist` clear, child's set, scale
  present) becomes `e_op = 0x17` — a **divide** (0x000646).

So `p + i` leaves cc0 as `p + (i * sizeof *p)` and `p - q` as
`(p - q) / sizeof *p`. **cc1 and cc2 never see pointer scaling as such**, and
a dump will show a multiply, not a Conversion, at those sites.

`fixtree()` does two more things: it rewrites `e_type` from cc0's internal
code to the wire code via `wiretype[]` (a node with a derivation list going
straight to 8 = `Ptr`), and it collapses away a Conversion that has no scale
and whose type ended up equal to its child's (0x0006EA) — cc0's only
peephole on its own trees.

## Where each decision is made — the practical summary

| Decision | Made in | How |
|---|---|---|
| result type of a binary operator | cc0 | `cvttab[lt-1][rt-1] & 0x3F` |
| which operand is widened, and to what | cc0 | `cvttab` bits 0x0100 / 0x0080 / 0x0040 |
| signed vs unsigned comparison | cc0 | `cvttab` bit 0x0800 → `op += 4` (0x0037E2) |
| a shift's signedness | cc0 | the left operand's type after its own conversion (0x003758) |
| pointer scaling | cc0 | Conversion node with a scale constant, lowered to `*` or `/` by `fixtree()` |
| whether an integral constant is `int` or `long` | cc0 | the *node kinds* of the folded operands, not `cvttab` (0x00428C) |
| structure member offsets and alignment | cc0 | 0x0004F2: 1-byte alignment for `char`, 2-byte for everything else |
| how a `Cast S32` over a `U8` leaf is actually loaded | **cc2** | not decided in cc0; cc0 emits the node and both types |


---
---

# Third pass: what reaches the tree, and why `Cast` is not `Conversion`

Appended, not rewritten. Everything above stands. This pass read
0x002E60–0x00593B — the cast parser, the abstract declarator, the constant
folder, the tree writer, the whole declaration-specifier / declarator /
struct / enum / initialiser machinery — with two questions in front of it:
**exactly when is a conversion node placed, exactly when is it cancelled**,
and **why does cc0 distinguish `Cast` from `Conversion` when cc1 provably
does not.** Both are now answered from read code.

## 1. When a conversion is placed — the complete rule

Every path is in `binop()` (0x0030CC), and there are only six of them. Read
in the order the function takes them:

| # | Site | Condition | What is placed |
|---:|---|---|---|
| 0 | 0x003378 | `fold()` succeeded | **nothing** — the whole expression becomes one constant leaf and `cvttab` is never consulted |
| 1 | 0x00373A | `cvt & 0x0100` (`CV_CVTL`) | a wrapper around the **left** operand, type = the entry's result type |
| 2 | 0x0037BE | `cvt & 0x0080` (`CV_CVTR`) and `r != 0` | a wrapper around the **right** operand, same type |
| 3 | 0x003694 | assignment-shaped (`opflags & OF_ASGOP`) and `cvt & 0x0040` (`CV_ASGCVT`) | a wrapper around the **right** operand, type = the **left operand's own** triple after the assignment promotion |
| 4 | 0x0036B0 | assignment-shaped and `cvt & 0x1000` (`CV_ASGCAST`) | the same, but the node is a **`Cast`** |
| 5 | 0x003664, 0x00377A | `<<= >>=` (op 0x26/0x27) and `<< >>` (0x1C/0x1D) | `mkconv(r, int)` on the **shift count only**, and only when `cvtok(int, rt)` is false |

and two suppressions:

| Site | Condition | Effect |
|---|---|---|
| 0x0036C8 | `op` is one of `++@ --@ @++ @--` (0x39..0x3C) | `CV_CVTL` is cleared — an increment never converts its own lvalue |
| 0x00351E | `samesize(op, lt, rt)` | `cvt &= ~0x11C0` — all four wrap bits at once |

Everything else about the operand's type — its width, its signedness, its
pointer-ness — is already in the leaf and is not touched.

**Path 0 is the one that was missing from the earlier account, and it is the
largest hole in "cvttab decides the type".** `fold()` runs *before* the table
lookup, and it types its result from the **node kinds** of the operands, not
from `cvttab`:

* long if either operand was an `N_LCON`, else int (0x00428C);
* the 32-bit widening of each operand is `grablval()`'s rule, not `cvttab`'s:
  zero-extend for `unsigned char`/`unsigned short`/`unsigned int` **or any
  node carrying a derivation list**, sign-extend otherwise — so plain `char`
  sign-extends, confirming `char` is signed in MWC;
* a **comparison of two `long` constants folds to a `long`**, because the
  comparison arms reach the shared result builder without clearing the long
  flag and `binop()`'s "a comparison yields `int`" (0x003800) is downstream
  of the early return. `1L == 2L` leaves cc0 as `long 0`. `&&` and `||` are
  the only arms that force `int` (0x0043F6, 0x00440A);
* an `N_ICON` **with** a derivation list is refused, an `N_LCON` with one is
  **accepted** — the tlist test sits only under the `ICON` branch (0x0041C2,
  0x00423A). Asymmetric, and read twice to be sure.

`fold()` also folds `?:`: with a constant condition it checks that the right
operand is a `:` node and returns that node's left or right child directly
(0x0041E6), so **the dead arm never reaches cc1**. `?` has no arm in the
0x00A45E jump table because it is handled before the switch.

## 2. When a conversion is cancelled — the complete rule

`samesize()` (0x000712) is still the only canceller, and this pass adds one
clause the earlier account did not spell out: **`Cast` is excluded from the
pointer pun.**

```
000772  cmpi.w  #$41, d7        ; op == Cast ?
000776  beq.b   $7a2            ; -> return 0
```

So the full function is:

1. Return 0 unless `op` is `=` (0x45), `Cast` (0x41), or one of the ten
   comparisons 0x28..0x31. For `+ - * / % & | ^ << >>` and every compound
   assignment, **the table's decision stands unconditionally.**
2. Return 1 if both types are in 3..6 (two bytes) or both in 7..9 (four).
3. **If `op` is `Cast`, stop here and return 0.** A cast between a pointer
   and a two-byte integer is *never* declared same-size, so an explicit cast
   always leaves a node.
4. If `op` is `=` and either side is a pointer, return 0.
5. Otherwise (i.e. a **comparison**) return 1 when both types are in 3..7 —
   the integer/pointer pun.

Types 1 and 2 (the one-byte types) are in no class, so a `char`-sized operand
always keeps whatever the table gave it. That is the mechanism behind the
spurious `Conversion U16` recorded in `../CC2/matching-mwc-output.md`, and it
stands.

## 3. Why cc0 distinguishes `Cast` from `Conversion`

`../operator-rules.md` shows cc1 giving codes 65 and 66 one shared rule list,
and `CC1/selection-determinism.md` shows selection is a pure function of the
tree — so the distinction carries **no information downstream**. The question
is what it does *upstream*, and the answer is that four places inside cc0
behave differently on it. All four were read in this pass:

| Site | `Cast` (0x41) | `Conversion` (0x42) |
|---|---|---|
| `samesize()` 0x000772 | never cancelled against a pointer | may be cancelled |
| `fixtree()` 0x0006EA | **never collapsed** | collapsed away when its type equals its child's |
| `fixtree()` 0x0005DC | never carries a pointer scale | rewritten into `*` or `/` when it does |
| `settype()` 0x003DEC | **descended through**, so a type pushes down to the leaf | opaque; the push-down stops |

The last one is the load-bearing one. `settype()` walks `&@`, `*@` and
`Cast` nodes, adding or removing a pointer layer at each step, and stops at
anything else. That is what lets a cast be used as an **lvalue** in this
compiler, and it is what makes `arraydecay()` work. A `Conversion` is a
value; a `Cast` is a re-labelling of a place.

So the two node kinds mean different things *to cc0*:

* **`Conversion` = "this operand's value must be widened / narrowed to the
  type of the expression."** It is inserted by the table, it is
  value-preserving, it may be cancelled by `samesize()`, it may be collapsed
  by `fixtree()`, and it is the node that carries the pointer scale factor.
* **`Cast` = "read this place as that type."** It is not cancellable, not
  collapsible, transparent to type push-down, and it is what `cvttab` selects
  (bit 0x1000) precisely for the **pointer↔integer** entries — the `– LrUC`
  row and column — plus the null-pointer arm of `:` (0x003708),
  where an integer 0 is *re-labelled* a pointer rather than converted to one.

By the time the tree is written both have already done their work, and both
denote the same run-time act — produce this subtree's value in the node's own
type. Hence cc1 can and does treat them identically. **The distinction is
cc0's own bookkeeping, and it is the front end's, not the back end's.**

## 4. What survives from the source into the tree, and what does not

Read off the four places that build tree shape from source text —
`declspecs()`, `declarator()`, `absdecl()`, `castspec()` — plus `fold()` and
`strnode()`.

### Erased before anything downstream can see it

| Source distinction | Erased by | Note |
|---|---|---|
| spelling and **order** of type adjectives | `declspecs()` counters | `unsigned long int`, `long unsigned`, `unsigned long` → one code, TY_ULONG |
| `typedef` name vs. its expansion | `declspecs()` 0x004596 | the typedef's triple is copied in; its chain is **copied cell by cell**, so not even pointer identity survives |
| parenthesised grouping in a declarator | `declarator()` | `int (x)` and `int x` are indistinguishable afterwards |
| `int` vs. nothing | `extdef` default, `basetype[]` | |
| a **constant expression** of any shape | `fold()` | reduced to one leaf; operator, associativity and the dead arm of a `?:` are all gone |
| the **contents** of a string literal | `strnode()` | written to segment 3 as tag-19 records at parse time; the tree keeps only an `N_STATIC` leaf with a segment and a label |
| the **parameter name list** of a K&R declarator | `declarator()` 0x0048A2 | the names go to the side table `argtab[30]`; the type chain gets one `TL_FUNC` cell that says nothing about them. This is why a call is type-checked one argument at a time by `O_TYPEOK` and never against a parameter list |
| a struct member's *name* | `structbody()` | it survives in the symbol table, but the node that selects it is an offset |
| `enum` identity, in an expression | `etype()` 0x003F2A | every enum reads as its base code; every aggregate collapses to 13 |

### Survives, and is exactly what cc1 sees

| Source distinction | Where it lands |
|---|---|
| signedness of every operand | the type code — and *only* through it; `cvttab` has no entry turning an unsigned operand into a signed result |
| which operand is widened, and to what | a `Conversion`/`Cast` node **on that operand** |
| signed vs. unsigned comparison | a **different operator code** (`+> +>= +<= +<`), via `cvttab` bit 0x0800 |
| pointer scaling | lowered by `fixtree()` into a real `*` or `/` |
| explicit cast vs. arithmetic conversion | `Cast` vs. `Conversion` — *placed* differently (§1 path 4 vs. 3) and *cancelled* differently (§2 step 3), even though cc1 then reads them the same |
| bit-field position and width | an `O_FIELD` node carrying two **bytes**, bit offset and bit width (0x00415A) |
| aggregate size | an extra **word** after any node whose wire type is 9 (`Blk`) |
| the storage class of an object | the leaf kind: `N_AUTO`, `N_REG`, `N_STATIC`, `N_EXTERN`, `N_ARG` |

### The one lever a source author still has

Since `fold()` runs first and types from node kinds, and `samesize()` can
only cancel for `=`, `Cast` and the comparisons, the only *source-level*
handles on what tree comes out are:

1. **the declared type of each operand** (it selects the `cvttab` row and
   column, hence both the result type and which side gets wrapped);
2. **whether a value is spelt as a constant** (a fold happens, and it is
   typed by node kind, not by the table — so `x << 2` and `x << (1+1)` are
   identical, but `1L == 2L` is a `long` and `1 == 2` is an `int`);
3. **whether a widening is written as a cast** (`Cast` is placed at the
   *point of use*, is never cancelled and is never collapsed; the table's
   `Conversion` is placed at the *operand* and may be either).

Nothing else in the expression grammar reaches the tree.

## 5. Two defects in type formation, both read instruction by instruction

Neither is a conversion bug; both change the type a later pass sees.

**An `enum`'s underlying type is chosen from the largest value only.**
`enumbody()` 0x00523C: `t_size = (maxval > 255) ? TY_INT : TY_UCHAR`. Only
the maximum is tracked, so a **negative** enumerator with a small maximum
selects `unsigned char`. `enum e { A = -1 };` gives an enum whose `etype()`
is code 2 — one byte, unsigned — so `A` compares unsigned and the variable
occupies a byte. Externally visible, and reachable from ordinary source.

**`unsigned` applied to an already-unsigned typedef increments the code
again.** `declspecs()` 0x004686 guards only `type <= 8` before doing
`++type`. `typedef unsigned char uc; unsigned uc x;` yields code 3 —
`short`. The "too many adjectives" check counts `short`+`long`, `readonly`
and `alien` but never `unsigned`, so nothing catches it.

## 6. Struct and union layout, from the body parser

`structbody()` computes offsets **in bits** (`bitalign()`, 0x0004F2) and
converts once at the end:

```
    size_bytes = (((bits + 15) >> 4) << 4) >> 3
```

so **every struct and union is padded to an even number of bytes** — a
struct of three `char`s is 4 — and the 32 767-byte limit is enforced here as
well as in `tsize()`. A union's size is the running maximum, reset to 0 after
each member. Member offsets land in `SYM.s_value` as **bytes** (that is what
`structinit()` reads at +0x18) while the bit-field width and bit offset land
in `SYM+0x12`/`+0x13`.

Padding is not implicit in the object file: `structinit()` emits an explicit
**tag-6 zero-fill record** for every hole between initialised members
(0x00586C) and for the tail up to `t_size` (0x00591C), and `initialiser()`
does the same for a short array (0x0056EE) — but **only for classes 2, 3 and
4**, the statically allocated ones. A partly initialised `auto` aggregate
gets no fill, so its padding and its missing elements are whatever was on the
stack.

## 7. `?` and `:` — a correction, and what it means for the tree

Second pass, from dumping the 23-arm table at DATA 0x00A37A (see
`cc0-tables.md` §20.9). The arm at 0x0033BA belongs to **`?`** (op 0x37), not
to `:`, and **`:` has no special arm at all** — it falls through to the
`cvttab` lookup like any binary operator. Three consequences for the tree:

* a **`?` node never consults `cvttab` and never wraps either operand.** It
  checks that its right child is a `:` node ("mismatched conditional") and
  copies that node's whole `(type, tlist, x)` triple;
* the reconciliation of the two arms happens **on the `:` node**, through the
  table, at 0x0036DE-0x003738. So in a dump it is the `:` node that carries
  any `Conversion`, and the `?` above it is type-transparent;
* the only special case there is a **null pointer constant facing a
  pointer**: `iszerocon()` on the other arm, and if it holds the template
  becomes a **`Cast`** with its scale cleared (0x003708). If the two arms
  differ and *neither* is a pointer, 0x00371A falls through with **no
  diagnostic** and the table's result type stands — so `c ? 1 : 1.0` is
  accepted silently and typed `double`, while `c ? p : 1` is a "type clash".

A third arm, 0x0033D4, serves `,` (0x3D) and the argument comma (0x48): the
comma operator's result triple is the **right** operand's, taken directly and
without the table.

---
---

# Third pass: what the *statement* level does to the tree, and where the tree stops

Appended, not rewritten. Everything above stands. This section comes from
reading TEXT 0x00593C..0x007DA7 — the lexer, the statement parser and the
record-stream writer — and it answers the question the earlier sections could
not reach: **the tree is only ever an expression tree, and everything that is
not an expression has already been destroyed by the time cc1 runs.**

The record format itself, writer side, is in
[`record-writer.md`](record-writer.md). This file keeps only the parts that
bear on the *tree*.

## The tree never contains a statement [V]

`statement()` (0x006E4C, 2 128 bytes, fifteen arms) hands cc1 exactly four
kinds of thing:

* an expression, through `outrecord()` with tag **14** (`return e`), **15** (an
  expression statement, a `for` clause, a local initialiser), **16** (a
  `switch` selector), **18** (a static initialiser), **21**/**22** (a
  conditional jump, with the target label preceding the tree);
* a label definition — tag 2, one word;
* an unconditional jump — tag 11, one word;
* a `switch` table — tag 17.

There is no `if`, `while`, `for`, `do` or `switch` **node**. So the pattern
table in `../CC1/pattern-table.md` never needs one, and the fifteen operators
`../operator-rules.md` records as having no rules are not the only structural
gap: **the whole statement grammar is gone before cc1 starts.**

## Loop shape is a cc0 decision, and the three loops differ [V]

Read from the three arms:

```
while   (0x007178):   Lc: jf Lb,cond ;  body ;  jump Lc ;  Lb:
do      (0x0070BE):   Lt: body ;  Lc: jt Lt,cond ;  Lb:
for     (0x0073B8):   [init] ; jump Lt ; Lc: [incr] ; Lt: jf Lb,cond ;
                      body ; jump Lc ; Lb:
```

`for` **rotates**: the increment is emitted before the test and jumped over on
entry (`putjump(Lt)` at 0x00748E, before `putlab(Lc)`). `while` does not
rotate at all. So a `for (;;cond;)` and the "equivalent" `while` produce
different label topologies from the front end, and nothing downstream can
convert one into the other.

That makes **`for` vs `while` a genuine source-shape lever** of the kind
`../GUIDE.md` §4 collects, and unlike the levers listed there it is decided in
pass 0, not in cc2.

Also worth noting: `break` and `continue` are nothing but the two label numbers
in `breaklab` (0x00BF5E) and `contlab` (0x00BF60), saved and restored around
each construct. `switch` saves only `breaklab` — which is exactly why
`continue` inside a `switch` inside a loop continues the loop, and why a
`break` is indistinguishable in the stream from a `goto` to the same label.

## Three places a Conversion node is or is not built, outside `binop()`

`binop()` is the general rule (see the second pass above). Three sites in the
statement parser make their own decision, and two of them make it differently.

### `return e` retypes in place when it can [V] — 0x0074E0

```
    c = talloc(20);
    c->e_op = Conversion;  c-><type,tlist,x> = curfunc's return triple;
    ... void / struct checks ...
    if (cvtok(etype(e), etype(c)))
        settype(e, c->e_type, c->e_tlist, c->e_x);   /* NO node */
    else
        { c->e_left = e;  e = c; }                   /* wrap */
    outrecord(14, 0, e);
```

`cvtok()` is `samesize(Cast, ...)`, so it is true for any two types in the
two-byte class 3..6 or the four-byte class 7..9. **A `return` therefore never
emits a Conversion for a same-width signedness change** — it rewrites the
expression's own type, pushing it down through the address/indirection chain
via `settype()`. `return (unsigned)i;` from an `int` function and `return i;`
produce **identical** trees.

The struct case is a pure identity check: if either side classifies as 13, the
whole `(type, tlist, x)` triple must match exactly or it is
"return type/function type mismatch" — and no conversion is ever built.

### `switch (e)` builds a Conversion, and on a pointer it builds a *scaled* one [V] — 0x0071F0

```
    t = etype(e);
    if (t > 6)  error("switch of non integer");
    if (t != 5) {                       /* not already int */
        scale = (t == 7) ? mkicon(eltsize(e)) : 0;
        e = mkconv(e, int, 0, 0, scale);
    }
    outrecord(16, 0, e);
```

Two consequences. First, a `switch` on a `char`, `short` or `unsigned` always
carries a `Conversion int` — the selector is normalised in the front end, so
cc1 only ever selects on a 16-bit value. Second, and stranger: a `switch` on a
**pointer** passes `t == 7` and gets a Conversion **with a pointer scale
constant**, which `fixtree()` then lowers to a **divide** (the "converting from
a pointer" arm at 0x000646). So `switch (p)` divides `p` by `sizeof *p` before
comparing. The `t > 6` test does not catch it because 7 is the pointer code.

[V] on the instructions; the behaviour is a **prediction**, and a cheap one to
test — `switch (p) { case 0: ; }` dumped with `CC3.PRG D23400000000`.

### A local initialiser is an assignment; a static one is an `Init` node [V] — 0x005998

`initstore()` forks on `isdynamic()` (0x005962: class 1 auto, 12 register, 19
argument):

* **local** → `autoinit()` (0x005A14) builds `symnode(s)` with the
  sub-object's derivation list temporarily swapped in, folds the element's byte
  offset straight into the leaf's inline frame offset, and emits
  `binop('=', leaf, value)` as a tag-**15** record. Nothing marks it as an
  initialiser.
* **static / extern** → a node with `e_op = 0x47` (`Init`), the symbol's type
  and tag block, the sub-object's derivation list and the value as its only
  child, emitted as a tag-**18** record.

So **op 0x47 appears only inside a tag-18 record**, which is why
`../operator-rules.md` finds no cc1 rules for `Init`: cc1 never meets one in a
code context. And it means the source distinction "initialised at declaration"
versus "assigned on the next line" survives for a `static` and is **erased for
an auto**.

## What the lexer erases [V]

* **The radix and the `l`/`L` suffix of an integer literal.** Only the node
  kind survives — `Icon` (type `int`) or `Lcon` (type `long`). The int/long
  choice is made in `number()` (0x006144) from the accumulated 32-bit value and
  the radix, and the two radices use **different width tests**: octal and hex
  an *unsigned* 16-bit range (`val & 0xFFFF0000`), decimal a *signed* one
  (`val & 0xFFFF8000` must be 0 or 0xFFFF8000). So `0x8000` is an `Icon` of
  −32768 while `32768` is an `Lcon` — the same value, two types, decided by
  spelling.
* **The spelling of a compound assignment.** `x += y` and the ten compound
  operators are produced by literally adding 10 to the base operator's token
  (0x005F44), so `+=` *is* `+` with an offset, and `opflags[]`'s contiguous
  0x1E..0x27 block exists for exactly that reason.
* **A multi-character character constant.** `escapechar()` is called in a loop
  and `iconval` is overwritten each time (0x005C7C), so `'ab'` is `'b'` — and
  then diagnosed as "illegal character constant" for having a count other than
  one. The value that survives is the **last** character, not a packed word.
* **Nested comments** are accepted, with a warning (0x005D04). Any source that
  relied on the outer `/*` swallowing an inner one behaves differently here
  than under a modern compiler — worth knowing when a 1986 file will not
  compile now.

## What survives that the earlier passes did not record

* **Every symbol's assembler name, complete with a trailing `_`**, because
  `putname()` (0x007ACC) does the mangling in the front end. A `Gid` leaf in
  cc3's dump prints `data.foo_+4`, not `data.foo+4`.
* **A `switch`'s cases in source order.** `addcase()` (0x00786C) appends and
  never sorts, and the tag-17 record is written in that order. Whatever chooses
  between a jump table and a linear search downstream is therefore choosing
  *from source order* — so reordering cases in the source is a real lever, and
  it is one this project had no reason to suspect.
* **The segment a block-scope `static` lands in**, chosen in `localdecls()`
  (0x006964): `readonly` → 2 (pure), an initialiser → 4 (data), neither → 5
  (bss). A front-end decision, visible as a pair of tag-23 records.

## Update to the "where each decision is made" table

Add these rows to the second pass's summary:

| Decision | Made in | How |
|---|---|---|
| whether structured control flow exists at all | cc0 | it does not: labels (tag 2) and jumps (tag 11) only, `statement()` 0x006E4C |
| loop rotation (`for` vs `while`) | cc0 | 0x00748E emits the increment before the test and jumps over it |
| `case` order in the switch table | cc0 | `addcase()` appends in source order and never sorts |
| a `switch` with no `default:` | cc0 | the *break* label becomes the default (0x0072FC) |
| a `return`'s conversion | cc0 | `settype()` in place when `cvtok()` holds, a `Conversion` node otherwise (0x007610) |
| a `switch` selector's conversion | cc0 | always to `int`, and **scaled** if the selector is a pointer (0x007236) |
| a local initialiser's form | cc0 | an assignment expression, not an `Init` node (0x005998) |
| the segment of a block-scope `static` | cc0 | readonly / initialised / neither → 2 / 4 / 5 (0x006A22) |
| a symbol's assembler name | cc0 | `putname()` appends `_` (0x007ACC) |
| the byte order of the record stream | cc0 | plain **big endian**; there is no swapper in cc0 (0x007A1A, 0x007A4A) |

---
---

# Fourth pass: what the PARSER builds, before `binop()` ever sees it

Read from TEXT 0x000110-0x002E5F — `expr()` (0x00256C), `unary()`
(0x002A92), the frame/register allocator and `fixtree()`. Everything above
stands; this section is about the *other* half of tree construction. The
second and third passes answered "what does `binop()` do with two
operands"; this one answers "which C constructs ever become a node at
all".

The short version: **five common C constructs are rewritten into other
constructs by the parser, and one whole operator is never built.** If you
are trying to predict cc1's output from source, these matter as much as
`cvttab` does, because they decide which row of it is consulted.

## 1. Five rewrites in the parser

| Source | What is actually built | Where |
|---|---|---|
| `!x` | **`x == 0`** — `binop(0x28, x, mkicon(0))` | `unary()` 0x002D94 |
| `a[i]` | **`*(a + i)`** — `binop(ADD)`, `settype()`, `binop(DEREF)` | `expr()` 0x0025F4 |
| `x.m` | **`(&x)->m`** — an `&@` node is inserted, then the `.` and `->` paths are identical | `expr()` 0x002654 |
| `p->m` | **`*(T *)(p + <int offset>)`**, built by hand | `expr()` 0x002742 |
| `p++` | **`p @++ 1`** — the increment is an explicit `mkicon(1)` right operand | `expr()` 0x002848 |
| `(float)e` | **`(double)e`** — rewritten before the operand is parsed | `unary()` 0x002BE0 |

### `!@` is an operator cc0 never constructs [V]

Operator 0x36 has an `opflags[]` entry (0x1000, `OF_TRUTHL`), a `fold()`
arm and a name in cc3's `opname[]` — and **no cc0 code path builds one.**
`unary()`'s 0x36 arm is the only place `!` is parsed, and it calls
`binop(O_EQ, expr(0x7F), mkicon(0))`.

Checked exhaustively: `binop()` has thirteen call sites with a literal
opcode (0x14, 0x32 ×2, 0x33, 0x37, 0x38, 0x3E, 0x44, 0x45 ×2, 0x46 ×3) and
four with a computed one (`?` = 0x37; the postfix retag `token + 2`, which
only produces 0x3B/0x3C; the unary retag, which produces 0x32/0x33/0x34/0x35;
and the precedence loop, which passes the token, and the token 0x36 is
consumed by the arm above before it can get there). None yields 0x36.

This closes a question `../operator-rules.md` left open: cc1 has **zero**
selection rules for `!@` not because cc1 handles it structurally but
because **the node never arrives.** The same check does *not* clear the
other fourteen rule-less operators: `*@ &@ ? : , Call && || Field Init
Arglst` are all built, and are genuinely handled structurally by cc1.

### `.` and `->` are indistinguishable one node later [V]

The only difference between them is which no-op wrapper is applied to the
left operand first:

```
    left = binop(token == '.' ? O_ADDR : O_TYPEOK, left, 0);
```

`O_TYPEOK` (0x46) returns its left operand untouched (0x00381E), so `->`
adds nothing at all; `.` adds an `&@`. From there both run the same code.
So a dump cannot tell you which one the author wrote — and, more usefully,
**writing `(&x)->m` instead of `x.m` produces a byte-identical tree.**

### Member selection does not go through `binop()` [V]

The `+` node for a member offset is `talloc`ed and filled in directly
(0x002742), not built by `binop(O_ADD, base, mkicon(off))`. That is
deliberate: going through `binop()` would find `cvttab[ptr][int]` =
`0x0AC0`, build a scale constant from `eltsize()` and multiply the offset
by the size of the pointed-at object. Building the node by hand and then
calling `settype()` gives an unscaled byte offset, which is what a member
offset is.

Consequence for reading dumps: **a member reference and a genuine `p + i`
have the same node shape** (`*@` over `+` over a leaf and an int
constant); what distinguishes them is that the member's `+` has no
`Conversion`-turned-multiply on its right and the pointer arithmetic does.

### `p++` carries its own `1` [V]

`mkicon(1)` is the right operand of every `++`/`--`, prefix and postfix.
Pointer scaling is then applied to that constant by `binop()`'s ordinary
`cvttab` path, so `p++` on a `struct foo *` leaves cc0 as
`p @++ (1 * sizeof (struct foo))` after `fixtree()` — with the multiply
folded, because both operands are constants. This is why cc1's rule lists
for `++@`/`--@` are shared with `+=`/`-=` (82 rules, one list): after cc0
they *are* the same shape.

## 2. Casts: three outcomes, and two of them leave no node [V]

`castspec()` (0x002E60) returns a **childless `Cast` node** — a template.
`unary()` then decides what to do with it (0x002BC4-0x002D12):

1. **`(float)` is rewritten to `(double)`** first, unconditionally, when
   the cast type has no derivation list. cc0 has no single-precision
   arithmetic, so the distinction is gone before the operand is parsed.
2. The operand is parsed with `expr(0x7F)` and passed through
   `binop(O_TYPEOK, ...)` — which runs the decays and every operand
   legality check and returns the operand unchanged.
3. If **`cvtok(casttype, operandtype)`** — i.e. `samesize()` under opcode
   `Cast` — the Cast node is **thrown away**: the cast's whole triple is
   pushed onto the operand by `settype()`, and if the operand happened to
   be a `Conversion` its opcode is **relabelled `Cast` in place**
   (0x002CFE). So a representation-preserving cast leaves *no* node, and a
   cast over a conversion turns that conversion into a cast.
4. Otherwise the Cast node is kept with the operand as its `e_left`.

Because `settype()` walks down through `&@`/`*@` chains, outcome 3 is also
the mechanism behind **a cast used as an lvalue**: the type reaches the
leaf and the assignment then works on the retyped leaf. `../GUIDE.md`
records that the original 1986 sources measured contain **zero** uses of
that construct; this is the machinery that would have supported it.

`expr(0x7F)` is worth naming: **0x7F is cc0's "unary only" precedence.**
The largest binding power in `opflags[]` is 15, so `prec < minprec` always
fires and the precedence loop never runs a single iteration. Every prefix
operator and the cast use it.

## 3. `TL_FLEX` is not (only) the `[]` extension [V]

The third derivation kind has a second, internal job that explains its
odd handling everywhere else.

When `expr()`'s member arm selects an **array** member (0x00277E) it builds

```
    tl = mktlist(tl->t_next, TL_FLEX, tl->t_dim);   /* NOT TL_PTR */
```

and then does **not** add the `*@` node. So the node's *value* is the
array's address while its *type* still records "array of n". That is the
only way to give `s.arr` a value in a language where an array is not a
value.

`unflex()` (0x0039DA), which runs on both operands at the top of
`binop()`, then rewrites kind 3 to kind 0 **in place**, and `settype()`
(0x003D74) has a matching case that turns a kind-3 head into a fresh
kind-0 cell. Read together:

> **`TL_FLEX` means "this pointer-valued node is really an array; do not
> dereference it, and decay it to a plain pointer the moment it is used
> in an expression."** The Mark Williams `[]` flexible-array extension
> reuses the same marker, which is why `unflex()` exists at all.

A corollary for `declcheck()`: the 3-arm jump table at DATA 0x00A2AE has
no kind-3 arm and its bound branches to the loop tail, so **no declaration
legality check is applied to a flexible array layer.** (`cc0-tables.md`
§4.5 inferred the opposite — that kind 3 could not reach that point
because `unflex()` had removed it. `unflex()` is called from exactly two
places, both inside `binop()`; it never runs on a declaration. That
inference is withdrawn in §30.7.)

## 4. `register` parameters are a source fiction [V]

`argsinregs()` (0x000358) and `regargcopy()` (0x0003E2): a parameter
declared `register` is laid out on the stack like every other parameter
(`argsonstack()`, 0x0002FC), and then cc0 **synthesises a statement** at
the top of the function body —

```
    outrecord(15 /* effect expression */, 0,
              binop(O_ASSIGN, <N_REG r>, <N_ARG stackoffset>));
```

— one per register parameter, in declaration order, before any of the
user's own statements. There is no register calling convention: cc1 and
cc2 see an ordinary assignment from a stack slot to a register variable,
and the peepholes deal with it like any other.

The same routine is the **[V] proof of leaf kind 9**: it is `N_ARG` and
its `e_left` word is the parameter's *frame offset*, not an index.
`tree-nodes.md`'s node-kind table listed kind 9 as "argument (?)" **[S]**;
it can be marked [V] now.

Registers themselves are numbered in **cc3's `regname[]` index space** —
2, 3, 4 for `a5, a4, a3` and 8..12 for `d7..d3` — so that is the number a
kind-7 leaf carries. See `cc0-tables.md` §30.9, which also records that a
`register` request is granted only to a scalar of type 1..9 or a pointer
(so `register double` and `register struct` silently become autos), and
that allocation is first-fit over a mask that is **saved and restored at
every block boundary**.

## 5. `fixtree()`'s `return` guard, explained [V]

The pointer-arithmetic lowering described in the second pass is
**suppressed for the top node of a `return` expression** — the test is
`tag == 14` at 0x0005F2, and the recursion substitutes 15 for 14 when it
descends (0x0006B2) so the suppression applies to the top node only.

The reason is now readable. The `return` arm of the statement parser
(0x0075F6) coerces the value to the function's return type by hand:

```
    if (cvtok(etype(e), etype(templ)))
        settype(e, templ->e_type, templ->e_tlist, templ->e_x);
    else {
        templ->e_left = e;      /* templ is a Conversion */
        e = templ;
    }
    outrecord(14, 0, e);
```

For a function returning a pointer, that wrapper is a `Conversion` whose
own type has a derivation list, whose child's has not, and which carries
**no scale constant** — structurally identical to the pointer-arithmetic
`Conversion` `binop()` builds, except for the missing scale. Without the
guard, `fixtree()` would turn `return p;` into a multiply by a null
pointer. Tag 14 is emitted at exactly one address in the whole binary
(0x007630), so the guard is exactly as narrow as it needs to be.

Note the asymmetry this explains: the **multiply** arm does not test
`e_right`, the **divide** arm does (0x000640). The divide arm needs no
special case because the return coercion can never look like a
convert-*from*-pointer.

## 6. The `Field` node's right half — a correction [V]

The third pass's table above says an `O_FIELD` node carries "two bytes,
bit offset and bit width". The order is the other way round. From the
writer (`expr()` 0x002830, 0x00283A) and from the symbol side
(`declcheck()` 0x0021CC, 0x0021E8):

| Node offset | | From | Meaning |
|---|---|---|---|
| +0x10 | `char` | `SYM.s_fwidth` (+0x12) | field **width** in bits |
| +0x11 | `char` | `SYM.s_foff` (+0x13) | **bit offset** within the byte, 0..7 |

`s_foff` is pinned by arithmetic, not by naming: `declcheck()` computes it
as `bitoff & 7` while the byte offset goes to `s_value` as `bitoff >> 3`.
`outexpr()` writes +0x10 then +0x11, in that order.

`e_right` of a `Field` node is therefore **not a node**, which is why
`fixtree()` skips the right-child recursion when `e_op == 0x43`
(0x0006C8).

## 7. What a declaration contributes, and what it erases [V]

From `declcheck()` (0x001CD0). Complements the third pass's §4.

### Erased in the declaration

| Source | Becomes | Where |
|---|---|---|
| `f(c) char c;` | the parameter's type is **promoted**: `char` → `int`, `float` → `double` | 0x001E9A |
| `f(a) int a[10];` | the array layer is rewritten **in place** to `TL_PTR` with dim 0 | 0x001EC8 |
| an `extern` function declared inside a block | moved to **file scope** by `globalize()` (0x001326); the inner symbol keeps class 5 and an empty name so `lookup()` can never find it again | 0x001D6A |
| the *return* type of an ordinary function | **promoted** through `promote[]`, so `char f();` really returns `int` | 0x001D50 |

### Survives

| Source | Where it lands |
|---|---|
| `readonly` | `s_flags` bit 0x01, and it selects **segment 2 (pure)** in `extdef()` |
| `alien` | `s_flags` bit 0x02, `s_seg = 8`, **and it suppresses the return-type promotion** (except for `float`, which is promoted anyway) — 0x001D42. That is the only semantic content `alien` has beyond the segment |
| bit-field width and position | `s_fwidth`, `s_value`, `s_foff` — see §6 |

`void` deserves its own line. `declcheck()` (0x001D7C) accepts it only
when `isfuncret(tl)` — the **last** cell of the derivation list is
`TL_FUNC`. So:

* `void f();` legal · `void (*fp)();` legal
* `void x;` illegal · **`void *p;` illegal**

**MWC 1.0.4 has no `void *`.** The diagnostic is `illegal use of "void"
type` and the type is forced to `int`.

## 8. Pre-ANSI member lookup, and why the tree cannot record it [V]

`findmember()` (0x00117C) resolves `x.m` in two stages. If the left
operand really is a struct or union with a known tag block, the block's
member list is searched. **Otherwise every member name space in the hash
chain is searched**, and two members with the same name are accepted as
long as they agree in `(s_value, s_foff, s_fwidth)` — i.e. as long as they
are at the same place. Disagreement is `ambiguous reference to "%s"`.

So `p->m` compiles when `p` is an `int *`, which is K&R 1978 §14.1, and
the resulting node is an ordinary `*(T *)(p + n)` with no trace of the
punning. Under `variant[0] & 0x10` `memberwarn()` (0x002990) reports it as
`potentially nonportable structure access` — but nothing reaches the
tree, so **cc1 cannot distinguish a legitimate member reference from a
punned one**, and neither can a dump.

## 9. Node kinds — the table above, updated

| Kind | What | Conf | Change |
|---:|---|---|---|
| 9 | argument on the stack; **frame offset** in `e_left` | **[V]** | was [S] "argument (?)" — `regargcopy()` 0x000454 |
| 7 | register variable; the number is cc3's `regname[]` index (2..4 = `a5..a3`, 8..12 = `d7..d3`) | **[V]** | the numbering is new — `allocreg()` 0x00029A |
| 4, 10..19 | still unaccounted for | — | nothing in this range builds one; `symnode()`'s 19-arm table maps classes 6, 8, 9, 10, 11 and 13..18 to `"identifier %s not usable"` and no class to a leaf kind above 9. So kinds 4 and 10..19 may simply not exist |

## 10. The practical summary, extended

Adding to the table at the end of the second pass:

| Decision | Made in | How |
|---|---|---|
| `!x` vs `x == 0` | cc0 | there is no choice: `unary()` builds the comparison |
| `a[i]` vs `*(a+i)` | cc0 | there is no choice: identical trees |
| `x.m` vs `(&x)->m` | cc0 | there is no choice: identical trees |
| `(float)e` vs `(double)e` | cc0 | there is no choice: identical trees |
| a same-width cast | cc0 | no node at all — the type is pushed onto the operand |
| the member offset's scaling | cc0 | not scaled: the `+` node is built without `binop()` |
| `register` parameter | cc0 | a synthesised `reg = arg` statement, not a calling convention |
| which register a `register` variable gets | cc0 | first fit over a mask saved/restored per block; d7…d3, a5…a3 |
| a struct's alignment and padding | cc0 | `bitalign()` 0x0004F2: 8-bit for a one-byte base type, 16-bit otherwise |
| whether a function's return type is promoted | cc0 | yes, unless the declaration is `alien` |
