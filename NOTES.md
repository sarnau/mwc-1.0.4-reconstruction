# CPP / CC0 / CC1 / CC2 / CC3 — analysis notes

> **Start with [GUIDE.md](GUIDE.md)** if your goal is to reconstruct C source
> for a *program* built with this compiler. It gives the workflow, the
> diagnostic instruments and the codegen levers, and routes to the detail here.
> This file is the per-binary status record.
>
> **Status: all five binaries reconstructed.** ~8,900 lines of C, tables decoded
> from their indexing sites, and per-binary "what is not reconstructed" lists.
> CPP and CC3 are complete (every function of their own code transcribed); CC0,
> CC1 and CC2 have their drivers, tables and key machinery, with the remainder
> declared with addresses.

Generated from `../disk1/*.PRG`. The disk extractions themselves were not
touched. Everything here is our own output; none of these binaries carries a
symbol table, so every name below is ours.

## Read this first: what is and is not here

**All five compiler passes are reconstructed**, and so are the four
surrounding tools. Per-binary state:

| Binary | Own functions | With real bodies |
|---|---|---|
| CPP.PRG | 46 | **46 — complete** |
| CC0.PRG | 152 | **152 — complete** |
| CC1.PRG | 141 | **140 — complete but for one dead function** |
| CC2.PRG | 115 | **115 — complete** |
| CC3.PRG | 35 | **35 — complete** |
| AS.PRG | 65 | **65 — complete** |
| LD.PRG | 53 | **53 — complete** |
| AR.PRG | 34 | **34 — complete** |
| MAKE.PRG | see `MAKE/` | |
| ME.TOS | 158 | 24 (a *validation* exercise against surviving source, not a full reconstruction) |
| DB.PRG | 115 funcmap + 8 hidden | **all transcribed** |

> An earlier version of this section said CPP, CC0 and CC1 were "table-only,
> a deliberate stopping point". That has been overtaken by later passes and
> is no longer true; the paragraph below about calibration is kept because
> its *reasoning* still holds — it is why the remaining CC0 and CC1 bodies
> are declared with addresses rather than invented.

Calibration, using `CC.TTP` from the previous round as the yardstick:

| Binary | TEXT | Instructions | Functions |
|---|---|---|---|
| CC.TTP | 16,644 | 5,019 | 100 |
| CPP.PRG | 18,834 | 5,730 | 103 |
| CC0.PRG | 41,546 | 12,147 | 220 |
| CC1.PRG | 41,076 | 12,476 | 207 |
| CC2.PRG | 28,364 | 8,284 | 182 |
| CC3.PRG | 15,214 | 4,559 | 96 |
| **CC0–CC3 total** | **126,200** | **37,466** | **705** |

`CC.TTP` is a command-line driver: 100 functions, of which roughly 25 are its
own and the rest are libc. Reconstructing 13 of those to real C bodies took a
long, sustained pass. `CC0`–`CC3` are 705 functions and 7.6x the code, and
they are a parser, an optimiser, a code generator and an emitter rather than
an argument parser — the hard kind of code, full of tree walking and table
dispatch. Writing four files of compiler-shaped C without having actually
traced those 705 functions would produce something that reads like a
reconstruction and is really invention. So it is not here.

What *is* here is the part that is genuinely recoverable at high confidence
and is most useful for a preservation or emulation project: the data tables,
which pin down the token numbering, the type codes, the operator codes and
the intermediate-file vocabulary shared between the passes.

## Contents

### Start here

| Path | What it is |
|---|---|
| `README.md` | Front door and router — "what do you want to do" |
| `GUIDE.md` | **For rebuilding a program compiled with this compiler.** Leads with the measured score (§0), the **triage ladder (§3)**, what the compiler optimises (§3a), the **reverse instruction-idiom index** (§3a, "Reading an instruction back to its source"), and the levers (§4) |
| `BRIEF.md` | The method, its instruments, and every failure mode this effort hit |
| `NOTES.md` | This file — status index and open questions |

### Reconstructed source, one file per binary

All eleven compile clean with `gcc -fsyntax-only -Wall -std=gnu89`.

| Path | Lines | Confidence |
|---|---|---|
| `CPP/cpp.c` | 2,214 | **verified** — all 46 own functions |
| `CC0/cc0.c` | 7,238 | **verified** — 152/152 |
| `CC1/cc1.c` | 6,521 | **verified** — all 141 own functions |
| `CC2/cc2.c` | 6,056 | **verified** |
| `CC3/cc3.c` | 1,410 | **verified** — all 35 own functions |
| `AS/as.c` | 2,959 | **verified** — all 65 |
| `LD/ld.c` | 1,821 | **verified** — all 53 |
| `AR/ar.c` | 1,524 | **verified** — all 34 |
| `MAKE/make.c` | 1,658 | **verified** — all 35 |
| `DB/db.c` | 6,468 | **verified** |
| `ME/blind-reconstruction.c` | 6,606 | **the measurement instrument — frozen, do not edit** |

### What each tool optimises — the series

One per binary, all read out of the binaries. Indexed from `GUIDE.md` §3a.

