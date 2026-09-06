# AR.PRG — tables, storage map, and the archive format

Mark Williams C 1.0.4 for the Atari ST (1986), `AR.PRG`, the library archiver.
Companion to `ar.c`. Addresses are load-relative: TEXT starts at 0, so
**file offset = 28 + address**.

    TEXT   0x004610  = 17,936 bytes   0x000000 .. 0x004610
    DATA   0x0005BC  =  1,468 bytes   0x004610 .. 0x004BCC
    BSS    0x000362  =    866 bytes   0x004BCC .. 0x004F2E
    5,315 instructions, 107 call targets + 7 pointer-only verbs = 114 functions

    ar's own code   0x000110 .. 0x001DA2   7,314 bytes, 34 functions, all read
    crt0            0x000000 .. 0x000110     272 bytes, described only
    bundled libc    0x001DA2 .. 0x004610  10,862 bytes, 79 call targets, declared only

Build stamp, DATA 0x004724, obfuscated head `#:-);-)8-)` and tail `#(-8(-;(-:`
stripped:

    /usr/src/cmd/ar   1986/5/8 0:13

Confidence: `[V]` read instruction by instruction, `[S]` structure verified /
paraphrased, `[I]` identified only.

---

## 1. THE ARCHIVE FORMAT

### 1.1 Whole file

```
+--------+-------------------+-------------------+-----+
| ARMAG  | member 0          | member 1          | ... |
| 2 byte |                   |                   |     |
+--------+-------------------+-------------------+-----+
```

1. **`ARMAG`** — 2 bytes, `5D FF` on disk. ar builds the value `0xFF5D`,
   passes it through `swapw()` and writes it (`setup()` 0x00141E,
   `mktemp_archive()` 0x001592); on read it swaps and compares against
   `0xFF5D` (`setup()` 0x001506). `0xFF5D` is `0177535` octal — *not* V7's
   `0177545`. `[V]`
   Cross-check: LD.PRG compares `0xFF5D` at LD 0x000AFE after its own swab
   (LD 0x0047B0).

2. **Members** follow immediately, back to back. **There is no padding and no
   alignment of any kind.** ar advances over a member body with
   `fseek(arfp, ar_size, 1)` and writes exactly `ar_size` bytes; every one of
   the 21 references to `ar_size` in the whole binary is a plain load or
   store — nothing rounds it, ORs it, or adds 1 to it. An odd-length member
   leaves the next header at an odd file offset. `[V]`

3. There is **no trailer, no member count and no directory of members**. The
   archive ends at EOF; `getmem()` returns 0 when `fread` of 28 bytes returns
   less than one item.

### 1.2 Member header — `struct ar_hdr`, 28 bytes

| # | Offset | Size | Field | Notes |
|---|---|---|---|---|
| 1 | 0  | 14 | `ar_name`  | basename only, everything after the last `\`. NUL-padded to 14; a 14-character name has **no** terminator. Truncated silently at 14. |
| 2 | 14 | 4  | `ar_date`  | seconds since the epoch. `time(0)` at insertion **unless** `k` was given, then the file's `st_mtime`. |
| 3 | 18 | 2  | owner A    | always 0 on the ST — see §1.4 |
| 4 | 20 | 2  | owner B    | always 0 on the ST — see §1.4 |
| 5 | 22 | 2  | `ar_mode`  | `st_mode & 0777` |
| 6 | 24 | 4  | `ar_size`  | member length in bytes, exact |

Read by `getmem()` 0x0011A0 as one `fread(&arbuf, 28, 1, arfp)` into BSS
0x004BD8, written by `putmem()` 0x001256 as one `fwrite(&arbuf, 28, 1, tmpfp)`.
The size is also visible as the literal `-28` (`moveq #$e4`) used at 0x0003B4,
0x0007DA and 0x0018E4 to back the read head up over a header. `[V]`

