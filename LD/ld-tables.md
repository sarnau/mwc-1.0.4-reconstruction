# LD.PRG — static tables, file formats, and what is not reconstructed

The Mark Williams C 1.0.4 linker for the Atari ST.

Every table below was located by reading the code that indexes it — the
dispatch site, the bound check, the index expression — never by scanning
DATA for plausible-looking runs. Confidence is marked per claim:

* **[V]** read instruction by instruction
* **[S]** control flow verified, code paraphrased
* **[I]** inferred and *not* read

Segment layout, from the GEMDOS header **[V]**:

| Segment | Range | Size |
|---|---|---|
| TEXT | 0x000000–0x005A20 | 23,072 |
| DATA | 0x005A20–0x006718 | 3,320 |
| BSS | 0x006718–0x006A88 | 880 |

File offset = 28 + address. No symbol table; every name in `ld.c` is mine.

Build stamp, DATA 0x005B84 **[V]**:

    #:-);-)8-)/usr/src/cmd/nld/ld/1986/6/17/22/51#(-8(-;(-:

**Libc boundary: 0x00311C.** 135 call targets; 54 below 0x00311C are the
linker (the last is `vtop` at 0x0030C6), 81 at or above are the statically
linked Mark Williams libc. Linker 12,572 bytes, libc 10,500 bytes.

---

## 1. Option table — DATA 0x005A88

* **Entry size** 6 bytes: `word key; long handler`.
* **Entries** 18 — 17 options plus a sentinel.
* **Dispatch site** 0x002934–0x00294A **[V]**:

```
002934  movea.l   #$5a88, a0
00293A  move.w    #$11, d1        ; 17 -> dbeq runs 18 comparisons
00293E  bra.b     $2942
002940  addq.w    #$4, a0         ; skip the handler long
002942  cmp.w     (a0)+, d0       ; d0 = argv[i][1]
002944  dbeq      d1, $2940
002948  movea.l   (a0), a0
00294A  jmp       (a0)
```

  `cmp.w (a0)+` advances 2 and `addq.w #4` advances 4, so the stride is 6.
  When all 18 comparisons fail, `a0` has landed on entry 17's handler,
  which is the "unknown option" arm — the sentinel is reached by falling
  out of the `dbeq`, not by matching. Its key repeats `'D'` (entry 0 wins
  first), so it can never match. **[V]**

* **Count**: 18 from the `dbeq` count, corroborated by the tiling — the
  table runs 0x005A88..0x005AF4 and 0x005AF4 is the string `"{NULL}"`.

| # | Addr | Key | Handler | Effect |
|---|---|---|---|---|
| 0 | 0x005A88 | `D` | 0x0029AE | `hdr.flag \|= 0x0080` — undocumented, never read back |
| 1 | 0x005A8E | `L` | 0x002ACE | `Lflag++` — permit address wraparound |
| 2 | 0x005A94 | `R` | 0x002B22 | relocation base := argv[++i] |
| 3 | 0x005A9A | `X` | 0x002B96 | `Xflag++` — drop locals whose name starts `L` |
| 4 | 0x005AA0 | `d` | 0x00296E | `dflag++` — define commons |
| 5 | 0x005AA6 | `e` | 0x002976 | entry name := argv[++i] |
| 6 | 0x005AAC | `i` | 0x0029A4 | `hdr.flag \|= 0x0002` — separate I/D |
| 7 | 0x005AB2 | `k` | 0x0029B8 | `hdr.flag \|= 0x0008`; `ldsyms(arg+2 or "/coherent")` |
| 8 | 0x005AB8 | `l` | 0x0029FC | library: `getenv("LIBPATH")`, `sprintf("lib%s.a")`, `pathfind` |
| 9 | 0x005ABE | `m` | 0x002AD8 | `mflag++` — **written, never read anywhere in TEXT** |
| 10 | 0x005AC4 | `n` | 0x002AE2 | `hdr.flag \|= 0x0001` — separate shared/private |
| 11 | 0x005ACA | `o` | 0x002AEE | output name := argv[++i] |
| 12 | 0x005AD0 | `r` | 0x002B18 | `rflag++` — relocatable output |
| 13 | 0x005AD6 | `s` | 0x002B4C | `sflag++` — strip symbols |
| 14 | 0x005ADC | `u` | 0x002B56 | enter argv[++i] as undefined |
| 15 | 0x005AE2 | `w` | 0x002B80 | `wflag++`, prints `"watch!"` — undocumented |
| 16 | 0x005AE8 | `x` | 0x002BA0 | `xflag++` — drop all local symbols |
| 17 | 0x005AEE | (`D`) | 0x00294E | sentinel: `usage("unknown option %s")` |

The usage text is not a separate string: DATA 0x0060AE is the single
format `"%r\nUsage: ld [-d] [-e entry] [-k[sysnam]] [-i] [-l<name>] [-m]
[-n] [-o file]\\\n\t[-R relocbase] [-L] [-r] [-s] [-u symbol] [-X|x]
file ..."`, used by `usage()` at 0x0023B0. `-D` and `-w` are in the table
but not in the usage line. **[V]**