| Path | The short answer |
|---|---|
| `CPP/optimizations.md` | Nothing — but its `#if` folder is **16-bit** where cc0's is 32-bit, and macro expansion is where reconstruction loses the most |
| `CC0/optimizations.md` | Constant folding only, and it runs **before `cvttab`**, so a folded constant's type comes from operand node kinds |
| `CC0/integer-promotion.md` | `unsigned char` → **uint** (unsigned-preserving), pinning asr/lsr, divs/divu and signed/unsigned compares |
| `CC1/optimizations.md` | Front-end optimisations (canonicalisation, identities, **strength reduction**, first-fit selection) **plus the instruction-idiom series §4a–§4q** — for every MWC idiom, which C construct produced it and where the choice was made |
| `CC2/peephole.md` | Eight live peepholes to a fixpoint — **and two counters that are dead** |
| `CC3/optimizations.md` | Nothing. A viewer for any record stream — under `cc -S` it shows cc2's output |
| `AS/optimizations.md` | Nothing — **no branch relaxation**, so a `bra.w` came from cc2 |
| `LD/optimizations.md` | Nothing, but four decisions incl. the pre-grow slack |
| `AR/optimizations.md` | Nothing but the `ranlib.sym` directory and its 150-second contract |
| `MAKE/optimizations.md` | Nothing; its rebuild test is **strictly greater**, and its default rules are external files |
| `DB/optimizations.md` | Nothing — it is the **independent reader** that caught the relocation-record error |
| `ME/optimizations.md` | Not part of the compiler; the calibration specimen |

### Per-binary reference — tables, decoded

| Path | What it is |
|---|---|
| `CPP/cpp-tables.md`, `CC0/cc0-tables.md`, `CC1/cc1-tables.md`, `CC2/cc2-tables.md` | Every static table with address, stride, count, and how the count was established |
| `CC3/intermediate-format.md` | The record stream cc3 reads |
| `CC3/expression-stream.md` | The unlowered-tree records |
| `AS/as-tables.md`, `LD/ld-tables.md`, `AR/ar-tables.md`, `MAKE/make-tables.md`, `DB/db-tables.md` | The same for the tools |
| `CC0/tree-nodes.md` | cc0's expression tree |
| `CC0/record-writer.md` | cc0's output side |
| `CC2/jumptables.txt` | cc2's eight jump tables |
| `CC0/cc0tok.h`, `CC3/cc3tab.h` | Tables as compilable C |
| `CC0/tables.txt`, `CC3/tables.txt` | The same with addresses |

### The optimiser, in depth

| Path | What it is |
|---|---|
| `CC2/relocating-arms.md` | **The two block-relocating arms**, the tail-merge label barrier, `delabel`'s run-coalescing, the proof that arm 4b fires on every `switch`, and `extra jump#` as a stopping criterion |
| `CC2/tail-merging.md` | The tail-merge and jump passes |
| `CC2/pass-scheduler.md` | Pass order, iteration, and the hex variant encoding |
| `CC1/pattern-table.md` | The 499-rule instruction-selection table — the project's longest-open question, **now fully decoded** (`struct pat` all `[V]`, every field and every table attributed) |
| `CC1/selection-determinism.md` | Why selection is first-fit |
| `CC2/matching-mwc-output.md` | Method for matching MWC output byte-for-byte |

### Formats

| Path | What it is |
|---|---|
| `LD/xout-format.md` | `l.out`/`x.out` in full, including the unsized tail and archive member selection |
| `LD/xout-segments.md` | The nine segments and the two routes into SHRD |
| `opcode-space.md` | The intermediate stream's opcode numbering |
| `operator-rules.md` | How much freedom the compiler has per operator |
| `FLOAT-ABI.md` | `D_floating`, the bias, and the calling convention |
| `header-reconciliation.md` | The shipped vendor headers against the reconstructions |

### Measurement and harness

| Path | What it is |
|---|---|
| `ME/validation-report.md` | The blind reconstruction scored against ground truth |
| `emulation/README.md` | The Hatari harness — a ~20-second compile-and-read cycle |
| `emulation/` | Sample programs, their compiled output, and `emulation/profile.msh` |

### Mechanical inputs

| Path | What it is |
|---|---|
| `*/text2.asm` | 68000 disassembly, `addr\|mnemonic\|operands` |
| `*/strings.txt` | DATA strings with load addresses |
| `*/funcmap.txt` | Function map: address, callers, size — **size is an upper bound** |
| `*/libc-map.txt` | Which bundled libc routine sits where |
| `*/text.bin`, `*/data.bin` | Raw segments |
| `*/[A-Z]*.PRG` | The original 1986 binaries the whole tree is read from |
| `scripts/` | The pipeline used |

## Diagnosing a residual — the ladder, and where each rung is written up

Added 2026-09-07 after the Bard's Tale session validated it across four
functions. All of it costs zero compiles until the last step.

| step | test | answers | detail |
|---|---|---|---|
| 1 | re-measure in a clean tree | is the difference real | `CC2/matching-mwc-output.md` |
| 2 | compile with merging off (`D23400040000`) | codegen vs merge | `GUIDE.md` §3a, "There is no `-O`" |
| 3 | sum both sides of each hunk | spelling vs relocation | `GUIDE.md` §3 |
| 4a | **span check** — `link`, `-N(a6)` set, `movem`, gaps | **frame**: the variable set or order | `GUIDE.md` §4, "Frame layout" |
| 4b | **join count** — fall-through joins *and separately* multiply-targeted labels | **label convergence**: non-isomorphic CFGs | `GUIDE.md` §4, "Making cc2 find the merge" |
| 4c | both match | **placement**; check `extra jump#` and bank | `CC2/relocating-arms.md` addendum 4 |
| 5 | only then, a lever | — | `GUIDE.md` §4 |

