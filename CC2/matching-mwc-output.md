# Matching MWC 1.0.4's output byte for byte

A working method for the case where reconstructed C is logically correct but
compiles to extra or differently-placed instructions. Derived from cc2's
optimiser as read out of CC2.PRG, and confirmed on two functions in a
third-party reconstruction project (both went to exact matches).

The mechanics behind all of this are in `tail-merging.md`; this file is just
the procedure.


## Provenance

> **Editing note.** A block of this file covering the branch-sense material,
> both filters, the cautions, the many-site diagnostic, the label check and the
> measurement-artefact record was destroyed by a bad edit and restored from the
> session record. Content is faithful; section ordering may differ from the
> original.

This file mixes three kinds of statement. They are not equally solid, and the
distinction matters if you act on them.

**Read from CC2.PRG's disassembly** — the two winner rules and which pass
holds which, the scheduler's order and iteration, the barrier set, the hex
variant encoding, and the bit that disables the merge passes. These are facts
about the binary; see `pass-scheduler.md` and `tail-merging.md` for the
addresses.

**Confirmed by experiment**, on one third-party reconstruction project
compiling through real MWC 1.0.4: both levers, the counter-flip signature, the
block-placement lever, and the label check's false-positive rate. These held
where they were tested. They are not proofs, and the sample is one codebase.

**Procedural advice** — the ordering (merging-off first), the triage steps, and
the cautions. Derived from the above rather than observed directly. Reasonable,
not authoritative.

Nothing here was measured on the original binary's *pre-merge* stream, because
that cannot be produced: merging-off runs on a reconstruction, never on a
finished program. Any claim that two mergers "saw the same input" is therefore
an inference one step deep, always.

## The core idea

cc2's tail-merging passes decide **which of several identical code tails
survives inline** and which become jumps to it. You cannot express that
decision in C. What you *can* control is the input the passes see:

- whether two tails are **identical** (so a merge is possible at all), and
- **which block is emitted last**, i.e. what sits next to the epilogue.

Get those right and the optimiser produces the original's output on its own.

## The two rules that decide the winner

| Pass | `keep` is | Surviving copy |
|---|---|---|
| cross jump | the jump's destination | the copy immediately **before the target label** |
| common sequence | the **earliest** jump to a label | the copy before that earliest jump |

They disagree, so which pass fires decides the outcome. Cross jump can only
fire if some copy sits immediately before the target label — so **whether the
function's last emitted block ends in a return tail or in a jump** flips you
between the two rules.

## Procedure

1. **Diff against the original's disassembly**, not against intuition.
2. **Locate the shared tail** and ask where its surviving copy sits in each
   version — mid-function, or adjacent to the epilogue?
3. **If the original's copy is adjacent to the epilogue** and yours is not:
   make a `return` the function's textually last statement, with the block
   before it jumping back into the body. Cross jump then takes over.
4. **If the original shares a tail your version does not**: stop sharing it in
   the *source*. Duplicate the downstream statements literally at both sites
   so the two tails become identical, and let common sequence find them. Do
   **not** try to express the shared branch — you cannot, and you do not need
   to.
5. **Re-verify through the real toolchain**, and watch `-VSTAT`: a fix that
   works shows up as counters moving. Both worked examples went from 0 for the
   relevant pass to non-zero.

## Two levers, and when each applies

Both work by shaping what the passes see, but they pull in opposite
directions, and the choice depends on whether anything site-specific has to
survive in the shared tail.

**Duplicate, and let the optimiser discover the merge.** Use when each site
has its *own* preceding instruction that must remain — most often a
flag-setting instruction whose condition codes the shared branch will read.
Write the downstream statements out literally at both sites so the tails
become identical; common sequence then merges them and produces the shared
branch itself. (This is the only way to get a merged tail that begins with a
conditional branch, since you cannot spell that in C.)

**Keep one copy and `goto` it.** Use when the tail is content-free — same
value, same destination, nothing site-specific to preserve. Write exactly one
literal copy and jump to it from the other sites. With a single physical copy
there is nothing for the passes to choose between, which sidesteps multi-site
selection entirely rather than trying to predict it.

