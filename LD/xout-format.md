# The `l.out` object / `x.out` link format, as LD.PRG writes and reads it

Written in answer to a specific question: *which longwords in a linked image
hold 32-bit absolute addresses*, so an `x.out` can be converted to a GEMDOS
`0x601a` PRG.

Everything below is read out of LD.PRG's own code (fully reconstructed —
`ld.c`, `ld-tables.md`) and cross-checked against CC2.PRG's writer and AS.PRG's
and DB.PRG's readers. **Confidence is high but the history matters:** the
relocation record was documented in this project as "6 or 8 bytes with a word
type" for a long time and that was **wrong**. Three independent readings
corrected it. If you find something here that does not close to the byte,
trust your file over this document and say so.

---

## 1. Byte order

Longs are stored as **two 16-bit words, high word first, each word
little-endian**:

```
    on disk   b0 b1 b2 b3
    value     ((b1<<8|b0) << 16) | (b3<<8|b2)
```

Equivalently: swap the bytes within each 16-bit half, leave the halves in
order. This is PDP-11 order; the format was designed there and ported by
bolting swappers on. Words are plain little-endian.

> **It does not apply everywhere in this toolchain.** Object files (`.o`),
> linker output (`x.out`) and archives (`.a`) use it. The compiler's
> *pass-to-pass* stream (`.0`, `.1`) is plain big-endian with no swapper at
> all. Do not carry the swap across.

## 2. Header — `hdrlen` bytes, normally 0x30

| off | size | field |
|---|---|---|
| +0x00 | word | magic, `0x0107` |
| +0x02 | word | flags; bit `0x10` = 32-bit |
| +0x04 | word | machine; **10 = M_68000** (per the shipped `MTYPE.H`) |
| +0x06 | word | **`hdrlen`** — the header's own length |
| +0x08 | long × 9 | `size[0..8]`, one per segment |
| +0x2C | long | entry point |

**Read `hdrlen`; do not assume 0x30.** LD does not — `symoffset()` starts from
`hdrlen - 0x30`. A file whose header is longer shifts every section after it,
and the symptom is a small fixed number of unaccounted trailing bytes.

### The nine segments

Named by LD's own segment-name table (DATA 0x005F84, a NULL-terminated
`char *[]` of exactly nine):

| # | name | off | file-resident? |
|---|---|---|---|
| 0 | SHRI | +0x08 | yes — text |
| 1 | PRVI | +0x0C | yes |
| 2 | BSSI | +0x10 | **no** |
| 3 | SHRD | +0x14 | yes |
| 4 | PRVD | +0x18 | yes — data |
| 5 | BSSD | +0x1C | **no** — bss |
| 6 | DEBUG | +0x20 | **yes** |
| 7 | SYM | +0x24 | yes — symbol table |
| 8 | REL | +0x28 | yes — relocations |

AS.PRG's eight assembler directives line up against 0..7 as
`.shri .prvi .bssi .shrd .prvd .bssd .strn .symt` — the two tools agree on
every position and differ only in what they *call* index 6.

## 3. Where the sections start

This is `symoffset()` (LD 0x00184E), behaviourally verbatim:

```
    symtab_offset = hdrlen + SUM( size[i] for i in {0, 1, 3, 4, 6} )
    reloc_offset  = symtab_offset + size[7]
    end_of_file   = reloc_offset  + size[8]
```

Note what is summed: **BSSI (2) and BSSD (5) are skipped** — they occupy no
file space. **DEBUG (6) is counted.** It is zero in small test links and can be
large in a real one, which makes it the usual explanation for a big block of
"unaccounted" bytes.

## 4. Symbol record — 22 bytes

```
    char  name[16]        NUL-padded, silently truncated at 16
    word  type            0x10 | (relocatable ? segcode[seg] : 0x0A)
    long  value           middle-endian, segment base folded in
```

## 5. Relocation record — **5 or 7 bytes**

```
    byte  type
    long  address being patched          middle-endian
    word  symbol index                   ONLY when (type & 0x0F) == 7
```

**The class nibble is the discriminator for the record width.** There is no
other variable-length form.

### The type byte: two independent fields and one flag

LD dispatches twice on the same byte.

**Size** — `type & 0xE0`, table at DATA 0x005A70 (4 entries, 3 real):

