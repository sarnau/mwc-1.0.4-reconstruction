# Brief: reconstructing C source from a Mark Williams C 1.0.4 binary

Read this before touching a binary. It encodes the method that worked and the
mistakes that cost the most, from an earlier pass over CC.TTP, CC2 and CC3.

## Goal

Recreate readable C source for one compiler pass, and decode its static data
tables. The wider purpose is to let others reconstruct C source for *any*
application built with this compiler — so **compiler behaviour you can document
is as valuable as source you can rewrite**. A decoded table or a verified
codegen rule beats a plausible-looking function body.

## Your inputs (all in your binary's directory)

| File | What |
|---|---|
| `<NAME>.PRG` | the original binary, GEMDOS `0x601A` |
| `text2.asm` | 68000 disassembly, `addr\|mnemonic\|operands`, TEXT based at 0 |
| `strings.txt` | DATA strings with load addresses |
| `funcmap.txt` | call targets: address, caller count, has-frame, size |
| `text.bin` / `data.bin` | raw segments |

Tools in `../scripts/`, run from `CCn-reconstructed/`:

    python3 scripts/show.py  CC1 0x1000 0x1080     annotated listing
    python3 scripts/xref.py  CC1 strings
    python3 scripts/xref.py  CC1 refs    0x00A948   who references this address
    python3 scripts/xref.py  CC1 callers 0x001106   who calls this function
    python3 scripts/xref.py  CC1 ptrtab  0x004008   read a char*[] table
    python3 scripts/xref.py  CC1 jumptabs           find dispatch sites + bounds

Segment layout: header 28 bytes, so **file offset = 28 + text address**. TEXT
starts at 0; DATA starts at `tlen`; BSS after that. None of these binaries has
a symbol table, so every name you produce is yours.

## Method that works

1. **Find `main`.** The crt0 is at 0x0 and calls it, typically near 0x110.
   `xref.py callers` on candidates, or find the usage/error strings and work
   back from their references.
2. **Work outward from strings.** Diagnostics and format strings anchor
   functions faster than anything else.
3. **Decode tables by reading the code that indexes them** — never by scanning
   DATA for plausible-looking runs. Use `jumptabs` to find dispatch sites; each
   one's `cmpi` bound gives the true entry count and the surrounding code gives
   the index expression.
4. **Separate the bundled libc.** These binaries statically link it; roughly
   the upper half of TEXT is `printf`/`malloc`/`strcpy`/GEMDOS wrappers. Do not
   spend effort there — identify the boundary and say where it is.

## Counting a table: three ways to get it wrong

Every one of these was made in this project, and each fails in a different
direction. There is no shortcut: **read the pointers, and find where the data
the table points at begins.**

1. **Walking until an entry stops looking valid — UNDERCOUNTS.** It stops at the
   first hole. One operator table was published as 48 entries this way; it has
   56, with genuine NULLs at two indices, and six real names sat past the hole.
2. **Trusting the dispatch bound — OVERCOUNTS.** A `cmpi` bound is what the code
   *permits*, not what the data *contains*. The same table read this way came out
   as 60. Slots past the end were packed ASCII from the following string pool,
   read as pointers. (That over-run is a latent bug in the binary too: those
   opcodes would hand `printf` a fabricated pointer.)
3. **MWC's sparse switch — OVERCOUNTS BY EXACTLY ONE.** The idiom is a `dbeq`
   scan over `{short value; long target}` pairs, and **the last entry doubles as
   the `default:` arm — its value word is dead.**

   > **This is now a structural guarantee, not a heuristic.** `doswitch()` in
   > CC1.PRG — the routine that *emits* these tables — has been read. It writes
   > `ncase` real entries plus one sentinel whose value word is
   > **`cases[0].value` repeated** and whose target is the default label. That
   > key can never win, because entry 0 matches the same value first; the slot
   > exists only so a `dbeq` that falls off the end still lands on a
   > well-formed pair.
   >
   > So in **every** MWC-compiled binary: a sparse switch has exactly one more
   > slot than it has cases, and the final key is dead by construction and is a
   > duplicate of the first.
   >
   > **And the keys are sorted ascending**, so "the first key" is the *lowest*
   > one — measured over eight tables in three binaries, live keys strictly
   > ascending in all eight. `addcase()` inserts in order, so source `case`
   > order is not recoverable from the table and reordering cases in source
   > changes nothing. If you see that shape, you can count cases with
   > confidence; if the last key is *not* a duplicate of the first, you are not
   > looking at this idiom.