### Prefer duplication, and check what a `goto` target holds

These two are **not** symmetric, and the asymmetry was only established later
(see `pass-scheduler.md`, "same-iteration disqualification"):

A `goto` whose target label holds a **bare unconditional jump** arms the
jump-to-a-jump transform, which retargets the branch that reaches it and
thereby **forfeits the conditional-jump-over-a-jump fold**. Losing that fold
can hand the following block to the block mover, which hoists it — a much
larger diff than the goto was worth.

Duplicating the tail instead avoids that, and costs nothing: the merge passes
collapse the duplicate back into a jump, so both spellings converge on the
same object code. Confirmed on one function, where the duplicated spelling
reproduced the shipped binary's shape and the `goto` spelling did not.

So the ordering is: **duplicate by default**; use the single-copy `goto` only
when the target label holds real content, never when it holds a bare jump.
The single-copy lever remains correct where it was applied — the target there
held a load plus a jump, not a bare jump.

> **Two corrections to the above, both from the field.**
>
> **The "check the target" step applies only to the single-copy lever.** For
> the `if (c) goto A; goto B;` shape, the bare target is present *by
> construction*: cc1 always puts the fall-through label immediately before the
> second `goto`, so its content is always a bare jump. There is nothing to
> check — the shape *is* the armed signature. The check belongs to the other
> lever, where the `goto` targets a real shared block; audited there, such
> targets did hold real content.
>
> **And the retarget is not always wrong.** One function carrying the armed
> signature is byte-exact, meaning the original took the same retarget. So the
> signature is not a defect on its own: pull the lever only where there is a
> **measured diff** at that site.

### The deciding question is which side the original is on

"Duplicate by default" is the right default but not a universal rule, because
the same lever runs both ways. A mirror case: the *original* had the `goto`
and the reconstruction had the code written inline, with a shared
`clr / bra <epilogue>` sitting mid-function supplied by a later arm's
`return`. Writing the guard as a `goto` to that later return got the fold and
improved the function.

So do not reason from which spelling is nicer. Reason from the diff, with this
signature:

> a lone `beq L` in the original against `bne L / <2-3 instructions> / bra L`
> in the reconstruction means **the original folded and you did not** —
> whichever source spelling turns out to produce the fold.

Cheap, unambiguous, and direction-agnostic.

## Branch sense: writing a test from the wrong side

*Empirical, from one reconstruction project; the supporting pass is read from
the binary, the direction is not.*

**The lever.** For a two-way branch written as

    if (cond) goto A;
    goto B;

MWC emits one conditional and one unconditional jump — but which of the two
equivalent forms it picks depends on which side the test is written from.
Rewriting the condition from the other side and swapping the targets is
semantically identical and flips the emitted condition code:

    if (f() != 0xff) goto A;        ->    if (f() == 0xff) goto B;
    goto B;                               goto A;

Confirmed on one function by compiling through real MWC: two sites written
`!=` where the original wants the `==` form, 3 instructions off to 2, with
both of the original's `bne`s then matching exactly and no regressions.

**It is mechanically detectable with no compile.** Walk the diff's replace
blocks and flag positions where the original's mnemonic and the
reconstruction's are an inverse pair — `beq`/`bne`, `bcc`/`bcs`, `bhi`/`bls`,
`bge`/`blt`, `bgt`/`ble`, `bpl`/`bmi`, `bhs`/`blo`. On one project that
flagged 36 candidate sites across six functions — of which, after the two
filters below, only 3 were genuine. Always filter before believing the count.

**First filter: adjacency — tested, and it does most of the work.**

The fusion requires **strict three-node adjacency**: conditional jump, then
unconditional jump, then the label the conditional targets. So before spending
a compile, check in the **raw** `.s` (a normalised diff drops labels and cannot
answer this) whether the node immediately after the conditional is an
unconditional jump with no label between.

Run against the 36 candidates:

    fusable, expect a clean fix:    3
    blocked, expect no movement:   33

and it **retro-predicts the known success**: the two sites already fixed
cleanly both match the fusable signature exactly.