**Order matters.** A non-option argument is loaded the moment it is seen
(0x0028FA calls `ldfile`), so `-l` and `-u` only affect files that follow
them, and an archive resolves against the undefined set as it stood when
it was reached. **[V]**

---

## 2. Machine dispatch table — DATA 0x005A20

* **Entry size** 4 bytes. **Entries** 10.
* **Dispatch site** 0x000FFA–0x001010 in `ldobj()` **[V]**:

```
000FFA  subq.w    #$1, d0         ; d0 = header machine word
000FFC  cmpi.w    #$9, d0
001000  bhi.w     $1292           ; "can't load %s code (yet)"
001004  lsl.w     #$2, d0
001008  adda.l    #$5a20, a0
```

  Index = `machine - 1`, bound 9, so machines 1..10 are dispatched and
  11 (NS16000) falls into the "not yet" arm. **[V]**

| idx | machine | handler | sets |
|---|---|---|---|
| 0 | 1 PDP-11 | 0x001276 | bigend=0, hiwordfirst=1 |
| 1 | 2 VAX-11 | 0x001292 | "can't load %s code (yet)" |
| 2 | 3 3sickly | 0x001292 | — |
| 3 | 4 Z8001 | 0x001288 | bigend=1, hiwordfirst=1 |
| 4 | 5 Z8002 | 0x001288 | bigend=1, hiwordfirst=1 |
| 5 | 6 iAPX 86 | 0x001276 | bigend=0, hiwordfirst=1 |
| 6 | 7 i8080 | 0x001292 | — |
| 7 | 8 6800 | 0x001292 | — |
| 8 | 9 6809 | 0x001292 | — |
| 9 | 10 68000 | 0x001288 | bigend=1, hiwordfirst=1 |

`bigend` is BSS 0x0068FA and steers `getword`/`putword` (the code image);
`hiwordfirst` is BSS 0x0068FC and steers `getlong`/`putlong`. Every
reachable arm sets `hiwordfirst = 1`; nothing anywhere in TEXT ever writes
0 to it **[V]** (grep of the whole disassembly). So the `else` limbs of
`getlong` (0x002104) and `putlong` (0x002238) are dead in this build.

---

## 3. Per-machine constant tables — DATA 0x0061EA … 0x00633A

Six 12-long tables plus a 12-pointer name table, all indexed by the
machine number 0..11. Base addresses are each from a read index site;
the count 12 comes from the tables tiling exactly between the last
string before them (`"adding module of %D bytes in %s\n"`, ends 0x0061E9)
and the first string after them (`"Turing Machine"` at 0x00633A):
0x0061EA + 7 × 48 = 0x00633A, no slack. **[V]**

| machine | name | 0x00621A default base | 0x00624A seg granularity | 0x00627A page | 0x0062AA max seg | 0x0062DA driver base | 0x00630A driver top |
|---|---|---|---|---|---|---|---|
| 0 | Turing Machine | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | PDP-11 | 0 | 0x2000 | 0x2000 | 0 | 0xA000 | 0xC000 |
| 2 | VAX-11 | 0 | 0x200 | 0x200 | 0 | 0 | 0 |
| 3 | 3sickly | 0 | 0x800 | 0x800 | 0 | 0 | 0 |
| 4 | Z8001 | 0x30000 | 0x10000 | 0x10000 | 0x10000 | 0x3E0000 | 0x3F0000 |
| 5 | Z8002 | 0 | 0x200 | 0x200 | 0 | 0xD000 | 0xF000 |
| 6 | iAPX 86 | 0x100 | 0x10000 | 0x10 | 0x10000 | 0xD000 | 0xF000 |
| 7 | i8080 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 6800 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 6809 | 0 | 0 | 0 | 0 | 0 | 0 |
| **10** | **68000** | **0** | **0x01000000** | **0** | **0x00FFFFFF** | **0** | **0** |
| 11 | NS16000 | 0 | 0 | 0 | 0x00FFFFFF | 0 | 0 |

Index sites, all `lsl.l #2` on the machine word **[V]**:

* `machname` 0x0061EA — 0x00129E (`"can't load %s code (yet)"`).
* `defbase` 0x00621A — 0x000202 (default relocation base), 0x00055E
  (default entry point).