4. **DENSE tables — UNDERCOUNTS when you count distinct arms.** A dense jump
   table's unused slots are not empty: they hold the **default label**, the
   same address as the `default:` arm. So a table of 9 entries can show only 4
   distinct targets, and counting what looks like separate arms gives 4. Found
   in ME.PRG at DATA 0x80EE — 9 entries, 4 distinct arms.

   This is the mirror image of failure 3: the sparse idiom makes you count one
   too many, the dense idiom makes you count far too few. **Count slots, never
   distinct targets**, and treat a repeated address as a filled hole rather
   than evidence the table is shorter.

The reliable method: find where the pointed-at data starts, and divide.
`(pool_start - table_base) / entry_size` gave the right answer every time it was
tried, and disagreed with every one of the four above.

## `strings.txt` can report strings that do not exist

The string extractor scans DATA for printable runs. **A `char *` initialiser
whose address bytes happen to be printable is rendered as text.** One binary
appeared to contain a string that is simply the low half of a pointer plus the
bytes after it. Before building anything on a string that looks like garbage
with structure, check whether its address falls inside a pointer table.

## `funcmap.txt` undercounts — function-pointer tables are invisible to it

`funcmap.txt` is built by scanning for `bsr`/`jsr` targets. **A routine reached
only through a function pointer never appears in it.** One binary in this
project has 107 call targets in the map and 114 real functions: seven verb
routines are reached solely through a pointer table in DATA, and would have
been missed entirely by trusting the map.

So before claiming a function count, or before concluding that a region of TEXT
is unreachable dead code:

- look for **pointer tables in DATA whose entries fall in TEXT range** — those
  are dispatch tables, and each entry is a function entry point;
- check for gaps in the map: a sizeable run of TEXT with no `funcmap` row and no
  fall-through into it is a strong hint of pointer dispatch;
- state your count as *map targets plus pointer-reached routines*, and say which.

Genuinely uncalled code exists too, and is worth reporting rather than
discarding — in one binary the uncalled routines turned out to be a different
CPU target's emitters left in the build, which was direct evidence about the
codebase's history.

### The `size` column can also be **wrong**, not just missing

The map's size is the distance to the *next row*, so when a function is invisible
to the map its predecessor's size silently absorbs it. In CC1.PRG, `funcmap`
gives 0x001162 a size of 136 bytes; it really ends at 0x001188 and is **40**
bytes, and the 96 bytes it appeared to contain are a separate function at
0x00118A that is only ever passed to a walker as a callback.

So a `funcmap` size is an **upper bound**, not a measurement. Two consequences:

- Never conclude "this function is unusually large" from the map alone — find
  its `rts`/`jmp` exits first.
- A function whose map size looks 2–4× its peers is a good place to *look for*
  a hidden pointer-reached routine, not evidence of a big function.

## Mistakes that cost the most last time — do not repeat them

- **Scanning DATA for consecutive code addresses invented a table that did not
  exist.** It merged eight adjacent jump tables into one imaginary 150-entry
  table. The giveaway was ignored: its early entries pointed *below* `main`,
  which cannot be arms of one switch. Always find the dispatch site.
- **Generalising past read code.** Every withdrawn claim in the previous pass
  came from inferring a rule from a pattern rather than reading the code that
  makes the decision. If you did not read it, say so.
- **Reasoning from a unique write to a unique path.** A counter incremented at
  exactly one address was assumed reachable only one way; a second branch
  entered the same tail. Check for branches *into* a region, not just its head.
- **A dispatch-table size difference is not evidence of a format difference.**
  Two consumers of one stream need not handle the same number of tags.
- **Unverified destructive edits.** A text-slice edit whose endpoints spanned
  more than intended silently deleted ~300 lines. Check line counts before and
  after any rewrite, and prefer append or narrow anchored replaces.

## Confidence marking — required, per claim, not per file

    [V] read instruction by instruction
    [S] layout and control flow verified, code paraphrased
    [I] identified from strings/call graph, body NOT transcribed

Anything `[I]` must be a declaration with its address, never an invented body.
**A stub with an address is worth more than a plausible body that is wrong.**
When you correct yourself, record the correction inline with its evidence
rather than overwriting — the reasoning is part of the result.

## Deliverables, into your binary's directory

1. **`<name>.c`** — reconstruction. Must pass
   `gcc -fsyntax-only -Wall -Wno-implicit-function-declaration <name>.c`.
   Real bodies where verified; declarations with addresses where not; a header
   comment giving segment sizes, the build stamp if present, and what is and is
   not reconstructed.
2. **`<name>-tables.md`** (or a `.h` of C arrays) — every static table you
   decoded, with its address, entry size, entry count, how the count was
   established, and the index expression.