**The blocked cases are not failures of the lever — they are miscategorised
diffs.** They split two ways. Some have a live label between the conditional
and the jump, so the fusion is blocked. In the rest the next node is not a
branch at all (a `clr`, `move`, `jsr` or `moveq`), which means the naive code
generation never produced a conditional/unconditional pair there in the first
place. Either way the inverted mnemonic has some *other* cause, and counting
them as branch-sense candidates overstates the seam.

So the honest figure was not "36 candidates, 3 fixable" but "3 are branch
sense; 33 were something else wearing the same signature".

**Second filter: block size separates relocation symptoms from real bugs.**

Cross-referencing the blocked candidates against the **size of the diff block
they sit in** splits them again, and the second split is the more useful one:

    genuine branch sense (fusable, small blocks)      3
    inside blocks of >= 5 instructions               19
    small blocks, some other cause                   14

The 19 are **symptoms of a single relocation**, not independent defects: when a
block is moved, every branch inside it reports as different, so one underlying
cause inflates into many diff entries. Attacking them individually is wasted
effort. The 14 are the valuable residue — small, independent diffs that *wear*
the branch-sense signature without being it. On the project where this was run,
**one function held half of them**, which made it a better lead than anything
else on the list, and it was invisible while those entries sat in a bucket
labelled "branch sense, blocked".

So the full triage is three-way:

1. **fusable** — try the condition rewrite, expect a clean fix;
2. **in a large block** — do not attack individually, treat as one relocation;
3. **small block, not fusable** — genuinely uncategorised, and where the real
   leads are. Cluster these by function.

The general lesson, which outlives this compiler: a signature-based scan
produces a *count*, and a count is worthless until you have separated
independent defects from repeated symptoms of one cause.

**The machinery the lever exploits is verified**, even though the direction is
not: the *conditional jump over a jump* pass (counter 0x00007E78, at
0x000CE8, see `pass-scheduler.md`) fuses a conditional jump with the
unconditional jump immediately following it. Which of the two equivalent
orderings comes out is decided earlier, in cc1's `if` code generation, which
has **not** been read — so use the lever empirically and do not expect a rule
predicting the direction.

**Where the lever is a no-op.** It steers that fusion, which needs a
`bXX`/`bra` pair surviving to cc2. Where cc1 has already consumed the `bra`
by inlining the block, there is nothing to steer, and rewriting the source
branch sense produces **byte-identical** output — not merely no improvement.

## Post-increment fusion takes its stride from the access, not the pointer

*Established by probing four spellings on the authoritative build path.*

MWC will fuse a pointer increment into the access — `move.b (a5)+,(a0)` rather
than a load plus a separate `lea 1(a5),a5` — but only when the increment is
**part of the same expression**. Two adjacent statements never fuse, however
they are written.

The stride comes from the **access size**, not from the pointer's declared
type. One register in one loop can post-increment by 2 for `ushort` copies and
by 1 for byte copies, which is what the shipped code does. So a byte access
through a `ushort *` fuses with a stride of 1 — provided the increment is
inside the expression.

Reaching that needs a **cast used as an lvalue**, incrementing the cast rather
than the pointer. Spellings that do *not* work: a separate increment
statement (never fuses); a second `register` byte pointer (costs a register);
redeclaring the pointer as `byte *` and stepping it manually for the word
copies (breaks the *word* fusion).

## "Unreachable" claims must state which spelling space was searched

*This qualifies several conclusions in this file and in `../CC0/tree-nodes.md`.*

The construct above — a cast as an lvalue — was **removed from GCC in 4.0** and
cannot be restored by any flag. So a reconstruction validated against a modern
compiler will never see it, and six earlier attempts at that function failed
partly because the working spelling was never considered: it does not compile
today.

The consequence is uncomfortable and general:

> **"No source spelling reproduces this" is a much weaker claim than it
> sounds.** What is usually meant is "no spelling that a modern compiler also
> accepts". K&R C had several constructs that are now gone — cast-as-lvalue,
> older compound-assignment forms, implicit `int`, separate structure-member
> namespaces — and the original source may use any of them.

So any site parked as unreachable should record **which spelling space was
searched**. Two in this file need that qualification:

- the constant-reassociation seam, probed with ten spellings;
- the byte-to-long widening three-way split (see `../CC0/tree-nodes.md`),
  probed with nineteen.

All of those spellings compile under both MWC and a modern compiler. None of
them was K&R-only. Neither seam has therefore been shown unreachable in the
full space, only in the modern-compatible subset — and both are worth
revisiting on that basis.

The practical workaround, where a construct is needed that a modern compiler
rejects, is a macro switched on `__GNUC__`: MWC does not define it, so the
preprocessor hands the old form to cc0 and an equivalent to the checking
compiler.

## A fold upstream can make a merge impossible

*Field rule, with the mechanism supplied by `sameinsn()` (0x000FF4).*

Symptom: the original **shares** a store between two arms and the
reconstruction does not.

Cause: cc1 folded one arm into a **memory-form** instruction — `clr.l <mem>`,
`clr.b <mem>`, `move.l #imm,<mem>`. A memory-form instruction has no register
form, so the two arms no longer emit the *same* instruction, and
`sameinsn()` compares node kind, attributes and operands before a merge is
allowed. Nothing matches, so no merge is offered. **The failed merge is a
symptom of the fold, not a cause** — attacking the merge is attacking the
wrong pass.

Fix: force the value through a register so both arms end in the same
instruction. A **chained assignment** does it:

    a = b = VALUE;          /* rather than two separate stores */

Both arms then finish with a register-to-memory store and the store can be
shared. A useful side effect: the assignment's type is that of the **left
operand**, so a narrower left-hand side keeps the widening conversion alive
instead of letting it fold away — which can be exactly the instruction the
original has. A ternary was probed as an alternative and also produced the
shared store, but left the wrong clear form and came out one instruction
short.

### The general form of the rule

Their statement is about stores, but the mechanism is broader. `sameinsn()`
requires the two candidate tails to be **the same instruction**. So:

> Any fold, in any pass upstream of the merge, that causes two arms to emit
> *different instruction forms* will kill a merge the original performs.
> Restoring a common form restores the merge.

Which reframes a whole class of diffs: where the original shares something and
the reconstruction does not, the question is not "why did the merge fail?" but
"what did we fold that they did not?". Locate the fold with the cc1 dump —
if it is already present in cc1's output, the merge never had a chance and no
amount of merge-side reasoning will help.

## Two seams confirmed blocked

Both settled against clean measurements rather than inherited notes:

- **Constant reassociation.** Where the original splits a constant
  (`addi.w #173` then `addq.w #2`) the reconstruction folds it
  (`addi.w #175`). MWC reassociates `(c1 + v) + c2` regardless of
  parenthesisation; ten spellings probed without effect.
- **Byte-to-long widening, in a full frame.** The original's two-instruction
  widen plus arithmetic shift is reachable via an assignment expression
  (`(t = cell) >> 3`, costing only a dead store), but the temporary needs four
  bytes and the function in question already fills its frame
  (`link.w A6,-0x4`). **Reachable, unaffordable** — a different status from
  unreachable, and recorded as such so a function with a spare slot still gets
  the fix.

## Cautions

- **Duplicating can overshoot.** The passes iterate to a fixpoint via the
  change flag at 0x00007D4C, and a merge can absorb a *conditional* branch
  into a tail. So duplicating downstream code may enable merges the original
  never had, moving a diff rather than closing it. Check the whole function's
  diff, not just the site you touched.
- **Do not chase equal counter values.** Because the passes iterate, equal
  `-VSTAT` counts do not imply the same decisions in the same order. Counters
  are a change signal, never a validity signal.
- **Labels are barriers.** Merging stops at a label, and "conditional jump over
  a jump" needs strict three-node adjacency. A live label between a conditional
  and its `bra` permanently blocks that collapse — so a stray branch target can
  be the real cause of a diff.
- **Synthesised labels are a free diagnostic.** Labels the passes invent land
  in a high numeric range (`L1xxxx`, `L2xxxx`) while ordinary ones are `L1`,
  `L2`, … so they mark, in the `.s` output, where a pass rewrote something.

