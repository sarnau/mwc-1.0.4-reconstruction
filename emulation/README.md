# Running the real 1.0.4 toolchain under emulation

The first **end-to-end** test in this project. Everything else here is static
reading plus passes cross-checked against each other; this runs the actual
1986 compiler and reads what it emits.

It immediately refuted a claim in `GUIDE.md` that no amount of further reading
would have caught.

## The harness

Hatari with GEMDOS drive emulation — no disk image needed, output files land
directly on the host.

```sh
hatari --tos <TOS104US.ROM>            \
       -d <workdir> --gemdos-drive C   \
       --auto 'C:\BIN\MSH.PRG'         \
       --conout 2                      \
       --fast-forward on --run-vbls 30000 --statusbar off -w
```

* `--conout 2` routes the ST's console output to **your stdout** — this is what
  makes the run readable.
* `--run-vbls 30000` bounds it: ~18 s wall clock at ~1670 VBL/s. It exits on
  its own; nothing hangs.
* `--auto` launches one program with **no arguments**, which is why the shell
  is needed.

### Directory layout — take it from `INSTALL.DAT`, not from the disk

The distribution disks are *not* the installed layout. `disk1/INSTALL.DAT` is
the manifest, and the split matters:

```
C:\bin\      cc.ttp as.prg ld.prg ar.prg make.prg msh.prg me.tos
C:\lib\      cpp.prg cc0.prg cc1.prg cc2.prg cc3.prg      <-- NOT \bin
             crts0.o crtsg.o libc.a libm.a gemfix.prg mactions mmacros
C:\include\  *.h
C:\tmp\      (must exist)
C:\bin\profile
```

**The five compiler passes live in `\lib` and `cc` finds them through
`LIBPATH`.** Putting them in `\bin` fails.

### Driving it: `msh` and its `profile`

`msh` reads `profile` from its own directory at startup, so put the commands
there. This `msh` has **very few builtins** — `set` works; `setenv`, `echo` and
`exit` are all "not found", despite the shipped `PROFILE` using `setenv`. Use
`set`; it does reach the environment (the passes see `LIBPATH`, `TMPDIR`,
`INCDIR`).

`msh` starts in `C:\BIN`, so **use absolute paths** for the source and output.
`profile.msh` in this directory is a working example.

## What the HELLO.C compile confirmed live

The driver's own trace, with nothing inferred:

```
\lib\cpp.prg -o \tmp\cc15768a c:\hello.c
\lib\cc0.prg D23400000000 \tmp\cc15768a \tmp\cc15768b
\lib\cc1.prg D23400000000 \tmp\cc15768b \tmp\cc15768a
\lib\cc2.prg D23400000000 \tmp\cc15768a hello.o \tmp\cc15768b
1 label deleted
ld.prg -X -d -r \lib\crts0.o hello.o \lib\libc.a
Ld: file \lib\libc.a: outdated ranlib
\lib\gemfix.prg l.out c:\hello.prg
```

| observation | confirms |
|---|---|
| variant `D23400000000` passed to cc0, cc1 **and** cc2 | the hex variant encoding, and that it is one string shared by the passes |
| **cc2 gets four arguments** — `variant in out tmp` | the two-pass design: pass one writes the temp, `assemble()` makes the second pass. Documented from the scheduler; now seen |
| **`1 label deleted`** | one of cc2's ten optimiser counters, emitted for real |
| **cc3 is never invoked** | cc2 and cc3 really are *alternative* back ends — cc3 only appears with `-S` |
| `ld -X -d -r` | **the driver itself uses `-d -r`** |
| `Ld: ... outdated ranlib` | LD's `ranlib_date + 150 < archive_mtime` warning (my file copy reset the mtimes) |
| **`gemfix.prg l.out c:\hello.prg`** | **`gemfix` is the official `l.out` → GEMDOS PRG converter**, and the driver runs it as the last step |

Output: a valid PRG — magic `0x601a`, TEXT 5044, DATA 470, BSS 92, 1533-byte
relocation tail.

## The prediction test — `T.C` / `T.s`

`T.C` exercises four `GUIDE.md` claims; `T.s` is what `cc -S` printed for it.
Note that is **cc2's output rendered by cc3** — the driver runs cc2 in dump mode
before cc3 — so it is post-peephole and post-rewrite (`CC1/optimizations.md`
§4j). Three claims held, one did not.

**1. `!x` is emitted as a zero-comparison — CONFIRMED.**
`tst 8(a6) / bne` and no `!@` operator anywhere. Consistent with cc0 never
constructing the node and cc1 having no rules for it.