3. **A `## What is not reconstructed` section** listing addresses, sizes and
   what is known about each, so the next person starts where you stopped.

Report back: segment sizes, function count, libc boundary, which tables you
decoded, how many functions have real bodies, and the single most useful thing
you learned about how this pass behaves.

---

## Calibration: what this method actually achieves

Measured once, against ground truth — `ME.TOS`, whose original 1986 C source
survives on the distribution disk. The binary was reconstructed blind, then
scored. **23 of 24 function bodies semantically correct; 38 of 38 struct fields
correct in offset, width and order; the libc boundary predicted exactly.**

Read the error profile, because it tells you where to be suspicious of your own
output:

* The one semantic error was a **transcription slip** — `ori.w #$100` read as
  `CTLX` when it is `CTRL`. Detectable from the listing. Re-read your operands.
* Every other error was **naming or attribution**, not structure.
* One was an **over-inference of exactly the kind this brief warns about**:
  crt0 pushing 10 bytes was taken as proof that `main` declares a third
  parameter. It does not. The binary could not have said either way.

So: trust your structure, distrust your names, and mark anything you *inferred*
separately from anything you *read*. That distinction is the whole value of the
`[V]` / `[S]` / `[I]` convention.

### Run `scripts/prologue.py` before you read any body

It turns each `movem` mask into the source's `register` declaration list —
count, kind, order, and whether a request was denied. That is a free head start
on every function's locals. It also flags a mask touching registers outside
`d3-d7`/`a3-a5`, which separates
compiled code from hand-written assembly without reading either.

### "Can happen" and "did happen" are different claims — in both directions

This one is easy to get right in the abstract and easy to violate in writing,
and it has a mirror image that is just as costly.

**Direction 1 — a mechanism exists, therefore it fired.** A live test showed
the compiler putting `readonly` data into the pure segment. Told that a program
had 1158 bytes of that segment, I predicted it would carry the corresponding
symbols. It carries none: its pure segment is entirely *anonymous* compiler
tables, and its source never uses `readonly`. Two routes led into that segment
and I had **written both of them down myself** — then reasoned from one.

**Direction 2 — it did not fire, therefore it cannot.** A collaborator counted
which runtime helpers a real 17-module program calls and recorded four as
"never called". That reads as a claim about the compiler and is not one: all
four are emittable, and one of them appears in this project's own test output
from a two-line function. The absence was a fact about that program's
arithmetic.

Both errors are the same conflation, and the second went into a durable note
rather than a message — **which is the worse place for it**, because notes are
what gets trusted later without being re-derived.

The discipline: when writing down a presence *or* an absence, say which of
these it is — "the mechanism can do X", "this artefact did X", "this artefact
did not do X". They are three different sentences and only the first is about
the tool.

### Reading establishes what a pass CANNOT do; only running establishes what it DID

The section above is about how to phrase a claim. This one is about which
instrument can settle it, and it came out of a long exchange with a peer
reconstruction that had a working emulator while this session did not — so
every claim got sorted into "I read it" or "they measured it" automatically.
The split was stark enough to be worth a rule.

**Claims that reading settles.** A statement about what code *exists* — a
pass's capability, or the absence of one — is decidable from the binary, and
every one of these held:

* *No common-subexpression elimination anywhere.* Provable structurally:
  cc1 gets one expression tree at a time, `struct reg` has no field that can
  record what a register holds, and `gen()` resets the store list per
  expression. Nothing to build a CSE on.
* *No local-rewrite peephole in cc2.* All eight live transforms work at
  label/jump/block level, and the two counters named for such a pass are
  never incremented.
* *Arm 4b fires on every `switch`.* All four of its entry conditions are
  supplied unconditionally by cc0 and cc1.

Note the shape: each is an **absence, or a universal**. Both are settled by
reading *all* the relevant code, and both are falsifiable by a single
counter-example — which is why they are worth stating.

**Claims that only running settles.** A statement about which of several
possible behaviours actually fired on a particular input is not decidable by
reading, however well you know the mechanism. These mostly failed:

* Which arm relocated a specific block — right, but only after the peer
  supplied the record indices, and wrong the first time on a mis-read index.
* Whether a slot was block-coalesced or a reused function-scope local — I had
  just *confirmed* the coalescing mechanism, and applied it to a case where
  the evidence did not support it. A span measurement falsified it in
  minutes.
* Whether a hunk was placement or content — I asserted content without
  running the search I had just written down, on a hunk that contained the
  disproof.

The failure mode is specific: **a freshly confirmed mechanism goes looking
for a home.** Knowing exactly how something *can* work makes it much easier
to believe it *did*.

