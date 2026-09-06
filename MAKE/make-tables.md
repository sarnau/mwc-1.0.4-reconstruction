# MAKE.PRG — decoded tables, globals, and codegen notes

Companion to `make.c`. Everything here was derived by reading the code that
consumes the data, never by scanning DATA for plausible-looking runs.

| | |
|---|---|
| Binary | `MAKE.PRG`, GEMDOS `0x601A`, 20,792 bytes, no symbol table |
| TEXT | 17,750 (`0x4556`) — `0x000000`–`0x004556` |
| DATA | 2,062 (`0x080E`) — `0x004556`–`0x004D64` |
| BSS | 2,614 (`0x0A36`) — `0x004D64`–`0x00579A` |
| Instructions / functions | 5,426 instructions; funcmap.txt lists 112 entries (111 call targets + crt0 at 0), plus the never-called `sprintf` at `0x002286` = 113 functions |
| Build stamp (DATA `0x0046B4`) | `/u/68k/src/make/make` 1986/5/7 18:46 |
| crt0 | `0x000000`–`0x000110` (272 bytes) |
| make proper | `0x000110`–`0x001C68` (7,000 bytes, 35 functions, all reconstructed) |
| **libc boundary** | **`0x001C68`** — libc is `0x001C68`–`0x004556`, 10,478 bytes, 76 call targets |

How the libc boundary was established (two independent checks, both [V]):

1. No function at or above `0x001C68` references any make-domain string
   (every string below DATA `0x004AD0` is referenced only from
   `0x000110`–`0x001C68`; every string at or above `0x004ADE` only from
   `0x001C68` up).
2. The call graph has no edge from `>= 0x001C68` into
   `0x000110`–`0x001C68`. The only edges that cross are downward
   (application → library).

---

## 1. Dispatch tables

The binary contains **exactly three dense jump tables and four sparse
switch tables**. That is not an estimate: `xref.py jumptabs` finds all three
dense sites, and `grep dbeq` finds all four sparse sites (the sparse idiom
is the only place `dbeq` is used).

### 1.1 The two MWC switch idioms

**Dense** (`adda.l`/`movea.l (a0)`/`jmp`):

```
        subi.w  #LO, d0
        cmpi.w  #HI-LO, d0
        bhi     default
        lsl.w   #2, d0
        movea.w d0, a0
        adda.l  #TABLE, a0
        movea.l (a0), a0
        jmp     (a0)
```

Table = `long target[HI-LO+1]`, index `c - LO`. The count is the `cmpi.w`
bound plus one, and the bound is exact here because every arm was checked
against a real code address.

**Sparse** (`dbeq` scan):

```
        move.w  d7, d0
        movea.l #TABLE, a0
        move.w  #N-1, d1
        bra.b   .test
.next:  addq.w  #4, a0
.test:  cmp.w   (a0)+, d0
        dbeq    d1, .next
        movea.l (a0), a0
        jmp     (a0)
```

Table = `struct { short value; long target; } entry[N]`, 6 bytes per entry,
`N = d1_init + 1`.

**The last entry doubles as the `default:` arm.** This is the load-bearing
detail. `dbeq` exits either on a match (`a0` then points at that entry's
target) or when `d1` wraps from 0 to −1, which happens *after* the last
comparison, when `a0` also points at the last entry's target. So a table
with N entries encodes N−1 real cases plus a default, and the last entry's
`value` word is dead. In three of the four tables that dead word is a
duplicate of an earlier one (`0xFFFF` twice, `0x0000` twice), which is what
makes the structure unambiguous.

### 1.2 `0x0045E0` — main's option letters (dense)

