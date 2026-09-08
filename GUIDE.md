# Reconstructing C source for a program built with Mark Williams C 1.0.4

A working guide, assembled from reverse-engineering the compiler itself. It is
aimed at someone holding a compiled Atari ST binary who wants to recover C that
rebuilds it **byte for byte**, and it exists because that goal turns out to
depend far more on knowing what the compiler *does* than on reading the target
program.

Start here; each section points at the detailed file.

---

## 0. How well does this actually work? (measured, not claimed)

The method in this guide was **validated against ground truth**. One of the
shipped binaries, `ME.TOS` (MicroEMACS), has its original C source on the
distribution disk — 6,449 lines, released to the public domain by its author.
That source was **held back** while the binary was reconstructed from
disassembly alone, then used to score the result.

**Scope: 146 of 146 compiled functions** — the whole application, bundled libc
excluded. (The source has 162 function definitions; 16 are compiled out by
`#if`.)

**Read the two halves separately. They measure different things, and blending
them is how the earlier "96%" in this section came to overstate the result.**

### READING — what the method actually measures

| | |
|---|---|
| bodies semantically equivalent | **141 / 146 = 96.6%** |
| bodies semantically **wrong** | 2 / 146 = 1.4% |
| misread but no behavioural difference | 3 / 146 = 2.1% |
| struct fields — offset, width, order | **47 / 47 = 100%** (incl. 8 inferred from unread holes) |
| constants | **45 / 46 = 98%** — the one failure is an *invented* constant, not a misread |
| table dimensions | **25 / 25 = 100%** |
| predicted register spills | **11 / 11**, correct variable named every time |
| translation-unit boundaries | **146 / 146** in source order, 17 / 17 objects in Makefile order |

> **On the constants figure, and why it stays 45/46.** The single failure was
> `SPEC 0x0800` in ME's reconstruction — a constant with no support anywhere in
> the binary, whose own citation contradicted it (it named a site that ORs
> `0x400`, i.e. `CTLX`, already defined). It has since been **withdrawn in
> place**, with the original line kept visible as a comment.
>
> **The score does not move to 46/46, and must not.** This figure measures what
> the blind pass produced, not what the file says after the marking. Retracting
> a wrong answer once you have seen the score is not accuracy — and a
> reconstruction's own later corrections are exactly what this number exists to
> be independent of. The wrong claim is deliberately still in the file so that
> 45/46 remains checkable by anyone who wants to re-derive it.

**Accuracy did not decay as coverage grew** — per pass 23/24, 44/47, 74/75,
across 16% → 100% of the program. And **all five defects were clerical**: one
misread immediate, two branch relations, one literal address, two unaccounted
jump-table targets. Every one was visible in the listing in front of the
reader; none was a failure of inference. A mechanical diff of those four things
against the disassembly would have caught all of them, including the one that
changes what the program does.

### RECALL — what knowing the program supplies, which is not reading

| | |
|---|---|
| recalled names correct | 230 / 244 = **94%** |
| share of all name claims that are recall | **89%** |

MicroEMACS is famous public-domain code. **This figure does not transfer to
software you do not recognise**, and it must never be averaged with the reading
figures.

### NAMING WITHOUT RECALL — the transferable figure

| | |
|---|---|
| names coined from behaviour | **7 / 30 = 23%** |
| names read out of the binary itself | 1 / 1 — `isrch_find`, from its own diagnostic string: **one symbol in 32 KB of stripped code** |

**So the method's product is structure, not identity.** Layout, constants,
control flow and module structure land at 96–100%. Strip away recognition and
naming lands at 23%. A reconstruction of an *unrecognised* binary reads as a
correct program with the wrong vocabulary — which is exactly what it is. Never
present a coined name as a recovered symbol.

### READING vs FAMILIARITY, head to head