## Many-site case: which of N identical tails survives

With several identical tails the merges interact and the winner is not
predictable by inspection. One diagnostic held up on a five-site function:

**Count the incoming *unconditional* jumps to each candidate tail.** Both merge
passes key on unconditional jumps only; conditional branches to a tail do not
make it a candidate. So a site reached by an unconditional `bra` is eligible to
win in a way that a site reached only conditionally is not. Diff the *incoming
edge kinds* at each candidate between your output and the original before
hand-tracing rounds of merging.

Two traps this exposed:

- **"Adjacent to the epilogue" is not "the function's last statement."** MWC
  does not always emit the textually final `return` last. On one function both
  versions already agreed on the code adjacent to the epilogue, and it came
  from a return nested inside an `if`.
- **A surviving tail need not be reached by fallthrough.** One original's
  canonical copy ended in its own explicit jump to the epilogue.

## Block placement, and a tell for fictitious labels

### Negating a guard is not enough — the block must move

A reconstruction had an inverted guard *and* the guarded block on the wrong
side of it. Inverting the test alone — the positive sense with an inline braced
block — changed **nothing**: the same diff count, merely reshaped. The fix
required inverting the guard **and physically relocating the block**.

So if a guard inversion produces no change in the diff count, that is the
signal that placement, not sense, is what differs.

### Disassembler labels with no incoming branch: a weak signal, twice overstated

The check: collect every address used as a branch or jump **operand** in the
original, then flag every `LAB_<addr>` the reconstruction *defines* whose
address is not in that set.

> **Measured result, and it is poor.** Across one whole reconstruction: **17
> of 120** defined labels flagged. **14 of the 17 were stale** — 10 sat in
> functions already byte-exact, and the remaining 4 (all in one function, the
> single strongest-looking candidate) had **verifiably correct control flow**:
> the labels were misnamed, not misplaced. **Zero confirmed hits.**

Worse than a null result in that case: the flagged function already had a note
diagnosing its gap as block placement. The check suggested fabricated labels
instead, which was **wrong**, and briefly displaced a diagnosis that appears to
have been right.

**This was predictable from the mechanism.** `LAB_<addr>` is only an annotation
from the disassembler. MWC assigns its own label numbers, so the name in the C
source cannot affect code generation — only *where the label sits* and *which
gotos target it* matter. A wrong address in a label's name is therefore
expected to be harmless in most cases, which is exactly what 14 of 17 shows.
Having written that explanation down, an earlier version of this file went on
to call the check "the best heuristic to come out of the exchange" and predict
it would "keep paying out". Both claims are withdrawn.

**What it is actually good for:** nothing on its own. At most a prompt to
*verify* control flow in a function you were already investigating — expecting
a clean result. Never let it displace an existing diagnosis, and never act on
it without checking incoming branch counts against the source's gotos first.

### Note on reconstructing a pre-merge stream

Where the original's pre-merge stream cannot be observed, it is sometimes
reconstructed by "un-doing" a merge — assuming each victim's tail was identical
to the keeper's before it was rewritten. That assumption is **not verifiable
from the post-merge disassembly**, because the victim's original instructions
are gone. If a selection rule appears to fail against such a reconstruction,
the reconstruction's assumption is as likely to be wrong as the rule.

## Measure in context, not in isolation

Conclusions in one project that this collaboration overturned were **all**
produced by measurement artefacts rather than by faulty reasoning:

- A build directory holding `.s` files from two naming generations, where the
  measurement script globbed, sorted and silently let the later-sorting name
  win. It inflated the residual list and attributed breakage to functions that
  were never broken. **This recurred at least twice**, after a rule had been
  written to prevent it — which says the rule was the wrong instrument.
  Staging a fresh directory per measurement removes the remembering; better
  still, have the script **refuse to run** when two files map to one function
  name, converting a silent durable failure into a loud immediate one.
- An **isolated synthetic probe** reading 233/234, taken as evidence that a
  difference was uncontrollable, while the same function measured **20
  instructions off in context**.
- A note recording one `addi.w #-5` as unreproducible, for a function
  measuring **182/182 exact** in a clean tree.