* Dispatch site `0x00182A`; bound `cmpi.w #$10` at `0x00181E`, `subi.w #$64` (`'d'`) at `0x001818`.
* Entry size 4, **COUNT = 17**, index = `*p - 'd'`, valid range `'d'`..`'t'`.
* Count established from the `cmpi.w #$10 / bhi` guard (16 → 17 arms), and cross-checked: entry 17 at `0x004624` reads `0x7B4E554C`, i.e. `"{NUL"` — the start of the `"{NULL}"` literal, so the table genuinely stops at 17.

| # | char | target | meaning |
|---|---|---|---|
| 0 | `d` | `0x00186E` | `dflag++`  (`0x004D72`) — debug |
| 1 | `e` | `0x001876` | `eflag++`  (`0x004D74`) — **undocumented**, environment overrides makefile |
| 2 | `f` | `0x00187E` | takes the next argv as a makefile name |
| 3 | `g` | `0x0018A8` | usage() |
| 4 | `h` | `0x0018A8` | usage() |
| 5 | `i` | `0x001836` | `iflag++` (`0x004D64`) — ignore errors |
| 6 | `j` | `0x0018A8` | usage() |
| 7 | `k` | `0x0018A8` | usage() |
| 8 | `l` | `0x0018A8` | usage() |
| 9 | `m` | `0x0018A8` | usage() |
| 10 | `n` | `0x00184E` | `nflag++` (`0x004D6A`) — no execute |
| 11 | `o` | `0x0018A8` | usage() |
| 12 | `p` | `0x001866` | `pflag++` (`0x004D70`) — print database |
| 13 | `q` | `0x00185E` | `qflag++` (`0x004D6E`) — question |
| 14 | `r` | `0x001846` | `rflag++` (`0x004D68`) — no built-in rules |
| 15 | `s` | `0x00183E` | `sflag++` (`0x004D66`) — silent |
| 16 | `t` | `0x001856` | `tflag++` (`0x004D6C`) — touch |

`-e` is real, reachable, and absent from the usage string
`Usage: make [-isrntqpd] [-f file] [macro=value] [target]`. It is tested
once, at `0x00196E`, and makes environment variables level-1 macros that a
makefile cannot override.

### 1.3 `0x004580` — parser, separator after the target list (sparse)

* Dispatch site `0x0007DC`; `move.w #$6,d1` → **COUNT = 7** (6 cases + default).
* Index expression: the raw value of `c` returned by `getch()`.

| off | value | target | action |
|---|---|---|---|
| `0x004580` | `0xFFFF` (EOF) | `0x0007F8` | if a target list is pending → `Incomplete line at end of file`; else `fclose(infile)` and return |
| `0x004586` | `0x000A` (`'\n'`, action-line marker) | `0x000826` | `Newline after target or macroname` |
| `0x00458C` | `0x003A` (`':'`) | `0x0008C8` | parse the dependency list |
| `0x004592` | `0x003B` (`';'`) | `0x000834` | `; after target or macroname` |
| `0x004598` | `0x003D` (`'='`) | `0x000842` | macro definition |
| `0x00459E` | `0x0080` (end of logical line) | `0x00081E` | empty line, or the same `Newline...` error if targets are pending |
| `0x0045A4` | `0xFFFF` **(dead — default)** | `0x000A10` | free the lists, next line |

### 1.4 `0x004556` — parser, separator after the dependency list (sparse)

* Dispatch site `0x00096C`; `move.w #$6,d1` → **COUNT = 7**.

| off | value | target | action |
|---|---|---|---|
| `0x004556` | `0xFFFF` (EOF) | `0x0009A2` | `Incomplete line at end of file` |
| `0x00455C` | `0x000A` | `0x0009B0` | read the action text (with `noexpand`) |
| `0x004562` | `0x003A` (`':'`) | `0x000986` | `::: or : in or after dependency list` |
| `0x004568` | `0x003B` (`';'`) | `0x0009B0` | same arm as `'\n'` — inline action |
| `0x00456E` | `0x003D` (`'='`) | `0x000994` | `= in or after dependency` |
| `0x004574` | `0x0080` | `0x0009F2` | no action |
| `0x00457A` | `0xFFFF` **(dead — default)** | `0x0009F6` | fall through to `input()` |

