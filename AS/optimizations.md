# as performs no optimisation — and specifically, no branch relaxation

Read out of `AS.PRG`. Part of the optimisation series; see `CPP/`, `CC0/`,
`CC1/`, `CC2/`, `CC3/`, and `LD/`, `AR/`.

## The negative result that matters

**There is NO span-dependent branch relaxation.** Handler 0x001342 assembles
a `bra`/`bcc` as a **16-bit displacement always**, and a `.s` form as an
**8-bit displacement always**, diagnosing out-of-range rather than growing
the instruction.

This is worth stating loudly because it is the natural place to look for the
compiler's branch sizes, and it is the wrong place. **cc2 has a
span-dependent pass (`layout()`, 0x001B14); `as` does not.** A `bra.w` in MWC
output where a `bra.s` would reach was chosen by cc2, or written that way by
whoever wrote the assembly — never widened or narrowed here.

Nothing else in `as` rewrites, reorders, combines or deletes an instruction
either. All 65 of its own functions have real bodies in `as.c` and none does.

## So why three passes?

Not to shrink anything. `main` loops `pass = 0,1,2`:

| pass | does |
|---|---|
| 0 | parse everything, create symbols, accumulate each area's length. **Sizes are final at the end of this pass, because nothing is span-dependent.** |
| 1 | parse again with all symbols defined, so forward references resolve; symbol values are rewritten |
| — | between 1 and 2, `layout()` (0x002C3E) assigns every area a base address in one flat space and folds those bases into every relocatable symbol and local label; then `symout()` writes the object symbol table |
| 2 | parse a third time, emit code, relocation records and the listing, **checking that every definition lands where pass 1 said it would** — failure is `'p'`, phase error |

The three passes exist to **resolve forward references and order the areas**.
The phase-error check in pass 2 is only meaningful *because* sizes cannot
change: in an assembler that relaxed branches, a definition legitimately
moves between passes.

## The structural idea worth carrying away

**`as` has no opcode table.** Mnemonics, size suffixes, directives, register
names and the location counter `.` are all ordinary entries of the *symbol
table*, statically initialised in DATA and chained into the same 64-bucket
hash as user labels by `initsym()`. **Recognising an opcode and looking up a
label are literally the same call.** A mnemonic's symbol value is its base
68000 instruction word; its `s_type` is the encoder group that knows how to
assemble it.

Carried one step further: the location counter and the current section are
not separate variables. They are the value and area fields of `symtab[0]`,
the `.` entry, at DATA 0x0066E2 and 0x0066EA. **Assigning to `.` and emitting
a byte write the same long** — spelled `DOT.s_value` / `DOT.s_area` in
`as.c`.

A consequence for anyone reading `as` source: a user label named after a
mnemonic collides with it in one hash chain, and the error is `'m'`, symbol
redefined.
