# Validation report: measuring disassembly-based C reconstruction against surviving source

**Subject:** `ME/ME.TOS` — ST MicroEMACS V1.3, built with Mark Williams C 1.0.4 for the
Atari ST. TEXT 32 756 (0x7FF4), DATA 3 598, BSS 1 478. No symbol table.
**Ground truth:** `ME/source-groundtruth/` — 17 `.c` files + `ed.h` + `putline.s` +
`Makefile`, 6 449 lines, the actual source this binary was built from.
**Phase 1 artefact:** `ME/blind-reconstruction.c`, written before the source directory
was opened and not edited afterwards.

---

## 0. What "blind" means here, stated up front

`ME/source-groundtruth/` was not opened, listed, or grepped during phase 1. But the
program identifies itself in DATA — the build stamp
`"...alien/nemacs/me/1986/6/11/3/51..."` at 0x008130 and the banner
`" ST MicroEMACS V1.3 -- "` at 0x008284 — and MicroEMACS is a widely-copied
public-domain program that I have prior knowledge of. So the measurement below is of
**reconstruction with a known program identity**, not reconstruction from nothing.
Everything structural (offsets, widths, register allocation, control flow, the ABI, the
codegen idioms, the K&R catalogue) was read out of the instructions and is unaffected.
The *names* are the part that recognition helped with, and they are scored separately
and discounted accordingly.

---

## 1. Fidelity

### 1.1 Headline numbers

| Measure | Result |
|---|---|
| Functions reconstructed with real bodies | 24 of 158 source functions (15%) |
| Semantically correct | **23 / 24 = 96%** |
| Semantically wrong | 1 (`getkey`, one constant) |
| Structs inferred | 5 (LINE, WINDOW, BUFFER, VIDEO, TERM) |
| Struct fields declared (LINE 5, WINDOW 11, BUFFER 9, VIDEO 2, TERM 11) | 38, **all 38 correct** in offset, width and order — including the 8 inferred from holes and marked `[S]`. I omitted `BUFFER.b_bname` entirely (never referenced in the code I read). |
| Manifest constants inferred (TRUE/FALSE/ABORT, HUGE, 5x WF\*, 2x BF\*, VFCHG, CTRL/META/CTLX, NBLOCK, NBUFN) | **16 / 17 correct**; the 17th (`SPEC 0x0800`) I invented and it does not exist |
| Functions identified but not transcribed (`[I]`/`[S]`) | ~55 listed; 2 wrong, 1 partly wrong → **95%** |
| Libc boundary | predicted 0x005E96; **exactly right** |
| Type model (int=16, long=32, ptr=32, char signed) | correct |
| Explicit open questions flagged in phase 1 | 5; all 5 resolved *in my favour* by the source |
| Total errors of any kind in the phase-1 output | **6** — 1 semantic, 1 over-inference, 1 caller-attribution slip, 2 naming/decomposition, 1 invented constant (§1.3) |

### 1.2 Per-function table

Order is as in `blind-reconstruction.c`. "CF" = control flow.

| # | Addr | My name | Real name | Source file | CF | Types | Verdict |
|---|---|---|---|---|---|---|---|
| 1 | 0x00011E | `gotobol` | `gotobol` | basic.c | identical | ok | exact |
| 2 | 0x0001C8 | `gotoeol` | `gotoeol` | basic.c | identical | ok | exact |
| 3 | 0x000132 | `backchar` | `backchar` | basic.c | identical | ok | **token-for-token** |
| 4 | 0x0001EA | `forwchar` | `forwchar` | basic.c | identical | ok | **token-for-token** |
| 5 | 0x005E0C | `inword` | `inword` | word.c | identical | ok | **token-for-token** |
| 6 | 0x003CD0 | `lowercase` | `fixname` | random.c | identical | **`unsigned char *` + `unsigned` both called correctly** | exact semantics, wrong name |
| 7 | 0x00253E | `lalloc` | `lalloc` | line.c | identical | ok | exact (`size+sizeof(LINE)` vs `sizeof(LINE)+size`) |
| 8 | 0x002636 | `lchange` | `lchange` | line.c | identical | ok | **token-for-token** |
| 9 | 0x0035E4 | `getccol` | `getccol` | random.c | identical | ok | exact (init-in-declaration not recovered) |
| 10 | 0x0019FC | `mlwrite` | `mlwrite` | display.c | identical | ok | **token-for-token**, incl. the whole `%d/%o/%x/%D/%s` switch and `default` |
| 11 | 0x001AC6 | `mlputs` | `mlputs` | display.c | identical | ok | exact; missed `register` on the parameter |
| 12 | 0x001AF8 | `mlputi` | `mlputi` | display.c | identical | ok | exact; `hexdigits` made a file global, really a function-local `static` |
| 13 | 0x001B70 | `mlputli` | `mlputli` | display.c | identical | ok | **token-for-token** |
| 14 | 0x001696 | `movecursor` | `movecursor` | display.c | identical | ok | **token-for-token** |
| 15 | 0x0016D8 | `mlerase` | `mlerase` | display.c | identical | ok | **token-for-token** |
| 16 | 0x005A3E | `upperword` | `upperword` | word.c | identical | ok | **token-for-token**, incl. `c -= 'a'-'A'` |
| 17 | 0x003698 | `showcpos` | `showcpos` | random.c | identical | **all int/long splits right, incl. `(100L*nbc)/nch`** | exact |
| 18 | 0x003338 | `getkey` | `getkey` | main.c | identical | ok | **WRONG**: mapped `0x1E` to `CTLX` — the binary says `ori.w #$100` = `CTRL` |
| 19 | 0x003260 | `execute` | `execute` | main.c | identical | ok | **token-for-token**, incl. `&keytab[NKEYTAB]` as a pointer bound |
| 20 | 0x0010F2 | `update` | `update` | display.c | identical incl. the `goto out` | ok | exact (`lgetc(lp,i++)` split into two statements) |
| 21 | 0x000FE0 | `vtmove` | `vtmove` | display.c | identical | ok | exact |
| 22 | 0x0010A4 | `vteeol` | `vteeol` | display.c | identical | ok | **token-for-token** |
| 23 | 0x000EE8 | `vtinit` | `vtinit` | display.c | identical | ok | **token-for-token** |
| 24 | 0x002FD2 | `main` | `main` | main.c | identical | ok | exact except `fixname` name and one ternary written in the other order; **one wrong claim about the signature** |

### 1.3 Where I was wrong, and whether the binary could have told me

**Error 1 — `getkey`, semantic.** I wrote `if (c == 0x1E) return (CTLX | getctl());`.
The instruction at 0x00336E is `ori.w #$100, d0`, which is `CTRL`, not `CTLX` (0x400).
The source says `if (c == CTRLCH) { c = getctl(); return (CTRL | c); }`.
**Detectable from the disassembly alone — trivially.** This was a transcription slip
while writing prose, not a failure of inference. It is the only semantic error in 24
functions, and it is the kind of error that a mechanical re-check of every immediate
against the listing would catch. Worth noting that it is *also* the kind of error that
produces a program which still builds and mostly works, which is exactly why it is
dangerous.

**Error 2 — `main`'s signature, an over-inference.** I wrote that because crt0 pushes
10 bytes (`argc` word, `argv` long, `envp` long) before `jsr main`, "main's real
signature has a third parameter it does not use". The source is `main(argc, argv)`.
**Not detectable from the binary**: in K&R C the caller may push more than the callee
declares, and nothing in the object records how many parameters `main` named. This is
precisely the BRIEF.md failure mode "generalising past read code" — I read the caller
and asserted something about the callee.

**Error 3 — `0x000440`, a naming/attribution slip.** I listed it as "helper of
forwpage/backpage". Its two callers, 0x000370 and 0x000416, lie inside `forwline`
(0x0002FA) and `backline` (0x00039A). It is `getgoal`, a helper of forwline/backline.
**Detectable from the disassembly** — I simply mis-read which function the caller
addresses fell inside.

**Error 4 — `0x003B8A` named `killtext`; the real name is `kill`.** Purpose right,
name wrong. Not recoverable.

**Error 5 — `SPEC 0x0800`, an invented constant.** I defined it while decoding the keytab
and gave it a comment that contradicts its own value ("0x312E or's 0x400", which is
`CTLX`, not 0x0800). No such flag exists: `ed.h` has only `CTRL 0x0100`, `META 0x0200`,
`CTLX 0x0400`. An invented constant with a self-inconsistent comment is exactly what the
`[V]/[S]/[I]` marking is meant to prevent, and I gave this one no mark at all.

**Error 6 — I labelled 0x004FCC..0x00570C "tos.c terminal driver + window.c".** There is
no `tos.c`; it is `termio.c` + `vt52.c` + `window.c`. Purpose right, decomposition
wrong. This *was* recoverable: the `term` struct at DATA 0x008AE6 holds
`t_open=0x50EC, t_close=0x4FD4, t_getchar=0x4FFC, t_putchar=0x4FDC, t_flush=0x4FF4`
(one contiguous run, `termio.c`) and `t_move=0x504E, t_eeol=0x5092, t_eeop=0x50B2,
t_beep=0x50D2, t_open=0x50EC` (a second contiguous run, `vt52.c`). Two runs, two files.
I read the table but did not read that structure out of it.

### 1.4 Things I flagged as uncertain in phase 1 — all five resolved my way

| Flagged | Resolution |
|---|---|
| `WINDOW.w_markp/w_marko` inferred from a 6-byte hole, `[S]` | Correct |
| `BUFFER.b_bufp/b_dotp/b_doto/b_markp/b_marko` inferred from a 16-byte hole, `[S]` | All correct |
| `goto out` in `update()` — "could not decide whether the source used a goto or a flag" | It is literally `goto out;` |
| `sizeof(LINE)` must be 12, but a `char l_text[1]` declaration gives 14 — "open question" | Source declares `char l_text[];`, a zero-length trailing array. sizeof == 12. |
| The unexplained constant `0x0000862C` bounding the keyboard-macro pointer | `&kbdm[NKBDM-6]`; `short kbdm[256]` sits at DATA 0x008438, `0x8438 + 250*2 = 0x862C`. My *reasoning* was right ("the macro buffer is not at 0x8638"); I just could not find the object boundary. See §4. |