### 1.5 `0x0045AA` — `expand()`, the `$` conversions (sparse)

* Dispatch site `0x00122C`; `move.w #$8,d1` → **COUNT = 9** (8 cases + default).
* Index expression: the character following `'$'`.

| off | value | target | meaning |
|---|---|---|---|
| `0x0045AA` | `0x0000` (NUL) | `0x001248` | `Bad macro name` — `$` at end of string |
| `0x0045B0` | `0x0024` `$` | `0x001256` | `$$` → literal `$` |
| `0x0045B6` | `0x0028` `(` | `0x001292` | `$(NAME)` |
| `0x0045BC` | `0x002A` `*` | `0x00128A` | `$*` — the implicit-rule stem |
| `0x0045C2` | `0x003C` `<` | `0x001282` | `$<` — the implicit prerequisite |
| `0x0045C8` | `0x003F` `?` | `0x00127A` | `$?` — the out-of-date prerequisites |
| `0x0045CE` | `0x0040` `@` | `0x001270` | `$@` — the target |
| `0x0045D4` | `0x007B` `{` | `0x001262` | emit `$` then `{` — **brace form is NOT macro syntax**; it is passed through to the shell |
| `0x0045DA` | `0x0000` **(dead — default)** | `0x0012CA` | one-character macro name; must satisfy the private `isalnum` at `0x000362`, else `Bad macro name` |

### 1.6 `0x00462C` — libc `_doprnt` conversions (sparse)

* Dispatch site `0x002430`; `move.w #$E,d1` → **COUNT = 15** (14 cases + default).

| value | target | note |
|---|---|---|
| `D` | `0x00249E` | long decimal |
| `O` | `0x0024F6` | long octal |
| `U` | `0x0024D6` | long unsigned |
| `X` | `0x0024FA` | long hex |
| `c` | `0x00256E` | |
| `d` | `0x00244C` | |
| `e` `f` `g` | `0x0024FE` | all three go to the same arm — the float stub at `0x002FDE` |
| `o` | `0x002496` | |
| `r` | `0x002582` | **MWC extension**: the argument is a pointer to another `{ char *fmt; args... }` block; `_doprnt` recurses on it |
| `s` | `0x002532` | |
| `u` | `0x002486` | |
| `x` | `0x00249A` | |
| `D` **(dead — default)** | `0x0022EE` | echo the character |

`%r` is what makes `fatal()`/`error()` possible in a compiler with no
`<varargs.h>`: `fprintf(stderr, "make: %r\n", &fmt)` where `fmt` is the
function's own first parameter.

### 1.7 `0x004696` and `0x0046A2` — libc fd-mode tables (dense)

* Dispatch sites `0x003930` and `0x0039C0`; both `addq.w #3,d0 / cmpi.w #$2,d0 / bhi` → **COUNT = 3 each**, index `fd + 3`, i.e. the pseudo-descriptors −3, −2, −1.
* `0x004696`: `0x0000393C`, `0x00003940`, `0x00003944`
* `0x0046A2`: `0x00003A02`, `0x000039FE`, `0x000039FA`

Not decoded further — they belong to the `ARGV=`-driven fd table, which
make never touches.

---

## 2. Static pointer tables

### 2.1 `0x004AFA` — `system()`'s argv, 4 longs

| off | initial value | at run time |
|---|---|---|
| `0x004AFA` | `0x00004B14` → `"msh.prg"` | `getenv("SHELL")` if set (written at `0x0021D0`) |
| `0x004AFE` | `0x00004B1C` → `"-c"` | unchanged |
| `0x004B02` | `0` | the command string (written at `0x0021BA`) |
| `0x004B06` | `0` | NULL terminator |