**2. cc0 SORTS sparse switch keys — CONFIRMED.** Source order was `90, 10, 50`:

```
L10004: .word 10 .long L5     .word 50 .long L6
        .word 90 .long L4     .word 10 .long L3    <- sentinel
```

Ascending, and the sentinel duplicates the **lowest** key. `move $3,d1` gives
4 slots for 3 cases. This is the claim `GUIDE.md` originally had backwards
("case order is never sorted") — now settled by the compiler itself.

**3. Literals are never pooled — CONFIRMED.** Two identical `"dup"` literals
became two separate objects, `L8` and `L10`.

Incidentally visible: strings go to **`.strn`**, the switch table to
**`.shrd`**. That is direct confirmation that the compiler puts dispatch
tables in the pure/read-only data segment.

**4. Loop rotation — REFUTED.** `for` and `while` with identical bodies
produced **instruction-for-instruction identical code**, 14 instructions each,
differing only in label numbers, with the increment at the **bottom** in both:

```
link a6,$-4 / clr -2(a6) / clr -4(a6)
L: move -4(a6),d0 / cmp 8(a6),d0 / bge.s Lend
   move -4(a6),d0 / add d0,-2(a6) / addq $1,-4(a6) / bra.s L
Lend: move -2(a6),d0 / unlk a6 / rts
```

`GUIDE.md` claimed `for` rotates its increment above the test and jumps over it
on entry, and offered the loop keyword as a lever. It is not one. `do` was not
tested.

## Why this matters more than its size suggests

Two of the levers in `GUIDE.md` were wrong today, and the two errors were
caught by different means: the case-sorting one by a scoring run that
contradicted it, and the loop one **only by running the compiler**. Both had
been written from a single pass's summary and neither had been tested against
an artefact.

A lever is advice to act on. **Test levers against the real toolchain before
publishing them** — the harness above takes about twenty seconds a run.

---

# All four samples, and the float ABI validated against real code

| sample | result | TEXT | notes |
|---|---|---|---|
| `HELLO.C` | `hello.prg`, 6,903 B | 5,044 | |
| `SQUARE.C` | `square.prg`, 7,105 B | 5,078 | |
| `ATOD.C` + `FACTOR.C` | `factor.prg`, 14,373 B | 10,380 | `-f`, `-lm`, two modules |
| `FACTOR.C` | `FACTOR.s` (kept here) | — | `cc -S -f`, the float codegen |

All four are valid GEMDOS `0x601a` executables.

## Seven of cc2's ten optimiser counters, firing

Compiling `FACTOR.C` and `ATOD.C` printed:

```
11 labels deleted        2 dead instructions deleted
2 jumps to a jump        1 conditional jump over a jump
3 jumps to next instruction   2 extra jumps
1 cross jump             5 cross jumps
```

Every name matches the counter list recovered from `stats()` exactly. The
three not seen here are *common sequence*, *instruction simplified* and
*instruction deleted*.

## `-f` forces a symbol into the link

```
ld.prg -X -d -r \lib\crts0.o -u _dtoa_ factor.o atod.o \lib\libm.a \lib\libc.a
```

`-f` adds **`-u _dtoa_`** and `\lib\libm.a`. That is the mechanism behind the
stub the ME analysis found: without `-f`, `printf`'s `%e/%f/%g` reach a stub
that tells the user to recompile with `-f`; **`-u _dtoa_` is what drags the
real formatter in.** It also means a *user* program does link `LIBM.A`, unlike
every binary of the toolchain itself.

## The float ABI, confirmed in compiled code

`FACTOR.s` calls the helpers documented in `../FLOAT-ABI.md`, and every
prediction holds. Three call sites, with the stack arithmetic balancing exactly:

```
    ; dr = second operand BY VALUE  -- two inline doubles, 16 bytes
        move.l d1,-(a7) / move.l d0,-(a7)      ; the computed double
        move.l 12(a6),-(a7) / move.l 8(a6),-(a7)
        jsr drdiv
        lea 16(a7),a7

    ; dl = second operand BY ADDRESS -- inline double + pointer, 12 bytes
        pea -24(a6)                            ; &try
        move.l 12(a6),-(a7) / move.l 8(a6),-(a7)
        jsr dldiv
        lea 12(a7),a7

    ; ddr = pointer + inline double, 12 bytes
        move.l d1,-(a7) / move.l d0,-(a7)
        pea -24(a6)
        jsr ddradd
        lea 12(a7),a7
```