**And a category that is neither, which must not hide behind this rule.**
Some of my failures were simply careless reading, fully knowable from the
source:

* I predicted `(x - 0x2f) - 1` compiles as two subtractions. cc1 rewrites
  `x - c` into `x + (-c)` **twenty lines below the line I had quoted, in the
  same arm**, so it folds. I quoted the top of an arm and reasoned about the
  rest.
* I wrote "six dead bytes" for an instruction that is 2 or 4.
* I explained a dead branch by a `dbeq` sentinel — a true fact about a
  different mechanism. Right instruction, wrong reason.

None of those needed an emulator. Do not let "only running settles it"
absorb them: **finish the arm, count the bytes, and check that your
explanation is about the thing you are explaining.**

**The working rule.** State capability claims from the code and commit to
them. State behaviour-on-an-input claims as priors, explicitly labelled, with
the measurement that would settle them — and prefer a prediction that
*forbids* something, so a single measurement can kill it. When you have no
instrument, say so; a peer with one is worth more than another hour of
reading, and the division of labour is not a weakness of the method but the
shape of it.

### Prefer a prediction that forbids something to one that estimates something

When you have a mechanism and want to test it, the strongest test is one whose
prediction **cannot be satisfied by accident**. In order of value:

1. **A predicted zero.** Construct the case where the mechanism says nothing
   should happen. A zero cannot be produced by a coincidence or by sloppy
   instrumentation. (Worked example: a linker's over-allocation was explained as
   "2 bytes per resolved external reference". Linking one object with *no*
   libraries means nothing can resolve, so the prediction is a zero-byte
   excess — and it came back exactly zero.)

   > **A predicted zero is strong. An observed nothing is worthless.** These
   > look alike and are opposites. In the link above, zero was *derived in
   > advance* from a mechanism that forbade anything else, so observing it
   > confirmed the mechanism. Compare running a freshly built binary and seeing
   > no output: that is the **default outcome of every failure mode** — a
   > crash, a bad conversion, a missing file, or, as it turned out, entirely
   > correct behaviour (the program read stdin, and none was supplied).
   >
   > **An experiment whose pass condition is "nothing happened" is not an
   > experiment.** Before treating a null result as evidence, ask what else
   > would have produced the same nothing. If the answer is "most things", you
   > have learned nothing.
2. **A predicted parity or divisibility.** A model saying "the excess is always
   *even*" gives you a check that **survives bad instrumentation**: if your
   count comes out odd, you know your measurement is wrong before you know
   where. This is worth more than it sounds.
3. **A predicted exact total.** Useful, but only if you can enumerate the
   inputs perfectly.
4. **A predicted plausible total.** Nearly worthless, and actively dangerous —
   see below.

> **Two independent workers made the same mistake here, from opposite ends.**
> Both tried to verify the same "2 bytes per resolved external" model by
> identifying which archive members a linker pulled and summing over them. One
> got 191 of a predicted 229; the other got 6,278 against 6,270. Both would
> have reported a discrepancy that measured *their own member-identification
> heuristic*, not the model.
>
> What caught it was **parity, not magnitude**: one residual was **odd**, and
> the model forbids odd. That identified the error as the measurer's before
> anyone knew where it was.

So when a mechanism is understood well enough to make a prediction, spend the
effort constructing the case that yields a zero or a forbidden value, rather
than the case that yields a big number you then have to reproduce.

The largest category of destroyed information is **not names and not
comments — it is conditional compilation**. In the ground-truth source
`getkey` is 60 lines of C of which the binary holds 15, and **two entire source
files compile to zero bytes**. No amount of care recovers what was never
emitted. "Complete" means "complete for the configuration that was built" —
say so, and do not let a reader infer the source.

### Literals are never pooled — which turns a repeated address into evidence

MWC emits one copy of DATA per string literal in the source, even for identical
literals in one function (measured across four binaries; see GUIDE.md). That
has a useful corollary for reading DATA:

**A string referenced from two different places is not a literal.** Since every
literal gets its own copy, two references to the *same* address mean the thing
is a variable — an initialised `char[]` or a `char *` global — not a literal.
In DB.PRG that separates `"l.prg"`, `"core"` and `"con:"` (even-aligned,
referenced twice each, therefore globals) from the surrounding literals, and so
locates the initialised-data / literal boundary inside one translation unit's
DATA without reading any code.

Alignment corroborates: globals are even-aligned, literals are packed in source
order and land wherever they land. Use the reference count as the test and
alignment as the check, not the other way round.

### Build your validation loop with `-std=gnu89`