Count established from the code: `0x00221E` passes `#$4AFA` as `argv` to the
exec routine at `0x0034BA`, and the array is NULL-terminated at `0x004B06`.
So make runs every action as `msh.prg -c "<command>"`, with the shell
located by `pathfind(getenv("PATH") ?: ",\\bin,\\usr\\bin", argv[0], 4)`.

### 2.2 `0x004B42` — libc open-file table, 20 `FILE *` slots

**COUNT = 20**, established from the loop bound in `fopen` at `0x0027B8`:
`cmpa.l #$4B92, a5 / bcc` — the scan starts at `0x004B42` and stops at
`0x004B92`, so the table is `(0x4B92 − 0x4B42) / 4 = 20` entries. The
exit-time flush at `0x002B98` walks the same range backwards from
`0x004B8E`. Only the first three are initialised:

| slot | value | |
|---|---|---|
| 0 | `0x00004B92` | `stdin` |
| 1 | `0x00004BAC` | `stdout` |
| 2 | `0x00004BC6` | `stderr` |
| 3..19 | `0` | free |

`sizeof(FILE) == 26` (`0x4BAC − 0x4B92`). Fields identified from the three
initialised structures: `+0x0E` read function (`0x00002B36`), `+0x12` write
function (`0x00002B60`), `+0x16` flags byte (`0x09`, `0x09`, `0x0B`),
`+0x17` file descriptor (`0`, `1`, `2`).

### 2.3 `0x004C58` — libc month-offset table, 11 longs

`0x0028DE80, 0x004DC880, 0x0076A700, 0x009E3400, 0x00C71280, 0x00EE9F80,`
`0x01177E00, 0x01405C80, 0x0167E980, 0x0190C800, 0x01B85500`

= 2678400, 5097600, 7776000, … seconds, i.e. the cumulative day counts
31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334 times 86400 — the start
of each month from February to December. Bounded by the next used address
(`0x004C84`), **not** by a dispatch site, because make never calls the
date-conversion group; the count is therefore [S], not [V].

`0x004D4A`: 12 bytes `1F 1C 1F 1E 1F 1E 1F 1F 1E 1F 1E 1F` = days per month.
Same caveat.

---

## 3. Globals

### 3.1 DATA (writable, initialised)

| addr | size | name | note |
|---|---|---|---|
| `0x00476A` | 2 | `noexpand` | suppress `$` expansion in `getch()` |
| `0x00476C` | 2 | `pbcnt` | pushback depth |
| `0x00476E` | 4 | `firstname` | the default goal |
| `0x004772` | 4 | `namehead` | head of the target list |
| `0x0046AE` | 2 | `errno` | cleared before, and read after, the GEMDOS wrappers at `0x002C38`/`0x002C72` etc.; set at `0x003A22` |
| `0x0046B0` | 4 | `environ` | set by crt0 at `0x0000AE`, read by `getenv` at `0x001C70` |
| `0x004C36` | 4 | libc `ARGV=` pointer | initial value `0x00004C3A` |
| `0x004C88` | 4 | libc heap/stack mark | crt0 `0x00009A`/`0x0000A0` |

The first four are make's own, and they are the notable ones: their value
is zero, yet the linker put them in **DATA, not BSS**. Every other
zero-valued make global (`iflag`…`eflag`, `infile`, `nowtime`, the token
machinery) is in BSS. The most economical explanation is that these four
carried an explicit `= 0` initialiser in the 1986 source and the rest did
not — but that is an inference from placement, not something read out of
the code, so treat it as [S]. What *is* certain: **you cannot assume a
zero-valued MWC global lives in BSS.**

### 3.2 BSS