* **`l` = by address, `r` = by value** — confirmed, live, in both directions.
* **Results return in `d0:d1`** — every one of these is followed immediately by
  `move.l d1,-(a7) / move.l d0,-(a7)`.
* **A `double` is 8 bytes inline, high half at the lower address** (`d0` is
  pushed last).
* **`int` is 16 bits**: `clr -(a7)` … `addq $2,a7` around `dicvt`.

### One correction it forced

`dicvt` is **int→double**, not double→int — the naming is destination-first.
`FLOAT-ABI.md` had the direction reversed and is now corrected. The evidence is
four instructions: a 2-byte int pushed, `jsr dicvt`, 2 bytes popped, result
consumed as a double.

### And one mistake I nearly published

Reading `dldiv`'s call site in a six-line window, the stack looked unbalanced —
16 bytes pushed, 12 popped. It is not. The window had cut across **two
overlapping argument setups**: `modf(n/try, &temp)` pushes `&temp` *first*,
then evaluates `n/try` (which is the `dldiv` call) and pushes its result. Widen
the window and every call balances.

**Overlapping argument evaluation is normal in this compiler's output**, and it
makes short disassembly windows actively misleading around nested calls. Read
to the next `jsr`'s matching `lea`, not to the nearest one.

---

# Every GUIDE.md lever, rechecked against the compiler

Test sources and their cc3 output are kept here (`T2`–`T5`). The method that
makes this cheap: **cc2 prints its optimiser counters with `-V`**, so you can
see which transform fired without reading the code at all — then read the code
to confirm.

| lever | verdict |
|---|---|
| Loop rotation (`for` vs `while`) | **REFUTED** — identical code, 14 instructions each |
| `case` order | **REFUTED** — cc0 sorts keys ascending; source order is destroyed |
| `readonly` / initialised / bss segment | **CONFIRMED** |
| local vs `static` initialiser | **CONFIRMED** |
| string literals never pooled | **CONFIRMED** |
| siblings must be spelled identically | **CONFIRMED** — the strongest of them |
| conditional target holding a bare jump | **mechanism CONFIRMED**, warning not borne out |
| duplicate vs `goto` a tail | **half confirmed**, the *advice* corrected |
| placement selects which merge pass | not tested |
| shared tail ending in a jump | not tested |
| a fold making a merge impossible | not tested |

**Six confirmed, two refuted, one corrected, three untested.** Both refutations
were in the cc0 group — the levers written from a single pass's summary and
never checked against an artefact.

## The two that matter most

**Sibling spelling is a real and sharp lever.** Two `if` arms with identical
three-call bodies:

```
4 common sequences          ->  calls emitted ONCE, 13 instructions
```

Change one arm's `return 0` to `return 9` — the only difference — and:

```
(no common sequences)       ->  both copies emitted, 18 instructions
```

That is the whole lever, visible in one counter.

**Duplicate-vs-`goto` is a shape lever, not a size lever.** The advice said
*prefer* duplicating. Both spellings come out at **11 instructions**:

```
duplicated:  link cmpi bne.s [tail] bra.s cmpi beq.s move unlk rts
goto:        link cmpi beq.s cmpi beq.s move bra.s [tail] unlk rts
```

Same count, different branch senses, different topology — duplication puts the
shared tail inline with a backward branch to it, `goto` puts it at the end with
forward branches. Useful for matching a target's shape; useless for making
code smaller. The "collapse for free" half is real (`2 common sequences`).

## What this exercise says about the guide

The two refuted levers had something in common: **both came from one pass's
summary and neither had been tested against an artefact.** The six that held
were either derived from multiple readings or are structural facts about the
compiler rather than claims about its behaviour.

A lever is advice to act on, so it carries more weight than a table entry and
deserves more evidence, not less. Everything in section 4 now carries a
verification marker, and the three still marked *not tested* say so plainly
rather than reading as established.

---

# The `needcall` rule, tested rather than read

`xform()` (CC1 0x005E86) decides when cc1 stops generating inline code and
calls a runtime helper. One pass transcribed a few of its guards "as read" and
said so in its report, but left no `[S]` marker in the file — so `cc1.c`
claimed `[V]` throughout while the reservation lived only in a transcript.

That is exactly the kind of gap the emulator closes. `T6.C` isolates one guard
per function; `T6.s` is the result.

| source | helper |
|---|---|
| `long a * long b` | `llmul` |
| `long a / long b` | `lldiv` |
| `long a % long b` | `llrem` |
| **`long a + long b`** | **none — inline** |
| **`long a - long b`** | **none — inline** |
| `ulong a * ulong b` | `vlmul` |
| `ulong a / ulong b` | `vldiv` |
| `long a * 3` | `lrmul` |
| `double x < double y` | `ilcmp` |
| `double x + double y` | `dladd` |
| `(long)double` | `ldcvt` |
| `(double)long` | `dlcvt` |

