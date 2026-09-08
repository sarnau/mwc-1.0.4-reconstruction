# Mark Williams C 1.0.4 for the Atari ST — reconstructed

![target](https://img.shields.io/badge/target-Atari%20ST%20%C2%B7%20TOS-4b5563)
![programs](https://img.shields.io/badge/programs-11%20of%2011-2f6f4e)
![C source](https://img.shields.io/badge/C%20source-~44%2C500%20lines-395b8c)
![symbol tables](https://img.shields.io/badge/symbol%20tables-none-8a5a2b)

Reconstructed C source for all eleven programs of the Mark Williams C
toolchain, recovered by disassembling the 1986 binaries. **~44,500 lines of C
and ~23,000 lines of analysis.** None of these binaries carries a symbol table,
so every identifier here is ours.

**If you are here to rebuild a program compiled with this compiler, start with
[GUIDE.md](GUIDE.md).** It is written for exactly that, and it leads with what
the method actually scores (section 0) rather than with what it hopes.

---

## Where to start, by what you want

| You want to… | Read |
|---|---|
| Recover C for a binary built with this compiler | **[GUIDE.md](GUIDE.md)** |
| **Your output differs from the program — find out why before touching the source** | **[GUIDE.md](GUIDE.md) §3**, the triage ladder — summarised below |
| Extend this reconstruction, or repeat the method elsewhere | **[BRIEF.md](BRIEF.md)** — the method, the tooling, and the specific mistakes made here |
| Know what is done and what is not | **[NOTES.md](NOTES.md)** — the status index and open questions |
| **Know what the compiler optimises, and what it cannot** | **[GUIDE.md](GUIDE.md) §3a** — the index to the eleven docs below |
| Decode an object file, archive or the pass-to-pass stream | `CC2/cc2-tables.md`, `AR/ar-tables.md`, `CC3/intermediate-format.md` |
| Decode an `l.out` / `x.out`, including its unsized tail | **[LD/xout-format.md](LD/xout-format.md)** |
| Know what the compiler does with floating point | **[FLOAT-ABI.md](FLOAT-ABI.md)** |
| Name the machine opcodes in the intermediate stream | **[opcode-space.md](opcode-space.md)** |
| Know how much freedom the compiler has per operator | **[operator-rules.md](operator-rules.md)** |
| Check something against the vendor's own shipped source | **[header-reconciliation.md](header-reconciliation.md)** |
| Compile something with the real 1986 toolchain | **[emulation/README.md](emulation/README.md)** — a ~20-second cycle under Hatari |

### Why did the compiler do *that*? — one doc per tool

Each answers "what does this program change about your code", read out of the
binary. Start from **[GUIDE.md](GUIDE.md) §3a** for the summary.

| Tool | The short answer | Doc |
|---|---|---|
| `cpp` | Nothing — but its `#if` arithmetic is **16-bit** where cc0's is 32-bit | [CPP](CPP/optimizations.md) |
| `cc0` | Constant folding only, and it runs **before** the conversion table | [CC0](CC0/optimizations.md) |
| `cc0` | `unsigned char` → **uint** (unsigned-preserving promotion) — fixes asr/lsr, divs/divu | [promotion](CC0/integer-promotion.md) |
| `cc1` | Canonicalisation, identities, **strength reduction**, first-fit selection | [CC1](CC1/optimizations.md) |
| `cc2` | Eight peepholes to a fixpoint — **and two counters that are dead** | [CC2](CC2/peephole.md) |
| `cc3` | Nothing. A **viewer** for any record stream — under `cc -S`, cc2's output | [CC3](CC3/optimizations.md) |
| `as` | Nothing — **no branch relaxation**, so a `bra.w` came from cc2 | [AS](AS/optimizations.md) |
| `ld` | Nothing, but four decisions — incl. why an `l.out` has trailing bytes | [LD](LD/optimizations.md) |
| `ar` | Nothing but `ranlib.sym` and its 150-second staleness contract | [AR](AR/optimizations.md) |
| `make` | Nothing; its rebuild test is **strictly greater**, rules are external files | [MAKE](MAKE/optimizations.md) |
| `db` | Nothing — the **independent reader** that caught the relocation-record bug | [DB](DB/optimizations.md) |
| `me` | Not part of the compiler; the calibration specimen | [ME](ME/optimizations.md) |

**Why a block moved**, and when to stop chasing placement:
**[CC2/relocating-arms.md](CC2/relocating-arms.md)**.

## When your output differs from the program

Do these in order. Every step but the last costs zero compiles, and together
they say **which of three things** is wrong — each with a different fix.

| | test | if it differs, it is… | then |
|---|---|---|---|
| 1 | re-measure in a clean tree | not real | stop |
| 2 | compile with merging off — variant `D23400040000` | a merge, not codegen | `CC2/relocating-arms.md` |
| 3 | sum both sides of each hunk | near-equal → *relocation*, not spelling | keep going |
| 4a | **span check** — `link` size, the `-N(a6)` set, `movem`, gaps | **frame**: the variable set or its order | declare what the original declared — GUIDE §4 |
| 4b | **join count** — fall-through joins, *and separately* multiply-targeted labels | **label convergence**: the CFGs are not isomorphic | duplicate the shared tail at every arm, put the original's keeper first — GUIDE §4 |
| 4c | both match | **placement** inside an isomorphic CFG | check `extra jump#`; usually bank it |
| 5 | only now, a source lever | — | GUIDE §4 |

Two things the ladder settled on real code (a 1986 game, shipped binary as
ground truth): fall-through joins alone are **not** enough — they were equal
in the function whose shared labels differed 17 vs 21 — and a perfect fix to
one hunk that nets zero is *evidence* the residual is distributed, and the
moment to bank rather than the moment to try the next hunk.

## The programs

```
   .c --cpp--> .i --cc0--> .0 --cc1--> .1 --+--cc2--> .o   (object)
                                            +--cc3--> .s   (assembly text)
```

cc2 and cc3 are **alternative back ends over one record stream**, not a chain.
`as`, `ld`, `ar`, `make`, `db` and `me` surround the compiler.

| | own functions | state | source |
|---|---|---|---|
| CPP.PRG | 46 | complete | `CPP/cpp.c` |
| CC0.PRG | 152 | complete | `CC0/cc0.c` |
| CC1.PRG | 141 | complete — incl. one function that is dead code | `CC1/cc1.c` |
| CC2.PRG | 115 | complete | `CC2/cc2.c` |
| CC3.PRG | 35 | complete | `CC3/cc3.c` |
| AS.PRG | 65 | complete | `AS/as.c` |
| LD.PRG | 53 | complete | `LD/ld.c` |
| AR.PRG | 34 | complete | `AR/ar.c` |
| MAKE.PRG | 35 | complete | `MAKE/make.c` |
| DB.PRG | 115 + 8 hidden | complete | `DB/db.c` |
| ME.TOS | 158 | *deliberately partial* — see below | `ME/blind-reconstruction.c` |

Every `.c` here compiles with **zero errors** under
`gcc -fsyntax-only -Wall -Wno-implicit-function-declaration -std=gnu89`. Not
zero *warnings*: `db.c` emits 433 and `blind-reconstruction.c` 294, almost all
`-Wdeprecated-non-prototype` — K&R declarations, which are authentic to 1986
and not defects. Nine of the eleven are at 0 or 1.

They are **reading aids, not buildable programs**: they name things the
binaries do not.

## ME is not like the others — do not "finish" it casually

`ME.TOS` is MicroEMACS, and **its original 1986 source survives on the
distribution disk** (`ME/source-groundtruth/`, public domain per its author).
That makes it this project's **calibration instrument**: it is reconstructed
*blind*, then scored against the source, and that score is what GUIDE.md
section 0 reports as the measured accuracy of everything else here.

So `ME/blind-reconstruction.c` is deliberately named, and two rules protect it:

1. **Anyone extending it must not read `ME/source-groundtruth/` or
   `ME/validation-report.md`.** The second contains the answers in table form.
2. **Scoring is a separate pass from reconstruction.** Mixing them destroys the
   only number in this project that is measured rather than argued.

### Two limitations of the instrument, both real

**1. Recognition, not reading.** MicroEMACS is well-known public-domain code,
so a reconstructor may *recognise* it rather than read it. Later passes mark
recalled names `[K]`, and the result is stark: in one 47-function pass, **every
single name was `[K]` and not one was recovered by reading the binary** — while
all 47 *bodies* were read instruction by instruction. So the name-accuracy half
of any score over this binary measures recall; the body, struct-offset and
constant halves measure reading. Quote them separately or not at all.

The `[K!]` cases are the valuable ones: four functions where the binary
contradicted recall and the reconstructor followed the binary. Those are
evidence that reading beats familiarity when they conflict.

**2. Naming forbidden paths is a leaky way to enforce blindness.** The protocol
forbade `ME/source-groundtruth/` and `ME/validation-report.md`. It later turned
out that **byte-identical copies of the source were sitting in the shared
session scratchpad** as `me_src/` and `me89/` — outside both forbidden paths,
unmarked, in the directory every agent works in. One agent found them, did not
open them, and reported the hazard; another pass's status had to be checked
after the fact.

> **If you run a blind pass, do not enumerate what to avoid — remove the
> answers from the environment first.** A blindness claim is only as good as
> the weakest path to the answers, and duplicate copies are easy to create by
> accident. Any pass whose blindness cannot be attested should be kept as
> reconstruction and **excluded from the measurement**.

## Confidence markers, used throughout

* **[V]** read instruction by instruction
* **[S]** structure and control flow verified, code paraphrased
* **[I]** identified from strings or the call graph, body not transcribed
* **[K]** (ME only) supplied by prior knowledge of the program, not read

These are load-bearing. Several claims in this tree were marked `[V]` and later
turned out wrong; where that happened the correction and **the reasoning that
went wrong** are kept, because the second is usually more useful than the first.

## Tools

Run from this directory.

| | |
|---|---|
| `scripts/prologue.py BIN/text2.asm` | reads each function's `register` declarations out of its `movem` mask |
| `scripts/libcmatch.py ../disk1/LIBC.A BIN/text.bin` | names the bundled libc by matching the shipped archive |
| `scripts/libcsweep.py` | the above across every binary; doubles as a check on every libc boundary |
| `scripts/show.py`, `xref.py`, `disasm.py`, `funcmap.py` | annotated listing, cross-references, disassembly, function map |

## What is not here, and cannot be

**The largest category of destroyed information is conditional compilation.**
In the one program whose source survives, one function is 60 lines of C of
which the binary holds 15, and **two entire source files compile to zero
bytes**. Nothing in a binary hints that they existed.

**The second largest is macro expansion, and it is total.** cpp expands a macro
by pushing its body onto the same stack `getch()` reads from, so by the time
cc0 sees anything, a macro invocation and the equivalent hand-written text are
*the same characters*. `#define MAXPARTY 6` leaves `6` in the binary and
nothing downstream — not the object, not the debug records, not the strings —
can tell the difference. See [CPP/optimizations.md](CPP/optimizations.md).

> So a byte-exact reconstruction is evidence about **the compiler's
> behaviour**, never proof that the source text matched. What *does* survive is
> file and line provenance, through cpp's `#<line> [<file>]` markers into the
> debug records — which is why a reconstruction can place code in the right
> file in the right order while being unable to recover a single macro name.

"Complete reconstruction" therefore means **complete for the configuration that
was built** — never "this is the source". Comments, local names, macro
structure and anything `#ifdef`'d out are gone for good.