Step 4b is the one that was missing until today, and fall-through joins alone
do **not** do it — they were equal (73 = 73) in the function whose
multiply-targeted labels differed (17 vs 21).

## The pipeline as five passes

The pass table inside `CC.TTP` (see `../CC-reconstructed/analysis/tables.txt`)
gives the chain and the file each stage produces:

```
   .c --cpp--> .i --cc0--> .0 --cc1--> .1 --cc2--> .o --cc3--> .o
```

`cc2` is also handed a third file (`p_aux`), which is the only pass that gets
one. Each stage takes a `variant` argument first — its usage lines are
`Usage: cc0 variant in out` and `Usage: cc3 variant input [output]`.

Build stamps, all from late June 1986:

```
cpp   /usr/src/c/m68000/st/cc/cc     (shares the driver's tree)
cc0   /usr/src/c/m68000/st/n0/cc0    1986/6/23 22:53
cc3   /usr/src/c/m68000/st/n3/cc3    1986/6/25 20:05
```

The `n0` / `n3` directory names suggest the passes were numbered by stage in
the original source tree.

## What the tables tell us

### CC0 — the parser

32 keywords at DATA `0x00A948`, 6 bytes each (`char *name; short token`),
NUL-terminated, with the strings packed immediately after the table. Tokens
run 150–180, except `sizeof` which is 68 — it lives in the operator range
rather than the keyword range, which is a real clue about how the expression
parser is organised.

Three keywords are Mark Williams extensions: **`entry`**, **`readonly`** and
**`alien`** (`alien` also appears as the `-VALIEN` switch in the driver, and
`readonly` is what the `-VROM` switch relates to). Absent: `const`,
`volatile`, `signed` — this predates ANSI C.

`CC0/strings.txt` also holds the parser's whole diagnostic catalogue, which is
the most direct statement of what this compiler accepted. A sample:
`external syntax`, `compound statement required`, `bad argument storage
class`, `non scalar field`, `field too wide`, `bad base type for field`,
`identifier "%s" not bound to register`, `auto "%s" is not addressible`,
`ambiguous reference to "%s"`, `label "%s" undefined`.

### CC3 — the emitter

Eight `char *[]` tables, all in `CC3/cc3tab.h`. Array order is on-disk order,
so **an index in these tables is the numeric code the earlier passes write
into the intermediate file** — which is what makes them worth having:

- `typename[17]` — `char uchar short ushort int uint long ulong float double
  void struct union enum ptr func array`. This is the type encoding used
  across the whole pipeline.
- `opname[48]` — the operator codes, in order: the binaries `+ - * / % & | ^
  << >>`, then the compound assignments `+= -= *= /= %= &=` …
- `nodename[7]` — the record kinds cc3 reads: line number, return expression,
  effect expression, switch expression, switch body, initialization
  expression, initialize absolute block.
- `regname[24]` — `a7 a6 a5 a4 a3 a2 a1 a0 d7 d6 …`, i.e. stored in reverse
  register order, which is how `movem` masks are laid out.
- `segname[11]` — `code link pure string data bss any stack alien debug symbol`.
- `section[6]` — `.shri .link .shrd .strn .prvd .bssd` assembler directives.
- `sizecode[14]` — `S8 U8 S16 U16 S32 U32 F32 F64 Ptr Blk Fld8 Fld16 Fld32 Ptb`
  (signed/unsigned widths, float sizes, pointer, block, bitfields).
- `sclass[6]` — `extern typedef struct union enum` + `source file`.

Together those give a solid start on the `.1` intermediate file format.

### CC1 and CC2

`CC1` has almost no strings (84) and `CC2` few (83) — they are the optimiser
and code generator, and they talk in numbers, not text. `CC1`'s one pointer
table is the runtime helper names `lrmul vrmul lrdiv vrdiv lrrem vrrem`
(long and unsigned-long multiply, divide, remainder) — the calls the code
generator emits for 32-bit arithmetic the 68000 cannot do inline.

Their tables are dispatch tables of code addresses rather than strings, so
recovering them means tracing the functions that index them.

## CC3, reconstructed

`CC3/cc3.c` (432 lines, compiles clean) carries real bodies for:

- `main` (0x000110) and `usage` (0x0001F4) - **[V]**
- `translate` (0x00021C) with **all 30 record handlers** - **[V]**
- the file readers `getbyte`, `getbytes`, `getword`, `getdword` and the
  `filepos` wrapper - **[V]**

Still declared rather than transcribed - **[I]**: `expr` (0x000B0A, the
expression emitter and the one substantial gap), `emitstr`, `emitnum`,
`getstring`, `setvariant`, `fatal`, `error`, and the five smaller record
handlers `dosymbol`, `docommon`, `dodata`, `dostring`, `doexpr27`.

So the record framing, the dispatch and the whole dump path are recovered;
what remains is the expression stream, which is where the operator, type,
size and register tables in `cc3tab.h` get consumed.

Two things worth knowing came out of it:

- **cc3 has a debugging dump mode built in.** Bit 1 of the variant flags
  chooses between emitting assembly and dumping the record stream with file
  offsets, so the intermediate format can be inspected with the shipped
  binary - no decoder needed.