I also correctly predicted, from the codegen, three facts the source confirms and that
are easy to get wrong:

* **`register` requests that the compiler denied.** In `showcpos` the source declares
  seven `register` variables; the binary grants six and puts `curline` at `-2(a6)`.
  In `update` the source declares four `register` pointers; the binary grants three and
  spills `vp2` to `-4(a6)` — which is why the `&vp2->v_text[0]` argument is computed by
  an ugly push/add/pop round trip while `&vp1->v_text[0]` is a clean `pea.l 2(a3)`.
  I called that out in phase 1 as "the register request was denied".
* **`char` is signed**, and `lgetc()` is a masking macro. Confirmed: `#define lgetc(lp,n)
  ((lp)->l_text[(n)]&0xFF)`.
* **`fixname` uses unsigned types.** I inferred `register unsigned char *` and
  `register unsigned` purely from a zero-extending `clr.w/move.b` load and `bcs`/`bhi`
  branches where the rest of the program uses `ext.w` and `blt`/`bgt`. The source is
  `register unsigned char *bp; register unsigned c;`. This is the single most
  encouraging result in the exercise: **a signedness distinction survived compilation
  and was read back correctly.**

### 1.5 What the compiler destroyed, in principle

Everything in this list is *provably* unrecoverable — the source differs from what any
correct reconstruction would produce, and no amount of reading the binary closes the gap:

* **All local and parameter names.** 222 parameters, ~200 locals.
* **All comments.** The source is heavily commented; the binary has none. Roughly a
  third of the source's line count is comment.
* **All macro names.** `WFHARD`, `BFCHG`, `NBLOCK`, `HUGE`, `METACH`, `CTRLCH`,
  `CTMECH`, `NBUFN`, `NFILEN`, `NKBDM`, `FIOSUC`… survive only as bare integers. Their
  *values* are recoverable; their identity is not. I recovered 16 values correctly and
  invented one constant that does not exist.
* **`static` vs external linkage.** `mlputi`'s `hexdigits` is a function-local `static`;
  in the object it is indistinguishable from a file-scope array. I guessed wrong.
* **Initialiser placement.** `register int col = 0;` and `col = 0;` after the
  declarations compile identically.
* **Equivalent loop and expression forms.** `c = lgetc(lp, i++)` vs
  `c = lgetc(lp, i); ++i;`. `(mflag>=0) ? n : (n ? -n : -1)` vs
  `mflag >= 0 ? n : (n == 0 ? -1 : -n)` — the compiler had already inverted the inner
  test, so the binary reads as my version, not the source's.
* **Operand order in commutative expressions.** Source `malloc(sizeof(LINE)+size)`;
  binary `addi.w #$c, d0` on `size`.
* **Conditional compilation.** `ansi.c` and `tcap.c` contribute **zero bytes** to TEXT
  (`ANSI 0`, `TERMCAP 0`), and `getkey` contains three complete alternative
  implementations under `#if LK201` / `#if VT100` / `#if !LK201 && !VT100`. From the
  binary, `getkey` looks like a small simple function; in the source it is 60 lines of
  which 45 are compiled out. **The binary cannot show you what was not compiled.** For
  a portable 1986 program this is the largest single category of destroyed information.
* **Argument-count mismatches.** `wrapword(n)` takes one parameter; `execute()` calls it
  as `wrapword()`. K&R C accepts this silently and the binary just doesn't push. From
  the binary the function looks like it takes no arguments.
* **Dead code that was compiled.** `wrapword`'s `register int cnt` is incremented and
  never read; it occupies `d7` in the binary. I would have reconstructed a variable that
  the source's author also should not have written.

---

## 2. The documented ABI: validated, with one refinement and one untestable claim

BRIEF.md/GUIDE.md's ABI was derived entirely from the four MWC compiler binaries.
ME is an independent application by a different author. Result:

### 2.1 Callee-saved `a3-a5` and `d3-d7` — **CONFIRMED**

Every one of the 210 `link.w a6` frames in ME saves a subset of exactly
`{d3,d4,d5,d6,d7,a3,a4,a5}` and nothing else. The largest observed sets are
`d5-d7/a3-a5` and `d3-d7/a5` — the full eight-register pool is exercised.

Better: the source lets the rule be stated exactly, and it is **mechanically
verifiable in both directions**:

> Data registers are granted **d7, d6, d5, d4, d3** — in source declaration order — to
> *scalar* locals and parameters declared `register`. Address registers are granted
> **a5, a4, a3** — in source declaration order — to *pointer* locals and parameters
> declared `register`. Requests past 5 scalars or 3 pointers are silently denied and the
> variable gets a stack slot. Locals **not** declared `register` always get a stack slot.

Checked against the source on all 24 functions; no exceptions. Examples:

| Function | Source `register` declarations, in order | Binary `movem` |
|---|---|---|
| `forwchar` | `register int n` | `d7` |
| `backchar` | `register int n`, `register LINE *lp` | `d7/a5` |
| `lalloc` | `register int used`, `register LINE *lp`, `register int size` | `d6-d7/a5` |
| `getccol` | `register int c, i`, `register int col`, `register WINDOW *lcurwp` | `d5-d7/a5` |
| `main` | `register int c, f, n, mflag` (no pointers) | `d4-d7` |
| `update` | `LINE *lp`, `WINDOW *wp`, `VIDEO *vp1`, `VIDEO *vp2`, `int i, j, c` — all `register` | `d5-d7/a3-a5`; `vp2` spilled to `-4(a6)` |
| `showcpos` | `LINE*`, `long`, `long`, `int`, `int`, `int`, `int` — all `register` | `d3-d7/a5`; `curline` spilled to `-2(a6)` |
| `wrapword` | `register int cnt`; `struct LINE *oldp` **not** register | `d7` only; `oldp` at `-4(a6)` |

That last row is the cleanest confirmation: two locals, one `register` and one not, and
the binary treats them differently exactly as the rule predicts.

### 2.2 `a0-a2` / `d0-d2` scratch — **CONFIRMED for a0/a1/a2 and d0/d1; d2 is unexercised**

* `d0`, `d1`, `a0`, `a1` are used everywhere without saving. Return value in `d0`.
* **`a2` is positively confirmed scratch.** Compiled code uses it as an extra address
  temporary inside a single expression, without saving it, at exactly three sites:
  0x00016A (`backchar`), 0x003BB2 and 0x003C06 (both in `kill`, computing
  `llength(curwp->w_dotp) - curwp->w_doto` — `a2` holds `curwp` while `a0`/`a1` evaluate
  the other subexpression). None of the three live ranges crosses a call.
* **`d2` is never used by compiled code in this program.** Every `d2` reference in ME is
  in hand-written assembly (crt0, and the long-arithmetic helpers, which save `d2-d3` or
  `d2-d4` around themselves). So ME gives *no positive evidence* that `d2` may be
  clobbered across a call — only that MWC's code generator never allocates it. The
  documented claim is not contradicted; it is simply not exercised here. **Record it as
  "d2 unallocated by the code generator" rather than "d2 is scratch"** until a binary is
  found where compiled code clobbers it across a call.

### 2.3 The `d0:d1` software float accumulator — **UNTESTABLE in ME**

> *Settled later, from a different source:* `../FLOAT-ABI.md` reads it out of
> `LIBC.A`'s named float modules. d0:d1 is confirmed as the **return** pair.
> This section's verdict about *ME* is unchanged and correct.


ME links **no floating-point code at all**:

* No source file mentions `float` or `double` (grepped: zero hits in 6 449 lines).
* The runtime helper block at 0x007604-0x007740 contains only
  `gemdos` (trap #1), `bios` (trap #13), signed long `*` `/` `%`, unsigned long `*`, and
  the unsigned 32-bit divide/multiply cores. There is no float helper.
* The bundled `printf` has no `e`/`f`/`g` conversion (no `cmpi #$65/$66/$67` anywhere).

So this claim remains supported only by the compiler binaries it was derived from. Say
so in BRIEF.md rather than presenting it as generally validated.

### 2.4 Frame and calling convention — confirmed in detail

* `link.w a6,#-F` where `F` **already includes** the 4·N bytes for the saved registers,
  which live at the *bottom* of the frame (`movem.l <set>,(a7)` immediately after the
  link, restored with `movem.l -4N(a6),<set>`).
* Arguments pushed right-to-left, caller pops with `addq.w`/`lea`.
* `int` is 16 bits: `sizeof(int)` in `mlwrite`'s vararg walk compiles to `+2`,
  `sizeof(long)`/`sizeof(char*)` to `+4`. `malloc` is called with a `move.w`.
* `showcpos`'s 8-argument `mlwrite` call pushes exactly 24 bytes
  (2+2+2+4+2+4+2+2 args + 4 for the format pointer) and is popped with `lea 0x18(a7),a7`
  — an independent cross-check of the whole type model in one instruction.

### 2.5 Codegen facts newly confirmed (worth adding to the toolchain notes)

* **Sparse `switch` → linear search.** MWC emits a DATA table of 6-byte
  `{short key; long target}` entries and searches it with
  `cmp.w (a0)+,d0 / dbeq d1,...`. The table holds the cases followed by **one extra
  entry whose key is a don't-care duplicate and whose target is the `default` arm** —
  falling out of the `dbeq` leaves `a0` pointing exactly at that last target. Instances
  in ME: 0x7FF4 (5+default, `mlreply`), 0x8018 (5+default, `mlwrite`), 0x803A
  (15+default, `isearch`), 0x80B6 (6+default, `queryrepl`). *A `dbeq` count of N-1 means
  N-1 real cases, not N.* Reading it as N would invent a case.
* **Dense `switch` → `cmpi.w #hi,d0 / adda.l #TABLE,a0 / movea.l (a0),a0 / jmp (a0)`**
  over a table of longs. Instances: 0x809C(7), 0x80E2(3), 0x80EE(9), 0x8112(3),
  0x811E(3).
* **`while (n--)` → `move.w n,d0 ; subq.w #1,n ; tst.w d0 ; beq`**, on the parameter in
  place; no copy is made.
* **No CSE across division.** `i/r` then `i%r` emits `divs.w` twice, the second followed
  by `swap d0`.
* **Globals are never cached.** `backchar` reloads `curwp` from BSS five times in
  fourteen instructions. A repeated absolute load is *not* evidence of a repeated source
  expression — it is the default.
* **TEXT layout preserves source order within a translation unit, and the Makefile's
  object order across them.** Verified end to end: `basic.c`'s fourteen functions appear
  at 0x11E, 0x132, 0x1C8, 0x1EA, 0x290, 0x2C6, 0x2FA, 0x39A, 0x440, 0x49E, 0x54C, 0x600,
  0x640, 0x6D2 in exactly the source's order, and the file order is
  crt0 / basic / buffer / display / file / fileio / line / main / random / region /
  search / spawn / termio / vt52 / window / word / libc — the `OBJ=` line of the
  Makefile, with `ansi.o` and `tcap.o` contributing zero bytes. **Translation-unit
  boundaries are recoverable from a binary**, which is the single most useful piece of
  global structure available and is worth a tool.

Recovered TU map for ME (all boundaries confirmed against the source):

| Range | File |
|---|---|
| 0x000000–0x00011E | crt0 (asm) |
| 0x00011E–0x000786 | basic.c |
| 0x000786–0x000EE8 | buffer.c |
| 0x000EE8–0x001BF2 | display.c |
| 0x001BF2–~0x002434 | file.c |
| ~0x002434–0x00253E | fileio.c |
| 0x00253E–0x002FD2 | line.c |
| 0x002FD2–0x0035E4 | main.c |
| 0x0035E4–0x003D08 | random.c |
| 0x003D08–~0x003F1E | region.c |
| ~0x003F1E–0x004BDA | search.c |
| 0x004BDA–0x004FCC | spawn.c |
| 0x004FCC–0x00504E | termio.c |
| 0x00504E–0x0050FA | vt52.c |
| 0x0050FA–0x005882 | window.c |
| 0x005882–0x005E96 | word.c |
| 0x005E96–0x007FF4 | bundled libc |

---

## 3. The K&R point: what 6 449 lines of real 1986 C actually contain

GUIDE.md §5 argues that "a modern compiler in your validation loop is not neutral — it
silently prunes the search space", and cites cast-as-lvalue as a construct GCC removed.
This corpus lets that be tested rather than asserted.

### 3.1 Headline

Compiling all 17 `.c` files with `clang 21` at its **default** standard
(`-DGEMDOS -fsyntax-only -w -ferror-limit=0`):

> **569 hard errors.** Every file except `tcap.c` (which is entirely `#if`'d out) fails.

Compiling the *same, unmodified* files with `-std=gnu89`:

> **2 hard errors**, in two lines. After fixing those two lines, **0 errors** across all
> 6 449 lines, with 694 warnings under `-Wall`.

That is the whole finding in two numbers. The claim in GUIDE.md is **supported in its
strong form** — a present-day compiler at its default settings rejects essentially
100% of this corpus — and **refuted in its specific example**: this source contains no
cast-as-lvalue and no `=op` assignment forms at all.

### 3.2 Catalogue, with counts

Function shape (158 function definitions in the corpus, **zero prototypes anywhere**):

| Construct | Count | Modern default | `-std=gnu89` |
|---|---|---|---|
| K&R (non-prototype) function definitions | 158 / 158 | error (117 sites diagnosed) | warning `-Wdeprecated-non-prototype` |
| Definitions with **no return type written** (implicit `int`) | 154 / 158 | error `-Wimplicit-int` (141 sites) | warning |
| Total parameters | 222 | — | — |
| Parameters left **undeclared** (implicit `int`) | 158 / 222 (71%) | error `-Wimplicit-int` | silent |
| Parameter-declaration lines using `register` | 36 | ok | ok |
| Functions called with **no declaration in scope** | 268 call sites, **75 distinct functions** | error `-Wimplicit-function-declaration` | warning |
| …of which library functions (`strcpy`, `malloc`, …) | 21 sites | error | warning + `-Wincompatible-library-redeclaration` |
| `extern int f();` later defined with parameters | 9 | warning (C23 conflict) | warning |
| Explicit return type on the definition | 4 / 158 (`lalloc`, `wpopup`, `isrch_peek`, `isrch_undo`) | ok | ok |

Declarations and initialisers:

| Construct | Count | Modern default | `-std=gnu89` |
|---|---|---|---|
| Brace-less initialiser for an array of structs (`keytab[] = { CTRL\|'@', &setmark, ... }`) | 74 elements, 1 declaration | warning `-Wmissing-braces` | warning |
| **Scalar initialiser for an array** — `short kbdm[NKBDM] = CTLX\|')';` | 1 | **hard error** | **hard error** |
| Zero-length trailing array member (`char l_text[];`, `char v_text[];`) | 2 | accepted (C99 FAM) | accepted |
| Unsized array parameters (`char vline[];`) | 7 | ok | ok |
| `unsigned` with no `int` | several | ok | ok |

Statements and preprocessor:

| Construct | Count | Modern default | `-std=gnu89` |
|---|---|---|---|
| `return;` inside a function that returns `int` | 1 (`updateline`) | **hard error** `-Wreturn-mismatch` | **hard error** |
| Falling off the end of a value-returning function | 28 sites | warning `-Wreturn-type` | warning |
| Assignment as a condition without parentheses (`while (c = *bp)`) | 1 | warning `-Wparentheses` | warning |
| `&&` inside `||` without parentheses | 1 | warning `-Wlogical-op-parentheses` | warning |
| Trailing tokens after `#endif` (`#endif TERMCAP`) | 1 | warning `-Wextra-tokens` | warning |
| `register` variable set and never used | 1 (`wrapword`'s `cnt`) | warning | warning |
| Cast used as an lvalue | **0** | — | — |
| `=+` / `=-` / `=*` old assignment forms | **0** | — | — |

### 3.3 What this does to the project's claim

**Supports the general claim, hard.** A 2026 compiler at defaults rejects this source
569 times. If you build a validation loop that requires "the candidate source must
compile", and you use a modern compiler at its defaults, you have excluded 154 of 158
possible function headers before you start, and you can never write a call to a function
you have not yet reconstructed. That is not a minor inconvenience — it structurally
changes the order in which you are permitted to work. The correct mitigation is exactly
what BRIEF.md's deliverable rule should say: **validate with `-std=gnu89`**, and record
that as the spelling space searched.

**Refutes the specific example, in this corpus.** There is no cast-as-lvalue and no
`=op` form in 6 449 lines of genuine 1986 application C. The two constructs that a
modern compiler rejects *outright* here are much more mundane and much easier to miss:

1. a scalar initialiser for an array (`short kbdm[NKBDM] = CTLX|')';`), and
2. `return;` from an `int` function.

Both are one-line, one-token fixes. **The 1986/2026 gap in this corpus is 99.7% breadth
and 0.3% depth**: an enormous number of trivially-fixable declaration-shape diagnostics,
and two real semantic constructs. That is a materially different risk profile from
"GCC removed a construct you need". It means:

* the *search-space pruning* worry is real and quantified, but it bites on **declaration
  shape**, not on expression forms;
* a `__GNUC__`-switched macro is the right tool for the rare deep case, but the routine
  fix is a single `-std=gnu89` flag;
* and BRIEF.md should stop implying that unusual expression forms are the main hazard.
  In this corpus they are absent. The main hazard is that **implicit declaration lets
  1986 source call functions that do not exist yet**, and no modern default toolchain
  will let you reproduce that.

One caveat worth stating: `ansi.c` and `tcap.c` compile to nothing here, and `getkey`
carries three mutually exclusive bodies. Conditional compilation means the *binary*
exercises about 85% of the corpus. The K&R counts above are for the whole corpus, which
is the right denominator for "what would a modern compiler reject", but not for "what is
reachable from the binary".

---

## 4. What would have helped most

**Not a new datum — a decoder for one already in every function.**

The prologue of every MWC-compiled function is a direct read-out of the source's
`register` declaration list. From `link.w a6,#-F` plus `movem.l <set>,(a7)` you get,
before reading a single instruction of the body:

* the number of `register` **scalars** declared (count of `d7..d3` in the set, in
  declaration order),
* the number of `register` **pointers** declared (count of `a5..a3`, in declaration
  order),
* whether any `register` request was **denied** (5 data registers or 3 address registers
  saved ⇒ look for spilled locals in the frame), and
* `F − 4·|set|` = the bytes of genuine stack locals, which with the argument-pop sizes at
  the call sites gives you the local variable list's total width.

I used this ad hoc and it was right 24 times out of 24, including the awkward cases
(`update`'s spilled fourth pointer, `showcpos`'s spilled seventh scalar, `wrapword`'s
one-register-one-stack pair). Formalised into `scripts/`, it would let the next person
start each function with its declaration list already known — which is exactly the
information that makes the difference between transcribing a function and *understanding*
it. **This is the highest-value addition to BRIEF.md.**

Second-highest, and the thing that actually left a hole in my phase-1 output:
**DATA/BSS object boundaries.** The one constant I could not explain (`0x0000862C`) was
`&kbdm[NKBDM-6]`, and the only reason it was opaque is that I had no way to say where the
`kbdm` object started. Object extents are largely recoverable — walk DATA and BSS
splitting at every address that code takes as a base, then read the gaps — and they hand
you every array dimension for free: `NKBDM=256` (0x8438..0x8638), `NBUFN=16` (from the
frame passed to `strcpy(bname,"main")`), the 74-entry `keytab` (0x8638..0x87F4, bounded
by a *pointer compare against the next object's address*, which is the source's
`&keytab[NKEYTAB]`). A `scripts/objmap.py` that prints DATA/BSS objects with their
referencing code sites is worth more than another decoded table.

Third: **a translation-unit clustering tool**. §2.5 shows TU boundaries are exactly
recoverable, and they are the map that tells you what you have and have not done. I
recovered them in phase 2 by looking at the answer; a tool that clusters functions by
shared static data and contiguity would recover them in phase 1.

**What would *not* have helped:** more disassembly. My one semantic error was a
transcription slip on a constant that was sitting in the listing. The remedy for that is
mechanical (diff every immediate in the reconstruction against the listing), not
informational.

---

## 5. Bottom line for the wider project

* Reconstruction of MWC 1.0.4 output is **semantically reliable at ~96%** on functions
  actually transcribed, and the residual error was a clerical slip, not an inference
  failure.
* **Struct recovery was perfect** (44/44 fields), including fields inferred from unread
  holes. Byte offsets in displacements are the strongest signal in these binaries.
* **Signedness survives** and can be read back from branch selection (`bcs`/`bhi` vs
  `blt`/`bgt`) and load form (`clr.w`+`move.b` vs `move.b`+`ext.w`). I called an
  `unsigned char *` correctly on that evidence alone.
* The documented **ABI holds**, and can now be stated as a bidirectional rule linking
  `register` declarations to the prologue. `d2` should be downgraded from "scratch" to
  "never allocated". The float-accumulator claim is **untested** by this binary.
* The **K&R hazard is real and quantified** (569 → 2 → 0 errors), but its shape is
  declaration syntax, not exotic expressions. `-std=gnu89` in the validation loop, plus
  recording that you did, closes ~99.7% of it.
* The single largest category of destroyed information is not names or comments — it is
  **conditional compilation**. `getkey` is 60 source lines of which the binary contains
  15, and two whole source files contribute zero bytes. No reconstruction from a binary
  can recover a portable program's other ports, and any claim of "complete" reconstruction
  should be read as "complete for this configuration".

---
---

# PART II — FULL-CORPUS SCORING (all 146 compiled functions)

**Scored by a third party who read the ground truth.** Part I above scored the
24 functions of phase 1 and reported **96%**. Part I is not retracted; where
Part II contradicts it the contradiction is stated explicitly (§II.9). Part II
scores the *whole* reconstruction — phase 1 (24 bodies), phase 2 (47 new
bodies, 0x000110–0x0031AA) and phase 2B (75 new bodies, 0x0031AA–0x005E96) —
against `ME/source-groundtruth/`.

`ME/blind-reconstruction.c` was **not edited**. Every correction below lives here.

## II.0 Denominators, corrected

Part I said "24 of 158 source functions (15%)". Both numbers were wrong.

| | count |
|---|---|
| Function definitions in the 17 `.c` files | **162** |
| …compiled out by `#if` for the GEMDOS build | **16** |
| **Functions actually in `ME.TOS` (excl. bundled libc)** | **146** |
| Functions with a reconstructed body | **146 — 100%** |

The 146 = ansi 1 + basic 14 + buffer 9 + display 16 + file 8 + fileio 5 +
line 10 + main 11 + random 15 + region 5 + search 20 + spawn 2 + termio 5 +
vt52 5 + window 11 + word 9. The three passes' own arithmetic
(24 + 47 + 75 = 146) is exactly right, and the union of `link a6` sites really
was the complete function set, as phase 2B claimed.

The brief for this scoring said "~122 functions". That is also an undercount.
**The reconstruction is complete for the compiled configuration.**

## II.1 BODY semantics — the number that measures disassembly reading

This is scored on the reconstructed body only. Names, local names, `register`
attributions and declaration order are scored separately (§II.4, §II.6).

| verdict | count | share |
|---|---|---|
| **Equivalent** — token-for-token, or differing only in a provably unrecoverable spelling | **141** | 96.6% |
| **Wrong** — observable behaviour differs from the source | **2** | 1.4% |
| **Detectable misread, behaviour unchanged** | **3** | 2.1% |

Five functions carry a defect: `getkey`, `isearch`, `mlreply`, `readin`,
`ltoa`. All five are given in full in §II.2. Every one of the five was
**detectable from the listing that was in front of the reader** — not one is an
inference failure or a missing-information failure.

By pass:

| pass | new bodies | wrong | misread | clean |
|---|---|---|---|---|
| phase 1 (0x00011E–0x002FD2 selection) | 24 | 1 (`getkey`) | 0 | 23 = **95.8%** |
| phase 2 (0x000110–0x0031AA) | 47 | 0 | 3 (`mlreply` ×2, `readin`, `ltoa`) | 44 = **93.6%** |
| phase 2B (0x0031AA–0x005E96) | 75 | 1 (`isearch`) | 0 | 74 = **98.7%** |

Accuracy did **not** degrade as coverage went from 16% to 100%. That is the
most reassuring single result here, and it is the opposite of what a
"the easy functions were done first" objection predicts.

Some individually hard bodies that came out token-for-token: `update` (876
bytes, three phases, a real `goto out`), `ldelnewline` (726 bytes, the largest
in the range, including the correct pre-update window fix-up ordering),
`linsert` (650), `splitwind` (474), `getregion` (430), `readin` (446),
`filevisit` (760, three copies of the buffer-switch dance), `updateline` (298,
including the source's own unbounded `while (cp3[-1] == cp4[-1])` latent bug,
reproduced faithfully), `backsrch`, `forwsrch`, `makelist`, `queryrepl`.

## II.2 Every wrong body, in full

### W1 — `getkey` 0x003338 · WRONG · phase 1 · already scored in Part I

Reconstruction: `if (c == 0x1E) return (CTLX | getctl());`
Source: `if (c == CTRLCH) { c = getctl(); return (CTRL | c); }` with
`#define CTRLCH 0x1E`. The instruction at 0x00336E is `ori.w #$100,d0`.
Confirmed exactly as Part I §1.3 Error 1 states. A transcription slip on an
immediate that was on the screen.

### W2 — `isearch` 0x0041EC · WRONG · phase 2B · **new finding**

The pass read the sparse table at 0x00803C correctly and wrote its 15 case
values out in a comment: `0x02 0x06 0x07 0x0A 0x0D 0x0E 0x10 0x11 0x12 0x13
0x15 0x18 0x1B 0x1E 0x7F`. Its reconstructed `switch` then contains only
**13** of them. `case 0x0E` (^N) and `case 0x10` (^P) are absent.

The table says why they matter:

```
 1 key=0x0006 target=0x0042F6      case CCHR('F')   \ direction-flip preamble
 9 key=0x0013 target=0x0042F6      case CCHR('S')   /
 5 key=0x000E target=0x00431C      case CCHR('N')   <-- fall-through target
 0 key=0x0002 target=0x004394      case CCHR('B')   \
 8 key=0x0012 target=0x004394      case CCHR('R')   /
 6 key=0x0010 target=0x0043BA      case CCHR('P')   <-- fall-through target
```

and the code confirms it — 0x0042F6 is the `dir == SRCH_BACK` flip, and
0x00431C is the instruction immediately after it:

```
0042F6  cmpi.w #$fffe, $8(a6)     if (dir == SRCH_BACK) {
0042FC  bne.b  $431c
0042FE  moveq  #$ff, d0             dir = SRCH_FORW;
...
004318  move.w d0, -$c(a6)          success = TRUE;
                                   }
00431C  tst.w  -$c(a6)             /* case CCHR('N'): */
```

The source has `case CCHR('S'): case CCHR('F'):` falling through into a
separate `case CCHR('N'):` label, and likewise `case CCHR('R'): case
CCHR('B'):` into `case CCHR('P'):`. The reconstruction folded the fall-through
into the flip arms and left ^N and ^P unhandled, so in the reconstructed
program they reach `default:`, take the `c < 0x20` path, and run
`execute(CTRL|'N')` = `forwline` and `execute(CTRL|'P')` = `backline` instead
of find-next / find-previous. **Two of fifteen arms, in the one function where
the pass wrote "I read every arm".** Fully detectable: two table targets point
at addresses the pass never accounted for.

### W3a — `mlreply` 0x001786 · duplicated arm from a **refuted premise** · phase 2

The pass wrote out `case 0x7F` as a complete second copy of `case 0x08`, and
justified it at length:

> "case 0x08 and case 0x7F share a target, 0x0018AE — but they are NOT
> adjacent in the table (0x08 is entry 1, 0x7F is entry 4), and cc0 emits case
> values in SOURCE ORDER without sorting. Adjacent `case 0x08: case 0x7F:`
> labels would have produced ...,0x08,0x7F,0x0D,0x15,... They did not. So the
> source must have TWO separate arms with identical bodies … I have written the
> duplicate out, because writing `case 0x08: case 0x7F:` would not reproduce
> the table."

The source is:

```c
		case 0x7F:			/* Rubout, erase	*/
		case 0x08:			/* Backspace, erase	*/
```

— adjacent labels, one arm. **The premise is false: MWC's `cc` sorts sparse
switch keys into ascending order.** Four for four in this binary:

| table | keys as emitted | keys in source order |
|---|---|---|
| 0x007FF4 `mlreply` | 07 08 0D 15 7F | 0D 07 7F 08 15 |
| 0x008018 `mlwrite` | 44 64 6F 73 78 | 64 6F 78 44 73 |
| 0x00803C `isearch` | 02 06 07 0A 0D 0E 10 11 12 13 15 18 1B 1E 7F | (unsorted) |
| 0x0080B8 `queryrepl` | 07 20 21 2C 2E 6E | 20 2C 2E 07 21 6E |

**Source case order is destroyed by this compiler, and the sentinel is a copy
of the LOWEST key, not of "entry 0 in source order".** This should replace the
"source order" claim in the toolchain notes. It is the only case in the whole
corpus where a stated codegen rule turned out to be wrong, and it produced
exactly one wrong body — a strong argument for the passes' practice of writing
the premise down next to the conclusion.

### W3b — `mlreply` 0x001786 · misplaced `(*term.t_flush)()` · phase 2

Reconstruction, rubout arm:
```c
    if (cpos != 0) { ... }
    (*term.t_flush)();
    break;
```
Source: the flush is **inside** the `if`. The binary says so unambiguously:
`0018B0 beq.w $17e0` jumps straight to the loop top when `cpos == 0`,
bypassing the `jsr (a0)` on `t_flush` at 0x001924. Behaviour is invisible
because `ttflush()` is empty in this build, but the statement is in the wrong
block and the branch target proves it.

### W4 — `readin` 0x001F38 · wrong string literal · phase 2

Reconstruction: `mlwrite("");` Source: `mlwrite(" ");` — one space.
`001F40 move.l #$82f9,-(a7)` and DATA 0x0082F9 holds `" \0"`; the empty
string in that object is at 0x0082FA. A one-byte read of DATA, missed.

### W5 — `ltoa` 0x000C26 · wrong loop condition · phase 2

Reconstruction: `while (width > 0) buf[--width] = ' ';`
Source: `while (width != 0) buf[--width] = ' ';`
The binary is `000C8A tst.w d7 / 000C8C beq.b $c9a` — an equality test, not
`ble`. Behaviour is identical for all reachable inputs. A branch mnemonic read
as the wrong relation, which is the same class of slip as W1.

### Not errors, listed so they are not mistaken for errors

`wrapword` reconstructed with no parameter (source: `wrapword(n) int n;`) —
the caller in `execute` passes none, K&R allows it, the binary cannot show the
declared arity. `deblank`'s one-argument `ldelete(nld)` — **the source really
says that**; the pass put the emitted form in a `#if 0` arm and a compilable
form in the `#else`, which is the correct handling of a construct a modern
compiler rejects. `replace_one`'s `case 1` bracketing, `capword`'s shared
lputc tail, `isearch`'s `goto addchar` spelling — all three flagged `[S]` by
the pass, all three semantically identical to the source. The ~11 added
`return (0);` statements — flagged as the reconstructor's own, and the source
does indeed fall off the end.

## II.3 STRUCT fields — counted as fields

| struct | fields | offset/width/order | names |
|---|---|---|---|
| LINE | 5 | 5/5 | 5/5 |
| WINDOW | 11 | 11/11 | 11/11 |
| BUFFER | 10 | 10/10 | 10/10 |
| VIDEO | 2 | 2/2 | 2/2 |
| TERM | 11 | 11/11 | 9/11 (`t_getc`→`t_getchar`, `t_putc`→`t_putchar`) |
| REGION | 3 | 3/3 | 3/3 |
| KEYTAB | 2 | 2/2 | 1/2 (`key`→`k_code`; the §2 table comment has `k_code` and is right) |
| ISCMD (= `SRCHCOM`) | 3 | 3/3 | 0/3 (`cmd/dotp/doto` → `s_code/s_dotp/s_doto`) |
| **total** | **47** | **47/47 = 100%** | **41/47 = 87%** |

`sizeof` closed on all four measurable structs: LINE 12, WINDOW 28,
BUFFER 118, VIDEO 2, ISCMD 8. **Layout recovery is perfect over 47 fields**,
including the 8 that phase 1 inferred from unread holes and marked `[S]`, and
including `BUFFER.b_bname` which phase 1 omitted entirely and phase 2 found.
Struct tag names: 7 of 8 (ISCMD is `SRCHCOM`).

Part I §1.1 said "38 fields, all 38 correct" and §5 said "44/44". Neither is
the final figure; **47/47** is.

Notable: `REGION.r_size` was written `short` against recall's `long`, with the
note "This is a real difference from the MicroEMACS I recall, and it is [V]".
The source is `short r_size;`. And `ISCMD` was tiled at stride 8 with the
fields at +0/+2/+6 — the source's `int s_code; LINE *s_dotp; int s_doto;` on a
16-bit-`int` compiler, exactly.

## II.4 CONSTANTS and table dimensions

**Manifest constants — values.** 45 of 46 correct (**98%**). The one failure is
phase 1's invented `SPEC 0x0800`, which does not exist; phases 2 (C7) and 2B
(b) both independently searched for it and reported it unsupported, without
being allowed to delete it. Correct: TRUE/FALSE/ABORT, HUGE 1000, all five
`WF*`, both `BF*`, VFCHG, CTRL/META/CTLX, NBLOCK 16, KBLOCK 256, NFILEN 80,
NBUFN 16, NLINE 256, NKBDM 256, NPAT 80, NKEYTAB 74, NSRCH 128, all four
`FIO*`, CFCPCN, CFKILL, all six `SRCH_*` sub-codes, `SRCH_BEGIN` 0, the three
`F*` replace-case codes, t_nrow 24, t_ncol 80.

**Table and array dimensions — 25 claims, 25 correct (100%).**
`keytab` 74×6; `kbdm` 256 words with `kbdm[0] = CTLX|')'`; `cmds[128]` at
stride 8; the four sparse switch tables at 5, 5, 15 and 6 real cases plus
sentinel; the five dense tables at 7, 3, 9, 3, 3 longs (including the
correct reading that `ttgetc`'s 9-entry table has only 4 real arms and 5
default-filled holes, and that `isrch_undo`'s -6 slot doubles as the default);
`pat[80]`; `line[128]` with guards at `&line[33]` and `&line[127]`
(source: `&line[1+1+6+1+6+1+NBUFN+1]` and `&line[128-1]`); `b[7]`
(source `b[6+1]`); `tpat[110]` guard 96 (source `NPAT+26+2+1+1`,
`NPAT+20-4`); `tpat[100]` guard 94 (source `NPAT+20`, `NPAT+20-6`);
`buf[32]`, `buf[64]`, `line[256]`, `fname[80]`, `bname[16]`,
`&bname[NBUFN-1]`.

That last cluster deserves emphasis. Four array sizes and two overflow guards
that the passes explicitly marked "the source spelling of both constants is
[I]" came out at exactly the right numeric values — 110, 100, 96, 94 — read
off frame arithmetic alone.

## II.5 The `[K!]` and K-INFERENCE cases, individually

### `[K!]` — recall contradicted the binary and the binary was followed

**Every one of these came out right. 7 for 7.**

| # | claim | source | verdict |
|---|---|---|---|
| K!1 | recall said `itoa`; third arg is a `long`, so renamed **`ltoa`** | `ltoa(buf, width, num) … register long num;` | **RIGHT** — and the *name* is right too |
| K!2 | `forwline`/`backline` do `curgoal = curcol`, **not** `curgoal = getccol(FALSE)` | `curgoal = curcol;` | **RIGHT** |
| K!3 | `makename` splits on `':'` and `'\\'` and cuts at `';'`, not `'/'` | `#if MSDOS \|\| GEM` arm, verbatim | **RIGHT** |
| K!4 | this port folds every typed name to lower case, at six sites | `#if GEM fixname(...) #endif` at exactly those six sites plus `main` | **RIGHT** |
| K!5 | `makelist`'s two counters are `long`, not `int` | `register long nlines; register long nbytes;` | **RIGHT** |
| K!6 | `gotoline` is the **last** function in the basic-motion file, after `swapmark` | `basic.c` ends with `gotoline` | **RIGHT** |
| K!7 | `REGION.r_size` is a `short`, not the `long` later MicroEMACS uses | `short r_size;` | **RIGHT** |

A further seven claims of the same character, phrased as "this differs from the
MicroEMACS I recall" without the `[K!]` tag, also all came out right:
`quickexit` saves only `curbp` with no buffer-list walk; `nextwind` touches no
mode line; `yank` calls the `newline` *command* (0x00390C) and not `lnewline`;
`eq` folds case unconditionally with no `EXACT` switch; `wrapword`'s `cnt` is
computed and never read; `twiddle`/`deblank`/`getccol` hold `curwp` in an
address register because the source names a local (`lcurwp`) rather than
because the compiler cached a global; `delfword` declares `size` **before**
`doto`, "the reverse of what I would have guessed".

> **14 for 14. Every single time recall and the binary conflicted and the
> reader followed the binary, the binary was right.** There is no counterexample
> anywhere in the corpus. This is the only direct evidence in the exercise on
> whether reading beats familiarity, and it is unanimous.

### K-INFERENCE — recall doing structural work rather than labelling

**K-INF1, `getregion` 0x003F1E.** Recalled declaration order `(rp) flp, blp,
fsize, bsize` → predicted `a5, a4, a3, d7, d6`. Source: exactly that.
**5/5 right**, and the five local names are the source's own.

**K-INF2, `forwsrch` 0x004BDA** (reconstructed as `forwscan`). Recalled order
`clp, cbo, tlp, tbo, pp, c` → predicted `a5, d7, a4, d6, a3, d5`. Source:
exactly that. **6/6 right**, and again the six local names are the source's.

Both succeeded. Both should be read with the caveat the passes themselves
supplied: the prologue mask already constrained *how many* of each class there
were, so recall was choosing an ordering inside a small space, not conjuring
it. Note the asymmetry — in `forwsrch` recall got all six *local* names right
while the *function* name it coined (`forwscan`) is wrong.

## II.6 NAMES, split by marking — the number that measures recall

Function names, 146 functions (145 name claims; 0x000110 was deliberately left
unnamed):

| marking | meaning | claims | correct | accuracy |
|---|---|---|---|---|
| unmarked / `[K]` | **recalled** from knowing MicroEMACS | 131 | 122 | **93.1%** |
| `[I]` | **coined from observed behaviour** | 13 | 5 | **38.5%** |
| `[V]` | **read out of the binary** (a diagnostic string) | 1 | 1 | 100% |
| `[-K]` | refused to name | 1 | — | — |

Across *all* name claims — functions, globals, manifest constants, struct tags,
struct fields and the locals the passes flagged:

| | claims | correct | accuracy |
|---|---|---|---|
| **Recalled (`[K]` / phase-1 unmarked)** | 244 | 230 | **94.3%** |
| **Coined from behaviour (`[I]`)** | 30 | 7 | **23.3%** |
| **Read out of the binary (`[V]`)** | 1 | 1 | 100% |

> **This is the single most important table in this report.** A blended
> "name accuracy of about 90%" would be an artefact of the fact that 89% of the
> name claims are recall. **Naming from behaviour alone runs at roughly one in
> four.** Any project that reports a name figure without this split is
> reporting the training data, not the method.

### The `[I]` names in full — the interesting number, itemised

Correct (7 of 30): `getctl` · `searchagain` · `isrch_pop` · `isrch_undo` ·
`isrch_prompt` · `ctlxe`'s locals `af` and `an`.

Wrong (23 of 30):

| coined | actual |
|---|---|
| `isrch_push` | `isrch_cpush` |
| `isrch_mark` | `isrch_lpush` |
| `isrch_lastcmd` | `isrch_peek` |
| `promptpattern` | `isrch_dspl` |
| `replace_one` | `replstring` |
| `forwscan` | `forwsrch` |
| `backscan` | `backsrch` |
| `ttinit` | `vt52open` |
| `ISCMD` / `cmd` / `dotp` / `doto` | `SRCHCOM` / `s_code` / `s_dotp` / `s_doto` |
| `cmd_hist` / `cmd_offset` | `cmds` / `cip` |
| `lastsearch` | `srch_lastdir` |
| `CMDBUFLEN` | `NSRCH` |
| `IS_FWD` / `IS_REV` / `IS_REVAGAIN` / `IS_FWDAGAIN` / `IS_NOCMD` / `IS_CHAR` | `SRCH_FORW` / `SRCH_BACK` / `SRCH_PREV` / `SRCH_NEXT` / `SRCH_NOPR` / `SRCH_ACCM` |
| `qreplace` *(marked `[K]`, but a recall failure)* | `queryrepl` |
| `rest` | `flgc` |

The pattern is sharp and useful. The 7 hits are names where the *behaviour
dictates the word* — a routine that pops a stack gets called `isrch_pop`; a
routine that undoes gets called `isrch_undo`; a flag/count pair for an argument
gets called `af`/`an`. The 23 misses are all cases where the author picked an
idiosyncratic abbreviation (`cpush`/`lpush`/`peek`/`dspl`/`srch`/`cip`) or a
prefix convention (`SRCH_`, `s_`) that behaviour cannot imply. **Coined names
are reliable for *semantics* and unreliable for *identity*.** They should never
be presented as recovered symbols.

One case cuts the other way and is worth recording. `isrch_find` is the only
function in 146 whose name the binary actually *states* — the diagnostic
literal at DATA 0x0089AD reads `"bad call to isrch_find"`. Phase 2B marked it
`[V]` for exactly that reason. **Diagnostic strings are the only true symbol
source in a stripped binary, and this corpus offers precisely one.**

### Recall failures among the `[K]` names, in full

9 function names: `lowercase`→**`fixname`** (phase 1) · `killtext`→**`kill`** ·
`fisearch`→**`forwisearch`** · `risearch`→**`backisearch`** ·
`qreplace`→**`queryrepl`** · `ttmove`→**`vt52move`** · `tteeol`→**`vt52eeol`** ·
`tteeop`→**`vt52eeop`** · `ttbeep`→**`vt52beep`**.

The four `tt*` misses are one mistake, not four: the pass assumed the whole
terminal layer was `termio.c` when 0x00504E–0x0050FA is `vt52.c`, whose
functions are `vt52*`. Part I §1.3 Error 6 had already diagnosed the
two-contiguous-runs structure from the `term` table without drawing the naming
conclusion.

Two of these are *regressions* against an earlier pass's guess: phase 1's
"WHAT IS NOT RECONSTRUCTED" list guessed **`queryrepl`** at 0x0048BA, which is
correct, and phase 2B replaced it with `[K]` `qreplace`, which is not. The same
happened at 0x0041C4: phase 2B's keytab decode row 19 labels it `forwsearch`
(wrong; it is `forwisearch`) while its own §228 calls it `fisearch`.
**Recall is not monotonic across passes, and a later pass's `[K]` is not
evidence against an earlier pass's `[I]`.**

Non-function recall was very strong: 30 of 32 global names right (`term`,
`sgarbf`, `mpresf`, `vtrow`, `vtcol`, `ttrow`, `ttcol`, `hexdigits`, `vscreen`,
`pscreen`, `currow`, `curcol`, `fillcol`, `thisflag`, `lastflag`, `curbp`,
`curwp`, `wheadp`, `bheadp`, `blistp`, `curgoal`, `keytab`, `kbdm`, `kbdmip`,
`kbdmop`, `kbufp`, `kused`, `ksize`, `ffp`, `pat`, `tabsize`; only phase 1's
`kbdptr`, superseded by phase 2's own correction C3, is wrong), and 29 of 30
manifest-constant names right including the ten (`NFILEN`, `NBUFN`, `NLINE`,
`KBLOCK`, `NKBDM`, `FIOSUC`, `FIOFNF`, `FIOEOF`, `FIOERR`, `CFCPCN`) that
phase 2 established the *values* of by reading and then named from memory.

## II.7 The 0x00411E resolution, checked against source

Two passes disagreed. One named 0x00411E `sreplace` and 0x0041D8
`backsearch`; the other named 0x00411E `backsearch` and read 0x0041D8 as
reverse *incremental* search. Phase 2B resolved it from the binary in favour of
the second and wrote out its reasoning (the "Reverse search" prompt at
0x0088D3, the call to the backward scanner at 0x004CC6, `moveq #$fe` →
`lastsearch = -2`, "no replacement string, no second prompt, no replace logic";
and 0x0041D8 as a 20-byte wrapper that pushes -2 into the history-clearing
engine at 0x0041EC).

**The source agrees completely.** `search.c`:

```c
backsearch(f, n)          /* 0x00411E */
{	if ((s=readpattern("Reverse search")) != TRUE) return (s);
	if (backsrch() == FALSE) { mlwrite("Not found"); return (FALSE); }
	srch_lastdir = SRCH_BACK;   …
backisearch(f, n)         /* 0x0041D8 */
{	return (isearch(SRCH_BACK)); }
```

and `main.c`'s `keytab` binds `META|'R'` → `&backsearch` and `CTRL|'R'` →
`&backisearch`. So:

* **0x00411E is `backsearch` — the resolved answer is right.** The rejected
  `sreplace` reading was wrong; there is no `sreplace` in this program.
* **0x0041D8 is reverse incremental search — right in substance.** The coined
  name `risearch` is wrong; the source calls it `backisearch`.
* Query-replace does exist and is elsewhere, at 0x0048BA, exactly as the
  resolution said.

**A resolved disagreement that came out right, on the substance, in the one
place where two independent readings of the same bytes conflicted.** The
residual error is a name, in the category §II.6 already shows is unreliable.

## II.8 Open questions and flagged uncertainties — do the newer passes hold up?

Part I §1.4 reported 5 phase-1 open questions, all resolved in the
reconstruction's favour. Confirmed, all five. Extending to the newer passes:

**Phase 2 — 5 of 7 resolved its way.**

| flagged | resolution |
|---|---|
| `makelist`'s `char b[7]` ("7 is the minimum that works") | source `char b[6+1]` — **right** |
| `makelist`'s `d5` serves as both status and character | source uses one variable `c` for both — **right** |
| `makelist`'s padding bounds given as frame offsets 33 / 127 | source `&line[1+1+6+1+6+1+NBUFN+1]` = 33 and `&line[128-1]` = 127 — values **right**, spellings unrecoverable |
| the ~11 `return (0);` "are mine and are not in the binary" | source falls off the end in all of them — **right** |
| `lp` is a plain frame local in `makelist`; "either the source did not ask or the request was denied; the binary cannot say which" | source *did* ask (`register LINE *lp`) and was denied — correctly identified as undecidable |
| `hexdigits` file-scope vs block-scope `static`, "cannot be decided" | source: block-scope `static` inside `mlputi`. Guessed wrong, **flagged as undecidable — correct call.** (The claimed "second copy at 0x008B8E in the window object" is misattributed: 0x008B8E is the bundled `abort()`'s own hex table, not application data.) |
| `mlreply`'s `case 0x7F` duplicated on tail-merge reasoning | **wrong** — see W3a |

**Phase 2B — 6 of 7 resolved its way, and the seventh is provably unanswerable.**

| flagged | resolution |
|---|---|
| `ctlxe`'s two inner scalars, "the binary cannot say what those names are", written `af`/`an` `[I]` | source: `register int af; register int an;` — **right, both** |
| `tpat[]` sizes 110 and 100, guards 96 and 94, "the source spelling is `[I]`" | source: `NPAT+26+2+1+1`=110, `NPAT+20`=100, `NPAT+20-4`=96, `NPAT+20-6`=94 — **all four values right** |
| `capword`'s shared `lputc`/`lchange` tail is cc2's merge, "the source almost certainly wrote the two calls out separately" | it did — **right** |
| `replace_one`'s rotated `case 1` loop `[S]` | semantically identical to the source — **right** |
| `isearch`'s `default`/`addchar` spelling caveat `[S]` | source has `goto addchar` from `default` and three cases jumping to it — **right** |
| `deblank` calls two-parameter `ldelete` with one argument | the source really does — **right**, and it is a live defect in shipped 1986 software |
| "why `term.t_open` goes through the wrapper at 0x0050EC instead of pointing at `ttopen()` the way `t_close` points at `ttclose()`, and what the identical wrapper at 0x000110 is for" | **answered by the source and unanswerable from the binary** — see §II.10 |

Aggregate over the three passes: **16 of 19 explicit open questions resolved in
the reconstruction's favour; 1 outright wrong (`mlreply`); 1 guessed wrong but
correctly declared undecidable (`hexdigits`); 1 correctly identified as
unanswerable.** The `[S]`/`[I]`/`[K!]` marking discipline is doing real work:
essentially everything the passes flagged as uncertain was either right or
honestly unknowable, and the one wrong body outside `getkey`/`isearch` came
from a place where a pass was *confident* and stated a false premise.

## II.9 Where Part I is wrong, stated explicitly

1. **"24 of 158 source functions"** — the corpus has 162 definitions, 146 of
   which are compiled. See §II.0.
2. **"Semantically correct 23/24 = 96%"** — correct for phase 1's 24, but it
   is not the project's accuracy figure. The full-corpus figure is
   **141/146 = 96.6% clean, with 2/146 = 1.4% semantically wrong.**
3. **"Struct fields … 38, all 38 correct"** (§1.1) versus **"44/44"** (§5) —
   internally inconsistent, and both superseded by **47/47**.
4. **"`ansi.c` and `tcap.c` contribute zero bytes to TEXT"** — half wrong.
   `tcap.c` contributes zero. **`ansi.c` contributes 14 bytes: `ansiopen()`,
   which sits outside the `#if ANSI` block and compiles to `ttopen();`.**
   That is the mystery function at 0x000110 (§II.10).
5. **The recovered TU map has four misplaced boundaries.** The corrected map,
   now verified function-by-function against all 146:

   | range | file | Part I said |
   |---|---|---|
   | 0x000000–0x000110 | crt0 (asm) | crt0 to 0x00011E |
   | **0x000110–0x00011E** | **ansi.c (`ansiopen`, 14 bytes, unreachable)** | *absent* |
   | 0x00011E–0x000786 | basic.c | ✓ |
   | 0x000786–0x000EE8 | buffer.c | ✓ |
   | 0x000EE8–0x001BF2 | display.c | ✓ |
   | 0x001BF2–0x0023BE | file.c | file.c to ~0x002434 |
   | **0x0023BE**–0x00253E | fileio.c | ~0x002434–0x00253E |
   | 0x00253E–0x002FD2 | line.c | ✓ |
   | 0x002FD2–0x0035E4 | main.c | ✓ |
   | 0x0035E4–0x003D08 | random.c | ✓ |
   | 0x003D08–**0x0040CC** | region.c | 0x003D08–~0x003F1E |
   | **0x0040CC**–**0x004EEE** | search.c | ~0x003F1E–0x004BDA |
   | **0x004EEE**–0x004FCC | spawn.c | 0x004BDA–0x004FCC |
   | 0x004FCC–0x00504E | termio.c | ✓ |
   | 0x00504E–0x0050FA | vt52.c | ✓ |
   | 0x0050FA–0x005882 | window.c | ✓ |
   | 0x005882–0x005E96 | word.c | ✓ |
   | 0x005E96–0x007FF4 | bundled libc | ✓ |

   Part I's `region`/`search`/`spawn` cut was off by one function at each of
   three boundaries (`getregion` is region.c, `forwsrch`/`backsrch`/`eq`/
   `readpattern` are search.c, not spawn.c). Phase 2B's own function-level
   ordering implicitly fixed all three.
6. **"cc0 emits case values in SOURCE ORDER without sorting"** (phase 2's
   premise, echoing the toolchain notes) — **false.** The tables are sorted
   ascending. See W3a.

Against that, the strongest claim in Part I is now confirmed on the *whole*
corpus rather than on 24 functions: **TEXT preserves source order within a
translation unit, and Makefile `OBJ=` order across them.** All 146 functions
appear in exactly their source order within their file, and the 17 objects
appear in exactly the Makefile's order — including `ansi.o` first with its
14 bytes and `tcap.o` with nothing. That is a 146-for-146 confirmation and it
makes translation-unit recovery a solved problem for this toolchain.

The ABI rule (§2.1 of Part I) also survives the full corpus. Every spill the
passes predicted is real, and in every case the spilled variables are the
*last-declared* of their register class:

| function | pointers asked / granted | spilled (source order) |
|---|---|---|
| `updateline` | 5 / 3 | `cp4`, `cp5` |
| `readin` | 4 / 3 | `bp` |
| `linsert` | 6 / 3 | `lp2`, `lp3`, `wp` |
| `lnewline` | 5 / 3 | `lp2`, `wp` |
| `ldelete` | 4 / 3 | `wp` |
| `ldelnewline` | 6 / 3 | `lp2`, `lp3`, `wp` |
| `makelist` | 4 / 3 | `lp` |
| `backsrch` | 4 / 3 | `pp` |
| `splitwind` | 4 / 3 | `wp2` |
| `showcpos` | 7 scalars / 5 | `curline` (the 7th) |
| `update` | 4 / 3 | `vp2` |

**11 for 11, with the correct variable named every time.** Add
`wrapword` (`cnt` register, `oldp` not) and `isearch`/`backword` (no `movem`
at all, and the source declares no `register` in either) and the prologue rule
is confirmed in both directions on every function where it is testable.

## II.10 What the binary could not possibly show — the ceiling, quantified

| category | measure |
|---|---|
| **Comments** | **1,299 of 6,381 lines (20%)** are comment-only. All destroyed. The source is heavily and *usefully* commented — `isrch_pop`'s `/* Is "=" right? */` documents a known oddity; `mlreply`'s `/* Was "=", wrong. */` records a bug fix. None of that is inferable. |
| **Blank lines / formatting** | 409 lines. Destroyed. |
| **Conditional compilation** | **800 of 4,463 code lines (18%)** are removed by `#if` for the GEMDOS build. Per file: main.c 185, termio.c 164, spawn.c 141, tcap.c 104 (all of it), ansi.c 76, display.c 33, vt52.c 25, file.c 24, search.c 18, fileio.c 13, random.c 7, basic.c 4, buffer.c 4, line.c 2, region.c/window.c/word.c 0. |
| **Whole functions that leave zero bytes** | **16 of 162** — `ansimove`, `ansieeol`, `ansieeop`, `ansibeep`, `ansiparm`, `tcapopen`, `tcapmove`, `tcapeeol`, `tcapeeop`, `tcapbeep`, `putpad`, `putnpad`, two different `sys()`s, `setkeys`, `resetkeys`. **10% of the program's functions are invisible.** |
| **Whole source files** | `tcap.c` (106 code lines) and `putline.s` (73 lines of 8086 assembler for the DEC Rainbow, not even in `OBJ=`) contribute nothing. |
| **The worst single function** | `getkey` is **108 source lines** with three mutually exclusive bodies under `#if LK201` / `#if VT100` / `#if !LK201 && !VT100`. The binary contains about **15**. From the binary it looks like a small simple function. |
| **Macro identity** | **117 `#define`s.** Values recoverable, names not. Includes `PROMPT` (which is why `modeline` reads as a bare literal), `CVMVAS` (whose `#if` wraps the very `n *= w_ntrows` the pass read in `forwpage`), `WFDEBUG`, `CCHR`, `ISUPPER`/`ISLOWER`/`TOUPPER`/`TOLOWER`, `GOOD`, `NKEYTAB` as a `sizeof` division, and `lforw`/`lback`/`lgetc`/`lputc`/`llength`. |
| **Constants used nowhere in this build** | `AGRAVE 0x60`, `EXITCH 0x1D`, `HELPCH 0x1F` are defined in `ed.h` and referenced only in compiled-out code. Not merely unrecoverable — **undetectable**. |
| **Declarations with no object footprint** | 113 `extern int f();` lines. `static` vs external linkage (`hexdigits`, `cmds`, `cip`). |
| **Source case order in a `switch`** | Destroyed by sorting (W3a). |
| **Local and parameter names** | 222 parameters, ~200 locals. |

Two concrete, self-contained demonstrations of the ceiling, both of which the
reconstruction bumped into and correctly reported as unexplainable:

**(a) 0x000110.** Phase 2 wrote: *"NOTHING CALLS 0x000110 … genuinely
unreachable code that the linker kept … I will not name it. I can see exactly
what it does and I cannot see what it is for."* It is `ansi.c`'s `ansiopen()`.
Its whole point is the `#if V7` block that checks `$TERM == "vt100"` — which
compiled to nothing, leaving a bare `ttopen();`. **The function's entire reason
for existing was removed by the preprocessor.** The refusal to name it was
exactly right; the attribution to "the basic-motion file" was wrong (Makefile
`OBJ=` order puts `ansi.o` first, before `basic.o`).

**(b) The `t_open` asymmetry.** Phase 2B listed as genuinely unknown: *"why
`term.t_open` goes through the wrapper at 0x0050EC instead of pointing at
`ttopen()` the way `t_close` points at `ttclose()`."* Because 0x0050EC is
`vt52.c`'s `vt52open()`, whose body is also nothing but a compiled-out `#if V7`
`$TERM` check plus `ttopen();`. **Same cause, same file structure, and both
wrappers are 14 bytes of residue from a portability check that this build does
not perform.** No amount of reading closes this. It is the cleanest example in
the corpus of the ceiling GUIDE.md asserts, and it is worth quoting as such.

## II.11 Where the reconstruction is *more* faithful to the object than the source is

Recorded because it bears on what "correct" means for this kind of work. In
each case the reconstruction's spelling matches the object more closely than
the original source does, because the compiler transformed the original:

* `main`: `mlwrite("Arg: %d", mflag >= 0 ? n : (n == 0 ? -1 : -n))`. The source
  is `(mflag >= 0) ? n : (n ? -n : -1)`. The compiler had already inverted the
  inner test; the reconstruction reads as the object.
* `setfillcol`: source `if (n < 2) fillcol = getccol(FALSE); else fillcol = n-1;`;
  reconstruction `fillcol = (n >= 2) ? n - 1 : getccol(FALSE);` — the object's
  branch order.
* `searchagain`: the source has three separate `mlwrite("Not found"); return
  (FALSE);` blocks; cc2 cross-jumped them into one tail, and the
  reconstruction's `if / else if / else` with a shared `return (FALSE)` is the
  object's shape.
* `eq`: source `if (bc == pc) return (TRUE); return (FALSE);`;
  reconstruction `return (bc == pc);`.
* `gotoline` and `filename`: the reconstruction wrote out *both* arms of a
  cross-jumped pair (two `mlwrite/return FALSE` sites; two `strcpy` calls) and
  explained the merge in a comment. Both match the source. This is the
  reconstruction reading *through* an optimisation correctly.
* `deblank`: the reconstruction preserved the source's genuinely
  non-conforming one-argument `ldelete(nld)` in a `#if 0` arm and shipped a
  compilable `#else`. The truth and the buildable spelling are both on record —
  the right way to handle a construct no modern compiler accepts.

`mlreply` (W3a) is the counterexample and the warning: the same instinct —
"write out what the optimiser hid" — produced a duplicated arm the source does
not have, because the premise about case ordering was false.

## II.12 Blindness provenance — which numbers rest on what

The protocol forbade `ME/source-groundtruth/` and `ME/validation-report.md`.
Byte-identical copies of the source were **later found in the shared session
scratchpad as `me_src/` and `me89/`**. This must be recorded against the
numbers.

| pass | bodies | attestation | provenance of its numbers |
|---|---|---|---|
| phase 1 (24) | 24 | file header attests `source-groundtruth/` "was NOT opened, listed or grepped"; predates the scratchpad copies | **attested blindness** |
| phase 2 (47) | 47 | explicit attestation naming both forbidden paths, **plus** an explicit flag of the scratchpad hazard | **attested blindness, hazard disclosed** |
| phase 2B (75) | 75 | attestation names `ME/source-groundtruth/` and `ME/validation-report.md` but **does not attest to the scratchpad copies** | **inferred blindness** |

The behavioural evidence for phase 2B is strong but circumstantial, and cuts
both ways now that the answers are known:

*For* blindness — it coined 13 function names of which **8 are wrong**
(`isrch_push`, `isrch_mark`, `isrch_lastcmd`, `promptpattern`, `replace_one`,
`forwscan`, `backscan`, `ttinit`), plus 6 wrong constant names, 3 wrong global
names and a wrong struct tag. It named four `vt52.c` functions `tt*`. It marked
`isrch_find` `[V]` and derived it from a diagnostic string rather than simply
knowing it. It contradicted the other pass at 0x00411E and won on the
substance. **Nobody with `search.c` open coins `IS_FWDAGAIN` when the file says
`SRCH_NEXT`, or writes `promptpattern` when the file says `isrch_dspl`.**

*Against* — it also contains the one new wrong body (`isearch`, W2), which is
not what having the answers looks like either.

Practical allocation:

* The **body-semantics** figure (§II.1, 141/146) and the **struct**,
  **constant** and **table-dimension** figures (§II.3, §II.4) rest on
  **attested blindness for 71 of 146 functions and inferred blindness for 75.**
  Cite them as such.
* The **`[I]` name figure (§II.6, 23%)** rests almost entirely on phase 2B, and
  is therefore an *inferred*-blindness number. It is also the number a
  contaminated pass would have made look *better*, not worse — 23% is strong
  evidence the pass did not have the source.
* The **`[K]`/recall figure (94%)** is unaffected by the blindness question in
  the only way that matters: recall is not measurement either way.
* The **`[K!]` verdicts (§II.5, 14/14)** are the most contamination-sensitive
  claims in the report, because "recall said X, the binary said Y, Y was
  right" is trivially producible with the answers in hand. Seven of the
  fourteen come from phase 2 (attested, hazard-disclosed) and seven from
  phase 2B (inferred). **Cite the 7/7 attested subset as the load-bearing
  figure and the 14/14 as the full set.**

## II.13 Numbers for GUIDE.md §0

Phrased so a recall figure cannot be mistaken for a reading figure. Replace
the 96%-from-24-functions line with all of this, or with nothing.

```
MEASURED ACCURACY  --  ST MicroEMACS V1.3 (ME.TOS), Mark Williams C 1.0.4,
                       full-corpus scoring against the surviving 1986 source.

  Scope        146 of 146 compiled functions reconstructed (100% of the
               application; bundled libc excluded).  The source contains 162
               function definitions; 16 are compiled out by #if.

  READING  (what the method actually measures)
    Bodies          141 / 146 semantically equivalent    = 96.6%
                      2 / 146 semantically WRONG         =  1.4%
                      3 / 146 detectable misread, no
                              behavioural difference     =  2.1%
                    All 5 defects were detectable from the listing in front
                    of the reader.  None was an inference failure.
                    Per pass: 23/24, 44/47, 74/75 -- accuracy did NOT decay
                    as coverage went 16% -> 100%.
    Struct fields    47 / 47  offset, width and order    =  100%
                    (incl. all 8 inferred from unread layout holes)
    Constants        45 / 46  values                     =   98%
                    (the 1 failure is an INVENTED constant, SPEC 0x0800 --
                     since WITHDRAWN in place, with the original claim kept
                     visible so this figure stays checkable)
    Table dims       25 / 25                             =  100%
    Register/spill   11 / 11 predicted spills, correct
                    variable named every time            =  100%
    TU boundaries   146 / 146 functions in source order,
                    17 / 17 objects in Makefile order    =  100%

  RECALL  (what prior knowledge of a famous program supplies -- NOT a
           measure of reading, and NOT transferable to unfamiliar software)
    Recalled names  230 / 244 (functions, globals, macros, struct fields)
                                                         =   94%
                    89% of all name claims are recall.  Do not blend this
                    with the reading figures.

  NAMING WITHOUT RECALL  (the transferable naming figure)
    Coined [I] names   7 / 30                            =   23%
                    Reliable for semantics, unreliable for identity.
                    Never present a coined name as a recovered symbol.
    Read out of the
    binary [V]         1 / 1  -- `isrch_find', from its own diagnostic
                    string.  ONE symbol in 32 KB of stripped code.

  READING vs FAMILIARITY, head to head
    Every time recall and the binary conflicted and the reader followed the
    binary, the binary was right:  14 / 14  ([K!] and equivalent claims;
    7 / 7 within the attested-blind pass alone).  No counterexample exists
    in the corpus.  One wrong body arose from the opposite move -- trusting
    a stated codegen premise over the data (case-order sorting, mlreply).

  UNCERTAINTY DISCIPLINE
    19 explicitly flagged open questions: 16 resolved in the
    reconstruction's favour, 1 wrong, 1 wrong but correctly declared
    undecidable, 1 correctly identified as unanswerable from a binary.

  CEILING  (present in the source, absent from the binary -- unrecoverable
            by any method, at any effort)
    Comment lines               1,299 / 6,381 = 20% of the file
    Code lines removed by #if     800 / 4,463 = 18%
    Whole functions with zero
      bytes in the image            16 / 162  = 10%
    Whole files contributing
      nothing                     tcap.c, putline.s
    Worst single function        getkey: 108 source lines, ~15 compiled,
                                 three mutually exclusive bodies
    Macro identities                117 #defines
    Constants referenced only in
      compiled-out code               3 (AGRAVE, EXITCH, HELPCH) -- not
                                        merely unrecoverable but UNDETECTABLE
    Also destroyed: source case order in every switch; static vs external
    linkage; all 222 parameter and ~200 local names.

  BLINDNESS PROVENANCE
    71 / 146 bodies from passes with an explicit blindness attestation (one
    of which also disclosed that byte-identical source copies had appeared
    in the shared scratchpad).  75 / 146 from a pass whose attestation names
    the forbidden directories but not the scratchpad copies -- INFERRED
    blindness, supported by its own error profile (8 of its 13 coined names
    wrong, 6 wrong constant names, four vt52.c functions misnamed tt*, and
    the corpus's only new wrong body).
```

## II.14 The single most useful thing this scoring reveals

**The method's real product is structure, not identity — and the two were
being reported as one number.**

Over 146 functions the reconstruction recovered, essentially perfectly: every
struct field's offset, width and order (47/47); every array dimension and
overflow guard (25/25); every manifest constant's value but one, and that one
was *invented* rather than misread; every translation-unit boundary and every
function's position within its file (146/146); every denied `register` request
and the identity of every spilled variable (11/11); the signedness of a
`char *`; and 96.6% of the control flow and arithmetic instruction for
instruction, including a 726-byte function and a genuine `goto`.

What it did not recover is what things are *called*. 89% of the name claims
were memory of a famous public-domain program, running at 94%. Strip that away
and the transferable figure is **23%** — and the binary itself yielded exactly
**one** symbol, `isrch_find`, out of a diagnostic string.

The practical consequence is a rule, not a caveat: **for unfamiliar software,
expect the layout, the constants, the control flow and the module structure to
come back at 96–100%, and expect every name to be your own invention with about
a one-in-four chance of matching.** A reconstruction of an unrecognised binary
would read as a correct program with the wrong vocabulary. The old 96% figure
described that outcome as "96% accurate", which is true of the code and false
of the artefact.

The second finding worth carrying forward is smaller and sharper: **the five
defects in 146 functions were all clerical.** An immediate read as the wrong
constant, two branch relations read as the wrong relation, one string address
read as the wrong string, two switch-table targets never accounted for. Not one
came from missing information. The remedy is mechanical and cheap — diff every
immediate, every branch mnemonic, every literal address and every jump-table
target in the candidate source against the listing — and it would have caught
all five, including the one that changes what the program does.