Cross-check: LD.PRG reads the same 28 bytes into a stack frame at `-0x24(a6)`
(LD 0x000B38) and picks `ar_date` out at `-0x16` (=+14) and `ar_size` at
`-0x0C` (=+24). Identical offsets. `[V]`

### 1.3 Byte order — PDP-11, not big-endian, not little-endian

Two swappers, both `[V]`:

```
swapw  0x0036B8   move.w 4(a7),d0 ; ror.w #8,d0 ; rts
                  (b0,b1)          -> (b1,b0)

swapl  0x0036AA   move.l 4(a7),d0 ; swap d0 ; ror.w #8,d0 ;
                  swap d0 ; rol.w #8,d0 ; rts
                  (b0,b1,b2,b3)    -> (b1,b0,b3,b2)
```

`swapl` is **not** a 32-bit reversal. It byte-swaps each 16-bit half and
leaves the halves in order. Therefore:

* a 16-bit field is stored **least-significant byte first**;
* a 32-bit field is stored as **two 16-bit fields, most-significant word
  first**, each of them least-significant byte first.

The long `0x12345678` appears on disk as `34 12 78 56`. That is the PDP-11
long layout used by V7 C, *not* the 8086 layout Coherent later used on the PC
(which would be `78 56 34 12`).

ar swaps `ar_date`, both owner fields, `ar_mode` and `ar_size`
(`getmem` 0x0011EC–0x00124A, `putmem` 0x00125A–0x0012B8, and an open-coded
duplicate inside `quick()` at 0x000B86–0x000BE4). LD swaps only `ar_date` and
`ar_size` — it has no use for the other three.

### 1.4 The two owner fields

Both are always zero, so nothing in this toolchain can distinguish them, and
ar's two code paths disagree about which is which:

* `mkhdr()` 0x000F96 writes `stat+8` (V7 `st_uid`) to **hdr+20** and
  `stat+10` (V7 `st_gid`) to **hdr+18**.
* `table()` 0x000CEC prints `"%5d %5d "` with **hdr+18 first**, hdr+20 second.

`ar tv`'s traditional column order is uid then gid, which makes hdr+18 the
uid and `mkhdr`'s assignment the transposed one. Recorded as an observation,
not a conclusion. It is unobservable in practice: the GEMDOS `stat()`
emulation at 0x003ADC only clears the buffer from the 30-byte zero template
at BSS 0x004ED8 and then writes `st_dev`, `st_ino`, `st_mode`, `st_size` and
the three times — it never touches offsets 8 or 10. `[V]`

### 1.5 The symbol directory (`ranlib.sym`)

Present when the `s` modifier was given, or when the archive already had one
(`setsym()` 0x0018BC turns `sflag` on if the first member is named
`ranlib.sym`). It is always the **first** member, `ar_name` = `"ranlib.sym"`,
and its body is a flat array of 20-byte entries — no count, no header, no
terminator; the array runs to the end of the member.

| # | Offset | Size | Field | Notes |
|---|---|---|---|---|
| 1 | 0  | 16 | `ran_name` | symbol name, NUL-padded, copied verbatim from the l.out symbol entry |
| 2 | 16 | 4  | `ran_off`  | offset of the member's `ar_hdr`, **relative to the end of the `ranlib.sym` member**; `swapl`-encoded |

`putsym()` 0x0019B6 writes it as two calls:
`fwrite(sym, 16, 1, symfp)` then `fwrite(&ranoff, 4, 1, symfp)`. `[V]`

**The base for `ran_off`, verified from both ends:**

* writer — `mksym()` 0x001AC0: `ranoff = swapl(ftell(tmpfp) - 28 - 2)`,
  evaluated just after `putmem()` wrote the member header into the temp file.
  The temp file is `ARMAG` + members; `wrapup()` 0x0015E2 then builds the
  final archive as `ARMAG | ranlib.sym member | temp file from offset 2`. A
  member at temp offset *T* lands at final offset *T* + 28 + `symsize`, and
  `ran_off` = *T* − 2, so final offset = `ran_off` + 30 + `symsize`.
