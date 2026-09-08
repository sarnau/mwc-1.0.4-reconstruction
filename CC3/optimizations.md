# cc3 performs no optimisation

Read out of `CC3.PRG`. Fourth of four; the short one, and the answer is a
negative result worth stating plainly rather than an inventory.

cc3 is the **assembly-text emitter**, an alternative back end to cc2 over the
same record stream. It reads tagged binary records and writes Mark Williams
`as` source. It changes nothing about the code it is given.

**Evidence.** All 35 of cc3's own functions (0x000110..0x00181F) are
transcribed in `cc3.c`, and none of them rewrites, deletes, reorders,
combines or re-sizes an instruction. There is no folding, no peephole, no
merging, no dead-code pass, no branch-size selection — a search of `cc3.c`
for that entire vocabulary returns nothing, and the transcription is
complete, so the absence is a fact about the binary rather than a gap in the
reading.

The division is clean:

| | cc2 | cc3 |
|---|---|---|
| output | linkable object | `as` source text |
| optimises | ten counters' worth (eight live) | **nothing** |
| branch sizes | chosen in `layout()` | left to `as` |
| unlowered trees | cannot occur — cc1 lowered them | **printed as a debug dump** |

## What it does instead, and why you want it

Two kinds of record arrive in that stream:

- **Machine-level records** — tag 12 is a whole 68000 instruction (an opcode
  index into a 137-entry table plus operands in 68000 effective-address
  encoding), tag 10 a frame size and register mask, tag 23 a section change,
  tags 6/20 storage and alignment. These are what cc3 is *for*: it turns them
  into `.globl`, `move.l`, `.comm`, `.even`.
- **Front-end records** — tags 14, 15, 16, 18, 21, 22 carry an **unlowered
  expression tree**. cc3 cannot generate code for one, so it prints it as an
  indented debug dump between two 64-column rules — and does so
  **unconditionally, ignoring the emit flag**.

That last behaviour is what makes cc3 the project's viewer for **whatever
record stream it is handed**. Two cautions, both learned the hard way:

* **Under `cc -S` that stream is cc2's output, not cc1's.** The driver runs
  cc2 in dump mode (`D23402000000` — `vflags1 & 0x02` at 0x7D46 is `F_ONEPASS`,
  "dump") and cc3 prints the result, *after* the peephole fixpoint, `relax()`
  and `encode()`'s in-place `+3`/`+6` opcode rewrites. cc3 itself rewrites
  nothing — `doinstr()` prints `itab[opcode].i_name` verbatim — so an `addq`
  or `cmpi` in `.s` output was cc2's doing. See `CC1/optimizations.md` §4j.
* **To see cc1's output** — cc2's *input* — run cc3 directly on cc1's file,
  as the Bard's Tale session did (`cpp/cc0/cc1/cc3`, variant `D23400000000`).
  That is the stream every measurement in `CC2/relocating-arms.md` was taken
  on.

*(An earlier version of this file said cc3 was "the viewer for cc1's output";
that is true only on the direct route.)*

## The one variant bit that matters

    vflags[] at BSS 0x0000514A, filled by setvariant()
      vflags[1] & 0x40   (variant chars 2-3)  quiet: report() says nothing
      vflags[2] & 0x02   (variant chars 4-5)  F_EMIT

**`F_EMIT` set → emit assembly. `F_EMIT` clear → dump the record stream.**

The driver passes cc3 `D23402000000`, whose chars 4-5 are `02`, so the emit
bit is set and you get assembly. Clear it and cc3 becomes a stream viewer:

| variant | cc3 behaviour |
|---|---|
| `D23402000000` | emit `as` source (what `cc -S` does) |
| `D23400000000` | **dump the record stream** |

Note the trap: `D23400000000` is the default variant string cpp, cc0, cc1 and
cc2 all receive. Hand cc3 the same string the other passes get and it dumps
instead of assembling.

## Two deliberate warnings in the reconstruction

Not optimisations, but they belong with any reading of this pass:

- **`%D`** is Mark Williams `printf`'s long conversion (see `_doprnt` at
  0x001AF2). It is not gcc's, so gcc reads it as `%d` plus a stray `D`. The
  literal is kept.
- **`exprnode()` really does `sprintf()` through an uninitialised pointer**
  on its out-of-range branch. That is the binary's behaviour, not a
  transcription slip.
