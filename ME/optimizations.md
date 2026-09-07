# me is not part of the compiler — it is the calibration specimen

`ME.TOS` is **ST MicroEMACS V1.3**, a text editor (Conroy's public-domain
MicroEMACS lineage). It is not a compiler pass, it optimises nothing, and it
settles nothing about the toolchain. Completing the series for all ten
binaries with the honest answer.

Its role in this repository is entirely different from the other nine, and
worth stating because `ME/blind-reconstruction.c` is 6,606 lines and it would
otherwise look like a tenth tool.

## It is the measurement instrument

ME is **the one binary in this tree with ground truth available**
(`ME/source-groundtruth/`). That makes it the only place where the
reconstruction method can be *scored* rather than merely reviewed, which is
what GUIDE.md section 0 reports:

| measure | result |
|---|---|
| bodies semantically equivalent | 141 / 146 = 96.6% |
| bodies semantically wrong | 2 / 146 |
| misread, no behavioural difference | 3 / 146 |
| struct fields | 47 / 47 |
| translation-unit boundaries | 146 / 146 in source order |
| **names coined without recall** | **7 / 30 = 23%** |

That last row is the transferable figure and the reason the exercise was
worth doing: reading a binary recovers *structure* reliably and *names*
badly. Everything else in GUIDE.md section 0 exists to keep those two apart.

`blind-reconstruction.c` is frozen deliberately — **it is the instrument, not
a deliverable.** Editing it invalidates the score. Its `[K]` markers record
where a name came from recognising MicroEMACS rather than from reading
instructions, which is the honesty the 23% figure depends on.

## What it is good for besides the score

ME is 152 functions of **real, non-trivial MWC output with the source
available**, which makes it the natural place to test any claim about what
this compiler does. Three of GUIDE.md section 4's levers were checked against
it, and the `scripts/prologue.py` verdict was downgraded from "not compiled
by MWC" to an observation because ME supplied seven counter-examples — all
five address-register holes and two data-register holes turned out to be in
ordinary compiled C.

## One observation, not a claim

ME's build stamp is

    /usr/src/alien/nemacs/me/1986/6/11/3/51

The tree is `/usr/src/alien/`, where every compiler pass is
`/usr/src/c/m68000/st/...` and `ar`/`ld` are `/usr/src/cmd/...`. cc1 has a
variant bit for **alien linkage** (`-VALIEN`, GUIDE section 1) and
`alienname()` at CC1 0x00715E drops the last character of a callee's interned
name — "MWC's C-linkage decoration", visible from cc1 only as the truncation.

Whether ME was actually built through that path, and whether its call names
therefore show the decoration `alienname()` strips, is **not established** —
the path name is suggestive and nothing more. It is recorded here as a
testable question, since ME is the one binary where the source exists to
check it against.