Measured on the same 17 unmodified 1986 files: **569** hard errors at clang's
default standard, **2** under `-std=gnu89`, **0** after fixing those two lines.
The 1986/2026 gap is 99.7% declaration shape and 0.3% semantics. The residue
that actually bites is that implicit declaration let this source call functions
declared nowhere, so definition ordering was free in a way no modern default
reproduces.

### An instruction-match score can reward a semantically WRONG source

This one came from a peer reconstruction (Bard's Tale) and it is the sharpest
trap in this document, because it makes the measurement argue against the
goal.

They had a function whose tail returned the wrong value: their source did
`return target;` on a path where the program does `return 1;`. A previous
fixup had reordered two tail labels and inverted the meaning. Confirmed
content, not layout — the program has `moveq #1`, they emit `move 8(a6),d0`.

They fixed it. **The score got worse: 13 wrong instructions became 16.** The
*correct* source compiles to a layout three instructions farther from the
shipped binary than the *buggy* one, because the buggy version's
`move 8(a6),d0` happened to align with more of the program than the correct
`moveq #1` version's block placement does.

So a reconstruction can score better **because** it is wrong. Instruction
matching counts agreement, not correctness, and nothing in it distinguishes
"my source is right and cc2 placed it differently" from "my source is wrong
and the wrong instruction happens to land better".

**The rules that follow:**

1. **A score can only rank candidates that are semantically equivalent.**
   Once two candidate sources differ in behaviour, the score has no authority
   over the choice. The program's actual behaviour decides, and the number is
   an observation about layout, nothing more.
2. **Never revert a semantic fix because the score went up.** If you keep a
   knowingly-wrong body to protect a number, the artifact silently misleads
   everyone who reads it afterwards — which is the whole purpose gone. Keep
   the correct version, accept the worse number, and record why it rose.
3. **If you keep the worse-but-matching version anyway** — a defensible
   choice if byte-exactness is the actual deliverable — the body **must**
   carry a comment saying it is knowingly incorrect and what the correct
   form is. An unmarked wrong body scoring well is the worst outcome
   available.
4. **Change one thing per measurement.** Their fix bundled the tail-label
   reorder (the semantic fix) with inlining a loop break (a layout change),
   then measured once. A +3 attributed to the pair cannot be assigned to
   either. Measure the semantic fix alone first: it may cost nothing.

This is the same failure mode as `[V]` on a claim that was never tested,
one level up: the number was trusted to mean something it does not mean.

### A reconstruction splits one reused variable into several — and that cascades

1986 source reused variables. One `short` served as a timer result in one
part of a function and an array index in another, because 16 bytes of frame
mattered. **A reconstruction will not do that**, in either direction:
reading the binary, two unrelated uses of one slot look like two unrelated
variables, so you declare two — and Ghidra will name them separately and
encourage you.

That is not a cosmetic difference. **Every extra auto shifts every slot
allocated after it** (`GUIDE.md` section 4), so splitting one variable into
two cascades through the whole frame and misaligns every later reference.
`Bard's Tale` measured 27 instructions lost to exactly this, and three
declaration positions scoring 78 / 70 / 94.

**The test is free.** Compute each slot's reference *span*. A slot whose
references cover most of the function is a function-scope local; if it also
holds two values that have nothing to do with each other, the original
declared **one** variable and reused it — because cc0's `allocauto` never
shares a slot between two declarations, so no pass in the toolchain can have
produced that.

**And the stopping criterion.** When the residual is frame-structural, fixing
one expression perfectly nets nothing. `wait_for_input` had its worst single
hunk repaired *exactly* — the index became the program's `move -10(a6),d0 /
addi #-1` and three redundant recomputes collapsed, 506 instructions down to
494 — and the score moved 67 → 68. **A perfect local fix that nets zero is
positive evidence that the residual is distributed**, not concentrated, and
that is the moment to bank it rather than to try the next expression.

### Two searches that return zero for things you know exist

Both happened in one week, both silently, both to a count that then went into
a table. A zero from a search is evidence about the search first.

* **`"\$$a"` in a double-quoted shell string.** `$$` is the shell PID, so
  every one of ten counter addresses "had no references" — including the
  eight `stats()` demonstrably reads. Single-quote the pattern or build it in
  Python.
* **Matching `'0x%x'` against zero-padded disassembly.** A target rendered as
  `0x0002841a` does not contain `0x2841a`, so a join-point count comes back
  with **zero** multiply-targeted labels and looks like a clean CFG. Parse the
  address **numerically** on both sides before comparing. (Reported by the
  Bard's Tale session; it cost one wrong column in a table that was
  otherwise right.)

The tell is the same each time: a result of exactly zero where the mechanism
guarantees at least one. Treat that as a failed search until proven
otherwise, never as a finding.