* reader — LD.PRG 0x000B72: `base = ar_size(ranlib.sym) + 30`; LD 0x000D12:
  `ran_off = swapl(ran_off); ran_off += base; fseek(arfp, ran_off, 0)`.
  LD walks the directory itself by opening a second stream on the archive,
  seeking to offset **30** (`0x1E` = 2 + 28) and reading 20-byte entries until
  it reaches `base` (LD 0x000CA2–0x000CD0).

Two independent readings, exact agreement.

**Freshness.** `wrsym()` 0x001D30 stamps the `ranlib.sym` member's `ar_date`
with `time(0) + 30` seconds. LD 0x000C4C prints `"outdated ranlib"` when
`ranlib_date + 150 < archive_mtime`. So the writer buys 30 seconds and the
reader allows 150.

**How the directory is built.** `copy()` 0x0010F2 calls `mksym(ofp, ifp)` for
every member it writes while `symfp != NULL`, i.e. only under the rewriting
verbs `r`, `m` and `d` (`quick()` never calls `setsym()`, so `ar q` does not
maintain a directory). `mksym()` reads a 48-byte l.out header from the front
of the member; if the first word is not `0x0107` it returns silently, so
non-object members simply contribute nothing.

`ranlib.sym` is a real scratch file in the current directory while it is being
built (`fopen("ranlib.sym","wb")` 0x001988), and it is `unlink`ed at
0x001D90 after being spliced in.

---

## 2. l.out object-file fields that ar reads

Only what `mksym()` 0x001AB8 and `getsym()` 0x001A14 touch. ar steps over this
format; AS.PRG and LD.PRG build it, so the field *names* should come from
them. AS writes the `0x0107` magic at its own 0x0037F2 into a buffer at its
0x009C8A; LD checks `0x107` at its 0x000DF6, 0x000F4C and 0x001698.

Header, 48 bytes, read into BSS 0x004E12 by `fread(&lhdr, 0x30, 1, ifp)`:

| Offset | Size | Read as | Use |
|---|---|---|---|
| +0  | 2 | `swapw` | magic; must be `0x0107` (0407 octal, OMAGIC), else no symbols |
| +2  | 2 | `swapw` | flag; **bit 0x10** selects the extended symbol layout |
| +4  | 2 | — | never referenced |
| +6  | 2 | `swapw` | header length — read **only** when `flag & 0x10`; otherwise assumed `0x2C` = 44 |
| +8  | 4 | `swapl` | size[0], summed |
| +12 | 4 | `swapl` | size[1], summed |
| +16 | 4 | — | size[2], **skipped**: not swapped, not summed |
| +20 | 4 | `swapl` | size[3], summed |
| +24 | 4 | `swapl` | size[4], summed |
| +28 | 4 | — | size[5], **skipped**: not swapped, not summed |
| +32 | 4 | `swapl` | size[6], summed |
| +36 | 4 | `swapl` | symbol-table length in bytes |
| +40 | 8 | — | never referenced |

```
symbol table offset = hdrsize + size[0]+size[1]+size[3]+size[4]+size[6]
symbol count        = ssize / (flag & 0x10 ? 22 : 20)      (ldiv at 0x004014)
```

The skip of indices 2 and 5 is a literal `cmpi.w #2 / cmpi.w #5` pair at
0x001B9C and 0x001BA4 inside the `i = 0 .. 6` loop. `[V]`

Symbol entry, read into BSS 0x004E42:

| Offset | Size | Field |
|---|---|---|
| +0  | 16 | name |
| +16 | 2  | type, `swapw` |
| +18 | 2 or 4 | value; 2 when `!(flag & 0x10)` (entry = 20 bytes), 4 when set (entry = 22 bytes) |

Emission test, 0x001C80 and 0x001C8C:

```
if ((type & 0x10) && (type & 0x0F) != 0x0A)  putsym();
```

`0x10` reads as "external"; low nibble `0x0A` is the excluded class, which by
elimination is undefined/imported. Stated as read — the naming is `[S]`, not
verified. A short read of a symbol entry is
`error(1, "truncated module %.*s", 14, ar_name)`.

---

## 3. Decoded tables

### 3.1 Option dispatch — DATA 0x004610, 24 entries × 4 bytes `[V]`

* Dispatch site: `options()` 0x00021C–0x000230
  ```
  subi.w  #$61, d0            ; d0 = c - 'a'
  cmpi.w  #$17, d0            ; unsigned
  bhi     usage_arm
  lsl.w   #$2, d0
  movea.w d0, a0
  adda.l  #$4610, a0
  movea.l (a0), a0
  jmp     (a0)
  ```
* **Count 24**, established from the `cmpi.w #$17` bound (0..23) *and*
  confirmed by the data: entry 23 ends at 0x00466F and the string `"{NULL}"`
  begins at 0x004670.
* Index expression: `argv[1][i] - 'a'`, unsigned. So `-`, digits and all
  upper-case letters miss the table entirely and reach `usage()`, which
  exits(2). **ar takes no leading `-`.**

| idx | letter | target | meaning |
|---|---|---|---|
| 0 | a | 0x0002C4 | `posflag = 2` — insert *after* posname |
| 1 | b | 0x0002D0 | `posflag = 1` — insert *before* posname |
| 2 | c | 0x000288 | `cflag++` — suppress "new archive." |
| 3 | d | 0x000234 | `verb = delete` (0x0009C6) |
| 4 | e | 0x0002D4 | usage() |
| 5 | f | 0x0002D4 | usage() |
| 6 | g | 0x0002D4 | usage() |
| 7 | h | 0x0002D4 | usage() |
| 8 | i | 0x0002D0 | `posflag = 1` — synonym of b |
| 9 | j | 0x0002D4 | usage() |
| 10 | k | 0x000292 | `kflag++` — keep file mtimes in `ar_date`, restore on extract |
| 11 | l | 0x00029C | `lflag++` — temp file in `.` instead of `$TMPDIR` |
| 12 | m | 0x000270 | `verb = move` (0x00072C) |
| 13 | n | 0x0002D4 | usage() |
| 14 | o | 0x0002D4 | usage() |
| 15 | p | 0x000264 | `verb = print` (0x000912) |
| 16 | q | 0x00024C | `verb = quick` (0x000AC0) |
| 17 | r | 0x000240 | `verb = replace` (0x0002E8) |
| 18 | s | 0x0002A6 | `sflag++` — maintain the ranlib directory |
| 19 | t | 0x000258 | `verb = table` (0x000C68) |
| 20 | u | 0x0002B0 | `uflag++` — with `r`, replace only if newer |
| 21 | v | 0x0002BA | `vflag++` — verbose |
| 22 | w | 0x0002D4 | usage() |
| 23 | x | 0x00027C | `verb = extract` (0x000D9E) |

`y` and `z` are past the bound and are rejected like `e`.
The verb pointer lives at DATA **0x0047AC**, initialised to `0x0000184E`
(`usage`); `main()` 0x0001CA rewrites it to `0x0002E8` (`replace`) if it is
still `usage` when the arguments have been parsed — that is how `ar lib.a f.o`
defaults to `r`.

### 3.2 printf conversion dispatch — DATA 0x004678, 15 entries × 6 bytes `[S]`

libc, listed only so nobody re-derives it.

* Dispatch site 0x002862–0x002878:
  ```
  movea.l #$4678, a0
  move.w  #$e, d1            ; 15 comparisons
  bra     .cmp
  .next:  addq.w #$4, a0
  .cmp:   cmp.w  (a0)+, d0
          dbeq   d1, .next
  movea.l (a0), a0
  jmp     (a0)
  ```
