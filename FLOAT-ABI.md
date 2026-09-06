# The floating-point ABI, and the float format

Settled by reading the float modules in `disk1/LIBC.A` — the shipped library,
whose members carry their **original names**. This closes the last claim in the
project's ABI description that was marked *untested rather than confirmed*.

Everything below is **[V]** — read instruction by instruction from
`dadd.o`, `dmul.o`, `ddiv.o`, `dl.o`, `dr.o`, `df.o`, `ddl.o`, `ddr.o`,
`lxmul.o`, `ixcmp.o` and `fdpack.o` — except where marked otherwise.

## 1. The register convention

**The d0:d1 claim was right, and it is the return convention.**

The core routines `dadd` / `dsub` / `dmul` / `ddiv` take **two pointers, in a0
and a1**, and return the 64-bit result in the **d0:d1 pair**, `d0` holding the
**high** long. From `dadd.o` at 0x000A:

```
dadd:   move.l (a0), d0         ; A's high long
        bne.b  $16              ; A != 0 ?
        move.l (a1), d0         ; A == 0, so the answer is B ...
        move.l $4(a1), d1
        rts                     ; ... returned in d0:d1
```

`d0` is confirmed as the high half independently: `dsub` negates its operand
with `bchg.b #$1f, d0` — bit 31 of the high long is the sign, which is only
true if `d0` holds the high half.

**The core routines clobber d2-d7.** Every wrapper saves `d2-d7/a2` around the
call and restores it before returning, which is what makes them safe to call
from compiled code. This is a second, independent confirmation of the
callee-saved set: the wrapper preserves exactly the registers the documented
ABI says a function must preserve, and nothing else.

`d0`/`d1` are of course *not* saved — they carry the result out.

## 2. How arguments arrive

The public entry points take their operands **on the stack**, caller-pops (no
wrapper adjusts a7 before `rts`). A `double` occupies **8 bytes inline**.

The wrappers exist in `l` and `r` pairs, and the difference is only how the
**second** operand arrives. From `dl.o` and `dr.o`, which are otherwise
identical:

```
dl:  lea.l   $20(a7), a1      ; first operand: address of 8 inline bytes
     movea.l $28(a7), a0      ; second operand: a POINTER read from the stack
dr:  lea.l   $20(a7), a1      ; first operand: same
     lea.l   $28(a7), a0      ; second operand: address of 8 inline bytes
```

The clearest case is the smallest, `lxmul.o`:

```
llmul:  movea.l $8(a7), a0     ; second operand is a pointer ...
        move.l  (a0), d1       ; ... dereferenced
lrmul:  move.l  $8(a7), d1     ; second operand is the value itself
```

So **`l` = the operand is passed by address, `r` = by value.** Reading that as
*lvalue* and *rvalue* fits every case and the letters, but it is an
interpretation of the naming, not something the code states — **[S]**.

**cc1 emits BOTH variants — it composes the name rather than choosing from a
table.** `memarg()` (CC1 0x006966) returns the `'l'` or `'r'` character, and
cc1 concatenates `<type><variant><op>` from parts — which is why `CC1`'s DATA
carries the bare strings `mul`, `div`, `rem` and `cvt` at 0x00B144..0x00B150
alongside the six-name table.

> **Correction — an earlier version of this said the opposite:** "cc1 emits
> only the `r` variants ... the `l` forms are in the library but this compiler
> never calls them." **False**, and it contradicted `CC1/cc1.c`'s own
> description of `memarg()` inside this same project. It came from
> generalising off the six-entry string table `lrmul vrmul lrdiv vrdiv lrrem
> vrrem` without asking how the other names were produced.
>
> Settled by compiling under emulation. One function per case, `cc -S -f`:
>
> | source | helper emitted |
> |---|---|
> | `long a * long b` | **`llmul`** |
> | `long a / long b` | **`lldiv`** |
> | `long a % long b` | **`llrem`** |
> | `long a + long b` | *none — inline* |
> | `long a - long b` | *none — inline* |
> | `ulong a * ulong b` | **`vlmul`** |
> | `ulong a / ulong b` | **`vldiv`** |
> | `long a * 3` | **`lrmul`** |
> | `double x < double y` | **`ilcmp`** |
> | `(long)double` | **`ldcvt`** |
> | `(double)long` | **`dlcvt`** |
> | `double x + double y` | **`dladd`** |
>
> `l` variants dominate; the single `r` is `long * 3`, where the constant is
> widened **in place** and therefore passed by value. That is exactly what the
> lvalue/rvalue reading predicts, so this both corrects the claim and
> strengthens the interpretation of the letters.
>
> **What decides `l` versus `r`, exactly.** `memarg()` (CC1 0x006966) returns
> 1 — meaning "pass the right operand by address", the `l` form — when the
> right operand's type matches the expected type **and** it is an indirection
> or carries the memory-reference mode bit. Otherwise `r`. The choice depends
> on the **operand**, not the operator, so all ten helper names are reachable
> in principle. (For comparisons the expected type is always F64, since the
> only comparisons reaching a helper are floating.)
>
> **Presence in a linked image is not evidence of emission.** Pulling one
> archive member brings its whole object along, so a helper can be *defined*
> in an image that never calls it. The test that distinguishes the claims is
> counting **undefined references** across the input objects — that is cc1
> actually emitting a call. Measured that way on a real 17-module program:
>
> ```
>     lrmul 5 modules   vrmul 5   lrdiv 4   llmul 2   lrrem 2   vlmul 1
>     vmul, vdiv, lldiv, llrem   -- not called at all in that program
> ```
>
> Six of ten, including two `l` forms. **The four unused ones are a property
> of that program, not of the compiler**: `long a / long b` with `b` a
> parameter emits `lldiv` — verified directly in `emulation/T6.s`. Do not read
> a never-called helper as an unreachable one.
>
> It also confirms the destination-first naming from a second direction:
> `(long)double` emits `ldcvt` (long ← double) and `(double)long` emits
> `dlcvt` (double ← long).