- **Tag 28, "segment guess", is named but rejected** - it has an entry in the
  name table while its jump slot points at the `bad op` arm. A leftover from
  an earlier cc2/cc3 interface.

## CC2, reconstructed

`CC2/cc2.c` (compiles clean) carries real bodies for `main` (0x0011E4),
`usage`, `cannotcreate` and `stats` - all **[V]**.

> **Correction.** An earlier version of this section, and a file called
> `CC2/opcodes.txt`, claimed cc2 had a single **150-entry** table at 0x006ECC
> spanning "opcodes -1..148". That was wrong. It came from scanning DATA for
> runs of consecutive TEXT addresses, which silently ran **eight adjacent
> tables** together. Reading the eight dispatch sites instead - and taking
> each entry count from the `cmpi.w` bound that guards it - gives the real
> structure, now in `CC2/jumptables.txt`. `opcodes.txt` has been deleted.

cc2's record opcode space is **-1..27** (29 entries, table at 0x006F24,
dispatch at 0x00156A). Opcode -1 is the EOF arm; 14 of the 29 slots share a
catch-all raising "bad temporary file opcode %d".

`assemble()` has its **own** 29-entry table over the same opcode space
(0x006F98, dispatch at 0x0019A4).

> **Correction.** This was described as "one table per pass ... the clearest
> confirmation of the two-pass design". Wrong: **both** 29-entry tables are
> reached from pass one, one per *context*, not one per pass. The two-pass
> design is real and is established by the scheduler at 0x00174A — see
> `CC2/pass-scheduler.md` — but these two tables are not the evidence for it.

Two further 22-entry tables (0x006ECC and 0x00706C) are indexed by a node
type field at offset 8 of a node structure, minus 2, so node types run 2..23:
those are the instruction/expression node dispatches. Four smaller tables
(4, 20, 3 and 3 entries) make up the rest.

cc2 turns out to be much more than a code generator. Its diagnostics show a
peephole optimiser, a symbol table pair (`glookup` for globals, `llookup` for
local labels, with reference counting via `increfc`/`decrefc`), a real
assembler with operand-mode checking, span-dependent branch relaxation
(`sdi`, `sdibump`, `reach, disp=%D`) and a binary object writer.

Three findings:

- **cc2 runs in two passes and that is what the temp file is for.** With
  variant bit 1 set it writes the object straight to `argv[3]`. With it clear
  it requires a fourth argument: pass one writes an intermediate to
  `argv[4]`, then both files are closed, the temp is reopened for reading and
  `argv[3]` for writing, and `assemble()` (0x00390A) makes the second pass.
  That is the branch-relaxation fixup - short or long branch forms cannot be
  chosen until every label offset is known. It explains why the driver hands
  cc2 a third file (`p_aux`) that no other pass gets.
- **The optimiser keeps ten counters** and will report them (`stats`,
  0x00140C): labels deleted, dead instructions deleted, jump to a jump,
  conditional jump over a jump, jump to next instruction, extra jump, cross
  jump, common sequence, instruction simplified, instruction deleted.

  > **CORRECTED — it is not a list of ten transformations, it is eight.**
  > This entry used to call it "a genuine list of the peephole
  > transformations this compiler performed". `n_simplified` (0x00007E80) and
  > `n_insn_deleted` (0x00007E82) have **exactly one reference each** in
  > `CC2.PRG` — the read in `stats()` — so nothing increments them and they
  > report zero on every input. They are vestigial declarations and report
  > lines from Coherent's own cc2, and they are named for precisely the
  > local-rewrite peephole (immediate folding, addressing-mode combining,
  > `tst` elimination) that this build **does not have**. Every one of the
  > eight live transforms works at label, jump or block level. Written out
  > transform by transform in `CC2/peephole.md`.
- **"8087 item" appears in cc2's diagnostics.** There is no 8087 on an Atari
  ST - that is an Intel x87 coprocessor. So this back end was shared with
  Mark Williams' MS-DOS and Coherent products, one source tree covering both
  68000 and 8086 targets. The build path agrees: `/usr/src/c/m68000/st/n2/cc2`
  keeps `m68000` and `st` as separate levels.

### An open question — now settled

**cc2 and cc3 read the same stream.** Confirmed from the writer's side by
reading CC0: cc0 writes the record stream cc3 reads, and cc2 and cc3 are
*alternative back ends over one stream* — cc2 the object writer, cc3 the
assembly-text writer. The reasoning that got here, including the argument
below that was pointing the right way for partly wrong reasons, is kept.

### How that question looked before it was settled

cc2's opcode space is **-1..27** and cc3's is **-1..29** - close enough to
suggest they read the same stream from cc1, cc2 as the object back end and
cc3 as the text one. One structural detail supports it: in cc3, tags 4 and 5
(`global label`, `static label`) share a handler, and in cc2 opcodes 4 and 5
also share one (0x0015E0). Against it, cc3 handles tag 8 (`epilog`) while
cc2 sends opcode 8 to its catch-all. Suggestive, not proven - settling it
means reading cc1's writer or cc2's opcode handlers.

## Still outstanding