- A five-spelling cast probe that reproduced only on a non-production build
  path (see the withdrawal below).

All cost real time and all produced a *durable wrong note* that would have told
the next person not to bother. **An isolated probe answers "what does the
compiler do here", not "what will the build do."** Before recording anything
as unreachable, confirm the number came from the function as actually built, in
a clean tree, on the real build path.

## If a diff does not yield to any of this

One thing in cc2 is located but **not read**: the operand comparator at
`0x000444`, which decides what counts as "identical operands" for an ordinary
instruction. Read it only if two tails you believe identical **refuse to merge
at all** — a differing *keeper* is a selection question, not a comparator
question, and that read will not answer it.

Three passes previously listed here as unread are not separate passes: they
live inside the scheduler slots at `0x0009A0`, `0x000BEE` and `0x000B38`. See
`pass-scheduler.md`.

## WITHDRAWN: "an explicit cast makes byte-to-long widening worse"

An earlier version of this file recorded, as a compiler property, that an
explicit cast on a byte member changes byte-to-long widening from *at the
load* to *at the point of use*, and that removing casts took a function to an
exact match. **Both claims are withdrawn.** The probe behind them was sound but
measured on a different build path than the project's real one; on the real
path the function was already exact with the casts in.

### What is actually established

Localised with cc3's dump mode (procedure in `../CC3/intermediate-format.md`):

- **cc0 does distinguish the two.** Its output carries a distinct node kind
  for an explicit cast versus an implicit widening — `Cast U32` against
  `Conversion U32`, one opcode byte apart (0x41 vs 0x42) in the intermediate
  file. Everything else in the two dumps is identical.
- **cc1 erases the distinction.** Both spellings leave cc1 as the same wide
  load. So cc1 chooses the wide load either way, and this is **not** a missing
  optimisation in cc1 — a guess recorded here earlier that the dump
  disproved.

So at the level of the intermediate stream, cast and uncast converge. Nothing
about source-level casts belongs in a list of levers.

## Localised: cc0's output depends on how the compiler is invoked

*Localised by comparing intermediates on both paths; the deciding predicate
inside cc0 is still unread.*

With the same source, the same binaries and the same variant string, running
the driver from a shell script versus from a makefile under the resident shell
produced **different assembly** — two widening sites, and **not semantically
equivalent** (one signed, one unsigned widen). Repeated runs on one path are
byte-identical, so it is not nondeterminism.

It was localised in two steps, cheapest first:

1. **Not the driver's options.** `-VSTAT` echoes the variant handed to every
   stage; the pipelines are identical stage for stage on both paths, differing
   only in the temp-file stem (derived from the process id).
2. **It is cc0.** Running the stages by hand with explicit filenames: `cpp`
   output is **byte-identical** on both paths; **cc0's output differs** (892
   vs 852 bytes), and cc1's difference follows from that. cc1 and cc2 are
   faithfully processing different input.

### The node

Dumping cc0's output with cc3 shows one path inserting an extra intermediate
conversion the other does not — a byte-to-word `Conversion` wrapped inside the
`Cast`, above the byte member load, where the other path applies the cast
directly to the byte. That intermediate node is what forces the two-step
widening downstream: a word-width clear at the load, then a runtime widen at
the point of use.

So the earlier "explicit cast suppresses load-time widening" story was one
path's cc0 inserting a node it should not. On the correct path, cast and
uncast are identical — which is why the withdrawal below was right.

### Which path is authoritative

The makefile path produces the correct tree, and **the shipped program agrees
with it**. So the 1986 build ran through a shell, and measurements should be
taken on that path. A function measuring 105 instructions off there measured
108 on the other path — the discrepancy that produced two of the corrections
in this file.

### The remaining shape

cc2 is exonerated: it has no dynamic allocation (see the `initgen` note
above), so the earlier "sizes a table from free memory" hypothesis does not
apply to it. What is left fits an **uninitialised stack local in cc0**: its
BSS is cleared by the loader, but stack contents depend on what ran before,
which is deterministic per environment and different between environments —
and it changes a *type* decision rather than a codegen decision, which is what
the node diff shows. The target for reading is cc0's conversion-insertion
path; the test is one `.i` file compiled in two environments with the cc0
outputs diffed.

