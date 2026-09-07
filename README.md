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
| Extend this reconstruction, or repeat the method elsewhere | **[BRIEF.md](BRIEF.md)** — the method, the tooling, and the specific mistakes made here |
| Know what is done and what is not | **[NOTES.md](NOTES.md)** — the per-binary status index |
| Decode an object file, archive or the pass-to-pass stream | `CC2/cc2-tables.md`, `AR/ar-tables.md`, `CC3/intermediate-format.md` |
| Know what the compiler does with floating point | **[FLOAT-ABI.md](FLOAT-ABI.md)** |
| Name the machine opcodes in the intermediate stream | **[opcode-space.md](opcode-space.md)** |
| Know how much freedom the compiler has per operator | **[operator-rules.md](operator-rules.md)** |
| Know what the compiler actually optimises, and what it does not | **[GUIDE.md](GUIDE.md)** section 3a |
| Understand why a block moved, or decide when to stop chasing placement | **[CC2/relocating-arms.md](CC2/relocating-arms.md)** |
| Read the peephole optimiser transform by transform | **[CC2/peephole.md](CC2/peephole.md)** |
| Read cc1's tree rewrites, strength reduction and selection | **[CC1/optimizations.md](CC1/optimizations.md)** |
| Understand cpp's 16-bit `#if` arithmetic, and what macros cost you | **[CPP/optimizations.md](CPP/optimizations.md)** |
| Know what cc0 folds, and why a folded constant's type surprises you | **[CC0/optimizations.md](CC0/optimizations.md)** |
| Use cc3 as a viewer for cc1's output (cc2's input) | **[CC3/optimizations.md](CC3/optimizations.md)** |
| Know why a branch is `.w` and not `.s` (it was not the assembler) | **[AS/optimizations.md](AS/optimizations.md)** |
| Explain trailing bytes in an `l.out`, or which archive members a link pulls | **[LD/optimizations.md](LD/optimizations.md)** |
| Understand `outdated ranlib` and the `ranlib.sym` directory | **[AR/optimizations.md](AR/optimizations.md)** |
| Cross-check the object format against a second, independent reader | **[DB/optimizations.md](DB/optimizations.md)** |
| Reproduce a 1986 build, or debug a target that will not rebuild | **[MAKE/optimizations.md](MAKE/optimizations.md)** |
| Understand what the ME score measures, and why the file is frozen | **[ME/optimizations.md](ME/optimizations.md)** |
| Check something against the vendor's own shipped source | **[header-reconciliation.md](header-reconciliation.md)** |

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
| CC1.PRG | 141 | complete but one dead function | `CC1/cc1.c` |
| CC2.PRG | 115 | complete | `CC2/cc2.c` |
| CC3.PRG | 35 | complete | `CC3/cc3.c` |
| AS.PRG | 65 | complete | `AS/as.c` |
| LD.PRG | 53 | complete | `LD/ld.c` |
| AR.PRG | 34 | complete | `AR/ar.c` |
| MAKE.PRG | 35 | complete | `MAKE/make.c` |
| DB.PRG | 115 + 8 hidden | complete | `DB/db.c` |
| ME.TOS | 158 | *deliberately partial* — see below | `ME/blind-reconstruction.c` |

Every `.c` here compiles clean under `gcc -fsyntax-only -Wall`. They are
**reading aids, not buildable programs**: they name things the binaries do not.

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

"Complete reconstruction" therefore means **complete for the configuration that
was built** — never "this is the source". Comments, local names, macro
structure and anything `#ifdef`'d out are gone for good.