> A note for anyone grepping: in `CC1/strings.txt` the first of those six
> appears as `'xlrmul'`. The `x` is not part of the name — it is the low byte
> of the preceding pointer (0xCF78). The pool is uniform 5-character names, and
> the bytes before it are a big-endian pointer table whose entries are exactly
> 0xCF6C, 0xCF72, 0xCF78 = the addresses of `vrdiv`, `lrrem`, `vrrem`.

## 3. The naming scheme, in full

`<type>[<type>]<variant><op>` with these type letters, read off the converter
modules `dxcvt.o` (`dicvt ducvt dlcvt dvcvt`) and `xdcvt.o` (`idcvt udcvt
ldcvt vdcvt`):

| letter | type |
|---|---|
| `i` | int |
| `u` | unsigned |
| `l` | long |
| `v` | unsigned long |
| `d` | double |
| `f` | float |

so the naming is **destination first**: `dicvt` is **int→double** and `idcvt`
is **double→int**.

> **Corrected by running the compiler.** This file previously read the
> direction the other way ("`dicvt` is double→int"). Compiling `FACTOR.C` with
> the real 1.0.4 toolchain under emulation settles it — cc1 emits, for the
> constant `0` in a double context:
>
> ```
>     clr     -(a7)          ; push a 2-byte int
>     jsr     dicvt
>     addq    $2, a7         ; pop the int
>     move.l  d1, -(a7)      ; consume the result as a double
>     move.l  d0, -(a7)
> ```
>
> An `int` goes in and a `double` comes out, so `dicvt` reads as
> "**d**ouble ← **i**nt". The module names agree once read that way:
> `dxcvt.o` holds the "double from x" conversions and `xdcvt.o` the
> "x from double" ones. Nothing else in this section changes.

The arithmetic families are
`d{l,r}`, `dd{l,r}`, `df{l,r}` for double-with-double and double-with-float,
each × `add sub mul div`.

## 4. The float format is DEC's, not IEEE

This is the substantive discovery, and it fits everything else known about this
toolchain's PDP-11 ancestry.

**The internal format has an 8-bit exponent.** From `dadd.o`, after the sign
has been shifted out and the high word swapped down:

```
        move.l #$ff00, d6
        and.w  d0, d6           ; exponent = bits 15..8  -> EIGHT bits
        eor.w  d6, d0           ; strip it
        or.w   #$100, d0        ; set the hidden bit
```

An 8-bit exponent with a hidden bit at bit 8 gives **sign(1) + exponent(8) +
fraction(55)** across 64 bits. That is **PDP-11 `D_floating`**. The 32-bit
form, sign(1) + exponent(8) + fraction(23), is **`F_floating`**.

**That is why float→double costs nothing.** `df.o` widens a float by pushing
its 32 bits as the high half and `clr.l` as the low half:

```
dfl:    clr.l   -(a7)           ; low half = 0
        move.l  (a1), -(a7)     ; high half = the float, unchanged
```

Appending 32 zero bits is a valid F→D widening precisely because D *is* F with
a longer fraction. It would be meaningless for IEEE, whose single and double
forms have different exponent widths and biases.

**IEEE appears only as an interchange format.** `fdpack.o` holds the two
converters, and they do real exponent surgery:

```
dfpack: ... addi.w #$380, d2     ; 896 = 1023 - 127
            andi.l #$fffff, d0   ; 20 bits = high slice of an IEEE-double fraction
fdpack: ... andi.l #$7ff, d2     ; 11-bit exponent field
            subi.l #$3ff, d2     ; bias 1023
            cmpi.l #$7f, d2      ; against bias 127
```

An 11-bit bias-1023 exponent and a 20-bit high fraction slice is IEEE 754
double. So the library computes in DEC format and converts at the boundary.

### The bias: excess-128, settled

This section previously declined to claim the bias, offering two possibilities:
excess-127, or excess-128 together with the one-bit difference between DEC's
`0.1f…` and IEEE's `1.f…` mantissa convention. **It is the second**, and it was
settled not from the library but from **cc1's own long-to-double converter**,
`ltodouble()` at CC1.PRG TEXT 0x005D70:

```
005DE8  move.w #$b8, d7          ; 184
005DEC  subq.w #$1, d7           ; one decrement per normalising shift
005DEE  jsr    $5e3e             ; shift the 8-byte value left by 1
        ...test byte[1] bit 7...
005E08  beq.b  $5dec             ; until the hidden bit arrives
005E0A  andi.b #$7f, $1(a0)      ; then clear it - it is hidden
```

The long is planted in bytes 4..7, so its MSB starts at bit *p* and needs
`55 - p` shifts to reach bit 55 (byte[1] bit 7, just above the fraction).
The exponent field is therefore `184 - (55 - p)` = **129 + p**. For `1.0`
(`p = 0`) that is **129**, and `0.5 x 2^1 = 1.0` requires `exp - 128 = 1`.
**Excess-128, with the mantissa read as `0.1f…`** — DEC's convention, not
IEEE's. The 896 delta in `dfpack` is then `1023 - (128 - 1)`, which is why it
looked like excess-127 from that side alone.

The field layout is confirmed in the same routine: sign in byte[0] bit 7,
exponent bits 7..1 in byte[0] bits 6..0, exponent bit 0 in byte[1] bit 7,
fraction from byte[1] bit 6 down. Big-endian, `sign(1) + exp(8) + fraction(55)`.

### A third confirmation, from the debugger

DB.PRG's display-format table (`fmtlettab`, DATA 0x00847E) settles the same
point from a third direction. Its `'f'` arm **fetches 4 bytes and pushes them
followed by a zero long** — i.e. the debugger widens a 32-bit float to the
64-bit format by appending 32 zero bits, exactly as `df.o` does in the library
and exactly as the F/D relationship requires. A tool written to *inspect* the
format agrees with the library that implements it and the compiler that emits
it.

### And `fpac` really is d0:d1

Independently confirmed from cc1's register table: the accumulator entry's
`r_hold` bytes (regtab +7/+8) name the **d0:d1 pair**, and
`typeinfo[6].t_rclass == 0` means **no register can hold an F32** — so all
float arithmetic is performed in F64 in that pair, which is exactly the return
convention read out of `LIBC.A` above. Two independent sources, the compiler
and the library, agree.

## 4a. Why no application binary could have settled this

Matching all four shipped archives against all eleven reconstructed binaries
(`scripts/libcmatch.py`, results in each `*/libc-map.txt`) identifies **523
library objects — every one of them from `LIBC.A`.** Not one object from
`LIBM.A`, `LIBAES.A` or `LIBVDI.A` appears in any binary.

So the float ABI was not merely untested by the two validation applications:
**nothing in this entire toolchain links the math library.** Reading it out of
`LIBC.A` was not a shortcut, it was the only available route.

Two related facts, so the picture is not overstated:

* **cc1 carries its own float code.** `ltodouble()` at CC1 TEXT 0x005D70 sits
  *below* cc1's libc boundary — it is cc1's own, used for constant folding, and
  it is what settled the excess-128 bias above. A compiler that folds float
  constants needs to build the format; it does not need the library's
  arithmetic on it.
* **None of these tools is a GEM application.** No AES or VDI object appears in
  any of them, which is consistent with all eleven being `.PRG`/`.TTP`
  command-line programs — the debugger included.

## 5. What this changes elsewhere

* `GUIDE.md`'s ABI section no longer has an untested clause.
* **`float` and `double` differ only in fraction length**, so a reconstruction
  that gets a float/double distinction wrong will show up as a *precision*
  difference, never as a different calling sequence — and the widening is free,
  which is why you will see no conversion code at float→double sites.
* The PDP-11 provenance established from the object format, the archive format
  and the `_canw`/`_canl` canonicalisation layer now extends to the arithmetic
  itself. This toolchain is a PDP-11 Unix toolchain throughout.