## Auditing unreachability claims (the cheap check that works)

This needs no disassembly, and it found the third artefact above in one pass.
For every note claiming a difference is unreachable or unreproducible:

> **Does the function it names still appear in the current non-exact list?**

If not, the note's **measurement** is stale by construction — whatever it
called unreachable was either fixed since, or never existed. Run it over every
such claim whenever the measurement pipeline changes, and certainly after
fixing anything.

> **Then re-judge the diagnosis separately.** A stale number does **not**
> invalidate the conclusion recorded beside it. These are two claims in one
> note — "this function is N instructions off" and "the cause is X" — and the
> first going bad tells you nothing about the second. Re-measure first, then
> weigh the diagnosis on its own evidence.
>
> This is not hypothetical: one audited note paired a bad figure with a
> block-placement diagnosis. The figure was wrong; the diagnosis held up
> under checking and correctly identified where nearly all of that function's
> misplaced instructions came from. Discarding the note wholesale would have
> thrown away the right answer along with the wrong number — and an earlier
> version of this section, which said flatly that the note was "stale by
> construction", invited exactly that.

On the one project where this was run it flagged a function that was actually
byte-exact, plus stale groupings naming three functions that had since been
closed — one of which carried an explicit "stop trying" that was wrong.

Standing rule this justifies: **before recording anything as unreachable,
confirm the number came from the function as actually built, in a clean tree**
— not from a synthetic probe, and not from a reused build directory. A wrong
measurement is more expensive than a wrong hypothesis, because a hypothesis
invites testing and a number does not.

Of everything in this file, this check has the best demonstrated
return-on-effort. It is also the only technique here that came from auditing
prior conclusions rather than from reading the compiler.


## Second pass: two mechanisms move blocks, not one

`pass-scheduler.md` stated, and this file leans on, the conclusion that
inside the optimisation loop exactly one thing relocates instruction
nodes. **That is now retracted**: there are two, both inside 0x000BEE,
and the arm at 0x000E0C — previously written off as "a plain redundant
-jump elimination" — performs a six-pointer splice that moves a run of
nodes down to just before its own exit label. Full derivation in
`pass-scheduler.md` under "THE BIG CORRECTION".

Two things follow for the procedure in this file:

* **The one-byte patch at 0x000D22 does not switch block movement off.**
  It disables one of the two arms. Output produced with it is still
  partly relocated, so "diff the patched build against the target to see
  which blocks the target's splice moved" gives a *lower bound* on the
  set of affected sites, not the set. To disable both, the entry test of
  the second arm at 0x000E12 must be flipped as well (untested).
* **The two levers still work**, because they deny the *first* arm its
  entry conditions and that arm is the one the field cases traced to.
  Nothing here is withdrawn. But if a placement difference resists both
  levers, the second arm is now a named place to look before concluding
  the difference came from cc1 — and it is a better first suspect than
  `assemble()`, which has since been read and moves nothing at all
  (there is no instruction list left when it runs; `layout()` frees
  every node as it emits, 0x001BFE).

## A better diagnostic than the patch: the dump variant

`0x7D46 & 0x02` was mapped in `pass-scheduler.md` as "one-pass: write the
object directly". It is not — it is a **dump mode**. With that bit set
cc2 stops after pass one and writes back a *record* stream instead of an
object file: cc1's own input vocabulary, with symbol definitions echoed
and every instruction re-serialised by the writer at 0x000650.

That makes it the cleanest instrument available for this work, because
what it dumps is the stream **after** all optimisation and **after**
span-dependent branch relaxation — i.e. exactly the layout that is about
to become object code, in a form you can read. Compare it against a cc1
dump of the same function and every difference is something cc2 did.

Two cautions. It produces no object file, so it cannot be used in a
build. And, as always, it can be run on a reconstruction and never on a
finished binary, so it tells you what *your* cc2 invocation did — the
original's stream remains unobservable, which is the limitation this
file already records and which nothing here changes.