| value | item |
|---|---|
| 0x00 | byte |
| 0x20 | word |
| 0x40 | long |

`0x60`, `0x80`, `0xA0`, `0xC0`, `0xE0` are **rejected** — "bad relocation
opcode %03o".

**Class** — `type & 0x0F`, 10-entry jump table at DATA 0x005A48, dispatch at
0x001C00 with `andi.w #$f` then `cmpi.w #$9 / bhi` (this is where the `%03o`
diagnostic comes from):

| class | handler | meaning |
|---|---|---|
| 0–5 | 0x001DC8 | segment-relative: `value += area[c].base − file->area[c].base` |
| **6** | 0x001E42 | **invalid** (DEBUG) |
| **7** | 0x001C60 | **external — a 2-byte symbol index follows the address** |
| **8** | 0x001E42 | **invalid** (REL) |
| 9 | 0x001DF0 | absolute — no adjustment |

**Flag** — `0x10` is the only remaining bit: **pc-relative**.

So a type byte decomposes as `size(0xE0) | pcrel(0x10) | class(0x0F)`. Classes
6 and 8 are not a record form you are missing; hitting one means you have lost
sync.

## 6. Which records matter for a GEMDOS PRG

GEMDOS applies one load delta to the whole image, so you want exactly the
longwords holding 32-bit absolute addresses:

```
    keep  if (type & 0xE0) == 0x40        /* a long item          */
          && (type & 0x10) == 0           /* not pc-relative      */
```

* Byte and word items cannot hold a 32-bit address.
* Pc-relative items need no patching under a uniform delta — the displacement
  between two points in the image does not change.
* Classes 0–5 and 9 are addresses in the loaded image. **Class 7 in a
  fully-resolved link means something did not resolve** — investigate rather
  than drop it.

## 7. A known-good worked example, with both record forms

`disk1/CRTS0.O` from the distribution disk. **614 bytes, closes exactly**, and
unlike a trivially self-contained test it contains *both* record widths — 9
seven-byte and 1 five-byte. Point your parser at this first.

```
file size 614
magic 0x0107   flag 0x0010   mach 10   hdrlen 0x30
size[0..8] = [272, 0, 0, 0, 6, 0, 0, 220, 68]     entry = 0

symtab at 326 (0x146), 220 bytes = 10 symbols
reloc  at 546 (0x222), 68 bytes
end    at 614  ==  file size                       EXACT

symbols: main_ errno_ _stksize_ _cmdname_ exit_ dup2_
         environ_ dup_ _iovector_ _start_

relocations (10 records, consuming exactly 68 bytes):
   0x47  class 7  long  addr 0x000048   symidx 8      7 bytes
   0x47  class 7  long  addr 0x00006a   symidx 3      7
   0x47  class 7  long  addr 0x00009c   symidx 2      7
   0x47  class 7  long  addr 0x0000a2   symidx 2      7
   0x44  class 4  long  addr 0x0000b0                 5
   0x47  class 7  long  addr 0x0000dc   symidx 7      7
   0x47  class 7  long  addr 0x0000e8   symidx 7      7
   0x47  class 7  long  addr 0x0000f0   symidx 5      7
   0x47  class 7  long  addr 0x0000fa   symidx 0      7
   0x47  class 7  long  addr 0x000106   symidx 4      7
                                        9*7 + 1*5  =  68
```

If your reader reproduces that table and lands on 614, the layout above is
implemented correctly.

## 8. Two notes on invocation

* **`-r -d`** is what emits relocations *and* allocates commons. `-r` alone
  leaves commons unallocated; `-d` is the usual "allocate commons even in a
  relocatable link".
* **`-R <base>` is not a no-op.** LD parses it through
  `getaddr(relocbase, "relocation base")` and it sets the output base address.
  Byte-identical output from a link with and without it means the value matched
  the default, not that the flag is ignored. Worth knowing before relying on it
  being inert.

---

## 9. There is no trailer. Class 7 records are 7 bytes.

A second worked example, because it is the smallest case that contains **one
record of each width** and it is easy to misread.

Given a 166-byte object `T.O` declaring 12 relocation bytes:

```
    44 00 00 06 00      47 00 00 0a 00      01 00
```

**The tempting reading — three objects, two 5-byte records plus a 2-byte
trailer — is wrong.** There is no trailer in this format. The correct parse is
two records, and the class nibble tells you the width:

```
    type 0x44   class 4 (PRVD)      addr    5 bytes
    type 0x47   class 7 (EXTERNAL)  addr  + word symbol index   7 bytes
                                                            5 + 7 = 12
```

`01 00` is the **symbol index** of the second record — symbol 1, little-endian.
It consumes the declared size exactly, with nothing left over and nothing
invented.

**Class 7 is `external`, not "bss/common".** That distinction is the whole
reason the wider record exists. A segment-relative class (0–5) needs no symbol:
the addend at the patch site *is* the offset within that segment, so the linker
only has to add the segment's new base. An **external** reference cannot work
that way — the addend cannot say *which* external — so a symbol index is
carried. A `common` is an external until the linker allocates it, which is
exactly why a reference to one gets class 7 and a 7-byte record.

### Two consequences

**A mixed relocation section does not divide by 5.** If `(size − 2) / 5` is not
an integer, that is not evidence of a trailer or a corrupt field — it is
evidence that some records are 7 bytes. Count by parsing, never by dividing.

**Nothing about this changes with linking.** A `-r` link and an unlinked object
use the same two forms. Reading an unlinked object is an excellent way to see
the format cheaply — it just does not remove the 7-byte case, because
unresolved externals are precisely what produces it.

### Independent confirmation from a shipped file

`disk1/CRTS0.O`, parsed in §7 above, is 90% class-7 records:

```
    9 records of type 0x47   x 7 bytes  = 63
    1 record  of type 0x44   x 5 bytes  =  5
                                     total 68  = the declared size, exact
```

If the 7-byte form did not exist, that file would not close.

---

## 10. The unsized tail: `l.out` is longer than its header describes

A linked `l.out` can carry trailing bytes that **no header field accounts
for**, and the amount scales with the link. They are not a section. They are
pre-grow slack, and the mechanism is exact.

### Why it happens

`main()` computes the output size and pre-grows the file **before pass 2 runs**:

```c
size = filesize(area);      /* sums every area's length          */
ofp  = mkoutput(size);      /* fextend_() grows l.out to `size'  */
```

At that moment `area[SEG_REL].a_len` is the sum of the *input objects'*
relocation sections — which count every external record at its full **7
bytes**. Pass 2 then resolves those references and rewrites each one as a
**5-byte** segment-relative record, decrementing the declared size as it goes
(LD 0x001DC0):

```c
/* resolved: rewrite as a segment-relative record, 5 bytes, and shrink
 * the header's relocation size by the two the symbol index no longer
 * occupies */