* **Count 15**, from `move.w #$e,d1` (dbcc runs d1+1 times). Entry layout is
  `{ short key; long handler; }`.
* The **last entry is the default**: its key `'D'` duplicates entry 0's, so it
  can never win a comparison, and when the loop falls through `a0` points at
  exactly that entry's handler field. Verified: after 15 comparisons
  `a0 = 0x0046CE`, and the long there is `0x00002720`, which is a real
  instruction address inside printf. The same idiom appears at 0x004406 —
  see §3.4.

| key | handler | | key | handler |
|---|---|---|---|---|
| `D` | 0x0028D0 | | `f` | 0x002930 |
| `O` | 0x002928 | | `g` | 0x002930 |
| `U` | 0x002908 | | `o` | 0x0028C8 |
| `X` | 0x00292C | | `r` | 0x0029B4 |
| `c` | 0x0029A0 | | `s` | 0x002964 |
| `d` | 0x00287E | | `u` | 0x0028B8 |
| `e` | 0x002930 | | `x` | 0x0028CC |
| | | | *(default)* | 0x002720 |

Note `%r` (0x0029B4): the non-standard Mark Williams "recursive printf"
conversion — its argument is a pointer to a `(format, args...)` block. It is
how `error()` 0x00173E implements varargs a decade before `vfprintf`. `%D`,
`%O`, `%U`, `%X` are the V7 long conversions.

### 3.3 Two small pointer tables — DATA 0x0046E2 and 0x0046EE `[I]`

Three longs each, both in libc's number formatter.

* 0x0046E2 → 0x003D96, 0x003D9A, 0x003D9E, indexed at 0x003D8A
* 0x0046EE → 0x003E5C, 0x003E58, 0x003E54, indexed at 0x003E1A

Not decoded. Both targets are inside the function pair 0x003D70/0x003DCA and
0x003E00/0x003E6C.

### 3.4 Character dispatch inside 0x004406 — DATA 0x0046FA, 6 entries × 6 `[S]`

libc; 0x004406 is called only from `mktmpname()` 0x002660 and is the
template-expander that turns the `XXXXXX` suffix into a unique name.

* Dispatch site 0x004422–0x004438, identical idiom to §3.2, `move.w #$5,d1`
  → 6 comparisons.
* **Count 6**, and again the last entry is the default: key `'*'` duplicates
  entry 0, and its handler field is what the fall-through reads.

| key | handler |
|---|---|
| `*` | 0x00445E |
| `?` | 0x004476 |
| `@` | 0x004480 |
| `_` | 0x004450 |
| `~` | 0x00443C |
| *(default)* | 0x004488 |

The key is `*(char *)0x004BC8`, i.e. a libc global, not a character from the
name — so this selects a *style* of unique-name generation, not a per-character
substitution. That byte is initialised to `'a'` (DATA 0x004BC8), which is not
one of the five keys, so in an unpatched binary the dispatch always takes the
default arm 0x004488. Not pursued further.

### 3.5 `_iob` — DATA 0x004A60, 3 pointers `[V]`

```
0x004A60 -> 0x004AAE  stdin
0x004A64 -> 0x004AC8  stdout
0x004A68 -> 0x004AE2  stderr
```

The three `FILE` structures are 26 (`0x1A`) bytes apart. ar reaches `stdout`
and `stderr` by their addresses (7 and 5 references). The error/EOF flag byte
is at **FILE + 0x16**, tested with mask `0x80`; ar checks it after every
`fread`/`fwrite` whose failure it cares about (0x00144A, 0x0011C8, 0x0012DC,
0x0015BE, 0x000C08).

### 3.6 Days per month — DATA 0x004A2E, 12 bytes `[V]`

`1f 1c 1f 1e 1f 1e 1f 1f 1e 1f 1e 1f` = 31 28 31 30 31 30 31 31 30 31 30 31.
libc's `localtime`; indexed at 0x0022FC, 0x0023C8 and 0x0024F8.