* `segsize` 0x00624A — 0x0008FE (`docommon`'s size check), 0x002818
  (`trunc`).
* `pagesize` 0x00627A — 0x00304E (`roundup`), its only reader.
* `maxseg` 0x0062AA — 0x00261E (`place`), 0x002F30 / 0x002F46 / 0x002F72
  (`setbase`).
* `drvbase` 0x0062DA — 0x0001EE, 0x00054A, 0x002676, 0x002DC4, 0x002FB2,
  0x003018.
* `drvtop` 0x00630A — 0x002660, 0x002688, 0x002FA0, 0x002FC0.

That is the complete set: a grep of the whole disassembly for
`adda.l #$61ea|621a|624a|627a|62aa|62da|630a` returns exactly these 20
sites and nothing else. **[V]**

**Consequence worth flagging.** `pagesize[68000] == 0`, so
`roundup(v) = (v + 0 - 1) & ~(0 - 1) = 0`. It is only reachable through
`-n` or `-i`, which the ST driver never passes, so it never fires — but it
is a live landmine if anyone tries `ld -n` on the ST. **[V]**

---

## 4. Segment names — DATA 0x005F84

* **Entry size** 4 bytes (`char *`). **Entries** 9, NUL-terminated by a
  10th zero long at 0x005FA8.
* **Index sites** 0x002750 (`"adding module of %D bytes in %s"`) and
  0x001FFC (`"paddding %s for %D bytes"`), both `lsl.l #2` on a segment
  number. **[V]**

| seg | name | role |
|---|---|---|
| 0 | SHRI | shared instruction (text) |
| 1 | PRVI | private instruction |
| 2 | BSSI | bss in instruction space — no file image |
| 3 | SHRD | shared data |
| 4 | PRVD | private data |
| 5 | BSSD | bss in data space — no file image |
| 6 | DEBUG | debug |
| 7 | SYM | symbol table |
| 8 | REL | relocation records |

`char *lastopen` (0x005FA8) is the adjacent zero long, used by `pass2()`
as a one-entry cache of the currently-open input file name. Do not read
it as a tenth segment name.

---

## 5. Relocation-class jump table — DATA 0x005A48

* **Entry size** 4 bytes. **Entries** 10.
* **Dispatch site** 0x001C00–0x001C20 **[V]**:

```
001C00  move.w    -$16(a6), d0    ; the type byte
001C04  andi.w    #$f, d0
001C0C  cmpi.w    #$9, d0
001C10  bhi.w     $1e42           ; "bad relocation opcode %03o"
001C14  lsl.w     #$2, d0
001C18  adda.l    #$5a48, a0
```

  Index = `type & 0x0F`, bound 9. **[V]**

| class | handler | meaning |
|---|---|---|
| 0–5 | 0x001DC8 | segment-relative: `value += area[c].base − file->area[c].base` |
| 6 | 0x001E42 | invalid (DEBUG) |
| 7 | 0x001C60 | external — a 2-byte symbol index follows |
| 8 | 0x001E42 | invalid (REL) |
| 9 | 0x001DF0 | absolute — no adjustment |

---

## 6. Relocation-size table — DATA 0x005A70

* **Entry size** 6 bytes: `word key; long handler`. **Entries** 4
  (3 real + 1 unreachable default).
* **Dispatch site** 0x001C3C–0x001C5A, the same `cmp.w (a0)+ / dbeq /
  addq.w #4` idiom as the option table, `d1 = 3` ⇒ 4 comparisons. Key =
  `type & 0xE0`. **[V]**

| # | addr | key | handler | meaning |
|---|---|---|---|---|
| 0 | 0x005A70 | 0x00 | 0x001E5E | byte item |
| 1 | 0x005A76 | 0x20 | 0x001E8A | word item |
| 2 | 0x005A7C | 0x40 | 0x001EBA | long item |
| 3 | 0x005A82 | 0x00 | 0x001E42 | default → "bad relocation opcode"; key 0x00 duplicates entry 0 and can never match |

So 0x60, 0x80, 0xA0, 0xC0 and 0xE0 are rejected.

---

## 7. printf conversion table — DATA 0x005AFC (libc)

* **Entry size** 6 bytes, **entries** 15 (14 conversions + sentinel).
* **Dispatch site** 0x00383C, `d1 = 0x0E` ⇒ 15 comparisons, key =
  the conversion character with 0x20 masked off in some paths. **[V]**

Conversions: `D O U X c d e f g o r s u x`, sentinel → 0x0036FA.
`%D`/`%O`/`%U`/`%X` are the Mark Williams *long* conversions and `%r` is
Coherent's **recursive format**: it takes a `(char *fmt, va_list ap)` pair
off the argument list and formats with them. Every diagnostic in this
linker is built from `%r`, which is why the error helpers nest
(`symerr` → `ferr` → `moderr` → `filerr` → `note`). The `{NULL}` string
at 0x005AF4 is the `%s`-of-a-null-pointer guard; it appears in **all six**
binaries of this toolchain, which is how the shared libc was confirmed.

Two more 3-entry jump tables at 0x005B66 and 0x005B72 belong to libc's
GEMDOS file layer: the dispatch at 0x004E3A–0x004E50 computes
`index = fd + 3` with bound `cmpi.w #$2`, i.e. it maps the three negative
pseudo-descriptors -3..-1 onto GEMDOS character devices; 0x004ED8 is its
mirror. Contents `{0x004E54, 0x004E58, 0x004E5C}` and
`{0x004F1A, 0x004F16, 0x004F12}`. **[V]** for the shape, **[I]** for the
device meanings.

---

## 8. The output header — DATA 0x005BF8, 48 bytes

Statically initialised to `01 07 00 10 00 00 00 30` and written last, at
file offset 0, by `fwrite(&objhdr, 0x30, 1, ofp)` at 0x000686. **[V]**

| Offset | Addr | Size | Field |
|---|---|---|---|
| +0x00 | 0x005BF8 | word | magic 0x0107 |
| +0x02 | 0x005BFA | word | flags |
| +0x04 | 0x005BFC | word | machine |
| +0x06 | 0x005BFE | word | header length, 0x0030 |
| +0x08 | 0x005C00 | long[9] | one size per segment, copied from `area[i].a_len` at 0x00062E |
| +0x2C | 0x005C24 | long | entry point |

0x005BF8 + 0x30 = 0x005C28, which is the string `"l.out"` — the header
tiles exactly against it. **[V]**

Flags **[V]** unless noted:

| Bit | Set by | Tested at | Meaning |
|---|---|---|---|
| 0x0001 | `-n` | 0x002516, 0x002E02, … | separate shared / private |
| 0x0002 | `-i` | 0x000FB8, 0x002566 | separate I and D — refused on input |
| 0x0004 | main 0x00016C | — | relocation discarded **[S]** |
| 0x0008 | `-k` | 0x00264E, 0x002F92 | driver / kernel image |
| 0x0010 | constant | 0x000F62, 0x000E0A, 0x0016BA | **32-bit values — required on input** |
| 0x0020 | main-path 0x000F7C | — | uses a shared library **[S]** |
| 0x0040 | — | 0x000F76 | *is* a shared library (symbols only) |
| 0x0080 | `-D` | never | not decoded **[I]** |

---

## 9. In-core structures

### `struct area` — 16 bytes

One array of nine at BSS 0x006850 for the output, one embedded in every
`struct file`. **[V]**

| Off | Field | Notes |
|---|---|---|
| +0x00 | base | assigned by `place()` 0x0026B6 / `setbase()` 0x002F1A. **In pass 2 it is reused as a running position**, incremented one per byte by `putb`/`getb`. |
| +0x04 | file offset | assigned by `layout()` 0x0008D0 |
| +0x08 | length | **In pass 2 the input copy is reused as a countdown**; `getb` returns −1 when it hits 0. |
| +0x0C | delta | this module's offset within the combined output segment; set by `setdeltas()` 0x002880 |

Count 9 from `layout()`'s bound: `a5 < arg0 + 0x90`, 0x90/0x10 = 9. **[V]**

Three fields double as counters, which is easy to misread:

* `area[7].base` = 0x0068C0 — the byte counter passed to `putbytes` when
  writing the symbol table (0x000A34).
* `area[7].len` = 0x0068C8 — grown by 22 for every symbol created
  (0x001460); this is what reaches header index 7.
* `area[8].base` = 0x0068D0 — the relocation write counter (0x001ACE).
* `area[8].len` = 0x0068D8 — the relocation byte count for header index 8;
  decremented by 2 at 0x001DC0 each time an external relocation is
  resolved into a segment-relative one (7-byte record → 5-byte record).

### `struct sym` — 32 bytes, `malloc(0x20)` at 0x001440 **[V]**

| Off | Field |
|---|---|
| +0x00 | `struct sym *next` (hash chain) |
| +0x04 | `char name[16]` |
| +0x14 | `word type` |
| +0x16 | `long value` |
| +0x1A | `struct file *file` |
| +0x1E | `word index` in the output symbol table |

`&s->name` is deliberately a valid on-disk symbol record: `putsym`
(0x0009F8) is called as `putsym(sym + 4)` and fwrites 22 bytes from there.

The copy loop at 0x001490 is `move.w #$16,d0 … dbra`, i.e. **23** bytes,
one more than the record. The 23rd byte lands on the first byte of
`s_file`, which the very next instruction overwrites. Harmless, but it is
in the binary. **[V]**

### `struct file` — 0xA8 + 4·nsym bytes, `malloc` at 0x001032 **[V]**

| Off | Field |
|---|---|
| +0x00 | `struct file *next` |
| +0x04 | `char *name` — **NULL marks a padding module** |
| +0x08 | `char module[14]` — archive member name, `""` if not from an archive |
| +0x16 | `struct area area[9]` — 144 bytes, 0x16..0xA5 |
| +0xA6 | `word nsym` |
| +0xA8 | `struct sym *sym[nsym]` — index → symbol, NULL if `-x`/`-X` dropped it |

Size confirmed by the allocation `4*nsym + 0xA8` at 0x00102C and by
`layout(file+0x16, pos)` at 0x001120 walking 9 × 16 from +0x16.

### Symbol hash — BSS 0x006748, 64 buckets **[V]**

`hash()` at 0x001816: sum of up to 16 name bytes, stopping at NUL, taken
as a 16-bit value, then `divs.w #$40` and the *remainder*. Index sites all
`lsl.l #2` on the result: 0x00134C, 0x001472, 0x001486, 0x0017D2,
0x002CD8. Bucket count 64 from the divisor; corroborated by
0x006748 + 64·4 = 0x006848, which is `filelist`. **[V]**

The chains hold locals too (they are created but skipped by every search,
which tests `type & 0x10` first), so main's walk over all 64 buckets is
also the walk over all symbols. **[V]**

---

## 10. BSS map

| Addr | Size | Contents |
|---|---|---|
| 0x006718 | 2 | `mflag` (-m) — **never read** |
| 0x00671A | 2 | `dflag` (-d) |
| 0x00671C | 2 | `sflag` (-s) |
| 0x00671E | 2 | `rflag` (-r) |
| 0x006720 | 2 | `Lflag` (-L) |
| 0x006722 | 4 | `char *relocbase` (-R argument, unparsed) |
| 0x006726 | 4 | `char *entryname` (-e argument, unparsed) |
| 0x00672A | 30 | `struct stat` of the output file; +4 = st_mode |
| 0x006748 | 256 | `struct sym *htab[64]` |
| 0x006848 | 4 | `struct file *filelist` |
| 0x00684C | 4 | `struct file *filetail` |
| 0x006850 | 144 | `struct area area[9]` |
| 0x0068E0 | 2 | `nundef` |
| 0x0068E2 | 4 | `commonsize` |
| 0x0068E6 | 2 | `machine` — 0 until the first object is read; that is the "no input found" test |
| 0x0068E8 | 4 | `struct sym *etext_` |
| 0x0068EC | 4 | `struct sym *edata_` |
| 0x0068F0 | 4 | `struct sym *end_` |
| 0x0068F4 | 2 | `Xflag` (-X) |
| 0x0068F6 | 2 | `xflag` (-x) |
| 0x0068F8 | 2 | `wflag` (-w) |
| 0x0068FA | 2 | `bigend` |
| 0x0068FC | 2 | `hiwordfirst` |
| 0x0068FE | 4 | `char *driver` — **read at 0x00066C, 0x0006FA, 0x000724; written nowhere** |
| 0x006902 | 36 | `FILE *segfp[9]` — output handles, one per segment |
| 0x006926 | 36 | `FILE *infp[9]` — input handles on the current object |
| 0x00694A | 128 | `pathfind()` buffer (libc) |
| 0x006A24 | 31 | zeroed `struct stat` template, copied into the caller's buffer by `stat()` (0x004C4E) |
| 0x006A42 | 44 | GEMDOS DTA, installed with Fsetdta by `stat()` (0x004C66) |

`driver` being read-only is worth stating plainly: the whole alternative
output path in `main` at 0x0006EE–0x000734, which would stamp the 48-byte
header into the front of a preloaded driver image, is **dead in this
build** **[V]**. In the Coherent original `-k` presumably fills it in.

---

## 11. The `l.out` object format, as this linker reads it

### Header — 48 bytes, `fread(&h, 0x30, 1, fp)` at 0x000F22

```
word  magic     must be 0x0107
word  flags     bit 0x10 must be set: "not 32-bit load module"
word  machine   1..11, indexes the machine tables above
word  hdrlen    normally 0x0030; excess is skipped by symoffset()
long  size[9]   one per segment, 0..8
long  entry     read but NEVER used from an input file
```

`swaphdr()` (0x00189C) byte-swaps the four words and exactly nine longs —
`lea $2c(a5), a3` bounds the loop before the entry field. **[V]**

### File layout

```
0x0000  header, 48 bytes
0x0030  segment images in segment order, skipping BSSI and BSSD
        symbol segment  (size[7])
        relocation segment (size[8])
```

`symoffset()` (0x00184E) returns `(hdrlen − 48) + Σ size[i]` for
i ∈ {0,1,3,4,6}; `ldobj` reaches the symbol table with a single
`fseek(fp, symoffset(&h), SEEK_CUR)` immediately after the header. **[V]**

### Symbol record — 22 bytes

```
char name[16]   NUL padded, truncated at 16
word type       0x10 = global; low nibble = segment class
long value
```

`nsym = size[7] / 22` — the literal `moveq #$16` at 0x001012 feeding the
divide at 0x00101A. **[V]**

Segment classes in the low nibble **[V]**:

| Class | Meaning |
|---|---|
| 0–6 | one of SHRI…DEBUG; value is relative to that segment |
| 7 | SYM — illegal; `"references symbol segment"` (main 0x0003CC) |
| 8 | REL — not accepted for a symbol |
| 9 | absolute; value passes through `vtop()`/`ptov()` |
| 10 | undefined. With value 0 it is a plain reference; with a non-zero value it is a **common** and the value is its size |

So `0x1A` = external undefined/common, `0x19` = external absolute,
`0x15` = external BSSD (what `docommon` produces).

### Relocation record — **5 or 7 bytes**

```
byte  type
long  address being patched     two little-endian words, HIGH WORD FIRST
word  symbol index              only when (type & 0x0F) == 7
```

Type bits: `0x0F` class (table 5), `0x10` pc-relative, `0x20` word item,
`0x40` long item, neither ⇒ byte item. **[V]**

The type is read by a single `getb` at 0x001ADE; the address by
`getl` at 0x001AFA, which is two `getlew` calls composed high-word-first
(0x002350–0x00235C); the symbol index by one `getlew` at 0x001C68.

The record size is independently confirmed by the accounting: the output
relocation size starts as the sum of the inputs' `size[8]` and is
decremented by exactly 2 (0x001DC0) whenever a 7-byte external record is
rewritten as a 5-byte segment-relative one. **[V]**

### Byte order

| Width | On disk | Written by |
|---|---|---|
| 16-bit metadata | little-endian | `swab` 0x0047B0 = `ror.w #8` |
| 32-bit metadata | each half little-endian, **high half first** (0xAABBCCDD → `BB AA DD CC`) | `swabl` 0x0047A2 = `swap / ror.w #8 / swap / rol.w #8` |
| the code image | the target machine's own order, from `bigend` | `getword`/`putword` |

`swabl` in LD.PRG is **byte-identical** to cc2's at CC2 0x005C2E
(`202f00044840e0584840e1584e75`) **[V]** — the same library source.

The metadata order is *not* conditional on `bigend`: `getl` (0x002324) and
the header/symbol swaps go through `swab`/`swabl` unconditionally. Only
the code image follows the target. **[V]**

---

## 12. Object format: agreement with cc2's writer

Checked against `CC2/cc2-tables.md` section 5 and `CC2/cc2.c`.

**Agrees, and one open question in the cc2 notes is now closed:**

| Item | cc2 (writer) | LD (reader) | Verdict |
|---|---|---|---|
| Header length | 48 | 48 (`fread ,0x30,`) | ✅ |
| Magic | 0x0107 | must equal 0x0107 | ✅ |
| Word at +2 | literal 0x0010 | **flags**; bit 0x10 = "32-bit", refused if clear | ✅ and now named |
| Word at +4 | literal 0x000A | **machine**; 0x0A = 10 = 68000 in the machine table | ✅ and now named |
| Word at +6 | 0x0030 = own length | header length; excess skipped | ✅ |
| The "ten longs" | indices 0,3,4,5,7,8,9 written; 1, 2, 6 left zero and "unexplained" | `long size[9]` + `long entry`. Index 9 **is the entry point**, which is why cc2 writes 0 there. Holes 1, 2, 6 are **PRVI, BSSI and DEBUG** — segments cc2 never emits | ✅ **holes explained** |
| `segcode` {0,0,3,3\|4,4,5} | cc2's six areas → object segments | = SHRI, SHRI, SHRD, SHRD\|PRVD, PRVD, BSSD | ✅ |
| Symbol record | 22 bytes: name[16], type word, value long | identical; `nsym = size[7]/22` | ✅ |
| Symbol type | `0x10 \| (reloc ? segcode : 0x0A)` | 0x10 = global; low nibble 0–6 segment, 9 absolute, 10 undefined | ✅ 0x0A = undefined |
| 16-bit byte order | `swabw`, little-endian | `swab` = `ror.w #8` | ✅ |
| 32-bit byte order | `BB AA DD CC` | `getl` = two little-endian words, high first; `swabl` byte-identical routine | ✅ |
| Code image order | written back out of order to stay big-endian | read with `getword`, `bigend = 1` for the 68000 | ✅ |
| Reloc: `0x20`/`0x40`/neither | word / long / byte | same | ✅ |
| Reloc: `0x10` | "set when the item was pc-relative" **[S]** | `value += old_pc − new_pc` at 0x001C22 — **confirmed [V]** | ✅ upgraded |
| Reloc: low bits 7 | external, symbol index follows | class 7, one `getlew` follows | ✅ (it is the low **nibble**, not the low 3 bits — the linker masks `0x0F` and dispatches 0..9) |

**Disagrees — a real error in the cc2 reconstruction:**

`CC2/cc2-tables.md` says the relocation record is *"6 or 8 bytes"*, and
`CC2/cc2.c` lines 1555 and 1564 write the type with `relword()`. That is
wrong. In CC2.PRG the two emit sites call **`relbyte` (0x004022)**, not
`relword`:

```
CC2  003D36  ori.w     #$19, d0
CC2  003D3C  jsr       $4022.l        <- relbyte, 1 byte
CC2  003D48  jsr       $40c6.l        <- rellong, 4 bytes
...
CC2  003D8C  move.w    -$16(a6), -(a7)
CC2  003D90  jsr       $4022.l        <- relbyte, 1 byte
CC2  003D9C  jsr       $40c6.l        <- rellong
CC2  003DB6  jsr       $405c.l        <- relword, only for the symbol index
```

`relword` (0x00405C) has exactly one caller, 0x003DB6, the symbol index.
So the record is **1 + 4 (+2) = 5 or 7 bytes**, exactly what LD reads and
exactly what LD's −2 size adjustment assumes. cc2.c should read
`relbyte(rtype | 0x19)` and `relbyte(rtype)`.

**Also resolved:** cc2's note *"an item that needs relocation but carries
no symbol emits `size | 0x19` — the 0x08 and 0x01 are not explained; do
not guess at them"*. They are not flags. `0x19 = 0x10 | 0x09` =
pc-relative | **class 9, ABSOLUTE**. The linker's class-9 arm (0x001DF0)
adds nothing to the value and simply re-emits the record. **[V]**

---

## 13. The archive format

Coherent `ar`. **[V]** throughout, from `ldfile()` 0x000A8A.

```
word  magic     0xFF5D (0177535) after swab
repeat:
  struct ar_hdr, 28 bytes:
     char name[14]      +0x00
     long date          +0x0E
     word uid           +0x12    not read
     word gid           +0x14    not read
     word mode          +0x16    not read
     long size          +0x18
  size bytes of member data
```

Names are compared with `strncmp(...,14)` (0x000B80), which is what fixes
the 14-byte name field, and 0x001E − 0x02 = 0x1C fixes the header at 28.

### How a member is selected

Two paths:

1. **`ranlib.sym`.** If the *first* member is named `ranlib.sym` and
   `ar_date + 150 >= st_mtime` of the archive (0x000C4C; otherwise
   `"outdated ranlib"` and fall back), a second `FILE *` is opened on the
   archive and the index is walked: 20-byte entries of
   `char name[16]; long offset`, the offset measured **from the end of the
   ranlib.sym member**. An entry is taken only if `findundef(name)`
   returns non-NULL. The whole index is re-scanned while symbols remain
   undefined and the last pass added something.
2. **Sequential.** Every member's header is read in turn until
   `st_size`; `armember()` (0x000DAA) reads the member's 48-byte l.out
   header and its full symbol table and takes the member if it *defines*
   (type has 0x10 and is not 0x1A) a symbol for which `findundef` returns
   non-NULL. Same repeat-while-progress loop.

`findundef` (0x0017B6) requires `type == 0x1A` **and** `value == 0`, so a
**common never drags an archive member in** — only a genuine undefined
reference does. **[V]**

A file whose first two bytes are not 0xFF5D is rewound and handed
straight to `ldobj` as a plain object. **[V]**

---

## 14. Address assignment and the eight-step schedule

`setoutbases()` (0x0024DA) over the global area table and
`setfilebases()` (0x002D9E) over one object's own table run the **same**
sequence, selected by the flag pair (`-n` = 0x01, `-i` = 0x02) **[V]**:

```
   place(SHRI)
   if ((flags & 3) == 1)  place(SHRD)
   if (flags & 1)         addr = roundup(addr)
   place(PRVI)
   if ((flags & 3) == 1)  place(PRVD)
   place(BSSI)
   if (flags & 2)         addr = datastart(hdr, addr)
   if ((flags & 3) != 1)  place(SHRD)
   if ((flags & 3) == 3)  addr = roundup(addr)
   if ((flags & 3) != 1)  place(PRVD)
   place(BSSD)
```

With the ST driver's `-X -d -r` all four conditionals are false, so the
order is simply SHRI, PRVI, BSSI, SHRD, PRVD, BSSD from base 0.

`place()` (0x0025E8) also inserts **zero-filled padding modules** into the
file list when a module would straddle a machine segment boundary
(`trunc(addr) != trunc(end)`), reporting `"adding module of %D bytes in
%s"`. A padding module is a `struct file` with `f_name == NULL`, which is
what `pass2` tests at 0x001916 before handing it to `padout`. On the
68000 the granularity is 16 MB, so this never fires. **[V]**

---

## 15. Order of operations in `main`

Recorded because several fields change meaning as it runs. **[V]**

1. `getargs` — **files are loaded as they are seen**, so option order matters.
2. `machine == 0` ⇒ `"no input found"`.
3. Flag fixups: undefined symbols force `-s` off and clear `LF_SEPID`;
   otherwise, when not `-r`, force `-d` and drop the relocation segment
   (setting flag 0x04).
4. `area[BSSD].len += commonsize`; `if (-s) area[SYM].len = 0`.
5. Base := `-R` value, else `drvbase[machine]` under `-k`, else `defbase[machine]`.
6. `setoutbases(base)`, then `setdeltas()`.
7. `filesize(area)` assigns every segment's file offset from 0x30 up.
8. `mkoutput(size)` creates `l.out`, grows it to its final size and
   reopens it `"rwb"`; then **nine more `FILE *` are opened on the same
   file**, one per segment, each pre-seeked to its own offset.
9. `-d` ⇒ `defbuiltin(etext_, PRVI)`, `defbuiltin(edata_, PRVD)`. These
   store the segment's **length**, not an address.
10. Walk all 64 buckets: relocate every symbol
    (`value += area[seg].base + file->area[seg].delta` — which is exactly
    what turns step 9's length into an address), diagnose undefineds,
    place commons, assign output indices, emit the symbol table.
11. `defbuiltin(end_, BSSD)` **after** the loop, because commons grew BSSD
    during it; then relocate and emit it by hand.
12. Entry point; `ptov()`.
13. `pass2` per file — copy and relocate the images.
14. Byte-swap and write the 48-byte header at offset 0; close everything.

---

## 16. Provenance: `/usr/src/cmd/nld/`

The question in the brief was whether the linker came from the ST compiler
project or from somewhere else. The evidence is one-sided.

**It is Coherent's `nld`, ported.** All **[V]** from strings and code:

* Build stamps: the five compiler passes read
  `/usr/src/c/m68000/st/{cpp,n0,n1,n2,n3}/`, dated 5–25 June 1986. The
  linker reads `/usr/src/cmd/nld/ld/1986/6/17/22/51` — `cmd/`, the
  Coherent command tree, not `c/m68000/st/`. Same stamp *format*, so the
  same build tooling; different source tree.
* `"/coherent"` is the built-in default for `-k`, the system-image name.
* `LIBPATH`, `lib%s.a`, `ranlib.sym`, `"outdated ranlib"` — the Coherent
  library conventions.
* Archive magic 0177535 and a 14-character member name: Coherent's `ar`,
  not V7's (0177545).
* A **12-machine** parameter table — PDP-11, VAX-11, "3sickly", Z8001,
  Z8002, iAPX 86, i8080, 6800, 6809, 68000, NS16000 — of which only five
  are implemented; the rest reach `"can't load %s code (yet)"`. Nobody
  writes that for one target.
* `ptov()`/`vtop()` exist solely to pack and unpack **Z8001 segmented
  pointers**; on the 68000 they are the identity.
* Separate I/D, shared vs private text, `"driver larger than %DKb"`,
  driver base/limit windows per machine: PDP-11-era Unix kernel-linking
  machinery, dead on the ST.
* The diagnostics are built on `%r` and `%D`, Mark Williams' own printf
  extensions, and are phrased in Coherent's lower-case style.

**What was ported.** `pathfind()` splits on `,` and joins with `\`;
`fopen` modes are `"rb"`, `"wb"`, `"rwb"`; `chmod` (0x0047B8) is a stub
that returns 0; `stat` (0x004C42) is built on GEMDOS `Fsetdta`/`Fsfirst`;
the crt0 handles the ST `ARGV=` environment convention.

**Shared code with the compiler passes.** The `{NULL}` marker appears in
all six binaries, so they share one `_doprnt`. `swabl` is byte-identical
between LD 0x0047A2 and CC2 0x005C2E. The other libc routines are not
byte-identical between the two binaries, but that is expected — they
reference DATA and BSS at absolute addresses, which differ per binary, so
the test proves nothing either way and no conclusion is drawn from it.

So: **a shared/ported codebase, confirmed.** The linker is a
machine-parameterised Coherent tool dropped onto the ST with a GEMDOS
libc under it; the compiler passes are a separate, ST-specific project.
That also explains the file format: cc2 writes 32-bit quantities as
`BB AA DD CC` because, as its own notes put it, the reader is "a linker
written for Mark Williams' 16-bit products" — which is now literally
demonstrated, not inferred.

---

## What is not reconstructed

| Address range | Size | What is known |
|---|---|---|
| 0x000000–0x000110 | 272 | **crt0**, hand-written assembler. Read **[V]** and described in `ld.c` §6, but not transcribed as C: builds `argv` from either an `ARGV=` environment entry or the 128-byte command tail, stores `environ` at 0x005B80, `Mshrink`s to end-of-BSS + `_stksize` (0x005BC4 = 0x2000), calls `main(argc, argv, envp)`, then `exit()` and `Pterm`. |
| 0x00311C–0x005A20 | 10,500 | **The bundled libc**, 81 functions. 40 are named with signatures in `ld.c` §5 from their call sites; the rest are unvisited. Bodies not transcribed, per BRIEF §4. |

Specific libc functions identified but *not* read:

| Address | Size | Identification | Confidence |
|---|---|---|---|
| 0x003272 | 252 | `malloc` core | [I] |
| 0x003386 | 102 | `free` — owns `"Bad pointer in free."` | [S] |
| 0x003490 | 40 | string helper | [I] |
| 0x0034B8 | 258 | heap extension / `sbrk` | [I] |
| 0x0035BA | 28 | allocate-and-copy | [I] |
| 0x0035D6 | 34 | `strcat` | [I] |
| 0x0036CE | 876 | `_doprnt`, drives the table at 0x005AFC | [S] |
| 0x003E4C | 218 | grow a file to a given size — **[V]**, and its filler is an *uninitialised* 512-byte stack buffer (0x003EC4) | [V] |
| 0x004350 | 808 | GEMDOS open/create/read/write core, and the owner of `"You must compile with the -f flag"`'s neighbourhood | [I] |
| 0x004C42 | 410 | `stat` via GEMDOS Fsfirst | [S] |
| 0x0050AC | 16 | GEMDOS `trap #1` thunk | [V] |
| 0x0055D8, 0x005752, 0x0057DC, 0x0058B0, 0x005960 | 934 | date/time formatting (`"SunMonTue…"`, `"JanFeb…"`, `TIMEZONE`) | [I] |

Two libc dispatch tables at DATA 0x005B66 and 0x005B72 (3 entries each,
dispatch 0x004E48 / 0x004ED8, bound `cmpi #$2`) belong to float
formatting and were **not decoded**.

Within the linker proper every function has a body in `ld.c`. Four things
there are described but not proven:

* `LF_D` (0x0080), set by `-D` at 0x0029AE and read **nowhere** — [V] that
  it is never read, [I] as to what it once meant.
* `LF_NOREL` (0x0004): the condition that sets it is [V] (main 0x00016C);
  the name is [S].
* `mflag` (`-m`, 0x006718) is incremented at 0x002AD8 and read nowhere —
  the map option is accepted and silently ignored. [V]
* `driver` (0x0068FE) is read three times and written nowhere, so main's
  driver-image output path (0x0006EE–0x000734) cannot execute in this
  build. [V]