**Every guard behaves as transcribed.** The two 32-bit cases that do *not* call
are add and subtract — precisely what the code comment predicts, and the reason
`rtname[]` holds six names and not ten.

## It also refuted a claim in FLOAT-ABI.md

That file said **"cc1 emits only the `r` variants ... the `l` forms are in the
library but this compiler never calls them."** The table above is nine `l`
variants and one `r`.

The claim came from generalising off cc1's six-entry string table
(`lrmul vrmul lrdiv vrdiv lrrem vrrem`) without asking how the *other* names
get produced. They are **composed**: `memarg()` at CC1 0x006966 returns the
`'l'` or `'r'` character and cc1 concatenates `<type><variant><op>` — which is
why CC1's DATA also carries the bare strings `mul`, `div`, `rem`, `cvt` at
0x00B144..0x00B150.

Two things worth noting about how this one slipped through:

* **It contradicted another file in this same project.** `CC1/cc1.c` documents
  `memarg()` as choosing the variant letter, which cannot be true if only one
  variant is ever emitted. Nobody diffed the two.
* **The single `r` case is the one that proves the interpretation.**
  `long * 3` widens the constant *in place*, so the operand is a value rather
  than an address — exactly what `r` is supposed to mean. The correction and
  the confirmation arrived in the same measurement.

And a second, independent confirmation of the destination-first converter
naming: `(long)double` emits **`ldcvt`** (long ← double), `(double)long` emits
**`dlcvt`** (double ← long).

---

# The last three back-end levers

`T7`–`T9`. All three now have measurements; none was left as an assertion.

## What selects the merge pass: how the shared tail ENDS

This was the open question behind two of the levers, and it has a clean answer.
Two programs differing only in how the shared tail terminates:

| shared tail ends with | counter | pass |
|---|---|---|
| `return` — falls into the epilogue | **3 common sequences** | common sequence |
| `continue` — a jump | **3 cross jumps** | cross jump |

Both merged, and both emitted the shared block **once**. So the spelling
selects *which pass claims the block*, not *whether* it merges — which
corrects the "don't let a shared tail end in a jump" advice. It is a lever on
topology, not a hazard.

**The keeper rules were not separated.** Both passes kept the **earliest**
copy, with the later arm branching back to it. The guide claims the two passes
have *opposite* keeper rules — cross jump keeping the copy adjacent to the
target label, common sequence the earliest jump's copy — and these tests cannot
tell those apart, because in both constructions the earliest copy *is* the one
adjacent to the target. A case that separates them is still wanted.

## Folding runs before merging

Two arms differing only as `return 4` versus `return 2 + 2`:

```
3 common sequences        ->  two calls emitted, not four
```

They folded to the same shape and then merged, so the constant folder is
upstream of both merge passes. The converse — a fold *destroying* a match —
was not constructed and may not be constructible: folding is deterministic, so
identical source folds identically. That entry is really debugging advice
("ask what *you* folded"), and it is fine as such.

## A textbook tail merge, for the record

`T7` has different heads and identical tails. Four calls in source, three
emitted:

```
        cmpi  $1, 8(a6)
        bne.s L2
        jsr   g_            <- first arm's extra calls
        jsr   g_
L20002:                     <- the SHARED tail, emitted once
        jsr   g_
        moveq $7, d0
        bra.s L1
L2:     cmpi  $2, 8(a6)
        beq.s L20002        <- second arm branches INTO the middle of the first
```

## Final tally for section 4

Eleven levers, all now measured: **eight confirmed** (two with their advice
corrected), **two refuted**, **one partly open** (the keeper rules). Nothing in
section 4 is now an untested assertion.

The three refutations and corrections all shared a shape — a claim about
*behaviour* derived from reading *structure*, published without an artefact to
check it against. The confirmations were mostly structural facts, which reading
establishes reliably. That is the useful generalisation: **reading a binary
tells you what code exists; only running it tells you what the compiler
does.**

---

# The keeper rules — settled by reading, not by testing

The one lever left open. The answer turned out to be **structural**, and it is
better evidence than any behavioural test would have been.

`merge(keep, victim, counter)` (CC2 0x001104) walks **backwards** from `keep`,
and rewrites the victim in place as a `bra` to the kept position. So the
survivor is always *the code before whatever `keep` is* — and the two callers
pass different things:

```c
crossjump:  merge(tgt,   n,     &n_cross_jump);   /* keep = the TARGET LABEL  */
commonseq:  merge(first, later, &n_common_seq);   /* keep = the EARLIEST jump */
```

* **cross jump** keeps the copy **adjacent to the target label**
* **common sequence** keeps the copy before the **earliest jump**

So the guide's "opposite keeper rules" is right, and it is now read off the
call sites rather than inferred.

## Why the behavioural tests could not separate them

Two constructions were tried (`TA`, `TB`) and neither isolated the rules:

* **`crossjump` runs first in every round** (scheduler order: 0x000FA0 then
  0x001082), so it gets first refusal on every candidate. A case where both
  passes *could* apply is always claimed by cross jump. `TB` was designed for
  common sequence and reported "2 cross jumps".
* Where cross jump does claim a block, the code adjacent to the target label
  and the earliest copy frequently **coincide**, so the survivor is the same
  either way.
* `TA` collapsed too far to observe: with both arms identical the conditional
  branch itself became redundant and was deleted, leaving a single copy, no
  branch, and a `tst 8(a6)` whose result nothing consumes — a harmless dead
  instruction, and a neat demonstration in its own right.

**To reach common sequence, the shared tail must fall into the epilogue** —
which is the selector established earlier. That is the constraint any future
separating test has to satisfy.

---

# The programs actually run

Structural validity is not the same as working. Both simple samples were run
under the harness (`--auto 'C:\HELLO.PRG'`, `--conout 2`):

```
Hello world!

 1         1
 2         4
   ...
10       100
```

Correct output and correct `%2d\t%4d\n` formatting from `SQUARE.PRG`. So the
loop really does close: **source -> the real 1986 toolchain -> an executable
that produces the right answers**, entirely inside a bounded 20-second run.

Worth doing explicitly, because every earlier check stopped at "the header
parses and the sections tile". They did — and that would have been equally true
of a binary that crashed on load.

## A note on tooling

There is a `hatari-mcp` server in this user's tree that drives a patched Hatari
over a socket with keyboard, mouse and screen access. It is registered for four
project directories but not this one, so it is not available here.

It would be the better tool for anything **interactive** — typing a command
line into `CC.TTP`, using `msh` at a live prompt (which would have avoided the
`profile` workaround entirely), or looking at a graphical program. For batch
work, plain `hatari --conout 2 --run-vbls` returns the console as text on
stdout, which is what almost every test above needed.

---

# GEMFIX: the official `l.out` → PRG step, and what it settles

`GEMFIX.PRG` installs to **`\lib`, not `\bin`**, so it is not on `PATH` — invoke
it by full path. (It is the driver's own last step; `cc` runs
`\lib\gemfix.prg l.out <output>`.)

## The manual pipeline reproduces the driver exactly

```
cc -c -f -o factor.o factor.c
cc -c -f -o atod.o   atod.c
ld -X -d -r -o full.out \lib\crts0.o -u _dtoa_ factor.o atod.o \lib\libm.a \lib\libc.a
\lib\gemfix.prg full.out factor2.prg
```

`factor2.prg` is **byte-identical** to the `factor.prg` produced by
`cc -V -f -o factor.prg factor.c atod.c -lm` — 14,373 bytes, no differences.
So the command sequence read out of the driver's trace was exactly right, and
GEMFIX is deterministic.

## Which segments fold where — settled by the vendor's tool

This had been inferred from ME.TOS's TEXT/DATA boundary. GEMFIX decides it:

```
l.out    SHRI 10380  PRVI 0  BSSI 0  SHRD 138  PRVD 612  BSSD 332  DEBUG 0
PRG      TEXT 10380              DATA 750                  BSS 332
```

* **TEXT = SHRI + PRVI** (10380) — and explicitly *not* 10518, so **SHRD does
  not go to TEXT**
* **DATA = SHRD + PRVD** (750)
* **BSS = BSSD** (332)

## And the binary works, floating point included

```
$ factor2.prg 360 1001 65537
2 2 2 3 3 5
7 11 13
65537
```

360 = 2³·3²·5, 1001 = 7·11·13, 65537 prime. That exercises `atod`, `sqrt` and
`modf` — the whole `-f`/`-lm` path — in a binary built by hand from objects,
linked to an `l.out`, and converted by the 1986 tool.

Note `factor2.prg` with **no arguments produces no output**, and that is
correct: `main` reads stdin via `getnum()` when `argc == 1`, and `--auto`
supplies no input. Worth stating because silent success and silent failure look
identical, and the first run looked like a failure.