### 3.7 Not a table

`strings.txt` reports `0x0046D0  "' 0123456789ABCDEF"`. The leading `' `
is not part of the string: bytes `0x27 0x20` at 0x0046D0 are the low half of
the printf default-arm pointer `0x00002720` (§3.2). The digit string proper is
at **0x0046D2** and is referenced as `#$46d2` four times (0x002A96, 0x002AA8,
0x002B10, 0x002B24).

---

## 4. Storage map

### 4.1 DATA, ar's part (0x004610 .. 0x004970)

| Address | Size | Contents |
|---|---|---|
| 0x004610 | 96 | option dispatch table, §3.1 |
| 0x004670 | 7 | `"{NULL}"` (libc printf's `%s` of a null pointer) |
| 0x004678 | 90 | printf conversion table, §3.2 |
| 0x0046D2 | 17 | `"0123456789ABCDEF"` |
| 0x0046E2 | 12 | pointer table, §3.3 |
| 0x0046EE | 12 | pointer table, §3.3 |
| 0x0046FA | 36 | character dispatch, §3.4 |
| 0x004720 | 4 | `environ`, set by crt0 |
| 0x004724 | 50 | build stamp |
| 0x004756 | 3 | `"ar"` — crt0's default `argv[0]` |
| 0x00475A .. 0x00479C | | ar's diagnostic strings |
| **0x0047A8** | 2 | `status` — exit code; set to 1 by a non-fatal `error()` |
| **0x0047AA** | 2 | `posflag` — 0 none, 1 = `b`/`i`, 2 = `a` |
| **0x0047AC** | 4 | `verb` — function pointer, initialised to `0x0000184E` = `usage` |
| 0x0047B0 .. 0x00496E | | the rest of ar's strings |
| 0x004970 .. | | libc's DATA begins (`"GMT"` at 0x004974) |

### 4.2 BSS (0x004BCC .. 0x004F2E)

| Address | Size | Name | Refs |
|---|---|---|---|
| 0x004BCC | 4 | `arfp` — the archive | 41 |
| 0x004BD0 | 4 | `tmpfp` — the temp file | 15 |
| 0x004BD4 | 4 | `symfp` — scratch `ranlib.sym`, or NULL | 8 |
| 0x004BD8 | 14 | `arbuf.ar_name` | 10 |
| 0x004BE6 | 4 | `arbuf.ar_date` | 17 |
| 0x004BEA | 2 | `arbuf` owner field at +18 | 8 |
| 0x004BEC | 2 | `arbuf` owner field at +20 | 8 |
| 0x004BEE | 2 | `arbuf.ar_mode` | 9 |
| 0x004BF0 | 4 | `arbuf.ar_size` | 21 |
| 0x004BF4 | 2 | `nfiles` | 22 |
| 0x004BF6 | 4 | `files` — points into `argv` | 15 |
| 0x004BFA | 2 | `cflag` | 2 |
| 0x004BFC | 2 | `kflag` | 3 |
| 0x004BFE | 2 | `lflag` | 2 |
| 0x004C00 | 2 | `sflag` | 4 |
| 0x004C02 | 2 | `uflag` | 2 |
| 0x004C04 | 2 | `vflag` | 14 |
| 0x004C06 | 4 | `posname` | 9 |
| 0x004C0A | 4 | `arname` | 27 |
| 0x004C0E | 4 | `tmpname` | 15 |
| 0x004C12 | 512 | `iobuf` — `copy()`'s transfer buffer | 2 |
| 0x004E12 | 48 | l.out header buffer, §2 | |
| 0x004E42 | 22 | l.out symbol buffer, §2 | |
| 0x004E58 | 16 | **unreferenced** — see "What is not reconstructed" | 0 |
| 0x004E68 | 4 | `ranoff` — pre-swapped `ran_off` of the member in flight | 4 |
| 0x004E6C .. 0x004F2E | 194 | libc: stat's zero template (0x004ED8, 30 bytes), the GEMDOS DTA (0x004EF6) and its fields (0x004F05..0x004F13) | |

The BSS list above is exhaustive for ar: a whole-binary scan for operands in
`0x004610..0x004F2E` from instructions below 0x001DA2 produced exactly these
addresses and nothing else.

---

## 5. Command summary, as the code actually behaves

| Verb | Address | Temp file | ranlib | Notes |
|---|---|---|---|---|
| `r` replace | 0x0002E8 | yes | yes | the default when no verb letter is given |
| `m` move | 0x00072C | yes | yes | three passes; see `ar.c` |
| `d` delete | 0x0009C6 | yes | yes | exits 2 if any named member was not found |
| `q` quick | 0x000AC0 | no | **no** | appends blindly to EOF, no duplicate check |
| `p` print | 0x000912 | no | n/a | member bodies to stdout |
| `t` table | 0x000C68 | no | n/a | `v` adds owner/mode/size/ctime |
| `x` extract | 0x000D9E | no | n/a | `chmod` is a stub, so modes are not restored |

Modifiers: `a`/`b`/`i` positioning, `c` quiet create, `k` keep mtimes, `l`
local temp, `s` ranlib, `u` update-only, `v` verbose.

Behaviours worth knowing:

* **No leading `-`.** `ar rv lib.a x.o`, not `ar -rv`.
* **`ar_date` defaults to "now", not to the file's mtime.** `k` reverses that.
  So without `k`, `ar r` then `ar ru` is not idempotent in the way you might
  expect: `updatefilter()` compares `ar_date >= st_mtime` and a just-inserted
  member is always newer.
* **`ar q` does not update `ranlib.sym`** and does not remove a stale one, so
  a quick-appended library needs an `ar s` afterwards.
* **`wrapup()` reopens the archive `"wb"`** — it truncates before copying the
  temp file back. An I/O failure during copy-back destroys the archive.
* Only two diagnostics are non-fatal (`error(0, ...)`): "cannot create" and
  "Unable to set time for %s", both in `extract()`. Everything else exits 2
  immediately.

---

## 6. Provenance: the `/usr/src/cmd/` tree

The brief asked for corroborating evidence either way. What this binary shows:

**Supporting a shared Unix-utilities codebase distinct from the compiler:**

1. The build stamps. `AR.PRG` = `/usr/src/cmd/ar`, `LD.PRG` = `/usr/src/cmd/nld/`;
   every compiler pass is `/usr/src/c/m68000/st/<pass>/<pass>`. Two trees,
   and ar/ld are in the one whose name is the Unix convention for the
   user-command directory.
2. **The archive format is PDP-11.** `swapl()` produces the mixed-endian long
   of V7-on-PDP-11 — high word first, bytes swapped within each word — and
   not the fully little-endian 8086 long. A format designed on a 68000 would
   simply have been big-endian; a format designed on an 8086 would be
   little-endian. This one was designed on a PDP-11 and ported by adding
   swappers, which is exactly what a Coherent-derived `ar` would look like.
3. The header is the V7 `ar` header with the two owner fields widened from
   `char` to `short` (26 bytes becomes 28). Same fields, same order,
   14-character names.
4. The `struct stat` this ar consumes is byte-for-byte the V7 30-byte one
   (§1.4), even though most of its fields cannot be filled on the ST.
5. The `%r` conversion in printf, and `error(fatal, fmt, ...)` implemented as
   `fprintf(stderr, "%r", &fmt)` — a Mark Williams idiom, present here and
   available to any of the tools.
6. `'\\'` is hard-coded as the path separator in three places (0x000F1A,
   0x00131E, 0x00262C) rather than being a `#define` used once, which is the
   look of a Unix source lightly retrofitted for GEMDOS rather than written
   for it.

**Corroboration from LD.PRG, read directly for this cross-check:**

7. LD tests the same `0xFF5D` (LD 0x000AFE) and the same `0x0107` (LD
   0x000DF6, 0x000F4C, 0x001698); AS writes `0x0107` (AS 0x0037F2).
8. LD's swappers are its own 0x0047B0 (word) and 0x0047A2 (long), used on
   exactly `ar_date` and `ar_size` — the same two fields, the same offsets.
9. The `ran_off` base agrees exactly (§1.5). Two independently written
   routines that must agree on an undocumented convention, and do.

**What this does *not* establish:** nothing here proves the two programs share
*source files*. The helper routines are duplicated, not shared — ar's swappers
are at 0x0036AA/0x0036B8, LD's at 0x0047A2/0x0047B0, and both are statically
linked copies. Common libc, common conventions, common ancestry: yes. A
literally shared `ar.h`: consistent with, but not demonstrated by, this
binary.

---

## 7. What is not reconstructed

Also listed at the foot of `ar.c`; repeated here with sizes.

1. **crt0, 0x000000 .. 0x000110, 272 bytes.** `[S]` Control flow read, not
   transcribed. Rebuilds `argv` from the basepage command tail, honours an
   `ARGV=` environment marker (vector kept at DATA 0x004B4C), stores `environ`
   at DATA 0x004720, defaults `argv[0]` to `"ar"`, `Mshrink`s using the stack
   size long at DATA 0x004B9E (`0x800`, overwritten with the stack limit),
   opens the console twice when there was no command tail, calls `main`,
   exits with its value.

2. **The bundled libc, 0x001DA2 .. 0x004610, 10,862 bytes, 79 call targets.**
   `[I]` The boundary is exact, proven two ways: no instruction at or above
   0x001DA2 calls anything below it, and none touches any ar global. Only the
   entry points ar uses are named (see `ar.c`). Three pieces are documented
   above anyway: printf 0x0026F4 with its table (§3.2), `stat` 0x003ADC
   (§1.4), and `chmod` 0x0036C0, which is literally `clr.w d0 ; rts` — a stub,
   so `ar x` never restores permissions.

3. **l.out header fields at +4, +40 and +44** (BSS 0x004E16, 0x004E3A,
   0x004E3E). Never referenced by ar; their meaning has to come from AS or LD.
   Likewise, the seven longs at +8..+35 are summed with indices 2 and 5
   omitted, and which is which is not determinable from a program that only
   steps over them.

4. **Symbol type bits.** `0x10` = external and low nibble `0x0A` = the
   excluded class are `[S]` — inferred from what is kept and dropped, not read
   from a definition.

5. **BSS 0x004E58 .. 0x004E67, 16 bytes.** Between the 22 bytes of the symbol
   buffer and `ranoff` at 0x004E68. No instruction anywhere in the binary
   references it. Most likely `struct ldsym` was declared larger than the 22
   bytes ar actually reads — 38 bytes would exactly close the gap.

6. **DATA 0x004970 .. 0x004BCC, 604 bytes — libc's.** Time-zone rule string
   (0x0049B4 `"-1.1.4:-1.1.10:2:60......"`), `asctime` template
   (0x0049D8 `"AAA AAA DD DD:DD:DD DDDD"`), day and month names, days per
   month (§3.6), `_iob` (§3.5) and the three FILE structures, printf's
   floating-point apology (0x004AFC), the GEMDOS drive-letter table
   (0x004B44 `"?:\*.*"` and 0x004B50 `"KPCCAP??..."`), malloc's arena head
   (0x004B70..0x004BA0) and `"Bad pointer in free."`.

7. **BSS 0x004E6C .. 0x004F2E, 194 bytes — libc's**, including the 30-byte
   zero template `stat` copies from (0x004ED8), the GEMDOS DTA (0x004EF6) and
   the fields extracted from it (0x004F05..0x004F13).