| addr | size | name |
|---|---|---|
| `0x004D64`…`0x004D75` | 2 each | `iflag sflag rflag nflag tflag qflag pflag dflag eflag` |
| `0x004D76` | 4 | `infile` (`FILE *`) |
| `0x004D7A` | 4 | `nowtime` |
| `0x004D7E` | 2048 | `pbbuf[0x800]` — pushback stack; the overflow test `cmpi.w #$800` is at `0x000200` |
| `0x00557E` | 2 | `lastc` |
| `0x005580` | 2 | `lineno` |
| `0x005582` | 50 | `macname[]` — store bound `0x0055B2` (48 chars + NUL) |
| `0x0055B4` | 4 | `tokbuf` |
| `0x0055B8` | 100 | `tokstage[]` — flush test `cmpi.l #$561C` at `0x0005F4` |
| `0x00561C` | 2 | `toklen` |
| `0x00561E` | 4 | `tokptr` |
| `0x005622` | 4 | `macrohead` |
| `0x005626` | 4 | `suffixes` — the `.SUFFIXES` node |
| `0x00562A` | 4 | `defaultnp` — the `.DEFAULT` node |
| `0x00562E` | 30 | `sbuf` — the single `struct stat`; `st_mtime` read at `0x005644` |
| `0x00564C` | 4 | `$@` |
| `0x005650` | 4 | `$?` |
| `0x005654` | 4 | `$<` |
| `0x005658` | 4 | `$*` |
| `0x00565C`…`0x00579A` | 318 | libc: malloc arena, plus the trap-thunk return slots `0x005780` (trap #1) and `0x005784` (trap #13) |

Every buffer size above comes from a comparison in code, not from the gap
to the next symbol.

### 3.3 make's structures

| struct | size | allocated at | fields |
|---|---|---|---|
| `llist` | 8 | `alloc(8)` @ `0x0006AC` | `+0 next`, `+4 str` |
| `macro` | 14 | `alloc(14)` @ `0x000330` | `+0 next`, `+4 value`, `+8 name`, `+12 level` |
| `name` | 22 | `alloc(22)` @ `0x000D24` | `+0 next`, `+4 action`, `+8 name`, `+12 deps`, `+16 flag`, `+18 modtime` |
| `depend` | 12 | `malloc(12)` @ `0x000DAE` | `+0 next`, `+4 action`, `+8 name node` |

`name.flag`: `0` mentioned only, `1` defined with `:`, `2` defined with
`::`, `3` made / being made.

---

## 4. Things worth knowing about this make

* **Line continuation** is handled entirely in `getch()` (`0x00041C`):
  backslash-newline is collapsed to a single blank *and the following
  white space is eaten*. `Incomplete line at end of file` is not raised by
  the continuation code — it is raised by the parser at `0x0007F8` and
  `0x0009A2` when EOF arrives with a target list pending.
* **Macro values and actions are stored unexpanded.** `noexpand`
  (`0x00476A`) is raised at `0x00085E` (macro value) and `0x0009B0`
  (action), so `$` is not touched until `expand()` runs at command time.
* **`${...}` is not macro syntax** and reaches the shell verbatim.
* **`$(NAME)` expansion writes into its own source string** and restores it
  (`0x0012B6`/`0x0012C4`), so macro values must be in writable storage.
* **Archive members are first-class targets.** `modtime()` (`0x000AFC`)
  understands `lib(member)`, verifies the MWC archive magic `0xFF5D`, and
  walks 28-byte member headers, byte-swapping `ar_date` and `ar_size` from
  PDP-11 long order. It leaks the descriptor on the success path.
* **The out-of-date test is a plain `long` comparison** of `n_time`
  (dependency strictly greater than target). `docmds()` sets the target's
  `n_time` to `nowtime` *before* running the command, so a chain built in
  one run compares correctly without re-`stat()`ing.
* **`-q` exits(2) inside `docmds()`** before any expansion, which is what
  makes it a pure query.
* **Built-in rules** come from `mmacros` (read *before* the makefile) and
  `mactions` (read *after*), both located via `$LIBPATH`
  (default `\lib,,\usr\lib`). The makefile itself is located via `$PATH`
  (default `,\bin,\usr\bin`, whose leading empty element is the current
  directory) — an odd choice, but that is what `0x000AA0` does.
* Two original bugs, transcribed faithfully rather than fixed: the fd leak
  in `modtime()`, and `make(lookup(firstname))` at `0x001C0C` dereferencing
  a NULL `firstname` when a makefile defines no non-dot target.

---

## 5. What MWC-compiled application code looks like

This is the part that generalises beyond MAKE. Everything below is
confirmed from a **non-compiler** binary.

### 5.1 Calling convention — the known ABI holds

* **`int` is 16 bits and is pushed as a word, not widened.** `crt0` calls
  `main` with `move.w d1,-(a7)` for `argc` and pops 10 bytes
  (`adda.w #$a,a7` at `0x0000FE`) for `(int, char **, char **)`.
* **Arguments are pushed right to left; the caller pops.** Every call site
  is followed by `addq.w`/`lea`/`adda.w` on `a7`.
* **The stack adjustment after a call is a reliable argument signature.**
  `addq.w #6,a7` means `(long, int)`; `addq.w #8` means `(long, long)`;
  `lea $c(a7),a7` means three longs, or two longs and two ints. This is the
  single most useful reading aid in the whole binary — you can type a
  function from its call sites before reading its body.
* **Callee-saved: `d3`–`d7` and `a3`–`a5`. Scratch: `d0`–`d2`, `a0`–`a2`.
  CONFIRMED.** Across all 113 functions the frame-save `movem.l …,(a7)`
  register lists are drawn only from `{d3,d5,d6,d7,a3,a4,a5}`; `d4` never
  appears in one. Not one compiled function saves `a0`–`a2` or `d0`–`d2`.
  Allocation order is `a5`, then `a4`, then `a3`; `d7`, then `d6`, then
  `d5`, then `d3`.
  The six `movem.l d2-d3,-(a7)` / `movem.l d2-d4,-(a7)` sites
  (`0x003BBE`, `0x003BE4`, `0x003C06`, `0x0043F6`, `0x00443C`, `0x004470`)
  are *not* counter-examples: they use pre-decrement rather than the
  frame slot, have no `link`, and all `jmp` into the divide helper at
  `0x00449C` — they are hand-written assembler runtime routines.
* **Return value in `d0`** — `d0.w` for `int`, `d0.l` for `long`/pointer.
  A function returning `int` leaves the upper half of `d0` dirty, so
  callers always `tst.w`/`cmp.w`, never `tst.l`.
* **The d0:d1 software float accumulator could not be tested here.** This
  > *Since settled elsewhere:* see `../FLOAT-ABI.md`. Read out of `LIBC.A`,
  > not out of a compiled application. The statement below stays true of MAKE.

  binary has no floating point at all: `%e`, `%f` and `%g` all dispatch to
  `0x002FDE`, which prints *"You must compile with the -f flag to include
  printf() floating point."* and exits. Refuting or confirming that half of
  the ABI needs a binary that actually links the float library.

### 5.2 Stack frames

```
        link.w   a6, #-N          ; N = locals + saved registers
        movem.l  regs, (a7)       ; save area at the BOTTOM of the frame
        ...
        movem.l  -N(a6), regs
        unlk     a6
        rts
```

* Arguments count **up** from `8(a6)`; locals count **down** from `-4(a6)`;
  the register save area occupies the lowest `4 * nregs` bytes.
* A leaf function that needs no locals and no saved registers still emits
  `link.w a6,#0` … `unlk a6`. There is no frame-pointer omission.
* Structure arguments are never passed by value anywhere in this binary.

### 5.3 Switch statements

Both idioms are shown in §1.1. The compiler chooses between them by
density, not by case count: `expand()`'s 8 cases spread over `0x00`–`0x7B`
become a sparse table, while `main`'s 10 cases packed into `'d'`–`'t'`
become a dense one.

Two consequences for a reader:

* **In a sparse table the last entry is the `default:` arm**, and its value
  word is dead. Counting "valid-looking" entries overcounts the cases by
  exactly one.
* **The dense table's true extent is the `cmpi.w` bound**, and the range
  base is the preceding `subi.w`. Do not read past it — in MAKE, entry 17
  of the option table is the ASCII of the next literal.

### 5.4 Strings and literals

* **Identical string literals are NOT pooled.** `"=:;\n"` appears at both
  `0x0047ED` and `0x004878`, and `" \t\n=:;"` at both `0x0047F2` and
  `0x00487D` — the same two literals, duplicated because they occur in two
  different functions. Do not infer "one literal, two uses" from a shared
  address, and do not be surprised by the duplicates.
* **Empty strings are just interior NULs.** `docmds(np, …, "", "")` passes
  `0x00498F`, `0x004990`, `0x004991`, `0x0049CB`, `0x0049CC`, `0x004A5E`,
  `0x004A5F` — all padding bytes at the end of an earlier literal. A
  pointer into the middle of DATA that a string dump shows as `""` is
  usually a distinct `""` literal in the source.
* **Adjacent short strings in a dump may be one literal.** `strings.txt`
  reports `0x0049CD "ex '%s'"`, `0x0049D5 "\t$@='%s'"`, … as five entries;
  the code pushes only `0x0049CD`, and the bytes are one 45-byte format
  string with embedded newlines. Always check what the code pushes.
* **A "string" in a dump may not be a string at all.** `strings.txt` shows
  `0x004C38 "L:CCAP????…"`. There is no such string: `0x004C36` is a
  `char *` whose initialiser is `0x00004C3A`, and the `4C 3A` bytes of that
  pointer are what the dump rendered as `"L:"`. The real buffer is
  `"CCAP"` + 24 `'?'` at `0x004C3A`. This is the exact failure mode the
  project brief warns about, met in the wild.

### 5.5 Linking

* **The linker's granularity is the object file, not the function.**
  `sprintf` (`0x002286`, 84 bytes) plus its stack-FILE helper
  (`0x00299A`, 150 bytes) are linked in and never called — they share an
  object with `printf`/`fprintf`. So a function present in TEXT is not
  evidence that the program uses it; check `funcmap.txt`, which lists call
  targets only.
* **GEMDOS is reached through a thunk, not through inline traps.**
  `0x003B94` pops the return address into BSS `0x005780`, issues `trap #1`
  with the C arguments already on the stack, then jumps back;
  `0x003BA4` does the same with `trap #13` for BIOS. So a GEMDOS call in
  MWC-compiled code looks like an ordinary C call —
  `move.w #opcode,-(a7); jsr $3B94` — with the opcode as a leading word
  argument. **The thunk is not reentrant**: the return address lives in a
  single global.

### 5.6 Source style, `/u/68k/src/make` versus the compiler tree

Read as a piece of C, make is noticeably plainer than the compiler passes:
no hash tables (the target list is a linear list searched by `strcmp`), no
arena allocation, one shared `struct stat`, and `error()`/`fatal()` used as
`exit`-on-anything. It also has two clear defects the compiler tree does
not exhibit (the `modtime()` descriptor leak, the NULL `firstname`
dereference) and one inconsistency — `newdep()` is the only allocation in
the program that calls `malloc` directly instead of the checked `alloc()`.

That is a stylistic impression from 7,000 bytes of code, not a measurement,
and it is worth exactly what such an impression is worth. What can be
stated as fact is narrower and more useful: **the code generator's output
is indistinguishable between the two trees.** Frame shape, register
allocation order, both switch idioms, the caller-pops convention, the
literal duplication and the object-file link granularity are identical to
what the compiler-pass binaries show. Nothing about MAKE required a special
build. An application compiled with MWC 1.0.4 looks exactly like the
compiler itself.
