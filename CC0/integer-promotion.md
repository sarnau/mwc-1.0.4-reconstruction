# cc0's integer promotion: unsigned-preserving, and where `unsigned char` goes

Read out of `CC0.PRG`. This answers the question left open four times in
`CC1/optimizations.md` (§4a shift, §4b divide, §4c multiply, §4e compare):
**does `unsigned char` reach cc1 as signed `int` (S16) or unsigned `uint`
(U16)?** The answer is **U16, unsigned** — MWC uses K&R **unsigned-preserving**
promotion, not ANSI value-preserving.

## The promotion table — `promote[19]`, DATA 0x00ABA8

Decoded by tiling (index = the `TY_` code):

    char   -> int      uchar  -> uint      (the answer)
    short  -> int      ushort -> uint
    int    -> int      uint   -> uint
    long   -> long     ulong  -> ulong
    float  -> double   double -> double
    enum   -> int      enumf  -> int
    ptr/struct/union/void -> themselves

So **the unsigned narrow types promote to `uint`, not `int`** — the value of an
`unsigned char` (0..255) would fit `int`, so ANSI/value-preserving would give
`int`; K&R/unsigned-preserving gives `uint`, and this is the K&R table. `float`
promotes to `double` (the default-argument rule), which is why the float ABI
never sees a bare `float` argument (`FLOAT-ABI.md`).

`promote[]` is applied directly at **declaration** time: a function's scalar
return type (`extdef`, 0x006440) and a K&R parameter name declared narrow
(0x006481) are promoted — so a parameter written `unsigned char c` **is** a
`uint` before any expression touches it, and `char`/`short` parameters are
`int`. (The one exception: an `alien` function may return a narrow type as
itself; `float` is promoted even then.)

## In expressions — `cvttab[13][13]`, DATA 0x00AD96

For operators whose result type is `(lt, rt)`-dependent, `binop()` (0x0030CC)
looks up `cvttab[lt-1][rt-1]`: low 6 bits are the result type, `0x0200`/`0x0400`
take the type from the left/right operand, and the wrap bits insert the
`Conversion` nodes. Decoded cells confirm unsigned-preserving throughout:

    [uchar , int ] -> uint      [uchar , uchar] -> uint
    [uchar , uint] -> uint      [uchar , long ] -> ulong
    [char  , int ] -> int       [int   , uint ] -> uint   (mixed signed/unsigned -> unsigned)
    [int   , long] -> long      [ushort, long ] -> ulong

So any arithmetic that mixes an `unsigned char` (or `uint`) with a signed type
of the same or smaller rank yields an **unsigned** result, and the operands are
wrapped to it. This is the same unsigned-preserving rule the `promote[]` table
encodes, applied to the binary case.

## Shifts take the LEFT operand's type — correctly

`>>` and `<<` are **not** in `binop()`'s special-arm switch, so they reach the
`cvttab` lookup — but there is an explicit fixup at **0x003758** that overrides
it:

    if (op == O_LSH || op == O_RSH) {
        if (!cvtok(TY_INT, rt))
            r = mkconv(r, TY_INT, ...);   /* the count is converted to int alone */
        templ.e_type = l->e_type;          /* RESULT = left operand's own type */
    }

So `uc >> n` carries **`uint`** (the promoted `uc`), regardless of the count's
type, and `int >> n` carries `int`. **A shift never takes its signedness from
the count.** That is what makes §4a's recognition rule exact:

* `unsigned char >> n` and `unsigned >> n` -> the `>>` node is **U16/U32
  unsigned** -> cc1 emits **`lsr`**.
* `char >> n`, `signed >> n` -> the node is signed -> **`asr`**.

## Compound `<<=` / `>>=` and the value of an assignment

The assignment-shaped path (0x0035CE) promotes the *value* of an assignment
back up (`char`/`uchar`/`short`/`enum` -> `int`, `ushort` -> `uint`, `float`
-> `double`), and `<<=`/`>>=` convert only their right operand to `int`
(0x003674). So `uc >>= n` shifts `uc` as a `uint` (from the left type) but the
expression's *value* is `int` — matching C's "the type of the result is that
of the promoted left operand" for the shift itself while the lvalue keeps its
narrow storage.

## Comparisons carry the unsigned bit into the operator

`cvttab`'s `CV_UNSIGN` bit, when set and the operator is a relational
(0x0037E2), does `op += 4` — turning `> >= <= <` into the **unsigned** forms
`+> +>= +<= +<`. So `uc < n` or `uint < n` compiles to an unsigned compare
(cc1 §4e: the Bcc is `bhi`/`bls`/`bcc`/`bcs`), and `char < n` to a signed one.
A comparison's own result is always `int` (0x003800).

## The bottom line for reading MWC output

Wherever `CC1/optimizations.md` says "on the type the node carries after cc0's
promotion", that type is now pinned:

| source operand | after cc0 | shift | divide | compare |
|---|---|---|---|---|
| `unsigned char` | **uint (U16)** | `lsr` | `divu` | unsigned (`bhi`/`bls`) |
| `char` | int (S16) | `asr` | `divs` | signed (`bge`/`blt`) |
| `unsigned short` | uint | `lsr` | `divu` | unsigned |
| `short` | int | `asr` | `divs` | signed |

`char` is **signed** here (promotes to `int`), so plain `char` arithmetic is
signed; only `unsigned char` is unsigned. This resolves the "not read here"
notes in §4a, §4b, §4c and §4e.
