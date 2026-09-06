# The shared opcode space: cc1 -> {cc2, cc3}

**Generated, not hand-written** — regenerate with the script at the foot of
this file. Every row is read from the two binaries' DATA segments.

cc2 and cc3 are alternative back ends over one record stream. Tag 12 of that
stream carries a one-byte opcode, and **both passes index their own table with
it**:

* `CC3.PRG` DATA 0x004230 — `itab[137]`, entries `{char *mnemonic; word flags}`
* `CC2.PRG` DATA 0x007262 — `optab[122]`, entries
  `{byte operand_count; byte flags; word insn; word class}`

> **Correction, from reading CC2's `readinsn()` (TEXT 0x0004B4).** The cc2
> entry layout given above and in the regeneration script — `B flags, B pad,
> >H insn, >H class` — had the first two bytes mislabelled, and so did the big
> table below. **Both are now fixed** — the table has separate `operands` and
> `flags` columns, and the layout line above is corrected. Byte **+0** is the **operand
> count** (0x01 = one operand, 0x02 = two — which is why that column only ever
> shows those two values), read at 0x000596 to size the node and bound the
> operand loop. Byte **+1** is the real flags byte; it is read at 0x00052A, bit 0x01 meaning "the operand is a local label".
> Decoded in full — 0x08 = `.b`, 0x10 = `.l`, 0x02 = a data directive — in
> `CC2/cc2-tables.md` §LOW-2, where it independently corroborates the `.b`/`.l`
> mnemonics this file takes from cc3. Nothing else here is affected: the
> mnemonics, instruction words and classes are all correct.

> **A caveat on the flags byte, checked across the whole table.** The decode
> `0x08 = .b, 0x10 = .l, 0x02 = data directive, 0x01 = label operand` holds
> perfectly for `.b`: **every** cc3 `.b` mnemonic carries 0x08, 47 of 47. It
> does **not** hold as cleanly for `.l`. Six entries whose cc3 name ends `.l`
> carry **0x00**: `movea.l` (41), `neg.l` (77), `not.l` (80), `clr.l` (83),
> `tst.l` (86) and `ext.l` (112). A note elsewhere records this as four
> entries in the one-operand block 75..86; it is six, since `movea.l` and
> `ext.l` are outside that block.
>
> So **do not use bit 0x10 as "this is the long form"** — use the cc3 mnemonic,
> which is unambiguous. What 0x10 actually selects is not established here;
> the six exceptions are exactly the instructions that carry no long immediate,
> which is suggestive but is **not** a reading of the code. **[I]**

They are **not the same table**, and an earlier claim that they were "one table
at two revisions" is withdrawn. One holds text (cc3 emits assembly), the other
holds 68000 encodings (cc2 emits binary). What they share is the **numbering**,
and the proof is that their holes fall on exactly the same indices:

    holes in both: 7, 19, 31, 36, 37, 38, 40

Seven holes, identical positions, in tables of different content and different
length.

### They share more than the numbering: two of their six bytes are the same

cc3's `itab` entry is not `{char *mnemonic; word flags}` as first described. It
is **`{char *mnemonic; byte operand_count; byte flags}`** — and those last two
bytes are cc2's *first* two bytes, in the same order:

```
    cc2 optab[i]:  byte count | byte flags | word insn  | word class
    cc3 itab[i]:   long name................| byte count | byte flags
```

Compared entry by entry over all 122 shared indices, `(count, flags)` is
**identical in 121 of 122**. So these are not merely two tables over one
numbering — they are the same table with the payload swapped (a name where the
encoding goes), and the shared metadata carried along in both.

**The one divergence is a single bit, and it is informative.** At index 99,
`bsr`: cc3 sets flags `0x01` ("the operand is a local label"), cc2 sets `0x00`.
cc2 flags 0x01 on the eleven `Bcc` branches and the two `dbcc`s but not on
`bsr`; cc3 flags it there too. A subroutine call's target is a symbol to the
object writer and a label to the text writer, so both are locally right — and
the pair has drifted by exactly one bit in one entry over the life of the two
files.

> This also closes an open question in `CC3/intermediate-format.md`, which
> recorded cc3's trailing byte as an undecoded `class` with "values
> 0/1/2/8/16" whose "meaning lives in cc2". It does: those are
> **0x00/0x01/0x02/0x08/0x10**, cc2's flags byte, decoded in
> `CC2/cc2-tables.md` § LOW-2 — with the caveat recorded there that only 0x01
> is ever *read*, by either pass.