**Every time recall and the binary conflicted and the reader followed the
binary, the binary was right: 14 / 14.** No counterexample exists in the
corpus. Meanwhile the one *new* wrong body came from the opposite move —
trusting a stated codegen premise over the data. (The premise was "cc0 emits
case values in source order". It does not; it sorts them. See section 4.)

**Uncertainty discipline held:** of 19 explicitly flagged open questions, 16
resolved in the reconstruction's favour, one was wrong, one was wrong but
correctly declared undecidable, and one was correctly identified as
unanswerable from a binary at all.

### A caveat on the blindness itself

The protocol forbade the source directory and the scoring report, but
byte-identical copies of the source were later found in the shared session
scratchpad under other names. One pass attested it never opened them and
reported the hazard; another attested only to the forbidden directories, so its
71→75 functions rest on **inferred** rather than attested blindness — supported
by its error profile (8 of 13 coined names wrong), which contamination would
have made look better, not worse. **The 14/14 reading-beats-recall result is the
most contamination-sensitive claim here; the attested-only subset is 7/7.**

If you run a blind exercise: **remove the answers from the environment rather
than listing paths to avoid.**

### What the score does NOT cover — the other ten binaries

Everything above measures **one** binary, the only one whose source survives.
For the other ten there is no score and there cannot be one. What exists
instead is a withdrawal log, and it is not empty.

Mechanically: **90 occurrences of `CORRECTED` / `WITHDRAWN` / `refuted`**
across the ten binaries' `.c` and `.md` files. That is a *marker* count, not
a defect count — one correction is usually referenced from several places —
so read it as "this happens routinely", not as a rate.

**Several of the withdrawn claims had been committed marked `[V]`.** Named,
each corrected in place with the reasoning that went wrong kept beside it:

| the claim, as committed | what it actually is |
|---|---|
| relocation record is 6 or 8 bytes, word type | **5 or 7**, one-byte type — caught by LD, AS and a real `CRTS0.O` |
| `swap` = 113, `pea` = 114 | reversed; cc3's `opname[]` settles it |
| cc1's rule index has 80 entries | **56**; entries past 0x4C decode as garbage |
| `getnode`'s case-5 arm — a `[V]` *body* | both half-word stores aimed at `&p->n_right`, losing the +0x14 value. The C did not do what the machine does |
| `commute` has "exactly ten" swap slots | **fifteen**; the index list printed beside it was right and the count wrong |
| the dead `bra` after a dispatch is "six bytes" | **2 or 4**, by branch distance |
| …and it is dead because of the `dbeq` sentinel | a true fact about a *different* mechanism. The cause is cc2 arm 4b relocating the switch's own jump |
| `(x - c) - 1` is not re-associated, so it stays two subtractions | cc1 rewrites `x - c` → `x + (-c)` **twenty lines below the line quoted, in the same arm**, so it folds |
| the ten optimiser counters are "a genuine list of the transformations performed" | **eight**; two are never incremented anywhere |
| `putword` biases its length by 2 | by **0** |
| a non-prefix `movem` mask means "not compiled by MWC" | false — downgraded to an observation |
| cc0 sorts switch case keys | cc1 does; cc0 never calls `qsort` |

**How each was caught, because that is the transferable part.** Not one was
found by re-reading the same code more carefully. They were caught by:

* **a second, independent reader of the same format** — `db` against `cc2`,
  `as` against `cc2`, a real object file against both;
* **transcribing something that had been declared instead of written** —
  writing `putnode` exposed the defect in `getnode`, exactly as writing AS's
  stubbed `putbyte`/`putlong` had exposed `putword`'s bias;
* **dumping a table and counting it** rather than trusting a count in prose;
* **a peer session with a working emulator** measuring what this session could
  only read.

> **So `[V]` means "read carefully", not "true".** Section 5a's rule — read
> both sides of any format — is not a nicety, it is the mechanism that has
> caught most of the above. And the corollary for anyone quoting section 0's
> 96.6%: that figure is what reading achieves **where it can be checked**.
> Where it cannot, the honest figure is unknown, and the withdrawal log is
> the only evidence available.

## 0a. Present state of the file, as distinct from the score

Section 0 reports what the blind passes **produced**. This reports what
`ME/blind-reconstruction.c` **currently contains**, after post-scoring repairs.
The two are deliberately different numbers and neither substitutes for the
other: §0 measures the method, this measures the artefact.

**All six defects the scoring identified are now repaired**, each corrected in
place with the original claim and the disassembly evidence kept beside it:

| # | defect | repair |
|---|---|---|
| 1 | `getkey` — `CTLX \| getctl()` where 0x003370 is `ori.w #$100` | → `CTRL`; neighbours confirm (0x1B → `#$200` META, 0x1C → `#$300` CTRL\|META) |
| 2 | `isearch` — `switch` omitted `case 0x0E` (^N) and `case 0x10` (^P) | both added **mid-arm**, where the jump table demands: key 14 → 0x00431C and key 16 → 0x0043BA are *inside* the ^F/^S and ^B/^R arms, past the turn-around. So ^N/^P mean "find next in the current direction, do not turn around". `isearch` now has 15 cases matching the table's 15 live keys one-for-one |
| 3 | `mlreply` — `case 0x7F` written as a duplicated arm | merged: table 0x7FF4 sends **both** key 8 and key 127 to 0x0018AE. The duplicate arm is removed |
| 4 | `mlreply` — `(*term.t_flush)()` outside `if (cpos != 0)` | moved inside; 0x0018AE `tst.w d7 / beq.w $17e0` returns to the loop top when `cpos == 0`. (The `0x15` arm genuinely *does* flush after its loop and was left alone) |
| 5 | `readin` — `mlwrite("")` | → `mlwrite(" ")`; DATA 0x0082F9 holds `" \0"` |
| 6 | `ltoa` — `while (width > 0)` | → `!= 0`; the binary is `tst.w / beq`, a zero test not a signed compare |
| — | `SPEC 0x0800` — invented constant | withdrawn in place, original line kept visible |

Also repaired: the keytab row for 0x00411E, where two passes disagreed and the
binary settled it as `backsearch`. The coined name `risearch` at 0x0041D8 is
left as-is (the real name is `backisearch`) — that is a naming miss, not a
reading defect, and it belongs in the 23% coined-name figure.

The file is clean under `-Wall` and `-std=gnu89`.

**Defect 2 was the only one that changed what the program does** — ^N and ^P
fell to `default:` and ran `forwline`/`backline` instead of find-next and
find-previous. The rest were behaviour-preserving or near enough.

> **Why the numbers in §0 do not move when these are fixed.** A score measures
> an unaided attempt. Repairing the attempt after seeing the marking produces a
> better *file*, not a better *method*, and conflating the two is how the
> earlier headline figure came to overstate the result. Track repairs here;
> leave §0 alone.

### The ceiling: what is genuinely unrecoverable

Now measured over the whole file, not sampled. **The largest single category is
comments; the largest category of *code* lost is conditional compilation.**

| present in the source, absent from the binary | |
|---|---|
| comment lines | 1,299 / 6,381 = **20% of the file** |
| code lines removed by `#if` | 800 / 4,463 = **18%** |
| functions leaving **zero bytes** in the image | **16 / 162 = 10%** |
| whole files contributing nothing | `tcap.c`, `putline.s` |
| macro identities | 117 `#define`s |
| worst single function | `getkey` — **108 source lines, ~15 compiled**, three mutually exclusive bodies |

Some of it is not merely unrecoverable but **undetectable**: three constants are
referenced *only* from compiled-out code, so nothing in the binary hints they
ever existed. Two functions survive as 14-byte residues of a `#if V7` check
that compiled away — each function's entire reason for existing was deleted by
the preprocessor, and a reader can see the residue without being able to guess
why it is there.

> **"Complete reconstruction" can only ever mean "complete for the
> configuration that was built."** State the configuration; do not imply the
> source.

One structural consolation, confirmed on the same binary: **TEXT preserves
source order within a translation unit, and Makefile order across them.** So
translation-unit boundaries *are* recoverable from a stripped binary.

---

## 1. Know which pass to blame

    .c --cpp--> .i --cc0--> .0 --cc1--> .1 --+--cc2--> object
                                             +--cc3--> assembly text

cc2 and cc3 are **alternative back ends over the same stream** — confirmed by
dumping cc1's output and feeding it to cc3. That matters constantly: a
difference you see in the object may have been decided four passes earlier.

| Pass | Decides | Reconstructed in |
|---|---|---|
| `cpp` | macros, includes, and it *diagnoses unterminated constructs itself* | `CPP/cpp.c` |
| `cc0` | parsing, the expression tree, **type conversions** | `CC0/` |
| `cc1` | optimisation, and it **erases cc0's cast/conversion distinction** | `CC1/` |
| `cc2` | code generation, peephole passes, block placement, the object | `CC2/cc2.c` |
| `cc3` | assembly text; also a **dump mode**, see below | `CC3/cc3.c` |

**Type conversion is decided in cc0, in the tree.** `binop()` (0x0030CC) drives
a 13x13 table `cvttab` (DATA 0x00AD96, index `(lt-1)*13 + rt-1`) whose bits say
which operand gets wrapped (0x0100 left, 0x0080 right, 0x0040 right in an
assignment), whether the wrapper is a `Cast` or a `Conversion` (0x1000), and
whether a comparison goes unsigned (0x0800). So **the widening is placed on the
operand, in the tree, by the front end** — nothing downstream chooses it. cc0's
type codes are ordered by machine width, and that ordering is what the whole
conversion machinery reduces to. See `CC0/tree-nodes.md`.

**The ABI, now independently confirmed against ground-truth source.** MWC saves
**d3-d7 and a3-a5**; `int` is 16 bits, pushed as a word with no widening, and
the caller pops. Confirmed across all 210 frames of an application whose
original C source survives — every frame saves a subset of exactly that set.
`a0-a2` are scratch and **`a2` is positively confirmed** as an unsaved
expression temp at three sites.

> **`d2`: downgraded, then restored on better evidence.** This said "d0-d2 are
> scratch"; the ground-truth application never uses `d2` at all, so that was
> reduced to "unallocated by the code generator". **Vendor source then settled
> it.** `disk1/SETRTE.S` — Mark Williams' own assembly, shipped on the
> distribution disk — saves exactly `a0, a1, a2, d0, d1, d2` around an
> exception handler, calls them "**the unsafe registers**" in its header
> comment and "garbaged registers" at the restore. So the scratch set is
> **d0, d1, d2, a0, a1, a2**, stated by the vendor.
>
> Both observations are true and they do not conflict: **d2 is architecturally
> scratch but is never allocated by this code generator.** Note the shape of
> the mistake — absence of use was briefly read as evidence about the calling
> convention, and it is not evidence either way.

**The float ABI is now settled too** — see [`FLOAT-ABI.md`](FLOAT-ABI.md).
Neither validation application links floating point, so it was read out of the
shipped library instead, whose members carry their original names. The d0:d1
claim was right and it is the *return* convention: the core routines
`dadd/dsub/dmul/ddiv` take **two pointers in a0 and a1** and return the 64-bit
result in **d0:d1, d0 holding the high long**. They clobber d2-d7, and every
wrapper saves `d2-d7/a2` — an independent confirmation of the callee-saved set
from a completely different direction.

Operands reach the public entry points **on the stack**, a `double` inline as 8
bytes. The `l`/`r` wrapper pairs differ only in whether the *second* operand
arrives by address (`l`) or by value (`r`); cc1 emits only `r` variants.

And the format is **DEC's, not IEEE**: an 8-bit exponent with a hidden bit
(`and.w #$ff00` / `or.w #$100` in `dadd`) means sign(1)+exp(8)+fraction(55),
i.e. PDP-11 `D_floating`, with `float` = `F_floating`. **Widening a float is
free** — append 32 zero bits — so you will never see conversion code at a
float→double site. IEEE appears only as an interchange format, in
`dfpack`/`fdpack`.

**The prologue is a direct read-out of the source's `register` declarations.**
This is the highest-yield single fact for reconstruction and it was found by
diffing a reconstruction against real source. Register variables are allocated
**in source declaration order**: data registers go `d7, d6, d5, d4, d3` and
address registers `a5, a4, a3`, to `register`-declared scalars and pointers.
Requests beyond the supply are **silently spilled** to the frame. So a
function's `movem` mask tells you, before you read one instruction of its body,
how many `register` variables the author declared, of which kind, and in what
order — and whether any request was denied. Verified on 24 functions including
three spill cases and one function mixing `register` and plain locals.

**Signedness survives compilation and is readable back.** `register unsigned
char *` and `register unsigned` were both recovered correctly from nothing but
a zero-extending load and the choice of `bcs`/`bhi` over `blt`/`bgt`.

**cc1 is the instruction selector, not the optimiser** — it emits records that
*are* 68000 instructions. cc2 is peephole plus assembler. And cc1's selection is
a **pure function of the tree cc0 hands it** (`CC1/selection-determinism.md`),
so every source-shape lever ultimately lives in cc0's tree construction.

Rule of thumb learned the hard way: **an experiment on the source tells you
whether the source can reach a difference, never which pass makes it.** To find
the pass, dump the intermediates.

---

## 2. The instruments

These are the highest-value discoveries in this whole effort. Each turns a
guess into a measurement.

**Dump cc1's output.** cc3 has a record dumper built in. Its `argv[1]` is a hex
string; clearing bit 1 of byte `0x514C` switches it from emitting assembly to
printing the record stream with byte offsets:

    CC3.PRG D23400000000 <cc1-output-file>

Point it at the `.1` file and you see exactly what cc2 receives. This is how to
attribute a difference to a pass. Details and the record format:
`CC3/intermediate-format.md`, `CC3/expression-stream.md`.

**Turn cc2's tail merging off.** Same hex-variant scheme, base `0x7D44`. Byte 4
bit `0x04` skips both merge passes:

    CC2.PRG 00000004 in out

Compile once merged and once not: if the two *pre-merge* streams already
differ, the merge passes are not your problem and you are looking at code
generation. Run this **first** on any function under investigation.

**Read the optimiser's counters.** Variant byte 2 bit `0x04` reports how many
times each peephole fired — labels deleted, dead instructions, jump-to-a-jump,
conditional-jump-over-a-jump, jump-to-next, extra jumps, cross jumps, common
sequences. Use them as a *change* signal, never as proof of equivalence: the
passes iterate to a fixpoint, so equal counts do not mean equal decisions.

**Disable block relocation (one-byte patch, diagnostic only).** Nothing gates
it, so it must be patched. `CC2/pass-scheduler.md` gives the offset and the
before/after bytes. Patch a copy; never build with it.

---

## 2a. Two byte orders — which one depends on the file

**Object files and archives** use a transform that is not what you expect:
**a byte swap within each 16-bit half, halves left in order.**

> **This section used to say "every multi-byte quantity this toolchain writes
> to a file".** That is wrong, and the exception is one you will meet early:
> **the intermediate record stream is plain big-endian.** cc0's `putword` and
> `putlong` write memory order and there is no swapper anywhere in cc0, so the
> `.0` and `.1` files between the passes need no un-swapping at all.
>
> The rule therefore covers the **object format** (confirmed in cc2's writer
> and in AS, LD and DB as readers) and the **archive format** (confirmed in
> AR's writer, in LD's reader, and by parsing a shipped `.a` independently).
> It does **not** cover the pass-to-pass stream. Apply it to `.o` and `.a`,
> not to `.0`/`.1`.

    value  0x12345678        on disk   34 12 78 56
    bytes  b0 b1 b2 b3  ->             b1 b0 b3 b2

This is PDP-11 order. It is *not* big-endian (the 68000 would need no swapper
at all) and *not* the 8086 order the same company used later on the PC. The
tools carry an explicit swap routine to produce it, which says the formats were
designed on a PDP-11 and ported by bolting swappers on.

It has now been confirmed **three independent ways**: in cc2's object writer, in
the archiver's `swapl` routine read from its disassembly, and by parsing a real
`.a` archive from disk with no reference to either. If you write a decoder for
any file this toolchain produces and your 32-bit fields come out as nonsense,
this is why.

### The sixth instrument: a validated `jumps()`/`merge` simulator

Not in this tree — it lives with the Bard's Tale reconstruction — but it is
the instrument this project never had, and its existence changes what a
placement residual costs to diagnose: **a source shape can be tested against
cc2's layout in milliseconds instead of a Hatari build per guess.**

It is a faithful re-implementation of cc2's optimiser round over a cc3 dump
of cc2's input (`CC2/peephole.md`, "For anyone building a simulator"),
validated the only way that counts — **against cc2's own output**:

| mode | functions reproducing cc2's object order | cc2's printed counters |
|---|---|---|
| merge off (`D23400040000`) | **95 / 95** of `combat.c` | 5 of 5 to the digit |
| merge on | **95 / 95** | **7 of 7** to the digit — jump-to-jump 75, cond-over-jump 89, jump-to-next 47, extra 68, dead 174, cross 104, common 43 |

Two things follow. First, **the semantics in `CC2/peephole.md` and
`CC2/relocating-arms.md` are now confirmed by a second implementation that
reproduces the object**, which is a stronger warrant than reading — and it
earned that warrant by *correcting* the reading three times on the way (4a's
geometry, in-walk `decrefc`, and the label barrier's mechanism). Second, the
triage ladder's last rung is no longer "bank it": a placement residual can be
swept to its floor and the remainder classified as tail *content*.
`apply_status_effect` went 13 → **6** that way, and the 6 are spelling — the
`return 1` form and a two-copy cross-jumped tail — not layout.

### The fifth instrument: `scripts/prologue.py`

Run it **first**, on the whole binary, before reading any function body:

```
scripts/prologue.py YOURBIN/text2.asm
```

For every function it prints the frame size, the save area, and the
`register` variable declarations implied by the `movem` mask — count, kind and
order — plus a flag when the pool was exhausted and a request was denied. It
also flags a mask that touches registers **outside** `d3-d7`/`a3-a5`, which is
a reliable "not compiled by MWC" signal.

> **One caveat, from a claim of mine that turned out wrong.** This used to say
> the tool rejects any prologue whose mask is not a *prefix* of the allocation
> order, as a test for hand-written assembly. **It is not one.** Measured over
> 989 prologues in five binaries, ~1% have a hole in the run, and every
> address-register hole found is in genuine compiled C — `readobjhdr` in DB
> saves `d6 d7 a3 a5`, skipping a4. Two data-register holes are compiled too,
> including cc0's `binop`.
>
> Worse for the tidy story: allocation is not reliably highest-first.
> `backchar` takes `d7` for its single scalar; `binop` takes `d3` for its
> single scalar. So where a mask has a hole the **count and kind** of register
> variables are still right, but the **order** is not. The tool now says that
> instead of pronouncing on provenance.

Validated against ground-truth source on six functions including a spill case;
the record is in the script's own header. Prefer the no-funcmap form:
`funcmap.txt` lists only call targets and silently misses functions reached
solely through a function pointer.

---

## 3. Triage a difference, in this order

1. **Re-measure in a clean tree.** Four separate wrong conclusions in this
   effort came from stale build directories and isolated probes, not from bad
   reasoning. See "Measure in context" in `CC2/matching-mwc-output.md`.
2. **Compile with merging off.** Splits code-generation differences from
   merge differences. Variant `D23400040000` — see section 3a, "There is no
   `-O`", for why this is the only real off switch.
3. **Classify the residue by shape.** Sum the two sides of each diff hunk
   separately: near-equal totals mean *relocation* — the same instructions in
   different places — and no spelling fix will touch it.
4. **Run the two structural tests, in this order, before any lever.** Both
   cost zero compiles and together they partition a relocation residue into
   three causes with three different fixes:

   | test | compares | if it differs, the residue is | fix |
   |---|---|---|---|
   | **span check** | `link` size, the set of `-N(a6)` offsets, the `movem` mask, and gaps | **frame** — the variable set or its order | declare what the original declared (§4, "Frame layout") |
   | **join count** | fall-through joins, *and separately* multiply-targeted labels with their in-degrees | **label convergence** — the CFGs are non-isomorphic | the `tavern` recipe (§4, "Making cc2 find the merge") |
   | both match | — | **placement** inside an already-isomorphic CFG | usually bank it; check `extra jump#` |

   Worked, on the same day, on two functions:

   * `spidergod`, 131 wrong: frame **identical** (link −4, slots {2,4}, no
     gaps, no `movem`) — so not a cascade. Fall-through joins **73 = 73**,
     but multiply-targeted labels **17 vs 21**: four surplus shared labels on
     the reconstruction's side. Convergence. Each of the four was then named
     by in-degree and position — one join where the original carries three
     arms separately to a call, three `goto`-shared tails the original had
     duplicated.
   * `apply_status_effect`, 13 wrong: joins **13 = 13** *and* multi-target
     **7 = 7**. Convergence matches, so its 13 is pure placement inside one
     `switch` — and it was banked correctly the day before on the `extra
     jump#` criterion.

   The join count is the test that separates "the block mover did it" from
   "the source joins control flow somewhere else". Fall-through joins alone
   are **not** enough — they were equal in the case that differed.

5. **Only then reach for a lever.**

---

## 3a. What this compiler actually optimises

Read out of the binaries, not assumed. Two facts shape everything else: the
optimisation is **split across two passes**, and it is **almost entirely
local** — there is no dataflow analysis anywhere in the toolchain.

### cpp — nothing, but it has its own 16-bit folder

cpp optimises nothing. It matters here for two reasons.

**Its `#if` folder is 16-bit signed where cc0's is 32-bit** (`fold` 0x001DFA,
`ifval` is a `short` at BSS 0x0060D2, value stack `short[19]`). So the same
arithmetic means different things either side of the `#`: in `#if`,
`40000 > 0` is **false**, `1 << 16` is **0**, and `0xFFFF == -1` is **true**.
There is no unsigned and no `long` in the evaluator at all. Ten directives —
**no `#elif`, no `defined()`** — plus a non-standard `#assert`.

**And it is where reconstruction loses the most.** Macros are expanded by
pushing their body onto the same stack `getch()` reads from, so by the time
cc0 sees anything a macro invocation and the equivalent hand-written text are
the same characters. `#define MAXPARTY 6` leaves `6` in the binary and nothing
downstream can tell the difference — so a byte-exact reconstruction is
evidence about the *compiler*, never proof the source text matched. File and
line provenance *does* survive, through cpp's `#<line> [<file>]` markers into
the debug records, which is why a reconstruction can get placement right while
being unable to recover a single macro name.

**Written out in `CPP/optimizations.md`**, which also records that
**`putch()`, not the parser, keeps the brace/quote/comment balance** — so an
unterminated construct is diagnosed by the preprocessor, not by cc0.

### cc0 — constant folding, and nothing else

A 45-arm folder at `0x0041A2` (jump table `0x00A45E`): `add sub mul div mod
and or xor lsl asr`, plus ten arms that explicitly *refuse* to fold. Also
`sizeof` folded at `0x0030D4`, enum constants folded to `N_ICON` in
`symnode()`, and **`?:` with a constant condition drops its dead arm**
(0x0041E6) — cc0's only dead-code elimination of any kind. cc0 otherwise
emits **unlowered** trees.

Two things about the folder are worth knowing before you trust a constant in
MWC output. It runs **before `cvttab`**, so a folded result takes its type
from the operand *node kinds*: `1+2` is int, `1+2L` is long, `(long)1+2` is
**not folded at all** (the Cast is in the way), and `1L==2L` leaves cc0 as
`long 0`. And the multiply/divide/modulus arms **call libc** (0x0098EE,
0x0098AA, 0x009924) — compile-time arithmetic runs through the same 32-bit
helpers as run-time arithmetic, because the 68000 has no 32x32 multiply.

There is **no statement-level dead-code elimination**: `while (0) {...}` still
emits the jump-if-false record and the whole body: cc1's folding and cc2's
`deadcode()` clean it up two passes later.

**Written out in `CC0/optimizations.md`**; its **integer promotion** is
unsigned-preserving (K&R) — `unsigned char`/`unsigned short` → `uint` (U16
*unsigned*), `char`/`short` → `int`, `float` → `double` — which fixes the
signedness of every shift, divide and compare in `CC1/optimizations.md`. See
`CC0/integer-promotion.md`.

> cc0 does **not** sort switch case keys. An earlier version of these notes
> said it did; `cc0.c` carries the correction — cc0 never calls `qsort`, and
> `casecmp` is cc1's, at `0x0005F4`.

### cc1 — canonicalisation, then pattern-matched selection

- **`simplify()`** (`0x000918`): normalise, then two re-scan walks.
- **`commute()`**: swaps operands by addressing-mode class, falling back to
  comparing `n_cost` (a complexity metric maintained bottom-up). This is what
  manoeuvres an addressable operand into the position the rule table wants.
- **Selection** from 499 rules x 14 bytes — and it is **first-fit, not
  least-cost** (`CC1/pattern-table.md`). Rule *order* is the entire cost
  model.
- **Case keys sorted ascending** (qsort at `0x000592`) before `doswitch()`
  picks jump table vs compare chain.
- **Strength reduction** (`mulreduce` 0x001090, `log2const` 0x00123E):
  `x*0` → `0`, `x*2^n` → `x<<n`, and — **unsigned only** — `x/2^n` → `x>>n`
  and `x%2^n` → `x & (2^n-1)`. A *signed* divide by a power of two is
  correctly **not** reduced, so a `divs` by 2 in MWC output is real.
- **Algebraic identities**: `x&0`→`0`; `x+0`/`x-0`/`x|0`/`x^0`/`x<<0`/`x>>0`
  →`x`; `*&x`→`x`; `&*x`→`x`; `- -x`→`x`; `~~x`→`x`; and a cast or conversion
  is deleted outright when its operand already has the same type code and
  width.
- **Re-association** (`flatten` 0x001526) over a same-op same-type subtree,
  capped at 20 nodes with `fatal("associative expression too complex")`.
- Registers are allocated **per expression**, from *both ends* of each pool.

**Each of these is written out in `CC1/optimizations.md`** — arms, addresses,
gates, and the four-step spill fallback.

cc1 has **no variant bit that disables any of this**, and no counters and no
dump mode either: its optimisation is unconditional *and* unobservable.

### cc2 — a peephole fixpoint

The ten counters `stats()` reports are the definitive inventory:

| optimisation | site |
|---|---|
| label deleted | `delabel` 0x0009A0 |
| dead instruction deleted | `deadcode` 0x000B38 |
| jump to a jump | 0x000C8C |
| conditional jump over a jump *(branch inversion)* | 0x000CE8 |
| jump to next instruction | 0x000D14 |
| extra jump *(two block relocations)* | 0x000D1C, 0x000E0C |
| cross jump | `crossjump` 0x000FA0 |
| common sequence | `commonseq` 0x001082 |
| instruction simplified | **none — counter is dead** |
| instruction deleted | **none — counter is dead** |

`stats()` reports ten, but only **eight** exist as transforms: 0x00007E80 and
0x00007E82 have exactly one reference each in `CC2.PRG` — the read in
`stats()` — so nothing ever increments them and they report zero on every
input. Vestigial, almost certainly from Coherent's own cc2.

**Each of the eight is written out in `CC2/peephole.md`** — entry conditions,
addresses, barriers and the ordering consequences between them.

All of it runs to a fixpoint (0x00174A):

    do { changed = 0;
         delabel(); jumps();
         if (!(vflags3 & 0x04)) { crossjump(); commonseq(); }
         deadcode();
    } while (changed);

then `layout()` chooses branch sizes (`bra.s` vs `bra.w`).

### What it does NOT have

No common-subexpression elimination, no loop-invariant hoisting or any other
loop transformation, no inlining, no cross-statement register allocation, no
least-cost selection.

> **CORRECTED.** This list previously included "no strength reduction". That
> is wrong — cc1 reduces multiply, divide and remainder by powers of two; see
> section 3a's cc1 entry and `CC1/optimizations.md` §4. What it lacks is
> anything requiring *dataflow*, which is a different claim.

The structural reason is decisive: **cc2 has no control-flow graph.**
`merge`, `crossjump`, `commonseq` and both relocating arms walk a doubly
linked node list by `n_prev`/`n_next`, and `isafter()` is a literal forward
walk of that list. There is no successor, predecessor or liveness notion
anywhere in the pass.

So the only two substantial optimisations are **tail merging** (cross jump +
common sequence) and **block relocation** (the two extra-jump arms) — and both
are driven by *position in the node list*, not by cost. That is why a
placement residual is usually not steerable from C: see
`CC2/relocating-arms.md`, and use `extra jump#` as the stopping criterion.

### cc3 — nothing at all

cc3 is the alternative back end that writes `as` source, and it **performs no
optimisation whatsoever**: all 35 of its own functions are transcribed and
none rewrites, deletes, reorders, combines or re-sizes an instruction. Branch
sizes are left to `as`. It is a pure emitter.

What makes it indispensable anyway is that an **unlowered expression tree is
printed as an indented debug dump, unconditionally, ignoring the emit flag** —
so cc3 is the viewer for whatever stream it is handed — **under `cc -S` that is
cc2's output**, post-peephole and post-rewrite, because the driver runs cc2 in
dump mode first; run cc3 directly on cc1's file to see cc2's *input*. Clearing
`vflags[2] & 0x02` (variant chars 4-5) turns off assembly emission and dumps
the record stream instead: `D23400000000` dumps where the driver's
`D23402000000` emits. Note the trap — the dumping variant is the same default
string cpp, cc0, cc1 and cc2 all receive.

**Written out in `CC3/optimizations.md`.**

### as, ld and ar — none of them optimises either

Stated because each is a natural place to look, and all three are the wrong
place. Written out in `AS/optimizations.md`, `LD/optimizations.md`,
`AR/optimizations.md`.

- **`as` does NO span-dependent branch relaxation.** Handler 0x001342
  assembles `bra`/`bcc` as a 16-bit displacement *always* and a `.s` form as
  8-bit *always*, diagnosing out-of-range rather than growing. So **a `bra.w`
  where a `bra.s` would reach was chosen by cc2**, not widened here. Its
  three passes resolve forward references and order areas; sizes are final at
  the end of pass 0, which is what makes the pass-2 phase-error check
  meaningful at all.
- **`ld` does no dead-code or section elimination**, but it **pre-grows the
  output for 7-byte relocation records and writes 5-byte ones**, leaving
  trailing slack of exactly `2 x resolved externals` that no header field
  accounts for — uninitialised stack residue that looks like a section and
  is not. It allocates commons only under `-d`, and **a common never pulls an
  archive member** (it is `T_UNDEF` with a *non-zero* value, and the pull test
  requires `s_value == 0`).
- **`ar` optimises nothing**; its one computation is the `ranlib.sym`
  directory, whose offsets are relative to the **end** of that member. `ld`
  trusts it only if its date is within **150 seconds** of the archive mtime,
  so a plain file copy produces `outdated ranlib` — a staleness heuristic,
  not an integrity check.

### db and me are not passes

Neither is a compiler pass. **`db` optimises nothing** — but
it is a *second, independently written reader* of the object format cc2
writes, which is what caught the 5-or-7-byte relocation record that
`cc2.c` and `cc2-tables.md` both had wrong at `[V]`. Its disassembler tables
are **unrelated** to cc2's `optab` and cc3's `itab`: do not cross-import.
And because db is *source-less* (adb/sdb tradition), **nothing in this
toolchain consumes source-level debug information** — so the DEBUG segment's
format has a writer and no reader, the one place the two-sided technique is
unavailable. `DB/optimizations.md`.

**`me` is not a tool of this toolchain at all** — it is ST MicroEMACS V1.3,
and it is the *calibration specimen*: the one binary with ground truth, which
is what section 0 above scores. `ME/optimizations.md`.

### make optimises nothing either — but its rebuild rule has edges

`make` decides *whether to run a command*, and `make()` (0x001028) tests
**strictly greater**: equal timestamps mean up to date. With second-grained
`st_mtime`, a prerequisite and target written inside the same second do
**not** rebuild. That is the second timestamp contract in this toolchain,
and it fails in the opposite direction to `ld`'s 150-second `ranlib` window
— there, moved timestamps cause needless work; here, identical ones cause
*skipped* work.

Three more things worth knowing before you trust a 1986 build:

- **Its default rules are external files**, `C:\lib\mmacros` and
  `C:\lib\mactions`, read at startup and suppressed by `-r`. Reading
  `MAKE.PRG` will never tell you what they contain — only that it loads
  them. If you are reproducing a build, those two files are part of the
  input.
- **A dependency cycle terminates silently.** The visit flag is set *before*
  recursing and there is no circularity diagnostic anywhere in the binary.
- **The makefile is searched for on `$PATH`**, not `$LIBPATH`, with a default
  that begins with an empty element (the current directory) — so a
  `makefile` in `\bin` is picked up from anywhere.

`MAKE/optimizations.md`.

### There is no `-O`

Optimisation is unconditional. The only switches are undocumented variant
bits, and there are exactly two worth knowing:

| variant bit | effect |
|---|---|
| `0x7D47 & 0x04` (chars 6-7) | **skip cross jump and common sequence** |
| `0x7D45 & 0x04` (chars 2-3) | **report the ten counters** |

Against the driver's usual `D23400000000` those are `D23400040000` and
`D23800000000`. The first is the compiler's only real "off" switch and the
single most useful instrument in this whole guide for splitting a
code-generation difference from a merge difference — step 2 of the triage
above depends on it.

---

### Reading an instruction back to its source — the idiom index

The most transferable product of this reconstruction is a **reverse map**: you
see an instruction in a disassembly and it tells you what the C source must
have been, because MWC's choices are deterministic and narrow. The full
account is `CC1/optimizations.md` §4a–§4m; this is the lookup.

| you see… | it means | § |
|---|---|---|
| `asr` | signed `>>` (a `char`/`int`/`long`), or a signed bit-field extract | 4a |
| `lsr` | **unsigned** `>>` — the operand is `unsigned`/`unsigned char`; also an unsigned `/2ⁿ` | 4a |
| `divs` / `divu` | signed / **unsigned** 16-bit `/` or `%`; a `divs #2ⁿ` means a signed power-of-two divide (not strength-reduced) | 4b |
| `jsr lldiv`/`vldiv`/`lrrem`… | a 32-bit `/ % *` — first letter `l`=signed, `v`=unsigned; MWC has no 32-bit divide instruction | 4b |
| `muls` / `mulu` | signed / unsigned 16-bit `*`; **after `movea`/`adda`** it is pointer scaling by a non-power-of-two element size | 4c |
| `lsl` where a `*` was expected | multiply by a power of two (strength-reduced) | 4c |
| `ext.l` | signed 16→32 widen in a data register (`move.w`+`ext.l` = from memory) | 4d |
| `movea.w` with no `ext.l` | a *signed* 16-bit value into an address register — the hardware sign-extends | 4d |
| `swap`/`clr.w`/`swap` or `clr.l`+`move.w` | **unsigned** 16→32 widen | 4d |
| `and.l #$FFFF` | an unsigned 16-bit **dividend** — a `divu` follows | 4d |
| `ext.w` / `and.w #255` | `char` / `unsigned char` promotion (or narrowing back) | 4d |
| `lsr #off / and #mask` (or `lsl #x / asr #y`) | a **bit-field read** — unsigned = shift-down-and-mask, signed = shift-to-top-then-`asr` (`getfield`); the shift counts give offset and width | 4a/4d |
| `and #~mask / or #val` on a loaded word | a **bit-field write** — clear the field's bits, or in the new value (`dofield`) | 4m |
| `tst` | a comparison against **literal zero**, or `if (x)`/`while (p)`; **`cmp #0`/`cmpi #0` never occurs** — 0 of 2,149 `cmp`/`cmpi` across the eleven binaries | 4e |
| `cmp`/`cmpi`/`cmpa` | a comparison against a **non-zero** value or another variable | 4e |
| an arithmetic op then a `Bcc` with no `cmp`/`tst` | the source tested the operator's result: `if (a - b)` | 4e |
| `pea d16(a6)` | `&local` / `&param` as a call argument (or a `double` by address) | 4f |
| `move.l #sym,-(a7)` | the address of a **static**/array/string pushed — never `pea` | 4f |
| `lea N(a7),a7` | an argument-area pop of **more than 8 bytes** (not an address) | 4f |
| `jmp (An)` | a `switch` dispatch (preceded by `movea.l (a0),a0`) | 4g |
| `jmp abs.l` in compiled code | a branch too far to reach — not seen in any of the eleven binaries | 4g |
| `bra.w` | cc2's `relax()` chose it by reach; the assembler never widens | 4g |
| `link a6,#-N` / `unlk a6` / `rts` | a function boundary; **N is the local-frame size** (autos + 4× saved registers). Emitted unconditionally — every MWC function frames a6, even an empty one, so `link`/`unlk` around every function is itself a MWC signature; its absence means hand-written asm | 4h |
| `movem.l …,(a7)` after `link` | the callee-saved registers; **one** `movem` even for a single register — never `move.l` | 4h |
| registers named from the top (`d7`,`a5`) vs bottom (`d3`,`a3`) | `register` declarations vs cc1 temporaries that outlived a call | 4h |
| `jsr abs.l` | a direct call; the name is in the relocation | 4i |
| `jsr dladd`/`lldiv`/`ldcvt`/`idcvt`… | a **float/double op** — MWC has no FPU code, every float `+ - * / ==` and every float↔int conversion is a helper call; name = `<type><arg><op>` (`d`ouble/`l`ong/`i`nt) | `FLOAT-ABI.md` |
| `trap #1` / `trap #13` | GEMDOS / BIOS — **crt0 or library**, never compiled C (like the rotates, a boundary marker) | — |
| `bsr` | **not MWC output** — hand-written asm or another compiler | 4i |
| `addq`/`subq #n` | immediate 1..8; `addi`/`subi` ⇒ > 8. A *negative* `addi` never occurs | 4j |
| `neg` | integer/pointer **unary minus** (`-x`); a `-(double)` folds to a sign-bit flip, a float `-x` is a helper | 4j |
| `clr.X` | a zero stored — MWC never writes `moveq #0` | 4k |
| `moveq #n` | a **non-zero** small constant into a data register | 4k |
| `moveq #1,dN / bra.b / clr dN` around a short branch | a **materialised boolean** (`y = a<b`, `return x!=0`, `!p` as a value) — MWC has no `Scc`, so a 0/1 value always branches; the arms are load-1/load-0, not an `if` | 4o |
| `bgt`/`bge`/`ble`/`blt` | a **signed** comparison | 4l |
| `bhi`/`bhs`/`bls`/`blo` (a.k.a. `bcc`/`bcs`) | an **unsigned** comparison — an `unsigned`/pointer/`unsigned char` operand | 4l |
| any `Bcc` | the **inverse** of the source condition (cc0 jumps around the inline arm on false) — negate it to read the source | 4l |
| `move.w #N,d0 / bra / move.b …/ addq #1 …/ dbf` | a **struct/array copy** of N bytes — byte-by-byte, never `movem` or a word loop | 4p |
| `asl.w #2,d0 / movea / adda #tab / jmp (a0)` + `.long` table | a **dense `switch`** (jump table); keys consecutive from `lo` | 4q |
| `cmp.w (a0)+,d0 / dbeq d1,… / jmp (a0)` + `.word/.long` table | a **sparse `switch`** (linear search); keys scattered, table ascending with a default sentinel | 4q |
| `dbeq d1,…` in a `cmp (a0)+` loop | the **sparse-`switch`** search loop specifically | 4q |
| `dbf d0,…` around a `move.b`/`addq` pair | the **struct/array copy** loop specifically | 4p |
| `swap` | a register's halves exchanged — never a rotate: beside `clr.w` = unsigned 16→32 widen, after `divs`/`divu` = the remainder of `%` | 4n |
| `rol`/`ror`/`roxl`/`roxr` | **hand-written libc** — MWC compiles no rotate (C has no rotate operator); a reliable library-boundary marker | 4n |
| `movea`/`adda`/`cmpa`/`suba` | the destination is an **address register** — pointer work | 4m |
| `andi`/`ori` on a just-loaded value | almost always **bit-field** access, not a source `&`/`|` | 4m |

Two rules that cut across the table: **signedness is set in cc0** (an
`unsigned char` is `uint`, `char` is `int` — `CC0/integer-promotion.md`), so it
is fixed before any of these instructions is chosen; and **`addi`/`adda`/
`movea`/`cmpi`/`addq` are cc2 rewrites of a base opcode**, so they report the
operand *form*, never a source-level decision.

## 4. The levers

Source-shape changes that steer the compiler.

### The earliest levers: cc0 decides the control-flow shape

**cc0 destroys the statement grammar before cc1 exists.** `if`, `while`, `for`,
`do` and `switch` never reach the back end as such — they are turned into
labels, jumps and conditional jumps *in the front end*, and the tree cc1
receives is only ever an **expression** tree. Since cc1's selection is a pure
function of that tree, these choices are made one pass earlier than every lever
below, and **nothing downstream can undo them**:

* **Loop rotation is NOT a lever — `for` and `while` compile identically.**
  *(This entry claimed the opposite. See the correction; do not act on it.)*

  > **Refuted by running the compiler.** This said "`for` emits its increment
  > *above* the test and jumps over it on entry (CC0 0x00748E); `while` does
  > not rotate. Three different label topologies from three spellings of the
  > same loop." **False for the simplest case, which is the case anyone would
  > try first.** Compiled under emulation with the real 1.0.4 toolchain
  > (`cc -S`), these two bodies:
  >
  > ```c
  > s = 0; for (i = 0; i < n; i++) s += i;          /* t4f */
  > s = 0; i = 0; while (i < n) { s += i; i++; }    /* t4w */
  > ```
  >
  > produce **instruction-for-instruction identical** code — 14 instructions
  > each, differing only in label numbers, with the increment at the **bottom**
  > of the loop in both and no jump-over-on-entry in either:
  >
  > ```
  > link a6,$-4 / clr -2(a6) / clr -4(a6)
  > L: move -4(a6),d0 / cmp 8(a6),d0 / bge.s Lend
  >    move -4(a6),d0 / add d0,-2(a6) / addq $1,-4(a6) / bra.s L
  > Lend: move -2(a6),d0 / unlk a6 / rts
  > ```
  >
  > What 0x00748E does is therefore not what this entry asserted. `do` was not
  > tested and may still differ. **Varying the loop keyword to change the jump
  > topology does not work** — if your loop structure is off, look elsewhere.
* **`case` order is NOT a lever — cc0 sorts the keys.** *(This entry
  previously said the opposite. See the correction below; do not act on the
  old advice.)*

  > **Correction, and it inverts the advice.** This said "`case` order is never
  > sorted. The switch table is emitted in source order, so reordering cases in
  > the source is a real and direct lever." **False.** Measured over **eight
  > sparse switch tables in three binaries** (ME 0x7FF4/0x8018/0x803C/0x80B8,
  > AR 0x4678/0x46FA, DB 0x8526/0x840E): the live keys are **strictly ascending
  > in every one**, and the sentinel duplicates the **lowest** key. cc0's
  > `addcase()` (0x00786C) inserts in order.
  >
  > So **source `case` order is destroyed** and reordering cases changes
  > nothing. Anyone following the old advice would have been chasing a
  > difference the compiler cannot express. The claim reached this guide from a
  > single pass's summary and was not checked against the tables until a later
  > scoring run contradicted it.
* **The segment of a block-scope `static`** is picked in cc0: `readonly` → 2,
  initialised → 4, otherwise → 5. **[TESTED — confirmed]** Compiled under
  emulation: `readonly int t[4]={..}` → `.shrd`, `int t[4]={..}` → `.prvd`,
  `int t[4]` → `.comm`, and `static readonly int z=9` → `.shrd`, so the
  qualifier composes. A real, usable lever.
* **A local initialiser becomes a plain assignment** in a tag-15 record; only a
  *static* initialiser keeps an `Init` node. (That is why cc1 has no pattern
  rules for `Init` — see `operator-rules.md`.) **[TESTED — confirmed]**
  `int x = 7` emits `moveq $7,d0 / move d0,-2(a6)` with no data object;
  `static int y = 7` emits `.prvd / L3: .word 7`.

Before reaching for anything below, check whether the difference you are
chasing is one of these, because no amount of back-end coaxing will move it.

### Frame layout is a lever, and it is computable without compiling

Stack-slot offsets are decided entirely in cc0 and the rule is short enough
to predict a whole frame on paper. Two sessions have now lost instructions to
slot cascades, so compute before you compile.

**Allocation** (`allocauto`, cc0 0x0001EC, the arithmetic at 0x006B52):

    framesize -= tsize1(s);            /* running, negative, decreasing */
    if (framesize & 1) framesize--;    /* round DOWN to even */
    if (framesize >= 0) error("not addressible");
    s->s_value = framesize;

So an auto lands at −(sum of every preceding auto's size in the same and
enclosing scopes, each allocation rounded down to even, + its own size).

**Blocks share slots.** `savelocals` (0x000160) pushes `framesize` *and*
`regmask`; `restlocals` (0x00019C) pops both back. So **two blocks neither of
which encloses the other get the same offsets** — real slot coalescing, and
it is block-scoped register allocation too. A *nested* block's autos allocate
from the enclosing offset **downward**: a nested temp goes *below* an
occupied outer slot, never *into* it.

**And the frame does not grow for it.** cc0's `putautos` emits a tag-10
record whenever the size changes — including on block *exit*, when it shrinks
— and it is **not** a high-water mark (`maxframe` there means "last written").
cc1's `doframe()` folds every tag 10 it reads into its *own* `maxframe`, a
**running max**, and `doepilog()` emits one final tag 10 per function. So the
`link` displacement is the **maximum over all blocks** and `savedregs` the OR
of their masks. Two sibling blocks each holding one local cost one slot, not
two.

**The consequence worth acting on.** To make two locals share offset `-N`,
both must sit in sibling (non-nesting) blocks, and the autos of *all*
enclosing scopes must total exactly `N − sizeof(local)`. That is not
reachable by declaration order in a flat function: **it needs the original's
scope tree.** But because the rule is exact, you can lay out both frames on
paper, compare the used-slot sets, and only compile once the prediction
matches. `Bard's Tale` reached the right offset for one temp by declaration
order and still went 67 → 94, because the four autos below it cascaded.

### Making cc2 find the merge — the two-part convergence lever

When the join count says the CFGs differ, the fix is not to move a block; it
is to give cc2 the *same* merge decision the original's compiler made. Both
halves follow from the survivor rules in `CC2/relocating-arms.md`, and
`tavern` went from 8 wrong to **byte-exact** on them:

1. **Duplicate the shared tail at every arm.** Where your source funnels
   several arms through one `goto`-shared tail, write the tail out at each
   arm instead. `commonseq` then sees identical tails branching to the *same*
   label and merges them itself — and because it is cc2's merge, the
   resulting layout is the original's.
2. **Put the original's keeper first.** `commonseq`'s survivor is the
   **earliest** branch in list order, fixed, no preference. Read which copy
   the program kept (its block sits where the merged tail lives) and make
   that arm first in source order — often by reading a late `bcs`/`bcc` to
   a far block as an `else` arm and restructuring to `if`/`else`.

Half (1) restores the label identity `sameinsn` needs; half (2) picks the
survivor. Either alone is neutral. `spidergod` needs the same recipe at four
sites plus one arm re-routed, all at once — see §3 step 4 for why one at a
time cannot work.

### First run the SPAN CHECK — block coalescing is usually the wrong answer

Before reaching for the scope tree, measure **the span of each slot's
references** — the distance from its first reference to its last. It costs
no compiles and it discriminates the two explanations:

| span | means |
|---|---|
| a large fraction of the function | a **function-scope local**, possibly reused by the source for several values |
| narrow, clustered | a **block local** (or a cc1 spill) |

`Bard's Tale` ran it on the case above and **falsified the coalescing
reading**: slots `-0x8`, `-0xa`, `-0xc` had spans of 1896, 1838 and 1868
bytes in a ~2000-byte function. Those are function-wide. Nothing was
coalesced; the original simply had **one function-scope variable reused for
two unrelated values** — a `_ldiv` timer result early, then an array index
later.

**And cc0 lets you prove that, not just guess it.** `allocauto` gives every
declared auto its own offset and *never* shares a slot between two
declarations. Block coalescing only ever puts two locals of **different
scopes** at one offset. So:

> **Two unrelated values living in one slot with a function-wide span is
> proof of source-level variable reuse.** No pass in this toolchain can
> produce it.

That is the converse tool, and it is a positive inference rather than an
absence: it tells you the original declared *fewer* variables than your
reconstruction does.

### String literals are never pooled — do not tidy them

**MWC emits one copy of DATA per string literal in the source, even when two
literals in the same function are identical.** There is no pooling anywhere in
the pipeline. Verified by counting duplicate NUL-terminated runs in four
independent binaries' DATA segments:

| binary | strings | appear more than once |
|---|---|---|
| DB.PRG | 255 | **27** (eight copies of `<eap>` alone) |
| LD.PRG | 113 | **10** |
| CC2.PRG | 73 | 5 |
| AS.PRG | 351 | 1 |

`DB`'s `mainloop` carries three separate copies of `":x\n"` and two of
`":f\n:x\n"`.

So if you consolidate repeated literals while writing your reconstruction —
hoisting them to a `static char *` or letting a modern compiler merge them —
**the DATA image will not match**, and the mismatch will show up as wrong
offsets in everything that follows, not as anything obviously string-related.
Write the literal out at each site exactly as often as the original did.

(Modern toolchains merge identical literals by default. If you are diffing DATA,
that is one of the few places where your compiler will silently disagree with
1986 regardless of source spelling.)

### Back-end levers

These are in `CC2/matching-mwc-output.md`; the mechanisms are in
`CC2/pass-scheduler.md` and `CC2/tail-merging.md`.

> **Verification status.** Every lever below was checked against the real
> compiler under emulation (see `emulation/README.md`). The optimiser's own
> counters, printed with `-V`, give a direct readout of which transform fired,
> which makes these testable in about twenty seconds each. Markers are
> **[TESTED]** where a case was actually compiled.

- **Placement of a shared block selects which pass merges it**, and the two
  merge passes have *opposite* keeper rules. Cross jump keeps the copy adjacent
  to the target label; common sequence keeps the earliest jump's copy.
  **[TESTED — the selector is confirmed, the keeper rules are not]** What
  chooses the pass is **how the shared tail ends**:
  * tail **falls into the epilogue** (ends in `return`) → **common sequence**
  * tail **ends in a jump** (e.g. `continue` in a loop) → **cross jump**
  Two programs differing only in that respect produced "3 common sequences"
  and "3 cross jumps" respectively. **The keeper-rule half was not
  distinguished**: both kept the *earliest* copy, and in these constructions
  "earliest" and "adjacent to the target label" coincide, so a case that
  separates them is still needed.
- **Don't let a conditional's target label hold a bare jump** — it arms
  jump-to-a-jump, which forfeits a fold and can hand a block to the relocator.
  **[TESTED — mechanism confirmed]** A conditional targeting a label holding a
  bare jump printed **"2 jumps to a jump"**. Note the *warning* half was not
  borne out in that case: the optimiser resolved it cleanly and the emitted
  code was tight. So the spelling does arm the transform; whether that costs
  you anything is situational.
- **A shared tail ending in a jump is handled by a different pass** — not by a
  worse one. **[TESTED — mechanism confirmed, the advice corrected]** This
  said "don't let a shared tail end in a jump". Both spellings **merged
  successfully**: the tail ending in `continue` merged via cross jump, the one
  falling into the epilogue via common sequence, and each emitted the shared
  block exactly once. So this selects *which* pass claims the block, not
  *whether* the block merges. Useful for predicting the topology; not a reason
  to avoid the spelling.
- **Sibling sites sharing a block must be spelled identically**, or they never
  become merge candidates. **[TESTED — confirmed, the strongest of these]**
  Two `if` arms with identical three-call bodies printed **"4 common
  sequences"** and emitted the calls **once** (13 instructions). Changing one
  arm's return value from `0` to `9` — the only difference — produced **zero**
  common sequences and emitted both copies (18 instructions).
- **Duplicating a tail and `goto`-ing one copy give different code, but
  neither is smaller.** **[TESTED — half confirmed, the advice corrected]**
  The duplicate really is collapsed for free ("2 common sequences"). But this
  entry said *prefer* duplication, and that is not supported: both spellings
  came out at **11 instructions**, differing only in branch senses
  (`bne.s`+`beq.s` versus `beq.s`×2) and in topology — duplication puts the
  shared tail inline with a backward branch to it, `goto` puts it at the end
  with forward branches. **Treat this as a lever on *shape*, not on size:**
  pick whichever topology matches the target.
- **Folding runs before merging**, so the shapes that merge are the *folded*
  ones. If the original shares something you don't, ask what *you* folded, not
  why the merge failed. **[TESTED — direction confirmed]** Two arms differing
  only as `return 4` versus `return 2 + 2` **merged** ("3 common sequences",
  two calls emitted rather than four), so the constant folder is upstream of
  both merge passes. The converse — folding *destroying* a match that would
  otherwise have been made — was **not** constructed, and may not be
  constructible, since folding is deterministic and identical source folds
  identically. Treat the entry as debugging advice, which is how it is
  written.

---

## 5. Two traps that cost more than any bug

**A modern compiler in your validation loop is not neutral.** It silently
prunes the search space toward constructs that survived standardisation. So "no
source spelling reproduces this" often means "no spelling a present-day
compiler also accepts". **Record which spelling space you searched.**

> **This trap is real but its shape was wrong here, and the correction is
> worth more than the original claim.** This section used to assert that the
> 1986 source "uses at least one construct GCC removed outright — a cast used
> as an lvalue". Measured against 6,449 lines of genuine 1986 MWC-compiled C:
> **zero** cast-as-lvalue, **zero** `=+`/`=-` forms. As a claim about what the
> *source* does, it was invented, not observed.
>
> **But separate two things that were conflated.** Reading cc0 shows the
> *compiler* does support cast-as-lvalue, deliberately: `settype()`
> (CC0 0x003DEC) **descends through `Cast` and only `Cast`**, which is exactly
> what makes a cast assignable. `Cast` and `Conversion` exist as separate
> operators because `Conversion` means "widen this value" and `Cast` means
> "read this place as that type" — see `CC0/tree-nodes.md`.
>
> So: **MWC accepts the construct; the surviving 1986 source does not use it.**
> Both facts are useful and they are not the same fact. If you need a
> reinterpreting lvalue to match some output, the compiler will take it — just
> do not assume the original author reached for it.
>
> What the measurement actually shows, on those 17 unmodified files:
>
> | | |
> |---|---|
> | hard errors at clang's default standard | **569** |
> | hard errors under **`-std=gnu89`** | **2** |
> | hard errors after fixing those two lines | **0** |
>
> So the gap is **99.7% declaration shape and 0.3% semantics**: K&R
> definitions (158 of 158), implicit `int` returns (154), undeclared
> parameters (71%), brace-less struct-array initialisers (74 elements). Only
> two constructs are semantic, each one line: a scalar initialiser for an
> array, and a bare `return;` from an `int` function.
>
> **Practical consequence: build with `-std=gnu89` and the trap nearly
> vanishes.** The residue worth watching is not exotic syntax — it is that
> implicit declaration let 1986 source call functions declared nowhere, so
> definition *ordering* was free in a way no modern default reproduces.

**The parser rewrites constructs before any type logic runs, so the node you
are looking for may not exist.** cc0 does not hand cc1 a tree shaped like your
source. Verified rewrites, all **[V]**:

| you wrote | cc0 builds |
|---|---|
| `!x` | `x == 0` — the `!@` operator is **never constructed**, over all 17 `binop()` sites |
| `a[i]` | `*(a + i)` |
| `x.m` | `(&x)->m` — `.` inserts an address-of |
| `p++` | `p @++ 1`, with an explicit int constant |
| `(float)e` | `(double)e` |
| a representation-preserving cast | **no node at all** — `settype()` pushes the type onto the operand |

Two consequences that will cost you time if you do not know them:

* **Member selection bypasses `binop()` deliberately**, so the offset is *not*
  pointer-scaled — and the resulting shape is indistinguishable from
  `*(p + n)`. You cannot tell `s.m` from pointer arithmetic by looking at the
  tree.
* **`register` on a parameter is a fiction.** Every argument arrives on the
  stack; cc0 *synthesises* `reg = arg` assignments at the top of the body. So a
  `register` parameter and a `register` local look different in the prologue —
  see `scripts/prologue.py`, which reads the local case.

So when predicting output from source, the first question is not "which
`cvttab` row applies" but **"does this construct even become the node I think
it does?"** For `!x`, `a[i]`, `x.m` and `(float)e` the answer is no.

(Also worth knowing while writing test inputs: **`void *` is illegal in MWC
1.0.4.** `void` is accepted only when the last derivation cell is `TL_FUNC`.)

**Constant folding happens before the conversion table, so `cvttab` is not the
last word on a type.** `fold()` runs *first* in `binop()`, and it types its
result from the operand **node kinds** — long if either operand was an
`N_LCON`, otherwise int — with its own zero/sign-extension rule. A fully
constant subexpression never consults `cvttab` at all. Consequences you will
hit while matching output: `1L == 2L` leaves cc0 as a **`long`**, not an int,
because the early return happens before "comparisons yield int"; and a
constant `?:` has its dead arm deleted in the front end. **Predicting cc0's
type assignment from `cvttab` alone is wrong at every constant-folded site.**

**A wrong measurement is more expensive than a wrong hypothesis**, because a
hypothesis invites testing and a number does not. Before recording anything as
unreachable, confirm the figure came from the function as actually built, in a
clean tree, on the real build path. Then audit old "unreachable" notes by
asking whether the function they name is still in your failing list.

---

## 4a. Read the shipped vendor source before you infer anything

**The distribution disks carry 29 files of Mark Williams source and headers.**
They are ground truth, in plain text, and they settle by inspection a number of
things this project spent effort deriving from disassembly:

| File | Settles |
|---|---|
| `disk1/STDIO.H` | the exact `FILE` struct |
| `disk1/STAT.H`, `TYPES.H` | `struct stat`, the base typedefs |
| `disk1/SETJMP.H`, `SIGNAL.H`, `ERRNO.H` | `jmp_buf`, signal numbers, errno values |
| `disk1/OSBIND.H`, `GEMDEFS.H`, `VDIBIND.H`, `AESBIND.H`, `LINEA.H` | every GEMDOS/VDI/AES call number and signature |
| `disk1/SETRTE.S` | **the scratch-register set, by name** |
| `disk2/CRTS0.S`, `CRTSG.S`, `CRYSTAL.S` | crt0 in full: startup, argv parsing, how `main` is called |
| `disk1/CTYPE.H`, `MATH.H`, `TIME.H`, `TIMEB.H`, `ASSERT.H`, `CANON.H`, `MTYPE.H`, `BASEPAGE.H`, `OBDEFS.H` | the rest of the library interface |

Two worked examples of why this matters:

* `FILE` was reconstructed from AR.PRG's disassembly as **26 bytes with the
  error flag at +0x16**. `STDIO.H` gives `*_cp, *_dp, *_bp, _cc, (*_gt)(),
  (*_pt)(), _ff, _fd, _uc` — which computes to 26 bytes with `_ff` at offset
  22 = 0x16. The inference was exactly right, and it was also unnecessary.
* The scratch-register set was derived from the compiler passes, then
  confirmed across two whole applications. `SETRTE.S` states it in a comment.

Use the binaries for what the headers cannot tell you — code generation,
optimisation, table layouts, the intermediate format. Do not use them for what
is already written down.

**Every claim in this project that a shipped file could settle has now been
checked: see [`header-reconciliation.md`](header-reconciliation.md).** Nine
confirmed exactly, four open questions closed, one bug confirmed, one apparent
conflict dissolved, one question the headers cannot answer. Nothing was
contradicted.

### You do not have to reverse-engineer libc at all

`disk1/LIBC.A` is the shipped library — **176 objects, 258 symbols, with
names** — and every `.PRG` links statically out of it. `scripts/libcmatch.py`
masks the relocated byte spans (using the relocation format above) and matches
the rest, naming **~50 libc objects per binary**:

```
scripts/libcmatch.py ../disk1/LIBC.A YOURBIN/text.bin --boundary 3dd8
```

Run it before you start reading, and spend your effort on the program's own
code. Mind `--min-bytes`: short forwarding wrappers lose their distinguishing
content to the mask and will match anything.

**It doubles as a check on where you think libc starts.** Across **all eleven**
binaries in this project — 523 identified objects — every single one landed
*above* that binary's independently derived boundary, and none below. Those
boundaries were each established separately by following the call graph, so
this is an eleven-way mutual confirmation from a direction that shares no
reasoning with them. A per-binary listing is in each `*/libc-map.txt`.

One thing the sweep settles in passing: **every object matched came from
`LIBC.A`.** Nothing links `LIBM.A`, `LIBAES.A` or `LIBVDI.A` — so no binary
here does floating-point arithmetic through the library, and none is a GEM
application.

### What crt0 actually pushes, since it is easy to misread

`disk2/CRTS0.S`, immediately above `jsr main_`:

```
/ Push arguments for main(argc, argv, envp)
        move.l  a5, -(a7)      / basepage      <-- a FOURTH argument
        move.l  a0, -(a7)      / envp[]
        move.l  d0, -(a7)      / argv[]
        move    d1, -(a7)      / argc          (a WORD: int is 16 bits)
        ...
        jsr     main_
        adda    $10, a7        / Pop arguments   (decimal 10 = 2+4+4)
```

So **14 bytes are pushed and 10 are popped**. MWC's `main` has an undocumented
**fourth parameter, the basepage pointer**, deliberately left on the stack —
crt0 calls `exit_` immediately afterwards, so the imbalance never matters.

Two traps here. First, `$` in this assembler is **decimal**, `0x` is hex
(`suba.l $28,a7` for "6 saved registers+ra" proves it). Second, reading the
*pop* tells you the convention but not the pushes — and **neither tells you
what `main` declares.** This is K&R C: the caller pushes, and a callee that
declares fewer parameters simply ignores the rest. A reconstruction that writes
`main(argc, argv, envp)` because 10 bytes were popped is asserting something
the binary cannot say.

---

## 5a. Where this compiler came from, and why it matters to you

**These are Coherent's tools, retargeted.** Mark Williams Company sold
Coherent, a UNIX v7 workalike, and the ST toolchain is that source tree
cross-compiled to 68000/GEMDOS. The evidence is not circumstantial:

- LD has `/coherent` compiled in as the `-k` system name, and a 12-machine
  parameter table (PDP-11 through NS16000) of which only five are
  implemented. It carries `ptov`/`vtop` for **Z8001 segmented pointers**.
- AR writes Coherent's archive magic 0177535 and a v7 `ar_hdr` with the owner
  fields widened `char`→`short`. It stats through a byte-for-byte v7
  `struct stat` most of whose fields GEMDOS cannot fill.
- cc2's diagnostics mention an **"8087 item"**. There is no 8087 in an ST.
- The build paths keep `m68000` and `st` as *separate levels*
  (`/usr/src/c/m68000/st/n0/cc0`), and the tools live in a different tree
  (`/usr/src/cmd/ar`) from the compiler.
- `%r` and `%D` printf conversions — MWC extensions — appear across binaries.

Three consequences that will save you time:

1. **Behaviour you cannot explain from the ST may be portability residue.**
   Dead segment kinds, unused flag bits, a `chmod` that is `clr.w d0; rts`,
   an assembler that emits a `.symt` cc2 never writes. Before theorising an
   ST-specific reason, ask whether the code simply also had to compile for a
   PDP-11.
2. **Shared source does not mean shared code.** AR's and LD's byte swappers
   are *instruction-identical yet separately located* in each binary. AS's
   `eatab` is byte-identical to cc2's. Common ancestry: proven. A literally
   shared runtime: not demonstrated, and the binaries do not behave as if
   there were one.
3. **The one place they disagree is the place to look.** AS's instruction
   words match cc2's for 108 of the 109 mnemonics in common. The two
   exceptions were both informative: cc2's `dbeq` is 0x57C9 to AS's 0x57C8
   because cc2 has `d1` pre-baked into the DBcc register field — which is the
   same `dbeq`-with-a-fixed-register idiom that makes MWC's sparse switch
   tables miscount (see BRIEF.md).

### Read both sides of any format

The single highest-yield technique in this whole effort was **reading a
format's writer and its reader as separate jobs and then diffing the two
descriptions.** It found a real error that had been sitting in
`cc2-tables.md` and `cc2.c` marked **[V]**: the relocation record was
documented as 6-or-8 bytes with a word type, and it is **5 or 7 with a
one-byte type**. Two independent passes (LD, AS) caught it; a third check in
CC2's own disassembly confirmed it. A confidence mark is a claim about how
carefully something was read, not a guarantee that it is right — and the
cheapest way to test one is another program that has to agree with it.

It paid off a second time on cc1's `putnode` (0x0048BA). That function is
dead — nothing calls it but its own two recursive calls — and it had been
left as a bare declaration with the note *"its shape is fully determined by
`getnode()`."* It is not. Writing it out from the disassembly showed that
`getnode` reads a symbol name into a 128-byte buffer and interns it, while
`putnode` writes the interned string in place with no buffer at all: the
buffer is an artefact of reading, not a part of the format. The same pass
exposed a defect in the already-`[V]` `getnode`, whose case-5 arm aimed two
different half-word stores at the same lvalue. **"X is just the mirror of Y"
is a hypothesis, not a transcription** — the same shape as AS's stubbed
`putbyte`/`putlong`, whose write-up exposed a bias bug in the `putword` they
were supposedly symmetric with.

### A dead `bra` after every switch dispatch — a recognition rule

If you are decompiling MWC output, expect an **unreachable `bra` to the end
of the switch immediately after the dispatch `jmp (a0)`**, and do not try to
account for it in the source. **It is 2 bytes (`bra.s`) or 4 bytes (`bra.w`)
depending on the distance to the switch's end label** — the two in cc1 are
both `bra.w`, 0x00477C→0x004780 and 0x004922→0x004926.

> **CORRECTED.** This section previously said "six dead bytes" and explained
> the deadness by the dispatch loop's `dbeq` sentinel supplying the default.
> Both were wrong. Six was probably a conflation with the 6-byte switch-table
> entry (word key + long address). And the sentinel is a real fact about the
> dispatch loop but has nothing to do with why *this* branch exists.

**Where it actually comes from.** It is the switch's *own* forward jump,
relocated. cc1 tag 16 emits `emitjump(lab)` to reach a dispatch that cc0 and
cc1 park *after* the case bodies; cc2's extra-jump arm 4b (0x000E0C) then
moves the dispatch up into that jump's slot, retargets the jump to
`breaklab`, and leaves it stranded above the case bodies — unreachable,
because the dispatch now falls in from above and `jmp (a0)` never falls
through. The transform is what turns MWC's "jump forward to a dispatch at the
end" into the ordinary "dispatch first, fall into it".

**It fires on every switch.** All four of 4b's entry tests are supplied
unconditionally — `n` by cc1's `emitjump`, `q` by tag 17's `outlabel`, `p` by
cc0's unconditional `putjump(breaklab)`, and the forward-ness of `p`'s target
by `putlab(breaklab)` coming after the dispatch. No C-level shape avoids it.
See `CC2/relocating-arms.md`.

**Confirmed empirically**, by a peer session with a working Hatari setup, on a
five-case switch with no guard, no `if` and no `goto`: cc1's output has
`bra L10001` / cases / `L10001: dispatch`, and cc2's output has the dispatch
first followed by a stranded `bra.s L2` — 2 bytes there, because the distance
is short. cc2 reported "1 extra jump".

Measured across the five compiled binaries: of the 90 `jmp (a0)` dispatches,
**31 had tables my sweep could decode mechanically, and 27 of those 31 carry
the orphan.** The other 59 build the table pointer in a form the sweep did
not match — so read this as "the normal case, with a known unexamined
remainder". The 4 exceptions should be switches where one of 4b's tests
failed. `getnode` (0x00477C) and `putnode` (0x004922) were verified by hand.

## 6. Method, if you extend this

The one rule that predicted success and failure throughout: **decode a
structure by reading the code that consumes it.** Every withdrawn claim in
these files came from inferring a rule from a pattern instead. Two concrete
corollaries, both learned by getting them wrong:

- Walking a table until it stops looking valid **undercounts** at the first
  hole. Trusting a dispatch bound **overcounts**, because a bound is what the
  code permits, not what the data contains. Read the pointers.
- A unique write does not imply a unique code path. Check for branches *into* a
  region, not just its head.

Mark provenance per claim — `[V]` read, `[S]` structure verified, `[I]`
identified but not transcribed — and record corrections inline rather than
overwriting, so the reasoning survives with the conclusion. `BRIEF.md` is the
working version of this for anyone taking on another binary.

---

## 7. Where things are

| Path | Contents |
|---|---|
| `BRIEF.md` | Method and tooling for reconstructing one of these binaries |
| `scripts/` | Disassembler, annotated listing, cross-reference tools |
| `CPP/` | `cpp.c`, tables, BSS map |
| `CC0/` | Keyword/token table, expression-tree nodes |
| `CC1/` | Optimiser |
| `CC2/` | `cc2.c`, jump tables, pass scheduler, tail merging, output-matching guide |
| `CC3/` | `cc3.c`, tables, record format, expression stream |

Each binary directory carries its own "what is not reconstructed" list, with
addresses and sizes, so the next person starts where the last one stopped.