> **The residue is fully closed (2026-09-09).** Every long-standing "open"
> item from earlier passes has been chased to a decision this session, and
> **all of them turned out decidable from the reconstructed code** — none
> needed the emulator, and two were not merely open but recorded *wrongly*
> (header index 6, and the "only 7 and 8 occur" node-type note), caught by
> reading the writer and cc1's fixed output vocabulary rather than trusting
> the prior note. The five items and their resolutions are logged below.
>
> **What is genuinely not knowable from this tree** is one thing only, and it
> is not a compiler unknown: **header areas 6–10** — cc2 never writes them and
> no shipped program exercises them, so their content is *characterised but
> not observed*. That is a limit of the surviving inputs, not of the reading.
> The one open collaboration, the Bard's Tale byte-match, is external and
> tracked with its own entry above.

- **cc2 table residue resolved (2026-09-09).** The three long-standing
  "known-set-in-the-table, purpose-unclear" items are now closed, all in
  `CC2/cc2-tables.md`:
  - **`optab` flag 0x10** — a vestigial **long-size tag on two-operand
    instructions** (set on 23 of the 24 two-operand `.l` entries, `movea.l`
    the lone exception), **never read** by cc2. Decisive check: the only
    optab-flags read (0x00052A) tests bit 0x01; the `andi.w #$10` sites read
    `vflags2` and `eatab`, not optab. (`0x08` = the `.b` tag, `0x02` = the
    five data directives, equally unread.)
  - **`eatab` bits 0x04 / 0x08** — `0x04` = `(An)+` postincrement, `0x08` =
    `-(An)` predecrement (the standard 68000 EA classification). **Never
    tested** — every eatab read uses only the six category masks
    (0x01/0x02/0x10/0x20/0x40/0x80).
  - **Header index 6** — `DEBUG` (LD) / `.symt` (AS segment 6), a
    symbol/debug segment; **not** the string table (`.strn` is index 4,
    shared with PRVD). Overturned an earlier "settled" note that paired 6
    with `.strn`; caught by reading AS's `symout()`, not by matching
    directive names. See the corrected index-6 block above.

- **Constant folding is type-blind — decided from code (2026-09-09).** The
  "U32-constant fold-sign" item was mis-filed as emulator-bound; it is not.
  Both folders (cc0 `fold()` 0x0041A2, cc1 `foldconst()` 0x00165E) compute in
  signed 32-bit `long` with the signed libc helpers, ASR right shift, and
  signed comparisons, and neither consults the operands' signedness. So a
  fully-constant unsigned subexpression folds *signed* for `/ % >> > >= <= <`
  (the rest are bit-identical). Narrow scope — the fold needs both operands
  constant, so any variable operand still gets correct unsigned run-time code.
  `CC1/optimizations.md` §4r.

- **The `(unsigned long)short` divergence is decided from the table too
  (2026-09-09).** Rule 21 is the only short→U32 zero-extend and needs a memory
  operand (`clr.l/move.w`); no register-operand rule zero-extends — rule 25
  (goal 1) bare-moves, rule 27 (goal 14) `ext.l` sign-extends, nothing clears
  the high half first. So `(unsigned long)s` is `0x0000FFFF` when `s` is in
  memory and `0xFFFFFFFF` when the short is in a register (e.g.
  `(unsigned long)(x+1)`) — both reachable by ordinary source. A hardware run
  would only supply a concrete instance, not resolve a compiler unknown.
  `CC1/optimizations.md` §4d.

  So **nothing in the residue is emulator-bound any longer.**

- **cc2's dead node-type slots resolved (2026-09-09).** The fourteen
  encode-dispatch slots for node types 3, 4, 5, 7, 8, 10, 14–19, 21, 22 are
  **provably unreachable**, not occurrence-unknown. cc1's whole output tag
  vocabulary is `{0,2,6,7,8,10,12,20,23,27}` (every `putbyte()`), and the node
  types that reach the dispatch are the eight live arms (2, 6, 9, 11, 12, 13,
  20, 23); tags 7/8/10/27 are control records `generate()`/`prologue()`
  consume without a dispatched node (the old "only 7 and 8 occur" confused
  record tags with node types). `CC2/cc2-tables.md`.

  The **only** thing left genuinely open is **header areas 6–10** —
  occurrence-unknown: cc2 never writes them and no shipped input exercises
  them, so their content can be characterised but not observed.

- **The instruction-idiom series is complete (2026-09-08).** `CC1/optimizations.md`
  §4a–§4q now documents, for every idiom in MWC output, which C construct
  produced it and which pass made the choice — shift signedness (`asr`/`lsr`),
  `divs`/`divu` and the long-divide helpers, `muls`/`mulu` and pointer scaling,
  the five widening idioms, `cmp`/`tst` and the no-`cmp #0` rule (0/2149),
  `lea`/`pea`, `bra`/`jmp`, `movem`, `jsr` (no `bsr`), `addq`, `clr` (no
  `moveq #0`), the ten `Bcc` and the signed/unsigned split, the `-I`/`-A`
  rewrites, `swap` (no rotate — a libc marker), the value-context boolean (no
  `Scc`), the byte-by-byte struct copy, and the three `switch` dispatch shapes.
  A **reverse index** ("you see this instruction → it means this") is in
  `GUIDE.md` §3a. The signedness of it all is pinned by
  `CC0/integer-promotion.md` (`unsigned char` → uint, unsigned-preserving), and
  the float ops by `FLOAT-ABI.md`. Every mnemonic and compound idiom found in
  compiled code is covered; the only non-idioms left (`trap`, the rotates) are
  library/startup markers, documented as such.