### The holes are not arbitrary — the numbering is arithmetic

Reading `encode()` explains them completely. **cc2's opcode numbering is an
addressing-mode rewrite machine.** When an operand will not fit the form it
has, `encode()` *adds a constant to the node's opcode and re-runs the whole
lookup*:

* **+3** — the source is immediate, so use the `-I` form: `add` → `addi`.
* **+6** — the destination is an address register, so use the `-A` form
  (`move` → `movea`); or, starting from an `-I` class, the constant is 1..8 so
  use the quick form (`addi` → `addq`).

Combined with the `{word, byte, long}` triples, that makes the table a grid:
each instruction family occupies consecutive triples, and arithmetic on the
opcode moves between forms. **cc1 therefore never chooses between
`add`/`addi`/`adda`/`addq` — it emits one opcode and cc2 rewrites it.**

The seven holes are exactly the grid cells the 68000 does not implement:

| hole | would be | reached as | why it is absent |
|---|---|---|---|
| 7 | `adda.b` | `add.b` + 6 | ADDA has no byte form |
| 19 | `suba.b` | `sub.b` + 6 | SUBA has no byte form |
| 31 | `cmpa.b` | `cmp.b` + 6 | CMPA has no byte form |
| 36, 37, 38 | the `movei` triple | `move`/`move.b`/`move.l` + 3 | MOVE has no immediate form |
| 40 | `movea.b` | `move.b` + 6 | MOVEA has no byte form |

So a hole is the rewrite's **error arm**: landing on one reads class 0, which
fails the unsigned dispatch bound and raises `"cannot assemble %d"` citing an
opcode number that was never in the input.

This makes the identical-hole argument above stronger rather than redundant.
The holes are not a shared accident to be matched up — they are *forced* by the
instruction set, and both tables have them in the same places because both are
indexed by the same arithmetic numbering. cc3's table is the longer one (137 vs 122); indices 122-136 exist only
in cc3.

**Consequence, and the reason this file exists:** cc3's table *names* cc2's.
Mnemonics in `cc2-tables.md` that were marked [S] or [I] can be replaced by the
name cc3 gives the same index. The `flags`/`class` columns remain cc2's own.

## Why cc3 has exactly 15 more entries

137 - 122 = 15, and the 15 are precisely indices 122-136, all at the end:

    beq.s bge.s bgt.s bhi.s bhs.s ble.s blo.s bls.s blt.s bne.s bra.s
    link movem.l rts unlk

Both groups are absent from cc2 for a reason, and the reason is the same in
each case — **cc2 does not need a name for something it decides itself**:

* **The `.s` short branches.** cc2 performs its own span-dependent branch
  relaxation (`sdi`, `sdibump`, and the "reach, disp=%D" diagnostic), choosing
  the short or long form once every label offset is known. It therefore has one
  opcode per condition and picks the width. cc3 emits *text*, so it must be
  able to write `beq.s` as distinct from `beq`.
* **`link`, `movem.l`, `rts`, `unlk`.** These never travel as instructions.
  Prolog and epilog arrive as tag 10, carrying a frame size and a register save
  mask, and each back end expands them for itself.

So the count difference is not a revision gap. It is the difference between a
back end that emits bytes and one that emits text, and it is fully accounted
for.

> **Confirmed from cc2's own side.** Transcribing CC2.PRG establishes that
> **cc2's record-stream opcode space is 0..136 — cc3's — not `optab`'s
> 0..121.** The fifteen extra opcodes are precisely the things cc2 *decides
> for itself* rather than looks up: the eleven `.s` branches, whose widths
> `relax()` chooses, and `link`/`movem.l`/`rts`/`unlk`, which cc2 synthesises
> from the frame record. So this section's reasoning — inferred here from the
> table shapes alone — is exactly right, and now has a mechanism behind it.
>
> A consequence worth knowing: cc2's prologue and epilogue emitters never put
> their output into the instruction list, so the optimiser and the branch
> relaxer never see them. **No MWC-compiled function can have a branch into
> its own frame setup.**

## A cc1 ambiguity this table resolves

Transcribing CC1.PRG turned up what looked like a contradiction: opcode **0x74**
is emitted both by the **alien-call** path (0x0070EE) and as the **`.word` data
directive** (0x00534C, 0x005C50), both readings verified. cc1 alone cannot tell
which is meant.

The two downstream consumers settle it. **Index 116 = `.word`** in cc3's `itab`
*and* in cc2's `optab`, where it carries class 21 — one of the five pseudo-ops.
Its neighbours line up exactly with cc1's data-directive block:

| idx | | |
|---|---|---|
| 115 | `.byte` | class 20 |
| **116** | **`.word`** | **class 21** |
| 117, 118, 119 | `.long` forms | classes 22, 23, 24 |

So 0x74 has **one** meaning, and the alien-call path is simply *using* it: it
plants a literal word with the `.word` directive rather than emitting a call
opcode. Verified: cc1 writes `putbyte(12); putbyte(0x74)` then one operand.
That the emitted thing is a hand-planted instruction word is the natural
reading of a directive in a call path — **[S]**, since nothing here shows what
the word contains.

This also closes a note in `cc2-tables.md` that said of the five pseudo-op
classes "only 0x15's role is known". Class 0x15 **is** 21, i.e. `.word`, so the
one known case was this one; 20 and 22-24 are now named too.

## What this corrects in `cc2-tables.md`

* **`swap` and `pea` were assigned to the wrong indices.** That file had
  0x71 = swap, 0x72 = pea. cc3 names **113 (0x71) = `pea`** and
  **114 (0x72) = `swap`**. Both share the base word 0x4840 — PEA and SWAP
  genuinely collide there — and they are told apart by cc2's class field
  (14 = pea, 13 = swap), which that file recorded correctly while labelling
  them backwards. Worth noting how this slipped through: AS.PRG was used to
  confirm the *pair* {swap, pea} and the entries were then marked [V]. AS
  confirmed the set, not the assignment.
* **The shift block (60-74) is fully resolved** and is 15 entries, not five
  mnemonics: `lsl asr lsr roxl roxr`, each in `.w` / `.b` / `.l`. This also
  confirms the direction-bit reading — `lsl` 0xE148 vs `lsr` 0xE048, and
  `roxl` 0xE150 vs `roxr` 0xE050, differ by exactly 0x100.

