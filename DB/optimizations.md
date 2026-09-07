# db optimises nothing — it is the toolchain's independent reader

Read out of `DB.PRG`. Completing the series for all ten binaries; `db` is not
a compiler pass and transforms no code at all.

It is in the series because of what it *is*: a **second, independently
written reader of the object format cc2 writes**, built in the same company
in the same year from the same header file. That makes it the single most
valuable cross-check in this project, and it is where "read both sides of any
format" (GUIDE.md, section 5a) paid off most.

## What db settled about the rest of the toolchain

- **The format db READS is field-for-field the format cc2 WRITES**: magic
  0x0107, 48-byte header, 22-byte symbol records, segment codes 0..5 with
  0x0A for absolute, and the middle-endian 32-bit convention (high half
  first, each half byte-swapped). Verified numerically against a real
  object, `disk1/CRTS0.O`.
- **The relocation record is 5 or 7 bytes** — byte type, long address,
  optional word symbol index — **not the 6 or 8** that `cc2-tables.md` and
  `cc2.c` had documented, both marked `[V]`. `db` plus `as` plus `CRTS0.O`
  caught an error three ways that no amount of re-reading cc2 alone had.
- **`size[]` index semantics**: indices 1 and 6 are in-file sections ahead of
  the symbol table (db adds them); 2 and 5 are not; 7 is the symbol table
  and 8 the relocation area after it. `db.c` line 539 is the test:
  `if (i < 7 && i != 2 && i != 5)`.
- **The MWC ABI is NOT in db's frame walker.** It is confirmed instead by
  `disk1/SETRTE.S`, which saves exactly a0, a1, a2, d0, d1, d2 and calls them
  "the unsafe registers". A frame walker was the obvious place to look and it
  is the wrong one.

## An important negative: db's tables are not cc2's

**db's disassembler tables are UNRELATED to cc2's `optab` and cc3's `itab`.**
Those two are one table at two revisions — same 6-byte stride, same
word/byte/long grouping, same holes, both indexed by the opcode byte in cc1's
record stream. db's is an **8-byte match/mask table keyed on the real 68000
instruction word**, alphabetically ordered, with no holes, covering
instructions cc2 can never emit.

Same company, same year, no shared source. **Do not cross-import between
them** — the temptation is strong because both are 68000 opcode tables in the
same product, and they answer different questions.

## What db's existence tells you about the debug format

db is a **source-less** debugger in the adb/sdb tradition: a line of the form
`<expression> <command-letter> <format-string>` over a running child, a core
file, or a static object. It resolves symbols; it does not display source.

So **nothing in this toolchain consumes source-level debug information.**
cc1 and cc2 emit debug records, `ld` carries a DEBUG area, and no shipped
tool reads their contents. That has a consequence for reconstruction: the
DEBUG segment's *format* is exercised only by the writer, so a claim about
its content has no second reader to check it against — the one place in this
project where the two-sided technique is unavailable.

Related open question, still open: **header index 6's name.** cc2's table
calls it DEBUG; `as`'s section directives at 0x0065D3 are
`.shri .prvi .bssi .shrd .prvd .bssd .strn .symt`, which names it `.strn`
(and `as` gives `.strn` segment number 4, shared). The two agree everywhere
*except* that name, and index 6 is zero in every cc2-produced object, so
nothing in this tree can settle it. See `CC2/cc2-tables.md` around line 419.