putb((type & 0xFFF0) | (s->s_type & 0x0F), relout, &area[SEG_REL]);
putlew(...); putlew(...);
area[SEG_REL].a_len -= 2;
```

So the file was grown for 7-byte records and written with 5-byte ones. **The
excess is exactly 2 bytes per resolved external reference**, and nothing ever
overwrites it.

### What the bytes are

`mkoutput`'s `fextend_()` fills from an **uninitialised 512-byte stack
buffer**, written repeatedly. Hence the observed signature: mostly zero,
with repeating runs of plausible-looking big-endian longs — LD's own stack
residue, not data.

### Consequences

* **The header is right.** The declared relocation size matches what was
  written, because `a_len` was decremented in step. Every record in a
  completed `-r -d` link is 5 bytes, and `size[8]` divides by 5 exactly.
* **The file is simply longer than the header describes.** Truncate at
  `reloc_offset + size[8]` and ignore the rest.
* **It is a parity check.** The excess is `2 x resolved_externals`, so it is
  always **even**, and dividing it by two gives the number of external
  references the link resolved. A small link showing 16 bytes resolved 8.
* **Unlinked objects do not have it** — no pre-grow over-estimate, because
  nothing has been rewritten yet. Which is also why an unlinked object is
  where you see the 7-byte form (§9) and a linked image is where you do not.

### Verified by controlled experiment

The mechanism above was read out of LD. It has since been **tested** by linking
the same object twice, once where nothing can resolve and once where something
can (`ld -r` under emulation, real 1.0.4 toolchain):

| link | input class-7 | output class-7 | resolved | tail | 2 x resolved |
|---|---|---|---|---|---|
| `factor.o` alone, no libraries | 46 | **46** | 0 | **0** | 0 |
| `factor.o` + `atod.o` | 46 + 14 = 60 | **55** | **5** | **10** | 10 |

Both exact. With nothing to resolve the file closes precisely on its declared
end and every 7-byte record survives; with five references resolved the tail is
exactly ten bytes. The five-byte counts track it from the other side too —
18 in, 23 out, i.e. the five rewritten records.

On a full 17-module link the same arithmetic gives a 458-byte tail for 229
resolved externals.

**The tail identifies itself, and the fingerprints are unambiguous.** It is
one 512-byte block repeated — verified on a 12,540-byte sample where the
period-512 autocorrelation came back **1.000**, with 24 byte-identical blocks
and a remainder equal to the block's own prefix. Inside that block:

| fragment | what it is |
|---|---|
| **0xFF5D** | the `ar` archive magic LD matched when it opened the library |
| **0x0107** | an object header LD stamped |
| **`strcmp_`** | a **symbol name**, trailing underscore and all |

That last one settles it past argument. It is LD's working data — the magic it
matched, a header it wrote, and a name it was looking up — left in the
uninitialised stack buffer `fextend_()` copies from. In the link where it was
observed, `strcmp_` was specifically a symbol LD had to resolve a collision
over (a local object defined it *and* the archive carried a `strcmp` member),
so it is exactly the kind of thing that would have been live on LD's stack.

None of it is the linked program's data in any sense. **Truncate at
`reloc_offset + size[8]`.**

> If you ever *emit* an `l.out` rather than only read one, do not reproduce
> this: the tail is a bug — a pre-grow computed before the rewrite that shrinks
> the data.

> This closes a real puzzle rather than an artefact: the tail is the *same
> phenomenon* as the `-2` adjustment cited in §5 as evidence for the 5/7-byte
> record. The record widths, the header's correctness, and the unsized tail are
> three faces of one mechanism.

---

## 11. Which archive members LD pulls

Needed by anyone simulating a link. The rule is **not** "the member defines a
symbol that appears in the final table" — it is **"the member defines a symbol
that is undefined at the moment the entry is examined"**, plus two conditions
that are easy to miss.

### The test

`findundef()` (LD 0x0018xx) is the whole selection criterion:

```c
if (s->s_type == T_UNDEF && s->s_value == 0 && strncmp_(s->s_name, name, 16) == 0)
```

**Note `s_value == 0`.** A **common** has type `T_UNDEF` but carries its size
in `s_value`, so **a common never pulls a member.** Treating commons as
undefined over-includes.

In the sequential path a candidate symbol must also be a *definition* —
`(ls_type & S_EXT) && ls_type != T_UNDEF` — so a member's own undefined
symbols never trigger a pull, and `armember()` stops at the first match
(`return 1`), pulling each member at most once per scan.

### The algorithm

1. Undefined set = type `T_UNDEF` **and** value 0. Commons excluded.
2. `-u name` adds an artificial undefined (`adduflag`). This is how `-f` drags
   in the float formatter: the driver passes `-u _dtoa_`.
3. For each archive in **command-line order**:
   * **ranlib path**, taken when the first member is `ranlib.sym` *and*
     `ar_date + 150 >= archive st_mtime`: walk the index in **directory
     order**, stride 20 from file offset 0x1E; member offset is
     `swabl(ran_off) + first`, where `first = 2 + 28 + sizeof(ranlib.sym)`.
   * **sequential path** otherwise: walk members in **archive order**.
   * Repeat the whole scan `while (nundef != 0 && added)` — a fixpoint loop.
4. **Order matters at every level.** A member whose defined symbol was already
   satisfied by an earlier object or member is never pulled, even though its
   name is in the final table. A member pulled late can create new undefineds
   that pull a member *earlier* in the directory on a later pass.

### "outdated ranlib" silently changes the algorithm

```c
if (ah.ar_date + 0x96 < st_mtime) { filerr(name, "outdated ranlib"); goto sequential; }
```

150 seconds. Past that it **falls back to the sequential scan**, which visits
members in archive order rather than directory order and can therefore pull a
**different set**.

This is easy to trigger by accident: simply *copying* the archives resets their
mtimes. Every test link in `../emulation/` printed it for both `libm.a` and
`libc.a` for exactly that reason, so those links took the sequential path. If
you are simulating member selection, check whether the real link printed the
warning before assuming the ranlib order applies.