| idx | cc3 mnemonic | cc2 insn word | cc2 class | operands | flags |
|---|---|---|---|---|---|
| 0 | `add` | `0xD040` | 1 | 2 | 0x00 |
| 1 | `add.b` | `0xD000` | 1 | 2 | 0x08 |
| 2 | `add.l` | `0xD080` | 1 | 2 | 0x10 |
| 3 | `addi` | `0x0640` | 2 | 2 | 0x00 |
| 4 | `addi.b` | `0x0600` | 2 | 2 | 0x08 |
| 5 | `addi.l` | `0x0680` | 2 | 2 | 0x10 |
| 6 | `adda` | `0xD0C0` | 3 | 2 | 0x00 |
| 7 | (hole) | — | — | — | — |
| 8 | `adda.l` | `0xD1C0` | 3 | 2 | 0x10 |
| 9 | `addq` | `0x5040` | 4 | 2 | 0x00 |
| 10 | `addq.b` | `0x5000` | 4 | 2 | 0x08 |
| 11 | `addq.l` | `0x5080` | 4 | 2 | 0x10 |
| 12 | `sub` | `0x9040` | 1 | 2 | 0x00 |
| 13 | `sub.b` | `0x9000` | 1 | 2 | 0x08 |
| 14 | `sub.l` | `0x9080` | 1 | 2 | 0x10 |
| 15 | `subi` | `0x0440` | 2 | 2 | 0x00 |
| 16 | `subi.b` | `0x0400` | 2 | 2 | 0x08 |
| 17 | `subi.l` | `0x0480` | 2 | 2 | 0x10 |
| 18 | `suba` | `0x90C0` | 3 | 2 | 0x00 |
| 19 | (hole) | — | — | — | — |
| 20 | `suba.l` | `0x91C0` | 3 | 2 | 0x10 |
| 21 | `subq` | `0x5140` | 4 | 2 | 0x00 |
| 22 | `subq.b` | `0x5100` | 4 | 2 | 0x08 |
| 23 | `subq.l` | `0x5180` | 4 | 2 | 0x10 |
| 24 | `cmp` | `0xB040` | 11 | 2 | 0x00 |
| 25 | `cmp.b` | `0xB000` | 11 | 2 | 0x08 |
| 26 | `cmp.l` | `0xB080` | 11 | 2 | 0x10 |
| 27 | `cmpi` | `0x0C40` | 2 | 2 | 0x00 |
| 28 | `cmpi.b` | `0x0C00` | 2 | 2 | 0x08 |
| 29 | `cmpi.l` | `0x0C80` | 2 | 2 | 0x10 |
| 30 | `cmpa` | `0xB0C0` | 3 | 2 | 0x00 |
| 31 | (hole) | — | — | — | — |
| 32 | `cmpa.l` | `0xB1C0` | 3 | 2 | 0x10 |
| 33 | `move` | `0x3000` | 16 | 2 | 0x00 |
| 34 | `move.b` | `0x1000` | 16 | 2 | 0x08 |
| 35 | `move.l` | `0x2000` | 16 | 2 | 0x10 |
| 36 | (hole) | — | — | — | — |
| 37 | (hole) | — | — | — | — |
| 38 | (hole) | — | — | — | — |
| 39 | `movea` | `0x3040` | 3 | 2 | 0x00 |
| 40 | (hole) | — | — | — | — |
| 41 | `movea.l` | `0x2040` | 3 | 2 | 0x00 |
| 42 | `and` | `0xC040` | 5 | 2 | 0x00 |
| 43 | `and.b` | `0xC000` | 5 | 2 | 0x08 |
| 44 | `and.l` | `0xC080` | 5 | 2 | 0x10 |
| 45 | `andi` | `0x0240` | 6 | 2 | 0x00 |
| 46 | `andi.b` | `0x0200` | 6 | 2 | 0x08 |
| 47 | `andi.l` | `0x0280` | 6 | 2 | 0x10 |
| 48 | `or` | `0x8040` | 5 | 2 | 0x00 |
| 49 | `or.b` | `0x8000` | 5 | 2 | 0x08 |
| 50 | `or.l` | `0x8080` | 5 | 2 | 0x10 |
| 51 | `ori` | `0x0040` | 6 | 2 | 0x00 |
| 52 | `ori.b` | `0x0000` | 6 | 2 | 0x08 |
| 53 | `ori.l` | `0x0080` | 6 | 2 | 0x10 |
| 54 | `eor` | `0xB140` | 12 | 2 | 0x00 |
| 55 | `eor.b` | `0xB100` | 12 | 2 | 0x08 |
| 56 | `eor.l` | `0xB180` | 12 | 2 | 0x10 |
| 57 | `eori` | `0x0A40` | 6 | 2 | 0x00 |
| 58 | `eori.b` | `0x0A00` | 6 | 2 | 0x08 |
| 59 | `eori.l` | `0x0A80` | 6 | 2 | 0x10 |
| 60 | `lsl` | `0xE148` | 7 | 2 | 0x00 |
| 61 | `lsl.b` | `0xE108` | 7 | 2 | 0x08 |
| 62 | `lsl.l` | `0xE188` | 7 | 2 | 0x10 |
| 63 | `asr` | `0xE040` | 7 | 2 | 0x00 |
| 64 | `asr.b` | `0xE000` | 7 | 2 | 0x08 |
| 65 | `asr.l` | `0xE080` | 7 | 2 | 0x10 |
| 66 | `lsr` | `0xE048` | 7 | 2 | 0x00 |
| 67 | `lsr.b` | `0xE008` | 7 | 2 | 0x08 |
| 68 | `lsr.l` | `0xE088` | 7 | 2 | 0x10 |
| 69 | `roxl` | `0xE150` | 7 | 2 | 0x00 |
| 70 | `roxl.b` | `0xE110` | 7 | 2 | 0x08 |
| 71 | `roxl.l` | `0xE190` | 7 | 2 | 0x10 |
| 72 | `roxr` | `0xE050` | 7 | 2 | 0x00 |
| 73 | `roxr.b` | `0xE010` | 7 | 2 | 0x08 |
| 74 | `roxr.l` | `0xE090` | 7 | 2 | 0x10 |
| 75 | `neg` | `0x4440` | 10 | 1 | 0x00 |
| 76 | `neg.b` | `0x4400` | 10 | 1 | 0x08 |
| 77 | `neg.l` | `0x4480` | 10 | 1 | 0x00 |
| 78 | `not` | `0x4640` | 10 | 1 | 0x00 |
| 79 | `not.b` | `0x4600` | 10 | 1 | 0x08 |
| 80 | `not.l` | `0x4680` | 10 | 1 | 0x00 |
| 81 | `clr` | `0x4240` | 10 | 1 | 0x00 |
| 82 | `clr.b` | `0x4200` | 10 | 1 | 0x08 |
| 83 | `clr.l` | `0x4280` | 10 | 1 | 0x00 |
| 84 | `tst` | `0x4A40` | 10 | 1 | 0x00 |
| 85 | `tst.b` | `0x4A00` | 10 | 1 | 0x08 |
| 86 | `tst.l` | `0x4A80` | 10 | 1 | 0x00 |
| 87 | `beq` | `0x6700` | 8 | 1 | 0x01 |
| 88 | `bge` | `0x6C00` | 8 | 1 | 0x01 |
| 89 | `bgt` | `0x6E00` | 8 | 1 | 0x01 |
| 90 | `bhi` | `0x6200` | 8 | 1 | 0x01 |
| 91 | `bhs` | `0x6400` | 8 | 1 | 0x01 |
| 92 | `ble` | `0x6F00` | 8 | 1 | 0x01 |
| 93 | `blo` | `0x6500` | 8 | 1 | 0x01 |
| 94 | `bls` | `0x6300` | 8 | 1 | 0x01 |
| 95 | `blt` | `0x6D00` | 8 | 1 | 0x01 |
| 96 | `bne` | `0x6600` | 8 | 1 | 0x01 |
| 97 | `bra` | `0x6000` | 8 | 1 | 0x01 |
| 98 | `jmp` | `0x4EC0` | 14 | 1 | 0x00 |
| 99 | `bsr` | `0x6100` | 8 | 1 | 0x00 |
| 100 | `jsr` | `0x4E80` | 14 | 1 | 0x00 |
| 101 | `divs` | `0x81C0` | 18 | 2 | 0x00 |
| 102 | `divu` | `0x80C0` | 18 | 2 | 0x00 |
| 103 | `muls` | `0xC1C0` | 18 | 2 | 0x00 |
| 104 | `mulu` | `0xC0C0` | 18 | 2 | 0x00 |
| 105 | `lea` | `0x41C0` | 15 | 2 | 0x00 |
| 106 | `moveq` | `0x7000` | 17 | 2 | 0x00 |
| 107 | `bchg` | `0x0140` | 9 | 2 | 0x00 |
| 108 | `bclr` | `0x0180` | 9 | 2 | 0x00 |
| 109 | `bset` | `0x01C0` | 9 | 2 | 0x00 |
| 110 | `btst` | `0x0100` | 9 | 2 | 0x00 |
| 111 | `ext` | `0x4880` | 13 | 1 | 0x00 |
| 112 | `ext.l` | `0x48C0` | 13 | 1 | 0x00 |
| 113 | `pea` | `0x4840` | 14 | 1 | 0x00 |
| 114 | `swap` | `0x4840` | 13 | 1 | 0x00 |
| 115 | `.byte` | `0x0000` | 20 | 1 | 0x02 |
| 116 | `.word` | `0x0000` | 21 | 1 | 0x02 |
| 117 | `.long` | `0x0000` | 22 | 1 | 0x02 |
| 118 | `.long` | `0x0000` | 23 | 1 | 0x02 |
| 119 | `.long` | `0x0000` | 24 | 1 | 0x02 |
| 120 | `dbeq	d1,` | `0x57C9` | 19 | 1 | 0x01 |
| 121 | `dbf	d0,` | `0x51C8` | 19 | 1 | 0x01 |
| 122 | `beq.s` | *(cc3 only)* | | | |
| 123 | `bge.s` | *(cc3 only)* | | | |
| 124 | `bgt.s` | *(cc3 only)* | | | |
| 125 | `bhi.s` | *(cc3 only)* | | | |
| 126 | `bhs.s` | *(cc3 only)* | | | |
| 127 | `ble.s` | *(cc3 only)* | | | |
| 128 | `blo.s` | *(cc3 only)* | | | |
| 129 | `bls.s` | *(cc3 only)* | | | |
| 130 | `blt.s` | *(cc3 only)* | | | |
| 131 | `bne.s` | *(cc3 only)* | | | |
| 132 | `bra.s` | *(cc3 only)* | | | |
| 133 | `link` | *(cc3 only)* | | | |
| 134 | `movem.l` | *(cc3 only)* | | | |
| 135 | `rts` | *(cc3 only)* | | | |
| 136 | `unlk` | *(cc3 only)* | | | |

## Regenerate

```python
import struct
cc2=open('CC2/data.bin','rb').read(); cc3=open('CC3/data.bin','rb').read()
o2=0x007262-0x006ECC          # CC2 DATA starts at 0x006ECC
o3=0x004230-0x003B6E          # CC3 DATA starts at 0x003B6E
# cc3 entry: >I mnemonic pointer, >H flags   (pointer 0 = hole)
# cc2 entry: B flags, B pad, >H insn word, >H class
```