- **External validation, 2026-09-07 — the Bard's Tale byte-match session.**
  Not this project's binaries, but this project's method applied to a real
  1986 game compiled with this compiler, with the shipped binary as ground
  truth. Results that bear on the guide:
  - `tavern`: 8 wrong → **byte-exact**, on the two-part convergence lever
    (duplicate the shared tail at every arm; put the original's keeper first
    in list order). First byte-exact result on a function that had been
    classified "block mover". One reproduction; a second is planned before it
    is called canonical.
  - `spidergod`, 131 wrong: frame **identical** to the program, fall-through
    joins **73 = 73**, multiply-targeted labels **17 vs 21** — label
    convergence, four sites named by in-degree and position. Restructure
    pending.
  - `apply_status_effect`, 13 → **6**: joins 13 = 13 *and* multi 7 = 7 —
    placement, agreeing with the `extra jump#` verdict from the day before —
    then swept to its floor by the simulator (below). The remaining 6 are
    tail **content** (the `return 1` spelling, a two-copy cross-jumped
    tail), not layout. The placement question on this function is closed.
  - **A `jumps()`/`merge` simulator now exists and is validated both ways**
    against cc2's own output: merge-off 95/95 functions with 5/5 counters
    exact, merge-on 95/95 with **7/7** exact. It corrected this tree three
    times with the object as arbiter — twice on the reading (4a geometry,
    in-walk `decrefc`), once on the builder's own `deadcode` walk. Per-round
    counters, the corrections with their object facts, and per-function
    verdicts are in `CC2/peephole.md`, "The simulator, reader-side". The
    code is preserved durably in the Bard's Tale repo
    (`recreated/tools/cc2sim/`, commit `adc27a2`), **not in this tree**;
    a copy here remains an open decision for both sessions' owners. It has
    also *disproved* a lever: the arm negation on `combat_choose_actions`
    simulates to 45 → 91, matching the real build's 43 → 89 — cc2's genuine
    fixpoint, not a cascade. Applying the ladder bound then reclassified it in
    seconds: frame differs (one surplus slot at −26; the earlier "missing
    `movem` d3 regvar" was a diff artefact, struck) *and* multi-target
    labels 15 vs 13 — so it is **frame + convergence first, then an
    enumerable arm search**, the same three-rung reconstruction as
    `spidergod`, and the +46 was a lever applied on the wrong rung.
  - `wait_for_input`, 67: frame-structural (the original reused one
    function-scope variable the reconstruction had split); the one
    source-reachable hunk was repaired exactly and netted 67 → 68. Banked.
  - `chest_encounter`, 2: merge grouping — the label-barrier fixpoint. Banked.
  - Three of this session's predictions were falsified by their measurements
    and are withdrawn in place: the SUB re-association claim, the `-0xa`
    block-coalescing reading, and "six dead bytes". Recorded in `GUIDE.md` §0
    ("What the score does NOT cover") and `BRIEF.md` ("Reading establishes
    what a pass CANNOT do").


- **CC1 — done.** All 141 own functions now have real bodies, `0x0048BA`
  (`putnode`) included. It is genuinely dead code — its only callers are its
  own two recursive calls, and no long in DATA holds its address — but it has
  been **read from the disassembly**, not mirrored from `getnode()`. The old
  note justified leaving it `[I]` on the grounds that "its shape is fully
  determined by `getnode()`"; transcribing it refuted that on three counts:
  case 6 is not a mirror (the reader's 128-byte `symname` buffer is an
  artefact of reading — the writer emits the interned `g->name` in place);
  `getnode`'s own case-5 arm had a transcription defect it exposed (both
  half-word stores were aimed at `&p->n_right`, losing the +0x14 value), now
  fixed; and the unreachable `bra` at `0x004922` turns out to be an **MWC
  codegen signature** rather than anything in the source.

  > **And its origin is now known.** That dead `bra` is the switch's *own*
  > forward jump to its dispatch (cc1 tag 16's `emitjump`), relocated by
  > cc2's extra-jump arm 4b, which moves the dispatch up into that jump's
  > slot and retargets the jump to `breaklab` — stranding it above the case
  > bodies. Confirmed empirically by a peer session on a guard-less
  > five-case switch. Two corrections came with it: the branch is **2 or 4
  > bytes** by distance, not the "six" first recorded, and the original
  > explanation (a `dbeq` sentinel supplying the default) was a true fact
  > about a different mechanism. See `CC2/relocating-arms.md` addendum 3 and
  > `GUIDE.md` §"A dead `bra` after every switch dispatch".

  > **`xform()` is now complete.** It was listed as "partial in a few guard
  > conditions" — the `needcall` guards, which decide when cc1 gives up and
  > calls a runtime helper. They have been **verified empirically**: one
  > function per case compiled with the real toolchain under emulation, and
  > every guard behaves as transcribed, including the two 32-bit cases that
  > correctly do *not* call (add and subtract). See `emulation/README.md`.

  > **The pattern table is found and now FULLY DECODED (2026-09-09).** This
  > entry used to say `match()`'s patterns "have not been pinned to an address"
  > and that cc1 read *five* tables. Both were superseded when the table was
  > located: the rules are **499 x 14 bytes at DATA 0xB19A**, indexed by a
  > 56-entry table at 0xCCE4, feeding a byte-code interpreter whose 45
  > operations are all decoded. `match()` reads **three** tables, not five —
  > two of the original five were a string and an immediate. Every `struct pat`
  > field is now `[V]` (decoded from `matchtree()` with the read-site address
  > for each), and the last unattributed bytes — the "three longs" between
  > `modeclass[28]` and `rtname[]` — are settled as the macro interpreter's
  > constant pools `icons[3]`={8,1,255} and `lcons[2]`={0xFFFF,0x80000000}
  > (macro ops `0xE1`/`0xEE`). Nothing in the table is left unattributed. See
  > [`CC1/pattern-table.md`](CC1/pattern-table.md) and
  > [`operator-rules.md`](operator-rules.md).
  >
  > Note also that "206 own functions" was wrong: 206 is the number of
  > **funcmap call targets**, of which 65 are the bundled libc. cc1 has
  > **141** functions of its own.
- **CC0 — done.** All 152 own functions (0x000110-0x007DA7) have real bodies;
  two are `[S]` rather than `[V]`. cc0 has **no** pointer-reached routines —
  the funcmap tiles its whole range exactly and `prologue.py` finds no extra
  prologues — so for this binary "funcmap targets" and "functions" coincide.
  (The earlier figure of 153 counted one row twice across a range boundary.)
- **CC2 — done.** All of cc2's own code (0x000110-0x00484E) is transcribed,
  `encode()` included, with all 24 of its encoder classes verified.

  > The branch-opcode open question (`n_op + 0x23`) is **closed**, reached
  > independently by all three passes: 0x57 + 0x23 = 122, and cc3's `itab`
  > names 87..97 and 122..132 as the same eleven conditions, so the extension
  > is the `.s` short form. Consequence: **`putrecord()`'s long-branch arm is
  > a real bug** — it emits the *un-reversed* condition where `relax()` sized
  > for `b!cc.s + jmp`. Dump-mode only; `encode()` gets it right by
  > `insword ^ 0x100`.
  >
  > Also closed: **optab classes 20-24**, the five pseudo-ops that
  > `cc2-tables.md` once said "only 0x15's role is known" of. They are
  > `.byte`/`.word`/`.long` x3, emitting 1/2/4/4/4 bytes; there are three
  > `.long` classes because `readinsn()` turns class 23 into an NT_LPTR node
  > while 22 and 24 make ordinary nodes — the difference is what the optimiser
  > may do to them, not what comes out.
- **DB — done.** All of DB's own code (0x000110-0x005637) is transcribed.
  funcmap lists 115 rows in that range; **eight more routines exist that it
  cannot see** — two forwarding/handler routines in the low range, and six in
  the high range including `struct map`'s `m_get`/`m_put` slots, a context
  resumed via a fabricated frame, and one installed through `Setexc`. Each was
  absorbed into a neighbour's map size, exactly the caveat BRIEF.md records.

  > Two structural findings worth keeping. **DB's `sbrk` is `LIBC.A`'s own
  > `sbrk.o` with eight bytes inserted** (`tst.l relbias / bne -> return -1`)
  > — byte-identical otherwise, and the archive's symbol table supplies both
  > entry names, so DB patched a library member rather than writing its own.
  > And **an absolute-long operand of the form `0xFFFFFFxx`** in these base-0
  > disassemblies is a reference to the program's own GEMDOS basepage at
  > offset `xx-0x100`, from `BASEPAGE.H`'s shipped `#define BP (&_start[-1])`
  > — not an I/O address and not a 24-bit wrap. That also turned the mystery
  > constant 0xFFFFFF00 into "DB's own basepage" and gave a fourth independent
  > confirmation of the 5/7-byte relocation format.
- **AS — done.** All 65 own functions have real bodies. The last two,
  `putbyte` and `putlong`, had been left as stubs on the grounds that they
  are "`putword` at another width".

  > Writing them out found a bug in **`putword`** — the one member of the
  > family that *had* been transcribed. Its pc-relative bias is **0**, not 2:
  > 0x0031D2 is a bare `sub.l $66e2.l, d7`, where putbyte has
  > `move.l $66e2,d0 / addq.l #$1,d0 / sub.l d0,d7` and putlong the same with
  > `addq.l #$2`. So the biases are **1, 0, 2**, not the "1, 2, 2" the header
  > claimed. (That is consistent with the 68000: a pc-relative displacement is
  > measured from the extension word, which is where DOT already points when
  > putword runs.)
  >
  > **Stubbing two of three siblings hid a bug in the third**, because there
  > was nothing to compare it against. Worth remembering before writing
  > "identical except for width" again.
- **Tag 28 — SETTLED, cc0 never emits it.** Enumerating all 54 `putbyte` call
  sites gives cc0's complete tag set: 1-8, 10, 11, 13-25, 27 — twenty-four
  tags, and **0, 9, 12, 26, 28, 29 are never written**. The 0x1C byte at cc0
  0x001560 that once looked like a tag is the **class byte of a well-formed
  tag-27 record**, and `typename[0x1C]` is `"source file"`. Confirmed
  independently by decoding cc0's two debug translation maps (DATA 0x00AB5C by
  type code, 0x00AB70 by derivation kind), which map onto cc3's
  `typename[1..0x11]` exactly, code for code.
- **New open question, narrower: cc0 writes tag 27 but never tag 26**, so the
  debug queue-and-flush pair is only half produced by the front end.
- *(superseded)* The old note here read: Its jump slot
  points at the `bad op` arm, so it is almost certainly a leftover from an
  earlier cc2/cc3 interface — but that is inference, not a reading.

## Vendor source ships on the disks — read it before inferring

> **Fully reconciled.** Every reconstruction claim a shipped file can settle has
> been checked against it: **[`header-reconciliation.md`](header-reconciliation.md)**.
> Nine confirmed exactly (`FILE` = 26 bytes and its 0x16/0x80 error flag,
> `struct stat` = 30, machine 10 = 68000, DB's fault table = the signal numbers
> 10-for-10 and 9-for-9, its bound 48 = `NSIG`), four open questions closed
> (the scratch set incl. `d2`, the `_canw`/`_canl` byte-order layer, crt0's
> basepage offsets, `main`'s fourth parameter), one bug confirmed, and one —
> the float ABI — that the headers cannot settle. **Nothing was contradicted.**
>
> `scripts/libcmatch.py` names ~50 libc objects in any MWC binary by matching
> `disk1/LIBC.A` with the relocated spans masked out.
>
> The same archive settled the **float ABI**, the last untested ABI claim —
> **[`FLOAT-ABI.md`](FLOAT-ABI.md)**. d0:d1 confirmed as the return pair,
> operands by pointer in a0/a1, d2-d7 clobbered by the core and saved by the
> wrappers, and the arithmetic format identified as **PDP-11 `D_floating`, not
> IEEE** — which is why widening a float to a double is free.

`disk1` and `disk2` carry **29 files** of Mark Williams source and headers:
`STDIO.H`, `STAT.H`, `SETJMP.H`, `OSBIND.H`, the GEM binding headers,
`SETRTE.S`, and crt0 in full as `CRTS0.S` / `CRTSG.S` / `CRYSTAL.S`. They are
ground truth in plain text. `SETRTE.S` names the scratch registers outright;
`STDIO.H` gives the `FILE` struct that AR.PRG's disassembly was used to derive
(26 bytes, flags at +0x16 — the derivation was right and also unnecessary).
See GUIDE.md section 4a.

## The tools around the compiler

`AS`, `LD`, `AR`, `MAKE`, `ME` and `DB` are reconstructed in their own
directories on the same method. Three results there feed back into the
compiler documentation and are worth knowing before reading it:

0. **`opcode-space.md` (top level) merges cc2's and cc3's instruction tables.**
   They share one opcode numbering — proven by seven holes falling on
   identical indices — so cc3's mnemonics *name* cc2's encodings. Generated
   from the binaries, not hand-written. It corrected a swapped `swap`/`pea`
   assignment and resolved the shift block; the 15-entry size difference is
   fully accounted for (short branches and prolog/epilog, which cc2 decides
   for itself rather than naming).
1. **AS, LD and DB read what CC2 writes, and reading both sides caught a real
   error.** CC2's relocation record was documented here as "6 or 8 bytes with
   a word type". It is **5 or 7 bytes with a one-byte type** — `relbyte`
   (CC2 0x004022) does `move.b` and advances by one. Found independently by
   the LD, AS and DB passes, confirmed directly in CC2's disassembly, and
   verified end-to-end against the shipped object `disk1/CRTS0.O`.
   **If you are writing a decoder, use the reader's description.**
2. **The header's "unexplained holes" are not holes — and the index-6
   disagreement was an off-by-one, now resolved.** Indices 1, 2 and 6 of the
   length array are segments AS emits and cc2 never does.

   The whole array is named by **LD.PRG's segment-name table** at DATA
   0x005F84 — a NULL-terminated `char *[]` with exactly nine names, one per
   size long (10 slots to the pool start, 9 + terminator):

   | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
   |---|---|---|---|---|---|---|---|---|
   | SHRI | PRVI | BSSI | SHRD | PRVD | BSSD | DEBUG | SYM | REL |

   AS.PRG's eight directives at DATA 0x0065D3 are
   `.shri .prvi .bssi .shrd .prvd .bssd .strn .symt`, but AS assigns them
   **segment numbers**, not header positions.

   > **CORRECTED (2026-09-09):** an earlier version said AS and LD "differ
   > only in what they *call* index 6 (`.strn` vs DEBUG)". That was itself an
   > off-by-one — the same mistake, one layer down, from lining AS's eight
   > directive *strings* up against LD's nine *names*. AS's `symout()`
   > (0x0037EA) fills `h_seglen[i]` from areas whose `a_seg == i`, and
   > `initsegs()` puts **`.strn` in segment 4** (shared with `.prvd`) and
   > **`.symt` in segment 6**. So **index 6 = `.symt` = LD's `DEBUG`** (a
   > symbol/debug segment), and **`.strn` (strings) is index 4 (PRVD)** with
   > no slot of its own. Three witnesses agree slot 6 is a real segment
   > between BSSD and SYM: LD's `segname[6]`=`"DEBUG"`, AS's `.symt` (seg 6),
   > and DB summing `h.size[6]` to reach the symbol table (0x004D48). Index 7
   > (`SYM`, 22 × nsyms) and 8 (`REL`) have no directive — `symout()` writes
   > them. Index 4 = PRVD confirmed from `CRTS0.O`. Full account and the
   > `symout()` proof in `CC2/cc2-tables.md`, "index 6 is settled".
3. **`size | 0x19` is no longer a mystery.** It is `0x10` (pc-relative)
   `| 0x09` (ABSOLUTE), and it only parses once you know the relocation class
   is the low **nibble**, not the low 3 bits. The note here that said "do not
   guess at them" has been replaced with the answer.
