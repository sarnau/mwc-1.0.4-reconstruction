# DB.PRG static tables

`DB.PRG` — the Mark Williams C 1.0.4 debugger for the Atari ST
(disk2, dated 3 July 1986).  No symbol table; every name below is mine.

    TEXT  0x000000 - 0x008260   33,376 bytes
    DATA  0x008260 - 0x009E58    7,160 bytes
    BSS   0x009E58 - 0x00A726    2,254 bytes
    file offset = 28 + address

Confidence is per claim:

    [V] read instruction by instruction
    [S] layout / control flow verified, code paraphrased
    [I] identified from strings or the call graph, body not transcribed


## The tables tile DATA exactly, twice

This is the strongest evidence for the entry counts and it is worth stating
before anything else.  Two runs of DATA are *entirely* table, contiguous, with
no slack byte anywhere:

| Run | Bytes | Contents |
|---|---|---|
| 0x008260 - 0x0086B6 | 1110 | 21 tables (list below) |
| 0x0086BE - 0x008746 | 136 | printf conversion table, hex digits, 2 stdio jump tables |
| 0x008868 - 0x008C40 | 984 | numfmt[16], ccname[16], the 107-entry disassembler table |

Run 1 tiles like this — each row's end address is the next row's start:

    0x8260 +7*6=42  -> 0x828A   eaexcl      EA-exclusion letters
    0x828A +5*4=20  -> 0x829E   ea7tab      mode-7 sub-modes
    0x829E +8*4=32  -> 0x82BE   eatab       addressing modes 0..7
    0x82BE +5*6=30  -> 0x82DC   ctlregtab   movec control registers
    0x82DC +7*4=28  -> 0x82F8   sizetab     <Ns> size-field rules
    0x82F8 +26*4=104-> 0x8360   phtab       <a>..<z> placeholder handlers
    0x8360 +18*4=72 -> 0x83A8   opttab      command-line option letters
    0x83A8 +3*4=12  -> 0x83B4   argtab0     no -mode, by argc
    0x83B4 +3*4=12  -> 0x83C0   argtab_c    -c, by argc
    0x83C0 +3*4=12  -> 0x83CC   argtab_k    -k, by argc
    0x83CC +3*4=12  -> 0x83D8   argtab_o    -o, by argc
    0x83D8 +7*6=42  -> 0x8402   modetab     -mode letter -> setup routine
    0x8402 +3*4=12  -> 0x840E   (3-way)
    0x840E +5*6=30  -> 0x842C   linecmdtab  ':' '=' '?' NL
    0x842C +4*4=16  -> 0x843C   (4-way)
    0x843C +11*6=66 -> 0x847E   fmtmodtab   format-string modifier letters
    0x847E +15*6=90 -> 0x84D8   fmtlettab   format letters (b c f h i l p s v w C F S Y)
    0x84D8 +7*6=42  -> 0x8502   esctab      C escape characters
    0x8502 +9*4=36  -> 0x8526   basetab     input radix 8..16
    0x8526 +19*6=114-> 0x8598   cmdtab      THE COMMAND TABLE
    0x8598 +4*4=16  -> 0x85A8   (4-way)
    0x85A8 +4*6=24  -> 0x85C0   'b'/'r'/'s' sub-letters
    0x85C0 +5*6=30  -> 0x85DE   unary operators
    0x85DE +6*4=24  -> 0x85F6   (6-way)
    0x85F6 +8*6=48  -> 0x8626   binary operators
    0x8626 +12*4=48 -> 0x8656   (12-way)
    0x8656 +4*6=24  -> 0x866E   space letters d/i/u
    0x866E +6*4=24  -> 0x8686   segment code -> eligibility
    0x8686 +9*4=36  -> 0x86AA   (9-way)
    0x86AA +3*4=12  -> 0x86B6   (3-way), then the string "{NULL}"

That is 1110 bytes with every boundary landing on the next table's first
byte and the last one landing on a string.  **[V]**

**A false string to be aware of.**  `strings.txt` reports
`0x008716 'bv0123456789ABCDEF'`.  There is no `"bv"`: bytes 0x8716-0x8717 are
the low half of the pointer `0x00006276`, the sentinel entry of the printf
conversion table at 0x86BE.  The hex-digit array really starts at 0x8718 and
is 16 bytes; its NUL terminator at 0x8728 is the first (zero) byte of the
jump table that begins there.  This is exactly the "scan DATA for plausible
runs" trap BRIEF.md warns about, and it was caught only by finding the
indexing sites. **[V]**


## Two shapes of table

Everything in DB is one of two shapes.

**A. `switch` jump table** — 4-byte code addresses, preceded by a
`cmpi.w #N / bhi` bound and indexed `base + i*4`:

    lsl.w   #$2, d0
    movea.w d0, a0
    adda.l  #$<base>, a0
    movea.l (a0), a0
    jmp     (a0)

Entry count = `N+1` from the bound.

**B. keyed linear search** — 6-byte entries `{ word key; long handler; }`,
searched with `dbeq`:

    movea.l #$<base>, a0
    move.w  #$<n>, d1
    bra     .cmp
    .next:  addq.w #$4, a0
    .cmp:   cmp.w  (a0)+, d0
            dbeq   d1, .next
            movea.l (a0), a0
            jmp    (a0)

Entry count = `n+1`.  **The last entry is a sentinel**: its key is a copy of
some earlier key (so it can never match) and its *pointer* is what `a0` lands
on when `dbeq` runs out, i.e. the default arm.  So a table with `n+1` entries
has `n` live keys and one default.  This idiom is used 13 times and is the
reason every keyed count below is odd-looking.  **[V]**

`show.py`'s `jumptabs` finder only reports shape A when the `adda.l` is
immediately followed by `movea.l (a0),a0 / jmp (a0)`; five of DB's shape-A
sites end in `bra` to a shared `jmp` and are missed.  They are listed here.


# 1. The command table — DATA 0x008526

* Shape B.  **19 entries x 6 bytes** = 18 commands + default.
* Dispatch site 0x00317C (`cmdloop`); the `dbeq` is at 0x0031A0, the bound
  `move.w #$12, d1` at 0x003196.  Index expression: the command letter
  returned by `getcmdchar()` (0x0041A8) in `d0`.  0x00317C is reached
  from the main loop at 0x001E6E via 0x002640 -> 0x0026A6 -> 0x002762.
* Count also confirmed by the tiling: 0x8526 + 114 = 0x8598.  **[V]**

| # | addr | key | char | handler | what it does |
|---|---|---|---|---|---|
| 0 | 0x8526 | 0x3D | `=` | 0x0031C8 | print the expression's value in octal (`"%lo"`, 0x9640) **[V]** |
| 1 | 0x852C | 0x3F | `?` | 0x0031F6 | examine **instruction space** with a format string **[S]** |
| 2 | 0x8532 | 0x61 | `a` | 0x003218 | print the current line/args (0x4068, 0x403C, 0x4266) **[S]** |
| 3 | 0x8538 | 0x62 | `b` | 0x003266 | **set breakpoint** — "Cannot set breakpoint" 0x9652 **[V]** |
| 4 | 0x853E | 0x63 | `c` | 0x0032CE | **continue** — clears runstate 0xA282, falls into `run()` **[V]** |
| 5 | 0x8544 | 0x64 | `d` | 0x003316 | **delete breakpoint** — "Cannot delete breakpoint" 0x9668; sub-letter `r`/`s`/`a`, `a` = delete all (0x36BE) **[V]** |
| 6 | 0x854A | 0x65 | `e` | 0x00338E | print `"Breakpoint"`-class status then 0x223A **[S]** |
| 7 | 0x8550 | 0x66 | `f` | 0x0033CA | print the current **fault** (0xA0A2, else "No fault" 0x9686) **[V]** |
| 8 | 0x8556 | 0x6B | `k` | 0x0033F6 | **kill / send signal** — "No signal specified" 0x968F, "Cannot send %d" 0x96A3 **[V]** |
| 9 | 0x855C | 0x6D | `m` | 0x003442 | print the address **map** (0x39F0, `"%-14s %s"` 0x9631) **[S]** |
| 10 | 0x8562 | 0x6E | `n` | 0x003458 | set the **radix** in DATA 0x93B2 via basetab — "No input base specified" 0x96B2, "Bad input base" 0x96CA.  Its diagnostics say *input* base but the only reader is `putlong()` at 0x004AC0, which formats **output**. **[V]** |
| 11 | 0x8568 | 0x6F | `o` | 0x0034A4 | set the byte-**order** option in DATA 0x93B0; the only reader is 0x004324, `if (opt == 1)` swap adjacent bytes across every target transfer. **Not** the output radix. **[V]** |
| 12 | 0x856E | 0x70 | `p` | 0x0034C6 | 0x38AA — print registers / process state **[I]** |
| 13 | 0x8574 | 0x71 | `q` | 0x0034DC | **quit** (0x15DE -> `exit()`), unless the expression is 0 **[V]** |
| 14 | 0x857A | 0x72 | `r` | 0x003506 | **run** the target (0x0490); requires 0xA276 **[S]** |
| 15 | 0x8580 | 0x73 | `s` | 0x003528 | **single step**, count in 0xA280, runstate 0xA282 = 2, format `"i+.?i"` 0x96D9 **[V]** |
| 16 | 0x8586 | 0x74 | `t` | 0x0035C0 | **stack traceback** (0x05C4); requires 0xA276 **[S]** |
| 17 | 0x858C | 0x78 | `x` | 0x0035F0 | exit-with-value / detach (0x4170 on 0x9D58) **[S]** |
| 18 | 0x8592 | 0x3D | — | 0x0031A8 | **default**: `"Illegal command"` (0x96DF), then skip to newline **[V]** |

Sentinel note: entry 18's key `0x3D` duplicates entry 0's, so it never matches;
its pointer at 0x8594 is the `dbeq`-exhausted target.  **[V]**

Two auxiliary tables belong to commands:

* **basetab, DATA 0x008502**, shape A, **9 entries**, dispatch 0x003496,
  bound `cmpi.w #$8` at 0x00348A, index `base - 8` (`subq.w #$8, d0` at
  0x003488).  Only 8, 10 and 16 are legal: indices 0, 2 and 8 point at
  0x362C/0x3636/0x363A which store 8/10/16 into DATA 0x93B2; every other
  index points at 0x363E, `"Bad input base"`.  **[V]**
* **DATA 0x0085A8**, shape B, **4 entries**, dispatch 0x00383A: keys
  `'b'` 0x3844, `'r'` 0x3848, `'s'` 0x384C, sentinel -> 0x384E.  The
  breakpoint-kind letter of `b`/`d`.  **[V]**


# 2. Command-line options — DATA 0x008360 and five satellites

`setup(argc, argv)` is 0x001650.

**opttab, DATA 0x008360** — shape A, **18 entries**, dispatch 0x00168C,
bound `cmpi.w #$11` at 0x001682, index `c - 'c'` (`subi.w #$63, d0` at
0x00167E).  0x8360 + 72 = 0x83A8, the next table. **[V]**

| idx | letter | target | meaning |
|---|---|---|---|
| 0 | `c` | 0x1698 | mode letter (rejects a second one) |
| 2 | `e` | 0x1698 | mode letter |
| 3 | `f` | 0x1698 | mode letter |
| 8 | `k` | 0x1698 | mode letter — **not documented in the usage string** |
| 12 | `o` | 0x1698 | mode letter |
| 15 | `r` | 0x16A6 | set flag 0xA27A |
| 16 | `s` | 0x16B0 | set flag 0xA27C |
| 17 | `t` | 0x16BA | set flag `d4` (open `con:` and write three bytes) |
| 1,4-7,9-11,13,14 | `d g h i j l m n p q` | 0x16BE | usage error (0x00198A) |

The usage string is `"Usage: db [-cefort] [object file] [auxiliary file]"`
(0x9405), so `-k` is an undocumented mode. **[V]**

**modetab, DATA 0x0083D8** — shape B, **7 entries**, dispatch 0x0016E2,
`move.w #$6, d1` at 0x0016D8, index = the saved mode letter in `d6`.

| addr | key | mode | target |
|---|---|---|---|
| 0x83D8 | 0x00 | (none) | 0x16EE -> argtab0 |
| 0x83DE | `c` | 0x1778 -> argtab_c |
| 0x83E4 | `e` | 0x179E (open + `Pexec`-attach path, 0x23C0/0x2544) |
| 0x83EA | `f` | 0x17FC (sets 0xA298; -> 0x1CAA) |
| 0x83F0 | `k` | 0x1848 -> argtab_k |
| 0x83F6 | `o` | 0x18B2 -> argtab_o |
| 0x83FC | 0x00 | sentinel -> 0x1916 |

**argtab0 0x83A8 / argtab_c 0x83B4 / argtab_k 0x83C0 / argtab_o 0x83CC** —
shape A, **3 entries each**, dispatches at 0x0016FE, 0x001788, 0x001858,
0x0018C0, all bounded `cmpi.w #$2` on `argc - 1`, all `bra` to the shared
`movea.l (a0),a0 / jmp (a0)` at 0x0016E6 (which is why `jumptabs` misses
them).  **[V]**

| table | argc=1 | argc=2 | argc=3 |
|---|---|---|---|
| 0x83A8 (none) | 0x1708 `l.prg`+`core` | 0x172C argv1 + `core` | 0x175A argv1 + argv2 |
| 0x83B4 (`-c`) | 0x1708 | 0x1794 `l.prg` + argv1 | 0x175A |
| 0x83C0 (`-k`) | 0x1864 `\tos.sym` | 0x1882 argv1 | 0x1894 argv1 + argv2 |
| 0x83CC (`-o`) | 0x18CC `l.prg` | 0x18E0 argv1 | 0x18EE argv1 + argv2 |

Default object file `"l.prg"` (0x939E), default core file `"core"` (0x93A4),
`-k` default `"\tos.sym"` (0x93EE).  **[V]**


# 3. The disassembler

## 3.1 optab — DATA 0x0088E8, 107 entries x 8 bytes

    struct dis { unsigned short match, mask; char *fmt; };

* **Scan site** 0x000BBE in `disasm(char *buf, int space)` (0x000B8A):
  `movea.l #$88e8, a4` then `tst.l $4(a4) / beq` — the loop stops on the
  first entry whose `fmt` pointer is NULL, and `addq.l #$8, a4` is the
  stride.  **[V]**
* **Count 107**: the terminator `{0,0,0}` is at 0x008C40, so
  (0x8C40 - 0x88E8) / 8 = 107 exactly, and 0x8C48 is the first string of
  `numfmt[]`.  **[V]**
* **Match test** (0x000BCA-0x000BD4): `if ((insn & e->mask) == e->match)`,
  then `expand(buf, space, e->fmt, insn)` (0x000C2A).  **Expansion can fail**
  — it returns NULL when an operand field is illegal for that mnemonic — and
  the scan then continues with the next entry.  This is what lets the table
  be a plain linear search with overlapping patterns.  **[V]**
* If nothing matches, `".word     %04x"` (0x8824) and the pc advances 2.  **[V]**

The table is in **alphabetical order by mnemonic**, which also happens to
put the tighter mask first in every ambiguous pair (`add` D000/F100 before
`adda` D000/F000; `sub`/`suba`; `cmp`/`cmpa`).  **[V]**

Full contents (`\t` shown literally):

```
  0 C100/F1F8  abcd.b\t<1d>, <d>          54 46C0/FFC0  move<6s>\t<ea>, sr
  1 C108/F1F8  abcd.b\t-(<1a>), -(<a>)    55 40C0/FFC0  move.w\tsr, <eap>
  2 D000/F100  add<s>\t<e>, <d>           56 4E68/FFF8  move.l\tusp, <1a>
  3 D100/F100  add<s>\t<d>, <edap>        57 4E60/FFF8  move.l\t<1a>, usp
  4 D000/F000  adda<4s>\t<e>, <a>         58 2040/E1C0  movea<3s>\t<e>, <a>
  5 0600/FF00  addi<s>\t<i>, <eap>        59 4E7A/FFFF  movec.l\t<k>, <x>
  6 5000/F100  addq<s>\t<q>, <ep>         60 4E7B/FFFF  movec.l\t<x>, <k>
  7 D100/F138  addx<s>\t<1d>, <d>         61 4880/FF80  movem<2s>\t<r>, <eda+p>
  8 D108/F138  addx<s>\t-(<1a>), -(<a>)   62 4C80/FF80  movem<t><2s>\t<eda-i>, <r>
  9 C000/F100  and<s>\t<ea>, <d>          63 0188/F1B8  movep<2s>\t<d>, <l>(<1a>)
 10 C100/F100  and<s>\t<d>, <edap>        64 0108/F1B8  movep<2s>\t<l>(<1a>), <d>
 11 0200/FF00  andi<s>\t<i>, <eap>        65 7000/F100  moveq.l\t<1q>, <d>
 12 023C/FFFF  andi.b\t<b>, ccr           66 0E00/FF00  moves<s><u>\t<edap>, <x>
 13 027C/FFFF  andi.w\t<w>, sr            67 0E00/FF00  moves<s>\t<x>, <edap>
 14 E000/F018  as<y><s>\t<c>, <1d>        68 C1C0/F1C0  muls<6s>\t<ea>, <d>
 15 E0C0/FEC0  as<y>\t<edap>              69 C0C0/F1C0  mulu<6s>\t<ea>, <d>
 16 6000/F000  b<1z>\t<p>                 70 4800/FFC0  nbcd.b\t<eap>
 17 0140/F1C0  bchg<5s>\t<d>, <eap>       71 4400/FF00  neg<s>\t<eap>
 18 0840/FFC0  bchg<5s>\t<b>, <eap>       72 4000/FF00  negx<s>\t<eap>
 19 0180/F1C0  bclr<5s>\t<d>, <eap>       73 4E71/FFFF  nop
 20 0880/FFC0  bclr<5s>\t<b>, <eap>       74 4600/FF00  not<s>\t<eap>
 21 6000/FF00  bra\t<p>                   75 8000/F100  or<s>\t<ea>, <d>
 22 01C0/F1C0  bset<5s>\t<d>, <eap>       76 8100/F100  or<s>\t<d>, <edap>
 23 08C0/FFC0  bset<5s>\t<b>, <eap>       77 0000/FF00  ori<s>\t<i>, <eap>
 24 6100/FF00  bsr\t<p>                   78 003C/FFFF  ori.b\t<b>, ccr
 25 0100/F1C0  btst<5s>\t<d>, <ea>        79 007C/FFFF  ori.w\t<w>, sr
 26 0800/FFC0  btst<5s>\t<b>, <eai>       80 4840/FFC0  pea.l\t<eda+-i>
 27 4180/F1C0  chk<6s>\t<ea>, <d>         81 4E70/FFFF  reset
 28 4200/FF00  clr<s>\t<eap>              82 E018/F018  ro<y><s>\t<c>, <1d>
 29 B000/F100  cmp<s>\t<e>, <d>           83 E6C0/FEC0  ro<y>\t<edap>
 30 B000/F000  cmpa<4s>\t<e>, <a>         84 E010/F018  rox<y><s>\t<c>, <1d>
 31 0C00/FF00  cmpi<s>\t<i>, <eap>        85 E4C0/FEC0  rox<y>\t<edap>
 32 B108/F138  cmpm<s>\t(<1a>)+, (<a>)+   86 4E74/FFFF  rtd\t<l>
 33 50C8/F0F8  db<z>\t<1d>, <1p>          87 4E73/FFFF  rte
 34 81C0/F1C0  divs<6s>\t<ea>, <d>        88 4E77/FFFF  rtr
 35 80C0/F1C0  divu<6s>\t<ea>, <d>        89 4E75/FFFF  rts
 36 B100/F100  eor<s>\t<d>, <eap>         90 8100/F1F8  sbcd.b\t<1d>, <d>
 37 0A00/FF00  eori<s>\t<i>, <eap>        91 8108/F1F8  sbcd.b\t-(<1a>), -(<a>)
 38 0A3C/FFFF  eori.b\t<b>, ccr           92 50C0/F0C0  s<z>.b\t<eap>
 39 0A7C/FFFF  eori.w\t<w>, sr            93 4E72/FFFF  stop\t<w>
 40 C140/F1F8  exg.l\t<d>, <1d>           94 9000/F100  sub<s>\t<e>, <d>
 41 C148/F1F8  exg.l\t<a>, <1a>           95 9100/F100  sub<s>\t<d>, <edap>
 42 C188/F1F8  exg.l\t<d>, <1a>           96 9000/F000  suba<4s>\t<e>, <a>
 43 4880/FFB8  ext<2s>\t<1d>              97 0400/FF00  subi<s>\t<i>, <eap>
 44 4AFC/FFFF  illegal                    98 5100/F100  subq<s>\t<q>, <ep>
 45 4EC0/FFC0  jmp\t<eda+-i>              99 9100/F138  subx<s>\t<1d>, <d>
 46 4E80/FFC0  jsr\t<eda+-i>             100 9108/F138  subx<s>\t-(<1a>), -(<a>)
 47 41C0/F1C0  lea.l\t<eda+-i>, <a>      101 4840/FFF8  swap.w\t<1d>
 48 4E50/FFF8  link\t<1a>, <l>           102 4AC0/FFC0  tas.b\t<eap>
 49 E008/F018  ls<y><s>\t<c>, <1d>       103 4E40/FFF0  trap\t<v>
 50 E2C0/FEC0  ls<y>\t<edap>             104 4E76/FFFF  trapv
 51 0000/C000  move<1s>\t<e>, <1eap>     105 4A00/FF00  tst<s>\t<eap>
 52 42C0/FFC0  move.w\tccr, <eap>        106 4E58/FFF8  unlk\t<1a>
 53 44C0/FFC0  move<6s>\t<ea>, ccr
```

**The table is 68010-aware**: `movec`, `moves`, `rtd`, and the control-register
names `sfc`/`dfc`/`usp`/`vbr`.  It has no 68020 or FPU entries.  **[V]**

## 3.2 The `<...>` format mini-language

`expand()` (0x000C2A) makes **two passes over the format string**:

* **Pass 1, 0x000C46-0x000D2E — validation only.**  It looks only at
  `<[digit]e...>` groups.  Extracts `mode` and `reg`:
  * no digit prefix: `mode = (insn>>3)&7`, `reg = insn&7`  (0x000C8A)
  * digit prefix:    `mode = (insn>>6)&7`, `reg = (insn>>9)&7` (0x000C98)
    — i.e. a leading digit selects the *other* (destination) operand field.
  * if `mode == 1` set the "operand is an address register" flag (0x000CAE);
    if `mode == 7 && reg > 4` return NULL (0x000CBA).
  * Then each letter up to `>` is looked up in **eaexcl** and **excludes**
    an addressing mode.  Returning NULL rejects the whole table entry.
* **Pass 2, 0x000D32 onward — emission**, driven by **phtab**.

**eaexcl, DATA 0x008260** — shape B, **7 entries**, dispatch 0x000CEC.
The letters *exclude* modes, they do not permit them:

| addr | key | letter | handler | rejects |
|---|---|---|---|---|
| 0x8260 | 0x2B | `+` | 0x0D20 | mode 3, `(An)+` |
| 0x8266 | 0x2D | `-` | 0x0D26 | mode 4, `-(An)` |
| 0x826C | 0x61 | `a` | 0x0D16 | mode 1, `An` |
| 0x8272 | 0x64 | `d` | 0x0D1C | mode 0, `Dn` |
| 0x8278 | 0x69 | `i` | 0x0D08 | mode 7 reg 4, `#imm` |
| 0x827E | 0x70 | `p` | 0x0CF6 | mode 7 reg 2/3 (PC-relative) **and falls through into the `i` test**, so `p` also rejects `#imm` |
| 0x8284 | 0x2B | — | 0x0CCC | sentinel: unknown letter, keep scanning |

So `<eap>` = data-alterable, `<eda+-i>` = control (`jmp`, `jsr`, `lea`, `pea`),
`<edap>` = memory-alterable.  The `p` fall-through at 0x000D06 -> 0x000D08 is
the load-bearing instruction. **[V]**

**phtab, DATA 0x0082F8** — shape A, **26 entries**, dispatch 0x000D80,
bound `cmpi.w #$19` at 0x000D74, index `letter - 'a'` (`subi.w #$61, d0` at
0x000D70).  0x82F8 + 104 = 0x8360.  **[V]**

| letter | handler | emits |
|---|---|---|
| `a` | 0x0D8E | `a<n>` — reg from bits 11-9, or 2-0 if a digit prefix |
| `b` | 0x0DB0 | byte immediate from the next extension word |
| `c` | 0x0DD6 | shift count: bit 5 selects `d<n>` or `<1q>` |
| `d` | 0x0D8E | `d<n>` (same handler; the letter itself is printed) |
| `e` | 0x0DE4 | **effective address** -> eatab |
| `f` `g` `h` `j` `m` `n` `o` | 0x1484 | unused: skip to `>` |
| `i` | 0x10B2 | immediate, width from the current size |
| `k` | 0x1138 | movec control register -> ctlregtab |
| `l` | 0x11A2 | 16-bit displacement / `link` offset |
| `p` | 0x11C0 | branch target, printed as an address |
| `q` | 0x122A | quick immediate (`addq`/`subq`/`moveq`) |
| `r` | 0x125A | `movem` register list |
| `s` | 0x12C4 | **size suffix** -> sizetab |
| `t` | 0x1396 | `movem` direction marker |
| `u` | 0x13A6 | `moves` direction (bit 0x800 of the extension word) |
| `v` | 0x13C4 | `trap` vector, `insn & 0xF` |
| `w` | 0x11A2 | 16-bit immediate (same handler as `l`) |
| `x` | 0x1404 | `moves`/`movec` register: `a`/`d` + number from ext bits 14-12 |
| `y` | 0x143C | shift direction: bit 8 -> `l` else `r` |
| `z` | 0x144C | **condition code** -> ccname |

`\t` (0x09) in a format string is not a tab: 0x00148E pads with spaces to
column 10.  **[V]**

**eatab, DATA 0x00829E** — shape A, **8 entries**, dispatch 0x000E1C
(via the shared `jmp` at 0x000D86), bound `cmpi.w #$7` at 0x000E10,
index = the 3-bit mode.  **[V]**

| mode | handler | prints |
|---|---|---|
| 0 | 0x0E26 | `d<n>` |
| 1 | 0x0E30 | `a<n>` |
| 2 | 0x0E34 | `(a<n>)` |
| 3 | 0x0E4A | `(a<n>)+` |
| 4 | 0x0E64 | `-(a<n>)` |
| 5 | 0x0E6A | `<d16>(a<n>)` |
| 6 | 0x0EA0 | `<d8>(a<n>,{a\|d}<i>.{w\|l})` |
| 7 | 0x0F3A | -> ea7tab |

**ea7tab, DATA 0x00828A** — shape A, **5 entries**, dispatch 0x000F48,
bound `cmpi.w #$4` at 0x000F3C, index = the 3-bit register field.  **[V]**

| reg | handler | mode |
|---|---|---|
| 0 | 0x0F52 | `abs.w` |
| 1 | 0x0F9A | `abs.l` |
| 2 | 0x0FD8 | `d16(pc)` |
| 3 | 0x1030 | `d8(pc,Xn)` |
| 4 | 0x10B2 | `#imm` |

**sizetab, DATA 0x0082DC** — shape A, **7 entries**, dispatch 0x0012D4,
bound `cmpi.w #$6` at 0x0012C8, index = **the digit that precedes `s`** in
`<Ns>` (default 0).  This is the whole reason the digit prefix exists.
After the rule runs, 0x001372 emits `'.'` followed by `"bwl"[size]`
(DATA 0x8851); if the size came out byte (0) and the address-register flag
from pass 1 is set, the entry is rejected.  **[V]**

| N | handler | rule | used by |
|---|---|---|---|
| 0 | 0x12E2 | `(insn>>6)&3`, reject 3 | most |
| 1 | 0x12FA | `((insn>>12)&3)-1`, reject -1, then `^3` | `move`, `movea` via `<1s>` |
| 2 | 0x1324 | `((insn>>6)&1)+1` | `ext`, `movem`, `movep` |
| 3 | 0x1330 | `(((insn>>12)&1)^1)+1` | `movea<3s>` |
| 4 | 0x1340 | `(insn>>6)&7`: 3 -> w, 7 -> l, else reject | `adda`/`cmpa`/`suba` |
| 5 | 0x1362 | `mode==0 ? long : byte` | `bchg`/`bclr`/`bset`/`btst` |
| 6 | 0x1372 | no extraction (word) | `chk`, `divs`, `divu`, `muls`, `mulu`, `move ea,ccr/sr` |

**ctlregtab, DATA 0x0082BE** — shape B, **5 entries**, dispatch 0x001164,
index = the 12-bit control-register field of the `movec` extension word.
0x000 `sfc` (0x1170), 0x001 `dfc` (0x117A), 0x800 `usp` (0x1184),
0x801 `vbr` (0x118E), sentinel -> 0x1198 `"<bad control>"` (0x8843).  **[V]**
These are exactly the 68010's four control registers. **[V]**

**ccname, DATA 0x0088A8** — 16 x `char *`, index site 0x001472,
index `(insn>>8)&0xF` (0x00144C).  `t f hi ls cc cs ne eq vc vs pl mi ge lt gt le`
— the standard 68000 condition field.  `<1z>` (digit prefix) additionally
rejects codes < 2 at 0x001456, because `bra`/`bsr` have their own table
entries.  **[V]**


# 4. Display formats

**numfmt, DATA 0x008868** — 16 x `char *`.  Index site 0x001584 inside
`numfmt(int size, int base)` (0x0014F8):

    size = strchr("bwlv", size) - "bwlv";   /* DATA 0x8858 */
    base = strchr("duox", base) - "duox";   /* DATA 0x885F */
    return fmt[size*4 + base];              /* lsl.l #$4 + lsl.l #$2 */

`'f'`/`'F'` short-circuit to `"%g"` (0x8855) and `'h'` is folded to `'w'`.
Unknown size or base yields `"?"` (0x885D / 0x8864).  **[V]**

| size \ base | `d` | `u` | `o` | `x` |
|---|---|---|---|---|
| `b` byte | `%4d` | `%3u` | `%04o` | `%02x` |
| `w` word | `%6d` | `%5u` | `%07o` | `%04x` |
| `l` long | `%10ld` | `%11lu` | `%012lo` | `%08lx` |
| `v` value | `%8ld` | `%8lu` | `%09lo` | `%06lx` |

**fmtlettab, DATA 0x00847E** — shape B, **15 entries**, dispatch 0x002D82
inside `showitem()` (0x002D62), index = the format letter.
This is DB's `adb`-style format alphabet.  **[V] for the table, [I] for the
handler bodies except where noted.**

| addr | letter | handler |
|---|---|---|
| 0x847E | `C` | 0x2E38 |
| 0x8484 | `F` | 0x2EC8 |
| 0x848A | `S` | 0x2FDA (shared with `s`) |
| 0x8490 | `Y` | 0x308A |
| 0x8496 | `b` | 0x2D98 (byte) |
| 0x849C | `c` | 0x2DFE (character; uses esctab) |
| 0x84A2 | `f` | 0x2E7A (float) |
| 0x84A8 | `h` | 0x2EF4 |
| 0x84AE | `i` | 0x2F38 (**instruction** — calls the disassembler) |
| 0x84B4 | `l` | 0x2F54 (long) |
| 0x84BA | `p` | 0x2F9C (pointer, symbolic) |
| 0x84C0 | `s` | 0x2FDA (string) |
| 0x84C6 | `v` | 0x302C |
| 0x84CC | `w` | 0x3066 (word) |
| 0x84D2 | — | 0x30A4 default |

**fmtmodtab, DATA 0x00843C** — shape B, **11 entries**, dispatch 0x002B78.
The *modifier* letters of a format string, i.e. the ones that change state
rather than print a value.  **[V]**

| addr | letter | handler | effect |
|---|---|---|---|
| 0x843C | `+` | 0x2B90 | dot += count |
| 0x8442 | `-` | 0x2BA0 | dot -= count |
| 0x8448 | `A` | 0x2BDA | name width (DATA 0x95BA) = 0xFF |
| 0x844E | `^` | 0x2B84 | dot = the saved value |
| 0x8454 | `a` | 0x2BCE | name width = 0x7FFF |
| 0x845A | `d` | 0x2BC8 | radix = `d` |
| 0x8460 | `n` | 0x2BAC | flush the output line (buffer 0xA0A6) |
| 0x8466 | `o` | 0x2BC8 | radix = `o` |
| 0x846C | `u` | 0x2BC8 | radix = `u` |
| 0x8472 | `x` | 0x2BC8 | radix = `x` |
| 0x8478 | — | 0x2BE6 | default: a real format letter; defaults size to `w`, radix to `x`, then `showitem()` |

Digits before a letter are accumulated as a repeat count, using the libc
`_ctype` table: 0x002B50 computes `_ctype[c+1] & 0x08` with base DATA 0x99FC.
**[V]**

**esctab, DATA 0x0084D8** — shape B, **7 entries**, dispatch 0x0030D6
inside `escape(char *buf, int c)` (0x0030B0), which always emits a leading
`'\'` (0x0030C0).  **[V]**

| key | prints | handler |
|---|---|---|
| 0x00 | `\0` | 0x30E0 |
| 0x08 | `\b` | 0x30E6 |
| 0x0A | `\n` | 0x30EA |
| 0x0C | `\f` | 0x30EE |
| 0x0D | `\r` | 0x30F2 |
| 0x5C | `\\` | 0x30F6 |
| sentinel | 0x30FA: printable 0x20-0x7E passes through (overwriting the `\`), otherwise `"%03o"` (0x963B) |

**Address-space letters, DATA 0x008656** — shape B, **4 entries**,
dispatch 0x0045A4: `d` 0x45B4 = "Data space" (0x93C0), `i` 0x45BC =
"Instruction space" (0x93CB), `u` 0x45C2 = "User area" (0x93DD),
sentinel 0x45C6.  **[V]**


# 5. The object and symbol reader

## 5.1 Byte order — confirms cc2's writer exactly

* `swab()` **0x007226** — `move.w 4(a7),d0 / ror.w #8,d0 / rts`.  **[V]**
* `swal()` **0x007218** — `swap / ror.w #8 / swap / rol.w #8`.  For file
  bytes `B0 B1 B2 B3` this yields `(B1<<24)|(B0<<16)|(B3<<8)|B2`, i.e. the
  high half comes first and each half is byte-swapped.  **[V]**

`CC2/cc2-tables.md` derives the same rule from the writer's side
("32-bit fields: each half little-endian, high half first").  **Reader and
writer agree.  [V] both sides.**

## 5.2 Object header — 48 bytes, read at 0x004B2A

`readobjhdr(struct ldheader *h, int flags)`:

    fread(h, 1, 0x30, objfp);          /* 0x004B46 */
    h->magic = swab(h->magic);
    h->flag  = swab(h->flag);
    h->stamp = swab(h->stamp);
    if (h->magic != 0x0107) return 1;  /* 0x004B7C */

| offset | width | field | evidence |
|---|---|---|---|
| +0x00 | word | magic, must be 0x0107 | 0x004B7C **[V]** |
| +0x02 | word | flags; **bit 0x10 = 32-bit addresses**; bit 0x100 = "this is a .PRG" | 0x004B8C, 0x004D8E, 0x00014A **[V]** |
| +0x04 | word | stamp (0x000A in every file examined) | swabbed at 0x004B6C **[V]** |
| +0x06 | word | **the header's own length** | see below **[V]** |
| +0x08 | long[9] | segment sizes, indices 0..8 | loop 0x004BDE-0x004C2C **[V]** |
| +0x2C | long | entry point / start address | 0x004BC4 **[S]** |

The `+0x06` / `+0x2C` pair is the interesting part.  When bit 0x10 is
**clear** (a 16-bit object) the code at 0x004B92 reads the word at +6,
sign-extends it into the long slot at +0x2C, and then *stores the constant
0x2C into +6*.  So the short-form header is 44 bytes with a 16-bit value in
place of the long at +0x2C, and DB normalises it into the long layout.  When
bit 0x10 is set, +6 is a real header length and +0x2C is a real long.  **[V]**

**Where the symbol table is** — 0x004BD4-0x004C3C:

    off = h->hdrsize;
    for (i = 0; i < 9; i++) {
        h->size[i] = swal(h->size[i]);
        if (i < 7 && i != 2 && i != 5) off += h->size[i];
    }
    symtab_off = off;                              /* BSS 0xA290 */
    nsyms = ldiv(h->size[7], (h->flag & 0x10) ? 22 : 20);   /* BSS 0xA294 */

so indices **0, 1, 3, 4, 6** are in the file ahead of the symbol table and
**2, 5, 7, 8** are not.  `cc2` writes indices 0, 3, 4, 5, 7, 8, 9 and leaves
1, 2 and 6 always zero — the two are consistent: index 2 is the hole cc2
never writes, index 5 is **bss**, index 7 is the symbol table itself and
index 8 is the relocation area that follows it.  **[V]**

Confirmed numerically against a real object, `disk1/CRTS0.O`:

    magic 0107  flags 0010  stamp 000A  hdrsize 48
    size[] = 272, 0, 0, 0, 6, 0, 0, 220, 68     entry 0
    48 + 272+0+0+6+0 = 326 = symbol table offset
    220 / 22        = 10   = symbol count
    326 + 220 + 68  = 614  = the file's exact length

and the ten names read out as `main_ errno_ _stksize_ _cmdname_ exit_
dup2_ environ_ dup_ _iovector_ _start_`, which is precisely what a crt0
references.  **[V]**  Index 8 is therefore the relocation area, and 0x110's
use of `size[0]+size[1]` as one loadable image and `size[3]+size[4]` as a
second region (0x000156-0x00016C) makes 0=text, 1=data, 2=bss, 3/4 the two
relocation counts.  **[S]**

## 5.3 Symbol record — 22 bytes, read at 0x004D70

`readsym(struct sym *s, int index)`:

    off = symtab_off + index*22;               /* muls.w #$16 at 0x004D80 */
    if (!(objflags & 0x10)) off -= index*2;    /* 20-byte records  0x004D9A */
    if (ftell(symfp) != off) fseek(symfp, off, 0);
    fread(s, 1, (objflags & 0x10) ? 22 : 20, symfp);
    if (objflags & 0x10) s->value = swal(s->value);          /* long at +0x12 */
    else                 s->value = (unsigned short)swab(*(short *)&s->name[18]);
    s->type = swab(s->type);                                 /* word at +0x10 */
    if (relbias && (s->type & ~0x10) <= 5)                   /* 0x004E4C */
        s->value += relbias;

| offset | width | field |
|---|---|---|
| +0x00 | 16 | name, NUL-padded, truncated at 16 |
| +0x10 | word | type |
| +0x12 | long (word in the 20-byte form) | value |

**This is byte-for-byte cc2's writer.**  cc2 emits
`type = 0x10 | (relocatable ? segcode[seg] : 0x0A)` with `segcode` values in
0..5.  DB's relocation test `(type & ~0x10) <= 5` accepts exactly the
relocatable codes and rejects 0x0A.  `CRTS0.O` contains only the types 0x10
(text), 0x14 (data) and 0x1A (undefined/absolute).  **[V] both sides.**

## 5.4 Relocation record — a correction to cc2's documentation

`CC2/cc2-tables.md` records the relocation record as
`word type; long address; word symbol index` = 6 or 8 bytes, marked
"[V] for the construction".  The 68 bytes of relocation in `CRTS0.O` parse
only as **byte type; long address; optional word symbol index = 5 or 7
bytes**:

    47 | 00 00 48 00 | 08 00   type 0x47, addr 0x0048, sym 8   (_iovector_)
    47 | 00 00 6a 00 | 03 00   type 0x47, addr 0x006a, sym 3   (_cmdname_)
    47 | 00 00 9c 00 | 02 00                       sym 2       (_stksize_)
    47 | 00 00 a2 00 | 02 00                       sym 2
    44 | 00 00 b0 00                (type & 7) == 4, no symbol
    47 | 00 00 dc 00 | 07 00                       sym 7       (dup_)
    47 | 00 00 e8 00 | 07 00                       sym 7
    47 | 00 00 f0 00 | 05 00                       sym 5       (dup2_)
    47 | 00 00 fa 00 | 00 00                       sym 0       (main_)
    47 | 00 00 06 01 | 04 00                       sym 4       (exit_)

9 x 7 + 1 x 5 = 68 = `size[8]` exactly, every address lands inside the
272-byte text, and every symbol index names something a crt0 really
references.  The word reading gives 78 bytes and nonsensical addresses.
The type **byte** semantics are unchanged from cc2's account
(0x40 = long item, low 3 bits 7 = external, otherwise the segment code).
**[V] from the file; DB itself does not read relocation records, so this is
ground truth rather than a claim about DB.**

## 5.5 The GEMDOS `.PRG` path — 0x004C7A

An MWC-linked `.PRG` carries the *whole object* after the GEMDOS image:

    fseek(fp, 0, 0);
    fread(&gh, 1, 28, fp);
    if (gh.magic != 0x601A) return 1;                  /* 0x004CB6 */
    off = 28 + gh.tlen + gh.dlen + gh.ssize;           /* 0x004CC4 */
    fseek(fp, off, 0);
    if (!gh.absflag) {                                  /* word at +26 */
        fseek(fp, 4, 1);                                /* the first fixup long */
        while ((c = getc(fp)) != 0)                     /* 0x004D0A */
            if (c == EOF) return 1;                     /* fixup bytes */
    }
    objbase = ftell(fp);
    readobjhdr(&h, flags);
    symtab_off = objbase + h.hdrsize + h.size[6];       /* 0x004D48 */

so `size[6]` is the only in-file section still ahead of the symbol table
once the text/data have been consumed by the GEMDOS image.  **[V]**

## 5.6 In-memory symbol index — 6 bytes per symbol

`loadsyms()` (0x001AE8) allocates `nsyms * 6` bytes (BSS 0xA092) and fills

    struct symx { char hash; char type; long value; };

Names are **not** cached; `readsym()` re-reads them from the file on demand.
`hash` (0x001B80) is the sum of the first 16 name bytes with `'_'` skipped,
masked to 8 bits — a pre-filter so a lookup by name only touches the file
for candidates whose hash matches (0x0046A4).  **[V]**

`symcmp()` (0x00474A) returns 1 for an exact match and -1 when the two
names differ only by MWC's trailing `'_'`, so `main` finds `main_`; a -1
match is remembered and used only if no exact match exists (0x004700,
0x004720).  **[V]**

**Segment-eligibility table, DATA 0x00866E** — shape A, **6 entries**,
dispatch 0x00481A, bound `cmpi.w #$5` at 0x004810, index `s->type & 0x0F`.
Codes 0, 1, 2 -> 0x4826; codes 3, 4, 5 -> 0x4832.  With the caller's
space argument: 0 selects only 3/4/5, 1 selects only 0/1/2, anything else
selects both.  So codes 0-2 are the instruction space and 3-5 the data
space — which matches `cc2`'s `segcode` = `{0,0,3,3|4,4,5}` with 5 = bss.
**[V] for the table, [S] for the space split.**


# 5.7 The expression evaluator's three tables

The evaluator's dispatch tables are contiguous
(0x85C0 +5x6 -> 0x85DE +6x4 -> 0x85F6 +8x6 -> 0x8626), which cross-checks
every entry size against its index site.  The value it produces is

    struct val { char v_type; char v_space; long v_value; };   /* 6 bytes */

established from `addq.l #$6, a5` in `exprlist()` (0x003B62), which parses at
most **10** comma-separated expressions into an array of them.  `v_type` is
0 = constant, 1 = absent, 2 = address; `v_space` indexes the 3-entry
`char *spacename[]` at **DATA 0x0093B4** = {"Data space" 0x93C0,
"Instruction space" 0x93CB, "User area" 0x93DD}, index sites 0x003A24 and
0x003A60.  **[V]**

`lex()` (0x003E1C) returns a word: -2 = an operand was stored, -3 = an error
was already reported, otherwise `(class << 8) | char` with class 0x200 for
`*` `/` (0x003E90) and 0x100 for `+` `-` (0x003E98).  `eval()` (0x003BBE) is
precedence climbing: it pushes an operator back when
`(tok & 0xFF00) <= prec` (0x003C02), so binaries are left-associative;
unary handlers recurse with `prec = 0x400`, a class `lex` can never emit, so
unaries bind tighter than everything and are right-associative.  **[V]**

**Unary table, DATA 0x0085C0** — shape B, **5 entries**, dispatch 0x003C4A,
`move.w #$4, d1` at 0x003C40, key = `tok & 0xFF`.

| addr | key | handler | body |
|---|---|---|---|
| 0x85C0 | `(` | 0x3CE6 | `eval(v,0)` then demand `)` else "Missing ')'" |
| 0x85C6 | `*` | 0x3C92 | `eval(v,0x400)`; fetch 4 bytes from the target at that address (`getmem`, 0x42AC), `v_type = 2` |
| 0x85CC | `-` | 0x3C76 | `eval(v,0x400)`; `neg.l` |
| 0x85D2 | `~` | 0x3C54 | `eval(v,0x400)`; `not.l` |
| 0x85D8 | — | 0x3D12 | default: push back, `v_type = 1`, return 0 (no operand) |

**Binary table, DATA 0x0085DE** — shape A, **6 entries**, dispatch 0x003D40,
bound `cmpi.w #$5` at 0x003D34, index `(tok & 0xFF) - '*'` (`subi.w #$2a`
at 0x003D30).  **[V]**

| idx | char | handler | operation |
|---|---|---|---|
| 0 | `*` | 0x3D4E | `eval(&rhs,0x200)`; long multiply via 0x008028 |
| 1 | `+` | 0x3D9E | `eval(&rhs,0x100)`; add |
| 2 | `,` | 0x3DE2 | "Unimplemented operator" (0x9734) |
| 3 | `-` | 0x3DC0 | `eval(&rhs,0x100)`; subtract |
| 4 | `.` | 0x3DE2 | "Unimplemented operator" |
| 5 | `/` | 0x3D78 | `eval(&rhs,0x200)`; long divide via 0x007FE4 |

**Lexer table, DATA 0x0085F6** — shape B, **8 entries**, dispatch 0x003E3C.
TAB and space skip; `*` and `/` return class 0x200; `+` and `-` class 0x100;
`.` (0x3E46) yields the current location (space from 0xA268, value from
0xA288); the default (0x3EA0) sends digits to `number()` (0x003F1E),
letters and `_` to `symbol()` (0x003FFE), and returns anything else as a
class-0 token.  **[V]**

`number()` reads `0x` as hex and a leading `0` as octal **unless the next
character is `|` (0x7C)**, in which case the base stays 10
(`cmpi.w #$7c` at 0x003F74).  Recorded as read; not explained.  **[V]**

**Storage-class table, DATA 0x008626** — shape A, **12 entries**, dispatch
0x004530, bound `cmpi.w #$b` at 0x004526, index `symtype & 0x0F`.  **[V]**

| class | handler | result |
|---|---|---|
| 0,1,2 | 0x453C | space 1 (instruction), type 2 |
| 3,4,5,9 | 0x4544 | space 0 (data), type 2 |
| 6,7,8 | 0x4568 | value only; space and type untouched |
| 10 | 0x454E | "Symbol not defined" (0x97BA) |
| 11 | 0x4556 | space 2 (user area), type 2 |

Class 10 = 0x0A is exactly the value cc2 writes for a non-relocatable
symbol, and classes 0..5 are its `segcode` range — the same split the
address lookup uses.  **[V]**

**Pseudo-symbols, DATA 0x008656** — shape B, **4 entries**, dispatch
0x0045A4, guarded by `name[1] == 0` so only single letters qualify:
`d` -> class 3 (data), `i` -> class 0 (instruction), `u` -> class 11 (user
area), default -> not found.  **[V]**

**Register names** are resolved by 0x000376, gated on 0xA276: `pc` ->
BSS 0x9EAA, `sp` -> 0x9EB4, `sr` -> 0x9EAE, and `d0`-`d7` / `a0`-`a7` ->
`0x9EB0 + 4 * regmap[i]` where `regmap` is the 16-byte permutation at
**DATA 0x008746** = `02 03 04 05 06 07 08 09 00 0a 0b 0c 0d 0e 0f 01`,
index sites 0x000434, 0x00053C, 0x00057E.  A register name evaluates to
the **address of its saved copy** in the user area (class 11), not to its
contents.  **[V]**

The grammar is therefore:

    exprlist := expr { ',' expr }            /* at most 10 */
    expr     := unary { ('*'|'/') unary | ('+'|'-') unary }
    unary    := '(' expr ')' | '*' unary | '-' unary | '~' unary | operand
    operand  := number | symbol | '.'

Two binary precedence levels, no comparison, shift or bitwise operators;
`,` and `.` occupy binary slots but both report "Unimplemented operator".
**[V]**


# 6. Remaining tables

| addr | shape | entries | dispatch | index | what |
|---|---|---|---|---|---|
| 0x008402 | A | 3 | 0x0020A6 | `stepmode - 1` in the run loop | 1,2 -> 0x20B2 (re-run the pending step command), 3 -> 0x20D4 (clear the type-4 breakpoints, enter mode 4, plant one on the caller's return address) **[S]** |
| 0x00840E | B | 5 | 0x00274C | line character | `\n` 0x2774, `:` 0x2758, `=` 0x27CE, `?` 0x27D8, default 0x28F4 |
| 0x00842C | A | 4 | 0x0029C4 | bound `cmpi.w #$3` | 0x2A06 0x2A14 0x2A22 0x2A3E |
| 0x008598 | A | 4 | 0x0037CE | bound `cmpi.w #$3` | 0x37DA 0x37F0 0x3812 0x380C — breakpoint kinds |
| 0x008626 | A | 12 | 0x004530 | bound `cmpi.w #$b` | 0x453C x3, 0x4544 x3, 0x4568 x3, 0x4544, 0x454E, 0x4556 — see 6.1 |
| 0x008686 | A | 9 | 0x004ADC | `radix - 8` in `putlong()` | 8 -> 0x4AE8 `"0%lo"`, 10 -> 0x4AF4 `"%ld"`, 16 -> 0x4B00 `"0x%lx"`, everything else -> 0x4B16 (print nothing).  A negative value forces 10 (0x004ACC). **[V]** |
| 0x0086AA | A | 3 | 0x0053B2 | `request - 7` in `resume()` | 7 CONT -> 0x53BE, 8 KILL -> 0x53C8, 9 SINGLESTEP -> 0x53F2 — see section 8 **[V]** |
| 0x0086BE | B | 15 | 0x0063C8 | printf conversion | `D O U X c d e f g o r s u x` + default 0x6276 — **libc** |
| 0x008718 | — | 16 | — | `"0123456789ABCDEF"` — libc |
| 0x008728 | A | 3 | 0x007D60 | libc | 0x7D6C 0x7D70 0x7D74 |
| 0x008734 | A | 3 | 0x007DF0 | libc | 0x7E32 0x7E2E 0x7E2A |
| 0x008746 | — | 16 bytes | 0x000434, 0x00053C, 0x00057E | register map: `02 03 04 05 06 07 08 09 00 0a 0b 0c 0d 0e 0f 01` |
| 0x0099FC | — | 257 | 0x002B50 and libc | `_ctype[]`, indexed `_ctype[c+1]`; bit 0x08 = digit |

The three 4-way / 6-way / 12-way tables above sit inside the expression
evaluator and the process-control code; their arms are named in `db.c`
where they were read and left as addresses where they were not.


# 8. Execution control: three more tables outside the tiled runs

## 8.1 faultname[] — DATA 0x009AA4

* 4-byte `char *` entries.  **50 pointers present** (0x9AA4 .. 0x9B6B, and
  0x9B6C is the first string, `"Bus error"`), but the index site at
  0x001C50 guards with `ble` on `flt <= 0` and `cmpi.w #$30 / ble`, so only
  **48 are reachable**; index expression `(flt - 1) * 4` at 0x001C94.
  Out of range prints `"Bad fault type"` (0x9476).
  This is the case BRIEF.md warns about from both sides at once: walking
  the data would stop at the first NULL (entry 1) and undercount; trusting
  the bound would miss the two entries the table actually holds.  **[V]**

The index is the **68000 exception vector number**, so entry `n` describes
vector `n`:

| vec | name | vec | name |
|---|---|---|---|
| 2 | Bus error | 33 | gemdos |
| 3 | Address error | 34 | gem/gsx/aes/vdi |
| 4 | Illegal instruction | 35 | Hangup |
| 5 | Divide by zero | 36 | Interrupt |
| 6 | Bounds check trap | 37 | Quit |
| 7 | Overflow trap | 38 | Alarm |
| 8 | Privilege violation | 39 | Terminated |
| 9 | Trace trap | 40 | Restart |
| 10 | 1010 emulation | 41 | Bad argument to system call |
| 11 | 1111 emulation | 42 | Pipe broken |
| 1, 12-31 | NULL | 43 | Killed |
| 32 | trap $0 | **44** | **Breakpoint** |
| | | 45 | bios |
| | | 46 | xbios |
| | | 47 | trap $15 |
| | | 48 | Timer |
| | | 49 | Critical error (unreachable) |
| | | 50 | Terminate (unreachable) |

Vector 44 = 0x2C = `TRAP #12`, which is DB's breakpoint instruction.

## 8.2 The exception-vector install table — DATA 0x00981A

* **Stride 10 bytes**: `{ word vecnum; long saved_old; long handler; }`,
  terminated by a zero `vecnum`.  Index sites 0x004EC8, 0x004F32, 0x004F58
  (`adda.w #$a, a5`).  Verified against the relocation list: 0x9820 is
  relocated, 0x9826 is not.  **[V]**
* Hooked: vectors **2-9** (bus, address, illegal, /0, CHK, TRAPV,
  privilege, **trace**), **0x20** (trap #0), **0x23-0x2C** (traps #3-#12),
  **0x2F** (trap #15), all to the stub at 0x0055CA; plus **0x102**
  (`etv_term`) to 0x00501C.
* Deliberately **not** hooked: 0x0A/0x0B (line-A / line-F), 0x21
  (trap #1 = GEMDOS), 0x22 (trap #2 = AES/VDI), 0x2D (trap #13 = BIOS),
  0x2E (trap #14 = XBIOS) — so the child's OS calls run at full speed.
* Installation is through **BIOS `Setexc`** (Bios function 5) called via
  the trap-#13 thunk at 0x007FD4, from 0x004F24; there are no direct
  writes to low memory anywhere in TEXT.  **[V]**

**How the handler knows which vector fired.**  At install time
(0x004EC8-0x004EE8) DB ORs `vecnum << 24` into the handler address before
passing it to `Setexc`.  The 68000 ignores address bits 24-31, so the stub
is still reached, but its own `lea -$1c(pc), a1` (0x0055E4) recovers the
*full* 32-bit value, whose top byte is the vector number.  That byte is
stored as the fault code.  **[V]**  It is also the reason the whole scheme
is 68000-only: on a 68020 the address would fault.

## 8.3 regmap[] — DATA 0x008746, 16 bytes

`02 03 04 05 06 07 08 09 00 0a 0b 0c 0d 0e 0f 01`

* Index sites 0x000434 (the register-name parser inside 0x000376),
  0x00053C (the `dn` display line, i = 0..7) and 0x00057E (the `an` line,
  i = 8..15).  Index expression: `regnum` with `d0`-`d7` = 0..7 and
  `a0`-`a7` = 8..15.  Address expression `0x9EB0 + regmap[i] * 4`.  **[V]**
* It is the inverse of the **hardware save order** the exception stub
  produces.  0x0055D6 does `movem.l d0-d7/a1-a6, -(a0)` and stores `a0`
  and `usp` separately, so the saved block is laid out
  `a0, a7, d0..d7, a1..a6`; regmap permutes that back to
  `d0..d7, a0..a7`.  Resulting addresses: `d0`-`d7` 0x9EB8..0x9ED4,
  `a0` 0x9EB0, `a1`-`a6` 0x9ED8..0x9EEC, `a7` 0x9EB4.  **[V]**

## 8.4 The saved-context block — BSS 0x009E96, 0x5A bytes

Three instances: **0x9E96** the child, **0xA2A4** the debugger,
**0xA2FE** the `Pexec` launcher coroutine.  `0xA458` points at the
context to save into and `0xA45C` at the one to resume; 0x005600 swaps
them and `RTE`s.  0x9E96 + 0x5A = 0x9EF0, the breakpoint table, so the
two abut.  **[V]**

| off | field | | off | field |
|---|---|---|---|---|
| +0x00 | basepage of the process | | +0x1A | a0 |
| +0x04 | ssp | | +0x1E | a7 / usp |
| +0x08 | raw slot (pc for a 14-byte frame) | | +0x22..+0x3E | d0-d7 |
| +0x0C | raw slot (IR/SR pair) | | +0x42..+0x56 | a1-a6 |
| +0x10 | **fault = exception vector number** | | | |
| +0x14 | pc | +0x18 | sr | | |

For a bus or address error (vectors 2 and 3) the stub saves two extra
longs and 0x0054CA-0x005546 permutes the raw slots into `fc`, `aa`, `sr`,
`ir`, `ssp`, `pc`.  Four of the six placements are unambiguous; the `ir` /
`sr` pair looks transposed relative to the 68000's 14-byte frame (IR at
+6, SR at +8).  Recorded, not asserted.  **[S]**

> **RESOLVED, by two passes that answer two different halves — read both.**
>
> * The **struct layout** has no transposition. `+0x04` is `ir`, `+0x06` `aa`,
>   `+0x0A` `fc`, `+0x0C` `ssp`, `+0x10` `fault` — established from
>   `getregs()` and `showregs()` on the normal path. See the low-range section
>   below.
> * The **group-0 fix-up code** (0x0054CA-0x005546) nevertheless *does*
>   misplace a field. The stub pops the 68000's 14-byte bus/address-error
>   frame in six-byte order, and the fix-up re-sorts it; five of the six moves
>   are right, and **the sixth writes the instruction register into `c_sr`**.
>   See the high-range section below.
>
> The two are complementary, not rival: knowing where the fields *belong* is
> what makes the misplaced move visible. **Consequence: after a bus or address
> error, DB's saved `c_sr` for the child holds the faulting opcode, not the
> status register** — and `c_sr` is the field the stub reloads into the RTE
> frame and the one `ptwait()` ORs the trace bit into.


# 7. Cross-toolchain comparison

| | cc2 (`optab`) | cc3 (`itab`) | DB (`optab`) |
|---|---|---|---|
| address | DATA 0x007262 | DATA 0x004230 | DATA 0x0088E8 |
| entries | 122 | 137 | 107 |
| stride | 6 | 6 | 8 |
| entry | `{ops, flags, insnword, class}` | `{char *name, nargs, class}` | `{match, mask, char *fmt}` |
| keyed by | an opcode **byte from the intermediate stream** | the same byte | the **68000 instruction word itself** |
| ordering | grouped word/byte/long, with holes | identical grouping and holes | alphabetical, no holes |

cc2's and cc3's tables are the same table at different revisions — same
stride, same grouping, same holes, same index (the opcode byte cc1 writes).
**DB's is unrelated**: different stride, different entry shape, different
key, different ordering, and it covers instructions cc2 can never emit
(`abcd`, `nbcd`, `sbcd`, `tas`, `stop`, `reset`, `rte`, `rtr`, `trapv`,
`movep`, `moves`, `movec`, `rtd`, `exg`).  There is no evidence of shared
source between the disassembler and the assembler side.  **[V]**

The addressing-mode handling is likewise independent: cc2 has a 64-byte
bitmask `eatab` indexed by the raw 6-bit EA field, DB has a per-mnemonic
*letter* language interpreted at run time.  Same problem, two solutions.
**[V]**

Where they *do* agree completely is the object format — magic, header
length, the size array's occupancy pattern, the 22-byte symbol record, the
0..5 segment codes and the middle-endian 32-bit convention.  Reader and
writer were built from one header file. **[V]**

## The ABI

DB's frame walker does **not** encode the MWC register-save ABI: it
follows the a6 chain, knows only `LINK A6` / `RTS` / the system-call stub
as prologue shapes, and never decodes a MOVEM mask (details in `db.c`
section 8b).  So the debugger neither confirms nor refutes it.

The ABI is confirmed from a better source that ships on the same disks:
`disk1/SETRTE.S`, Mark Williams' own hand-written exception-entry helper,
which "saves all of the unsafe registers" and saves exactly

    a1, a0, a2, d0, d1, d2

That is precisely the documented scratch set (a0-a2, d0-d2), leaving
a3-a5 and d3-d7 callee-saved.  Vendor source, 1986, not inference.
**[V]**

What DB *does* encode is the argument convention: the walker recovers a
call's argument size from the caller's stack-cleanup instruction
(`ADDQ.W #n,A7` / `LEA d16(A7),A7` / `ADDA.W #imm,A7`) at 0x0006F0, and
reads arguments upward from `fp+8`.  It has no type information at all,
so it prints them as raw 16-bit words.  **[V]**


## What is not reconstructed

The per-function list, with addresses and sizes, is the closing comment of
`db.c`.  For the tables specifically:

| What | Address | Size | What is known |
|---|---|---|---|
| a 4-entry jump table | DATA 0x00842C | 16 | contents `{0x2A06, 0x2A14, 0x2A22, 0x2A3E}`, dispatch 0x0029C4, bound `cmpi.w #$3`; the arms were not read, so no meaning is claimed |
| `h_size[5]`, `h_size[6]`, `h_size[8]` | header +0x1C, +0x20, +0x28 | 4 each | positions in the file layout are verified (6 is in-file ahead of the symbol table, 5 is not, 8 follows it and is 68 bytes of relocation in CRTS0.O); the *names* are not |
| `faultname[]` entries 49, 50 | DATA 0x009B64, 0x009B68 | 8 | they point at "Critical error" and "Terminate", but the index site's bound stops at 48, so no code path can reach them |
| the bus/address-error frame fix-up | TEXT 0x0054CA-0x005546 | 124 | **RESOLVED** — all six placements now read; five are correct and the sixth writes the instruction register into `c_sr`, so after a group-0 fault the child's saved `c_sr` holds the faulting opcode. See § 8.4's note and the high-range section. |
| the `fmtlettab` arms | TEXT 0x002D98-0x0030A4 | 780 | the 15-entry dispatch is verified; the individual format arms (`C`, `F`, `S`, `Y`, `h`, `v`) were not transcribed and their meanings are not claimed |
| the bundled libc | TEXT 0x005638-0x00825F | 10,792 | 82 funcmap entries, identified by name in `db.c`; not transcribed |


---

# 20. The command interpreter, TEXT 0x001D86-0x0039EF — second pass

Sections are numbered from 20 so they cannot collide with the two
concurrent passes over 0x000110-0x001D86 and 0x0039F0-0x005638.

**Coverage.**  29 funcmap rows fall in this range and all 29 are accounted
for.  DATA was swept for every long whose value lands in 0x1D86..0x39EF
— 81 of them, plus five coincidental alignments inside strings — and
every real one is an arm of a switch inside one of those 29 (tables
0x8402, 0x840E, 0x842C, 0x843C, 0x847E, 0x84D8, 0x8502, 0x8526, 0x8598,
0x85A8).  **There are no pointer-reached routines in this range**, so
here funcmap is complete rather than a lower bound.  **[V]**

## 20.1 DB has two grammars, not one

`docmdline()` (0x0026A6) parses an operand list and then branches on the
character that follows it, through the 5-entry table at **DATA 0x00840E**:

| key | char | arm | meaning |
|---|---|---|---|
| 0x0A | `\n` | 0x002774 | bare newline: resume the parked step mode, else fall into the display arm |
| 0x3A | `:` | 0x002758 | a debugger **verb** → `cmdloop()` (0x00317C) |
| 0x3D | `=` | 0x0027CE | push the `=` back and fall into the display arm |
| 0x3F | `?` | 0x0027D8 | **display** memory with a format string |
| 0x0A | — | 0x0028F4 | sentinel (key duplicates entry 0) → "Syntax error" |

So the user-visible syntax is

    <exprlist> ? <format>          display
    <exprlist> = <exprlist>        assign
    <exprlist> : <letter> ...      a verb (the cmdtab of section 1)
    ! <shell command>              escape (0x002A5E)
    <newline>                      repeat the last single step

**and that leading `:` is why the command strings DB feeds to itself are
`":x\n"` and `":f\n:x\n"`, not `"x"` and `"f"`.  [V]**

## 20.2 Four rows of section 1 are wrong

| cmd | addr | section 1 said | what it does **[V]** |
|---|---|---|---|
| `?` | 0x0031F6 | "examine instruction space with a format string" | prints the **remembered text of the last error** (0xA096) and nothing at all if there has been none |
| `a` | 0x003218 | "print the current line/args" | prints the operand as a **symbolic address**: `printaddr(vspace(v,-1), vlong(v,dot), 0x7FFF)` then a newline |
| `p` | 0x0034C6 | "print registers / process state" | 0x0038AA walks `bptab` and prints every breakpoint with its command string — it is the **breakpoint list** |
| `r` | 0x003506 | "**run** the target" | 0x000490 is the **register display** (`"pc = %08lx sr = %04x"`, DATA 0x8756).  Nothing in the table runs the target |

Two more that were right but under-described:

* `e` (0x00338E) is **exec**.  It optionally sets the pc, takes the rest
  of the line as a shell-style command with `<` `>` `>>` redirection and
  `"quotes"` (parsed by 0x00223A), and launches a fresh child.
* `k` (0x0033F6) **cannot send a signal**.  Its entire body after the
  argument checks is `errorf("Cannot send %d", sig)`.  There is no kill,
  no `Pkill`, no signal delivery anywhere in TEXT.  The command is a
  stub that always fails.  **[V]**

## 20.3 `error()` prints `?`, and that is why `?` exists

    error(msg) char *msg;                        /* 0x004A22 */
    {
        lasterror = msg;                         /* BSS 0xA096 */
        fprintf(stderr, "?\n");                  /* DATA 0x97FE */
    }

That is the whole function.  DB answers every diagnosable mistake with a
bare `?`, ed-style, and remembers the text; the `?` command and the `:?`
line command are how you ask what it was, the latter printing
`"No error"` (0x95C9) when the pointer is NULL.  **BSS 0xA096 is
therefore the last error message, not a core-file name** — `db.c`
section 2's `corename` is corrected in place.  **[V]**

The three-byte string at **DATA 0x0097FE** (`3F 0A 00`) does not appear
in `strings.txt`: the extractor emitted 0x97FB `"%r"` and then resumed at
0x9801, so the `"?\n"` in between was invisible.  A second small lesson
of the same kind as the `bv0123456789ABCDEF` phantom.

## 20.4 The return value of `cmdloop()` is the run switch

`cmdloop()` returns 1 to keep reading commands and **0 to fall out of
`docmdline()` so that `mainloop()` resumes the child**.  Exactly three
arms return 0: `c` (0x003310), `s` (0x0035BC → 0x003310) and `e` (which
returns `runcmd()`'s own result, 0 on success).  Every other arm returns
1 through 0x00364C.  That one fact is the whole of DB's run control.
**[V]**


# 21. Tables decoded or completed by this pass

## 21.1 DATA 0x00842C — RESOLVED.  The store-width selector

Section "What is not reconstructed" listed this as *"4 entries, dispatch
0x0029C4, arms not read, no meaning claimed"*.  It is the width switch
inside `assign()` (0x002924), the right-hand side of
`<addr> = <exprlist>`.

* Shape A, **4 entries × 4 bytes**, dispatch 0x0029C4, bound
  `cmpi.w #$3` at 0x0029B8, index `itemsize - 1` (`subq.w #$1,d0` at
  0x0029B6) where `itemsize` is **BSS 0x00A270**.

| idx | width | arm | what it does |
|---|---|---|---|
| 0 | 1 | 0x002A06 | store the low byte in a 1-byte temp |
| 1 | 2 | 0x002A14 | store the low word in a 2-byte temp |
| 2 | 3 | 0x002A22 | `ltol3(temp3, &value, 1)` — libc 0x005E68, the v7 long→3-byte packer |
| 3 | 4 | 0x002A3E | point straight at the long |
| — | other | 0x002A44 | `"Bad change type"` (0x95F9) |

then 0x0029CE does `dot = addr; writetarget(space, temp, itemsize)`.

**`itemsize` is DB's entire type system.**  It is written by every arm of
`showitem()` (0x002DB4, 0x002E1A, 0x002E54, 0x002E96, 0x002EE4,
0x002F10, 0x002F4A, 0x002F70, 0x002FB8, 0x003046, 0x003080) and read only
here and at 0x00297E/0x0029B0.  So the width you last **looked** at is
the width you next **write**: `?x` then `=1,2,3` writes words.  It is
initialised to 2 by `docmd()` (0x002664) at the start of every command
string.  **[V]**

## 21.2 DATA 0x008402 — the step-mode switch, contents confirmed

`00 00 20 b2 | 00 00 20 b2 | 00 00 20 d4`.  Shape A, 3 entries, dispatch
0x0020A6, bound `cmpi.w #$2` at 0x00209C, index `runstate - 1`
(0x00209A).

| runstate | arm | meaning |
|---|---|---|
| 1 (step into) | 0x0020B2 | re-run the `s` command's remembered format (`lastfmt`, 0xA09E), decrement `stepcount`; when it reaches 0, `":x\n"` |
| 2 (step over) | 0x0020B2 | same arm |
| 3 (step out) | 0x0020D4 | clear the kind-4 bit in **all 16** slots, set runstate 4, `stepout()` (0x000A7E) plants a kind-4 breakpoint on the return address read from the child's stack top |

Two entries share one arm — this is a genuine shape-A table with a
duplicate pointer, not a mis-split.  **[V]**

## 21.3 DATA 0x008598 — `setbp()`'s kind arms

Shape A, 4 entries, dispatch 0x0037CE, bound `cmpi.w #$3` at 0x0037C4,
index `kind - 1`.

| kind | arm | effect |
|---|---|---|
| 1 | 0x0037DA | `b_cmd1 = savestr(b_cmd1, cmd)` |
| 2 | 0x0037F0 | `b_framer = frameval; b_cmd2 = savestr(b_cmd2, cmd)` |
| 3 | 0x003812 | nothing — kind 3 is never used |
| 4 | 0x00380C | `b_frames = frameval` |

**[V]**

## 21.4 DATA 0x0085A8 — `delbp()`'s sub-letters, and a dead fragment

    0085A8  00 62 | 00 00 38 44        'b' -> kind 1
    0085AE  00 72 | 00 00 38 48        'r' -> kind 2
    0085B4  00 73 | 00 00 38 4C        's' -> kind 4
    0085BA  00 62 | 00 00 38 4E        sentinel, key duplicates entry 0

A textbook instance of BRIEF.md's structural rule: the last key is a
**copy of the first**, so it can never win.  Its pointer is 0x00384E,
which is the *join point after the switch* — so the default path calls
`findbp(d7, addr)` **with `d7` never assigned**.  Unreachable in
practice: the `d` handler only ever passes `b`, `r` or `s` (`a` is
filtered out first and goes to `delallbp()`).  The 2-byte fragment at
0x003842 (`bra.b $384e`) is unreferenced dead code — the sentinel points
*past* it.  **[V]**

**The `s` kind is machine-generated.**  `b` accepts only `b` and `r`, so
kind 4 can be *deleted* by the user (`ds`) but never *set* by hand; its
only creator is `stepout()`.  **[V]**

## 21.5 DATA 0x00843C `fmtmodtab` — effects corrected

Section 4's table is right about which letter goes where; three of the
effects were guesses and are now read:

| letter | arm | effect **[V]** |
|---|---|---|
| `^` | 0x002B84 | back up to where the current item group started.  It reads the **local** at -0x0C(a6), written at 0x002BFE, *not* the global 0xA28C — so `^` undoes the items printed by the letter you are in the middle of, and is not "the saved value" |
| `n` | 0x002BAC | terminate and emit the current output line, then start a new one labelled with the current address |
| `a` | 0x002BCE | `namewidth = 0x7FFF` — allow an arbitrarily large `symbol+offset` on the line label |
| `A` | 0x002BDA | `namewidth = 0xFF` — only label with a symbol if the offset is under 256 |

`namewidth` (DATA 0x0095BA) is read at exactly one place, 0x002D24 in
`flushline()`, where it is the fourth argument of `symaddr()`
(0x0045D2).  **[V]**

## 21.6 DATA 0x00847E `fmtlettab` — all 15 arms read

| letter | arm | bytes | what it prints |
|---|---|---|---|
| `b` | 0x002D98 | 1 | byte, `numfmt('b',radix)`; sign-extended only when radix is `d` |
| `c` | 0x002DFE | 1 | character through `escape()` |
| `C` | 0x002E38 | 1 | character, unprintable → `.` (a hex-dump column) |
| `f` | 0x002E7A | 4 | float — **the four bytes followed by a zero long** |
| `F` | 0x002EC8 | 8 | double — the two longs |
| `h` | 0x002EF4 | 2 | word.  Identical to `w`: the "signed" path (0x002F28) copies a word through a word temp |
| `i` | 0x002F38 | 2 | one instruction, `disasm()` (0x000B8A) |
| `l` | 0x002F54 | 4 | long |
| `p` | 0x002F9C | 4 | pointer, printed as `symbol+offset` via `symaddr()` |
| `s` | 0x002FDA | ≤64 | string, each character through `escape()` |
| `S` | 0x00848A→0x002FDA | ≤64 | string, **raw** (the `letter == 's'` test at 0x003004 is the only difference) |
| `v` | 0x00302C | 3 | a **3-byte packed long**, unpacked with `l3tol()` (libc 0x005E2E) |
| `w` | 0x003066 | 2 | word |
| `Y` | 0x00308A | 4 | a `time_t` rendered by `ctime()`, exactly 24 characters copied (0x003132) |
| — | 0x0030A4 | — | default: return NULL, reported as `"Addressing error"` |

Two findings worth keeping:

* **`f` confirms `FLOAT-ABI.md` from a new direction.**  0x002E9C reads
  four bytes and 0x002EA0-0x002EA4 pushes them *followed by a zero
  long*, then hands the pair to `sprintf` with a `"%g"`.  That is the
  vendor's float→double widening — append 32 zero bits — appearing in
  the debugger, not the library.  **[V]**
* **`v` is why `numfmt[]` has a `v` row.**  The 3-byte quantity is
  PDP-11 `l3`, the v7 packed disk address; `l3tol`/`ltol3` are in
  `LIBC.A` under their own names.  **[V]**

`showitem()`'s real signature is
`char *showitem(char *buf, int space, int letter, int radix, int (*fetch)())`
— it takes the transfer routine (0x0042AC) as an argument and returns
the end of what it wrote, or NULL.  `db.c`'s `void showitem(buf, space,
letter)` is corrected in place.  **[V]**

## 21.7 The breakpoint table, measured

* `bptab` = **BSS 0x009EF0, 16 × 24 bytes**, ending at 0x00A070.
* `mainloop()`'s three loops (0x001EC8, 0x002004, 0x0020DC) and
  `biasall()` iterate **16**; `delallbp()` (0x0036CE), `setbp()`'s two
  search loops (0x00377A, 0x003796) and `findbp()` (0x00387A) are
  written `d7 = 16; while (--d7)` and iterate **15**.  So slot 15 is
  planted and relocated but never allocated, cleared or matched.
* `b_flags` bits confirmed: 1 plain (`b`), 2 break-on-return (`br`,
  one-shot, qualified by `b_framer`), 4 step-out (qualified by
  `b_frames`, machine-set only).
* **BSS 0x00A070**, the four bytes immediately after the table, is READ
  at 0x004882 and 0x0048D4 (a `FILE *` for `mapget`/`mapput` when a
  map's flags word is non-zero) and is **never written anywhere in
  TEXT**.  The "auxiliary file" of the usage message has no reader.
  **[V]**

## 21.8 The input-source stack — BSS 0x00A07E

Not a static table, but it is what makes breakpoint command strings
work, so it belongs here.  10-byte nodes allocated by 0x004138 and
0x004170:

    struct input { struct input *next;   /* +0x00 */
                   short         kind;   /* +0x04  1 = FILE *, 2 = char * */
                   char         *ptr; }; /* +0x06 */

`getcmdchar()` (0x0041A8) pops sources as they run out; `docmd()`
(0x002640) **frees the whole stack** before pushing a new string, so a
command string can never be left half-read.  EOF on `stdin` (0x00420A)
is `quit()`, unless a `^C` arrived first.

`x` (0x0035F0) pushes `stdin` as a kind-1 source — that is what "go
interactive" means — and parks the current run mode in BSS 0xA27E so
that a bare newline at the prompt takes it out again (0x0027AA).
**[V]**

## 21.9 The default breakpoint command string

`b` calls `getfmt()` (0x0040D0) with the default at **DATA 0x009649**,
which is *ten* bytes, not five:

    69 2B 2E 3F 69 0A 3A 78 0A 00     "i+.?i\n:x\n"

i.e. two command lines — *"in instruction space at dot, print one
instruction"*, then *"go interactive"*.  `s` uses **DATA 0x0096D9**,
`"i+.?i"` with no `:x`, because the step loop re-runs it after every
step and only prompts when the count is exhausted.  `e` uses **DATA
0x009681**, which is the empty string.  **[V]**

## 21.10 The three "current address" globals

| addr | role |
|---|---|
| 0x00A284 | the **transfer cursor**.  `readtarget`/`writetarget` take no address; they use and advance this |
| 0x00A288 | **`.`** — what the lexer's `.` token yields (0x003E46) and every command's default operand.  `flushline()` writes it at each output line (0x002D06), so `.` names the **start of the last line displayed** |
| 0x00A28C | the address just **past** the last item displayed, written once per format string at 0x002CCC; the default `dot` for the next display command (0x00288E).  The `^` modifier does **not** use it — see 21.5 |

`db.c` section 2 had the first two names swapped.  **[V]**


# 22. The `n` and `o` oddities — both settled

## 22.1 `n` sets the OUTPUT base.  The diagnostics are wrong.

**DATA 0x0093B2** is written at exactly three instructions — 0x00362C,
0x003636, 0x00363A, the three live arms of `basetab` — and **read at
exactly one**: 0x004AC0, the first instruction of `putlong()`, which
selects `"0%lo"` / `"%ld"` / `"0x%lx"` (and forces 10 for a negative
value).  `putlong()`'s callers are `flushline()` in `-f` mode
(0x002D1A), the `<expr> =` echo (0x004A6C) and 0x004A96.  All three are
output.

The lexer never touches it: `number()` (0x003F1E) hard-codes `0x` for
hex and a leading `0` for octal.  So `"No input base specified"`
(0x96B2) and `"Bad input base"` (0x96CA) name a feature that is not
present.  The economical reading is that the command predates the
current `number()` and the messages were left behind — but that is a
reading; what is **[V]** is that 0x93B2 is output-only.

Only 8, 10 and 16 work: `basetab` has nine slots (index `base - 8`) and
six of them point at the error arm.

## 22.2 `o` is a byte-order switch, and a strict equality test

**DATA 0x0093B0** is written only at 0x0034BC and read only at
0x004324, as `cmpi.w #$1` — an equality test, not a bit test.  So `1o`
enables the swap and `2o` (or `0o`) disables it.  0x004318 is called
first thing by **both** `readtarget` and `writetarget` and exchanges
adjacent bytes across the whole buffer when the count is even.

`o` therefore means *"the image I am looking at is in the other byte
order"* — the same problem `CANON.H`'s `_canw`/`_canl` solve elsewhere
in this toolchain.  It has nothing to do with radix; the collision with
adb's octal `o` is presumably what made the first pass suspect one.
**[V]**


# 23. What this range says about the compiler

Four codegen observations, all from reading this one region.  Per
BRIEF.md these are worth as much as the source.

**1. cc0/cc1/cc2 do not pool string literals — not even identical ones
in the same function.**  Measured in this range's own diagnostics:

| literal | copies | addresses |
|---|---|---|
| `":x\n"` | 3 | 0x94B4, 0x9504, 0x950F |
| `":f\n:x\n"` | 2 | 0x94FD, 0x9508 |
| `"%s\n"` | 3 | 0x95D3, 0x9645, 0x9682 |
| `"Syntax error"` | 2 | 0x95BC, 0x95EC |
| `"Cannot open %s"` | 3 | 0x93F6, 0x94A4, 0x9556 |
| `"%r"` | 3 | 0x97DD, 0x97FB, 0x9801 |

**All three** `":x\n"` copies and **both** `":f\n:x\n"` copies are in one
function, `mainloop()` (used at 0x001E78, 0x0020CA, 0x002162 and at
0x002048, 0x00210E).  So a reconstruction must not "tidy" duplicate
literals into one — doing so would change the DATA image.  **[V]**

**2. Consecutive calls share stack slots.**  cc2 leaves an argument on
the stack when the next call needs the same value in the same relative
position, and pops only the difference.  The `a` command arm is the
clearest case: 0x003222 pushes `0x7FFF`, 0x00322E calls a two-argument
function and 0x003234 pops **8, not 10**, then 0x00323E calls another
and 0x003244 pops **6**, and the `0x7FFF` is finally consumed by the
third call at 0x003248.  Counting args by the pop size alone therefore
overstates them; the reliable reading is the callee's own `n(a6)`
references.  **[V]**

**3. `%r` is MWC's varargs forwarding.**  `_doprnt`'s conversion table
(DATA 0x86BE) carries an `r`, and `error`/`errorf`/`fileerror`/
`dbprintf` (0x004966, 0x0049EE, 0x004A22, 0x004A46) all do
`pea $8(a6)` and pass `"%r"` — i.e. *"here is a pointer to my own
argument list, continue with it"*.  That is how a 1986 K&R library
forwards a `printf` without `<stdarg.h>`.  **[V]**

**4. Two byte-identical copies of one function.**  0x004068 and
0x004092 are the same 42 bytes (`vlong`), both live with different
callers.  Not dead code: one static helper compiled into two
translation units, or written twice.  A libc-style matcher would report
a false "duplicate" here.  **[V]**

## 23.1 A bug in `mainloop()`, recorded as found

At 0x0020FC `mainloop()` tests the breakpoint pointer for NULL
(`move.l a5,d0 / bne 0x002118`) and has a whole alternative arm at
0x002100.  **`a5` can never be NULL there**: all four predecessors leave
it at `bptab + 16*24 = 0xA070`, and nothing assigns 0 to it — the
source's `b = 0` initialiser is simply not in the object, presumably
because cc2 gave `b` and the loop cursor the same register.  So a
`TRAP #12` that is not one of DB's breakpoints makes DB read the four
never-written bytes at 0xA070 as a `struct bp`, see flags 0, and
silently re-plant and resume instead of reporting the fault.

This is exactly BRIEF.md's "check for branches *into* a region" rule
paying off in reverse: 0x0020FC has four predecessors and **none** of
them can satisfy its own test.  **[V]**


# 24. What this pass did not establish

| What | Address | What is known |
|---|---|---|
| `docmdline()` | 0x0026A6, 638 bytes | **[S]** — every branch target and both tables read, control flow reproduced in `db.c` 22.3, but written as prose-C rather than transcribed instruction by instruction |
| `showitem()`'s `F` arm | 0x002EC8 | the eight fetched bytes go to `sprintf` as two longs; whether that word order matches `FLOAT-ABI.md`'s `D_floating` was not checked |
| `itemsize` after a `Y` item | 0x002F48 | set to 2 for a four-byte value (it shares `i`'s tail); the consequence for a following `=` was not traced |
| `mapprint()` | 0x0039F0 | first row of the next range, left alone.  The `m` command's format is `"%-14s %s\n"` (DATA 0x9631), the same one `flushline()` uses |
| `symaddr()` | 0x0045D2 | **[S]** — argument shape `(buf, space, addr, namewidth)` confirmed from three call sites; the body is the next range's |


# L. TEXT 0x000110-0x001D84 — second pass (lettered, to avoid collision)

Range: the 35 `funcmap` entries from 0x000110 to 0x001CFE, plus two
functions `funcmap` cannot see. 37 functions, all transcribed in
`db.c` PART L. Nothing new was found in DATA that was not already
decoded; what this pass produced is **five corrections, one resolved
loose end, two new layouts and three confirmations of the method**.

## L.1 RESOLVED: the saved-context block — corrects 8.4

Section 8.4 recorded `+0x08` and `+0x0C` as "raw slots" and flagged the
`ir`/`sr` pair as looking transposed. Three sites in the low range
settle it, and there is no transposition:

| off | width | field | written by `getregs()` | pushed by `showregs()` |
|---|---|---|---|---|
| +0x00 | long | basepage | (0x005290, out of range) | — |
| +0x04 | word | **ir** — instruction register | 0x000350 | 0x0004F0 |
| +0x06 | long | **aa** — access address | 0x000340 | 0x0004F6 |
| +0x0A | word | **fc** — special status word | 0x000348 | 0x0004FC |
| +0x0C | long | **ssp** | 0x00030C | 0x0004B4 |
| +0x10 | long | fault — only the **top byte** is ever touched | 0x000304 | 0x0004BA |
| +0x14 | long | pc | 0x000338 / 0x00035A | 0x00049E |
| +0x18 | word | sr | 0x000330 / 0x000362 | 0x000498 |
| +0x1A | long[16] | **the registers, as an array** | 0x000284-0x0002FC | 0x000552 / 0x000594 |

Two independent reads, and one printf that names the fields itself:

* `getregs()` **0x000264** copies a COHERENT u-area image into the block.
  The u-area's exception frame starts at u+0x4C and `getregs()` unpacks
  it as the 68000's own **14-byte group-0 frame** — SSW(+0),
  access address(+2, long), IR(+6), SR(+8), PC(+10) — for faults 2 and
  3, and as the 6-byte frame — SR(+0), PC(+2) — otherwise. Every one
  of the five placements is a straight `move` with no permutation.
* `showregs()` **0x000490** prints them with DATA 0x8781,
  `" fc %04x, aa %08x, ir %04x"`, from `*(short *)0x9EA0`,
  `*(long *)0x9E9C`, `*(short *)0x9E9A`. **The names are the binary's,
  not a reconstruction.** It also prints DATA 0x876B,
  `" flt = %d ssp = %08lx"`, from ctx+0x10's top byte and **ctx+0x0C** —
  which is what moves SSP from +0x04 to +0x0C.

**+0x1A is `long c_regs[16]`, not four separate fields.** `lookup_reg()`
(0x000434) and both of `showregs()`'s loops (0x00053C, 0x00057E) address
every register as `*(long *)(0x9EB0 + 4 * regmap[i])`. 0x1A + 64 = 0x5A,
the block's exact size. `regmap[]` (8.3) is therefore not a decoding
helper — it *is* the array's index permutation, and the array is the
canonical form.

`db.c`'s `struct ctx` is corrected in place, with the note kept.

## L.2 The u-area layout `getregs()` decodes — 0x6C bytes

Read at 0x000284-0x000358. Recorded because it is COHERENT's, not the
ST's, and it is the only place in DB that this layout appears.

| off | field | | off | field |
|---|---|---|---|---|
| +0x04..+0x20 | d0-d7 | | +0x44 | fault (byte) |
| +0x24 | a0 | | +0x48 | usp |
| +0x28..+0x3C | a1-a6 | | +0x4C.. | the exception frame, 6 or 14 bytes |
| +0x40 | ssp | | | |

It is read with the **absolute-memory** getter (0x000AF6), not through
the space mapper, so on the ST it reads physical 0x380 — unused 68000
vector slots. Every value it writes is overwritten later by 0x0052F0 /
0x005308. Vestigial, and reported as such.

## L.3 `struct map` +0x18 is a backing-store selector, not flags

`db.c` called +0x18 `m_flags`. 0x004370 passes it as the **first
argument** to the get/put callback:

    (*(writing ? m->m_put : m->m_get))(m->m_flags,
                                       dot - m->m_base + m->m_off,
                                       buf, n);

and `mapget()` (0x004874) uses it as a stream selector: **0 → objfp
(0xA074), nonzero → 0xA070**. The direct-memory pair 0x000AF6 /
0x000B40 ignores it entirely.

**0xA070 is read at 0x004882 and 0x0048D4 and written nowhere in TEXT.**
So the nonzero selector is a dead path, and every file-backed map DB
actually creates (`mapinit()` 0x000110, `openaux()` 0x001CAA) passes 0.
Values 1/0/2 are passed by `memmode()` (0x001BB4) but only to the
direct-memory pair, which discards them.

Together with `getregs()` above and with `memmode()` **never reading its
filename argument**, that is three independent vestiges of core-file
support that was never wired up on the ST.

## L.4 Corrections to 3.2, the disassembler's format language

1. **`sizetab[6]` is 0x00136C, not 0x001372.** 0x00136C is
   `moveq #1 / size = 1`, so rule 6 sets the size to **word,
   unconditionally**. 0x001372 is the shared emit point; reading it as
   the handler would make `size` an uninitialised stack local at every
   `<6s>`, and it is not. The stated behaviour ("word") was right, the
   address was wrong. The seven rows that use `<6s>` are `chk`, `divs`,
   `divu`, `muls`, `mulu` and `move ea,ccr` / `move ea,sr` — all word
   operations. **[V]**
2. **`<t>` is not a "movem direction marker".** It *pre-fetches* the
   extension word (0x001396 → `nextword()`), and rejects the row if the
   fetch fails. Its only user is `movem<t><2s>\t<eda-i>, <r>`, and the
   point is ordering: the register-list word must be consumed before the
   effective address's own extension words, after which `nextword()`'s
   cache hands the same word to `<r>`. **[V]**
3. **`<u>` does not print the `moves` direction; it rejects the row.**
   0x0013A6 fetches the extension word and then falls to the `beq` at
   0x00138E carrying the flags from `andi.w #$800,d0` — so a set bit 11
   returns NULL. `optab` has exactly one `moves` row
   (`moves<s><u>\t<edap>, <x>`), so **MOVES register→memory is not
   disassembled at all** and comes out as `.word`. **[V]**
4. `<a>` / `<d>` use the **opposite** digit convention from `<e>`: with
   no digit the register comes from bits 11-9, with a digit from bits
   2-0 (0x000D90). `<e>` is the other way round. **[V]**

## L.5 The mechanism that makes the two-pass design work

`mode` and `reg` (d4, d3) are set in **pass 1** and **survive into
pass 2**. That is the only reason `btst<5s>\t<b>, <eai>` works:
`sizetab` rule 5 asks "is the operand a data register?" and it is asked
before pass 2 has reached the `<eai>` group that would set `mode`. Pass
1 has already set it, from the last `<e…>` group in the format. The
`isareg` flag (which rejects a byte operation on an address register)
travels the same way. **[V]**

The second mechanism is `nextword()`'s **cache**: 0x0014BA fetches at
most one extension word per instruction (`diswstate` 0 = none, 1 = ok,
2 = failed) and every later call returns the same answer. So all of
`<b> <k> <l> <w> <p> <r> <t> <u> <x>` see the **same word**, which is
what `movem<t><2s>`, `movec.l <k>, <x>` and `moves<s><u>` need — and
which makes a two-extension-word format inexpressible. Addressing-mode
arms bypass it and call `readtarget()` directly, which is why
`movem.l d0-d7,$1234.w` decodes: the register list from the cache, the
absolute address from the stream. **[V]**

## L.6 Two arithmetic bugs in the disassembler, both PC-relative

* **Backward `bra.w` / `bsr.w` print a target 0x10000 too high.** The
  `<p>` arm at 0x001204 computes `(unsigned short)(disinsn - 2)` — the
  `swap / clr.w / swap` at 0x00120E-0x001212 **zero**-extends — and then
  adds `dot`. The 8-bit form immediately above it (0x0011CE) sign-
  extends correctly, so short branches are right and long ones are not.
  Reachable on ordinary MWC output, which emits `bra.w` for any span
  over 127 bytes. **[V]**
* **`d8(pc,Xn)` prints a target 4 too high.** 0x00106A adds `dot + 2`
  where the correct base is `dot - 2`, which is exactly what the
  neighbouring `d16(pc)` arm (0x000FFC) uses. Not reachable from
  compiler output — cc2 never emits PC-relative indexed addressing.
  **[V]**

A third, milder one: a **byte** immediate is sign-extended to 16 bits at
0x0010EE and then **zero**-extended to 32 at 0x0010F4, so `#-1` in a
byte operation prints as `$ffff`. **[V]**

## L.7 Correction to section 2 — `argtab_c[1]`

`argtab_c` (DATA 0x83B4) index 1, target 0x001794, is listed in
section 2 as "l.prg + argv1". It is **only** `memmode(argv[1])`
(0x001794 pushes `argv[1]` and branches to the `jsr $1bb4` at 0x001720);
there is no `openobj()` call on that arm. So `db -c <file>` with one
filename opens **no object and loads no symbols**. **[V]**

Also: `memmode()` at 0x001BB4 is not "open the core file". It links a
zero-byte frame, **never reads its argument**, throws the maps away and
points all three address spaces at raw memory. `db l.prg core` means
"debug the machine as it stands". **[V]**

## L.8 Three confirmations of BRIEF.md's structural rules

* **The sparse-switch sentinel rule holds in all three `dbeq` tables in
  this range**, and in each the sentinel key is a byte-for-byte
  duplicate of entry 0's, exactly as `doswitch()` emits it:
  `eaexcl` 0x8260 — 7 slots, keys `+ - a d i p` then **`+`** again;
  `ctlregtab` 0x82BE — 5 slots, keys 0x000 0x001 0x800 0x801 then
  **0x000**; `modetab` 0x83D8 — 7 slots, keys 0x00 c e f k o then
  **0x00**. So 6, 4 and 6 real cases. **[V]**
* **`funcmap`'s size column is an upper bound, twice over.** 0x0001EA is
  listed at 106 bytes and really ends at 0x000240 (86 bytes); the 20
  bytes it appears to contain are a separate, **uncalled** forwarding
  wrapper. 0x00198A is listed at 36 and `usage()` is 22; the other 14
  are the SIGINT handler at 0x0019A0, which is invisible to a `bsr`/`jsr`
  scan because it is only ever an argument to `signal()`.
* **Counting `faultname[]` by tiling agrees with 8.1**: the first string
  it points at is at 0x9B6C and (0x9B6C − 0x9AA4)/4 = **50**, while the
  bound at 0x001C50 admits only 48. Both numbers are right and they mean
  different things. 48 is `NSIG` from `SIGNAL.H`; the table outgrew the
  header's constant, and entries 49 (`Critical error`) and 50
  (`Terminate`) — the ST's `etv_critic` and `etv_term` — are
  unreachable. **[V]**

## L.9 Write-only globals found in this range

Reported, not explained.

| addr | width | site | note |
|---|---|---|---|
| 0x00A082 | long | cleared at 0x00016E in `mapinit()` | never read anywhere |
| 0x009E90 | word | set to 0xFF at 0x000938 in `sinclear()` | never read anywhere |
| 0x00A070 | long | *read* at 0x004882 / 0x0048D4 | never **written** anywhere; see L.3 |

## L.10 Two compiler facts, from DATA layout alone

**MWC 1.0.4 does not pool identical string literals.** Three pairs, each
from one function: `openfile()` (0x001CFE) emits `"rb"` twice, at 0x9485
and 0x948C with `"rwb"` between them, in source order; `"Cannot open %s"`
exists at 0x93F6 and 0x94A4; `" %08lx"` exists at 0x879F and 0x87AA,
both inside `showregs()`. Literals go out in source order and are not
even-aligned (0x9485 is odd). **[V]**

**So the shared names are initialised arrays, not literals.** `"l.prg"`
0x939E, `"core"` 0x93A4 and `"con:"` 0x93AA are each pushed as an
immediate from two different sites, each is even-aligned with a pad byte
after it, and all three sit in the run that continues with the
initialised scalars `swapopt` (0x93B0) and `radix` (0x93B2) and the
initialised pointer array `spacename[]` (0x93B4) — i.e. in the
initialised-data block, ahead of the literal pool that begins at
0x93E8. The source reads roughly `char objfile[] = "l.prg";` and so on.
**[S]**

Useful beyond DB: a literal's address is a reliable *per-occurrence*
fingerprint in any MWC binary, and the initialised-globals / literal-pool
boundary inside one translation unit's DATA is findable by alignment.

## L.11 The frame walker, stated exactly

`backtrace()` 0x0005C4 (730 bytes) and `getframe()` 0x00089E.

**Recovers**, per stopped frame: the frame pointer (the a6 chain, one
bare dereference at 0x000876); the return address, always at fp+4, read
through **data** space; the argument **byte count**, from the caller's
stack-cleanup instruction at the return address; the argument words,
dumped raw from fp+8; the pc of the innermost frame and thereafter each
frame's return address, printed symbolically; and whether the innermost
frame's prologue has run.

**Cannot recover**: any saved register — there is **no `0x48E7` test
anywhere in the function** and no `movem` mask is ever decoded, so a
caller's d3-d7 / a3-a5 are never located, displayed or restored, and
`showregs()` always shows the innermost frame; any argument **type** —
arguments print as `"0x%04x"` words, so a `long` shows as two words; the
frame **size**, because the `LINK` displacement is never read, only the
0x4E56 opcode matched; a frame for a function that never built one,
except for the innermost via the three cases below; the caller of a
function entered by `BSR` or an indirect `JSR`, because termination
tests `JSR abs.l` to `main_` and nothing else.

**The three prologue shapes** (0x000634-0x000694), and there are no
others:

| word | meaning | pseudo-frame |
|---|---|---|
| 0x4E56 | `LINK A6,#d16` — frame not built yet | fp = a7 − 4 |
| 0x4E75 | `RTS` — frame already torn down | fp = a7 − 4 |
| 0x23DF | `MOVE.L (A7)+,$xxxxxxxx.l` **followed by** `TRAP #n` — MWC's system-call stub, which pops its own return address before trapping | fp = a7 − 4 |

`getframe()` (used by the `br` command through 0x0036EC) knows only the
first two, so `br` inside a system-call stub reads the wrong return
address.

**The argument convention, the one piece of ABI decoding present**
(0x0006F0):

| caller's cleanup instruction | argument bytes |
|---|---|
| `(w & 0xF1FF) == 0x504F` — `ADDQ.W #n,A7` | n, with n == 0 meaning 8 |
| `w == 0x4FEF` — `LEA d16(A7),A7` | the next word |
| `w == 0xDEFC` — `ADDA.W #imm,A7` | the next word |
| anything else | 0 |

then `>> 1` for a word count. Note it is about *arguments*, not saved
registers: the MWC callee-saved set is not encoded in the frame walker
at all.

Two things recorded as found: if the word after a 0x23DF is **not** a
`TRAP`, control reaches 0x000696 with `fp` and `haveframe` still
uninitialised stack locals — there is no fourth case and no diagnostic.
And `nframes` is decremented with `subq.w #1` and compared with zero, so
`backtrace(0)` walks 65536 frames rather than none. **[V]**


# 30. TEXT 0x0039F0-0x005637 — third pass

51 funcmap rows plus six routines funcmap cannot see (0x004874, 0x0048C6,
0x004A8A, 0x004F84, 0x00501C, 0x0055B2) and one that has no `link` at all
(0x0055CA).  The dispatch tables in this range were **already decoded** by
the earlier passes — sections 5.6, 5.7, 6, 8.1 and 8.2 above — and this
pass confirms every entry of every one of them by transcribing the code
that indexes it.  What follows is what was *new*.

## 30.1 The 0xFFFFFFxx operands are the program's own basepage — **[V]**

Six instructions in this range address memory through an absolute long
in the 0xFFFFFFxx range:

| site | operand | what it is |
|---|---|---|
| 0x005570 read, 0x0055A0 write | 0xFFFFFF04 | `BP->p_hitpa`, the heap break |
| 0x005298 read, 0x005028 write | 0xFFFFFF7C | `BP->p_saveusp` |
| 0x0052A2 read, 0x005032 write | 0xFFFFFF78 | `BP->p_savea6` |
| 0x005440 (a stored *value*)   | 0xFFFFFF00 | `BP` itself |

They are not literal addresses and not a 68000 wrap-around trick.
**All six extension words are in DB.PRG's relocation table** — parsing
the GEMDOS fixup stream finds offsets 0x00502A, 0x005034, 0x00529A,
0x0052A4, 0x005572 and 0x0055A2 all present — so the loader adds the text
base to each.  `text2.asm` is based at 0, which is the only reason they
read as negative.

GEMDOS places the 256-byte basepage immediately below the text segment,
so with base 0 the basepage is at -256 = 0xFFFFFF00 and each operand is
`basepage + (operand & 0xFF)`.  The idiom is in the shipped header:
`disk1/BASEPAGE.H` ends with

    extern BASEPAGE _start[];
    #define BP  (&_start[-1])

and its field list gives **+0x78 `p_savea6`** and **+0x7C `p_saveusp`**,
both in the undocumented save area GEMDOS uses to park a trapping
process's context.

This is verified numerically, not inferred.  `disk1/LIBC.A`'s member
**`sbrk.o`** is the same code as TEXT 0x005554 (30.2) and its relocation
records are

    47 0000001E 0002      offset 0x1E  symbol 2   the 0xffffff04 load
    47 00000036 0001      offset 0x36  symbol 1   the gemdos_ call
    47 00000046 0002      offset 0x46  symbol 2   the 0xffffff04 store
    40 00000064            offset 0x64  class 0   the internal lsbrk_ call

with symbols `0 sbrk_, 1 gemdos_, 2 _start_, 3 lsbrk_`.  **Symbol 2 is
`_start_`.**  Three 7-byte external records and one 5-byte internal
record — a fourth independent confirmation of the relocation format of
section 5.4.

> **General rule, and the most portable thing this pass found:** in any
> of these base-0 disassemblies, an absolute-long operand of the form
> **0xFFFFFFxx** is a reference to the program's own GEMDOS basepage at
> offset `xx - 0x100`, emitted from BASEPAGE.H's `BP` macro.  It is never
> an I/O address and never a 24-bit wrap.  Check the relocation table
> before concluding anything else.

Consequences for DB specifically: the value 0xFFFFFF00 that `ptwait()`
stores into the TOS `_run` variable at absolute 0x602C (0x005440) is
**DB's own basepage**, not a poison constant — DB hands `_run` to the
child before the switch (0x005412) and takes it back afterwards.  And the
two longs saved at 0x005298/0x0052A2 and restored by the `etv_term`
handler (0x00501C) are DB's own `p_savea6` / `p_saveusp`, which GEMDOS
would otherwise leave clobbered from the child's last trap.

## 30.2 DB's `sbrk` is LIBC.A's `sbrk.o` plus one `if` — **[V]**

`sbrk.o` is 110 bytes of text; DB's 0x005554-0x0055C9 is 118.  The two
are byte-identical apart from eight inserted bytes

    0x00557E   4a b9 0000a29a    tst.l   relbias
    0x005584   66 e4             bne     -> return (char *)-1

and the three branch displacements the insertion moved.  So the source is
the vendor's own `sbrk.c` with one test added, compiled into DB ahead of
the library so the linker resolves `sbrk_`/`lsbrk_` locally.  **That is
why DB's libc boundary is not at the malloc module**: the override has to
be linked as DB's own code.

The member's symbol table also *names* both entry points, so they need no
invented names:

| symbol | value | DB address | what |
|---|---|---|---|
| `lsbrk_` | 0x00 | 0x005554 | the `long` entry; the only one called (from morecore 0x005EC6) |
| `sbrk_`  | 0x56 | 0x0055B2 | the `int` wrapper; **uncalled in DB** — no funcmap row, no reference |

0x56 + 8 inserted bytes = 0x5E, and 0x005554 + 0x5E = 0x0055B2 exactly.

## 30.3 The command-input stack — BSS 0x00A07E, 10 bytes per entry

Not a static table, but it is the structure that drives every command in
DB, so it belongs here.

    struct input { struct input *i_next;    /* +0x00 */
                   short         i_kind;    /* +0x04  1 = FILE *, 2 = char * */
                   char         *i_ptr; };  /* +0x06 */              /* 10 */

* Allocated at 0x004138 (`pushstring`, kind 2) and 0x004170
  (`pushfile`, kind 1), both via `dbmalloc(10)`.  Head at BSS 0xA07E.
* `getcmdchar()` (0x0041A8) pops and `free()`s an exhausted entry and
  loops.  EOF on a *pushed* stream closes it; EOF on **stdin** either
  retries (when `intrcheck()` reports a pending ^C — the read was aborted
  by the signal) or calls `quit()`.  That is the only exit from DB other
  than `q` and `fileerror()`.  **[V]**
* One-character pushback in a single word at 0xA26E (0x004256).  **[V]**

This is how breakpoint command strings, the `-e` argument and the `:x`
display line are executed: the string is pushed as a source and the
ordinary interpreter reads it.  DB has no macro facility; it has this.

## 30.4 The exception-vector table, DATA 0x00981A — two walks, two bounds

Section 8.2 has the contents.  One addition: the table is walked by
**two** routines with **different** terminating conditions.

| walker | bound | effect |
|---|---|---|
| 0x004EC8, inside the one-time init at 0x004E78 | stops at `v_num == 0x102` | tags 20 handlers with `vecnum << 24`; the `etv_term` entry is deliberately left un-tagged |
| 0x004F32 / 0x004F58, inside `instvec()` | stops at `v_num == 0` | installs / restores all 21, `etv_term` included |

So the entry count is 21 live rows for installation and 20 for tagging,
and the last row's handler (0x00501C) never learns a vector number
because it does not need one.  Verified by reading both loops.  **[V]**

The same routine at 0x004E78 also does something unrelated to vectors and
nothing to do with symbols, which is what section 3 of `db.c` called it:
it re-opens DB's own `stdin`/`stdout`/`stderr` onto fresh descriptors by
patching `FILE._fd` (byte +0x17) in place with `dup()`, vacating
descriptors 0, 1 and 2 for the child.  `ptwait()` `dup2()`s them back
down when the child dies (0x005452).  **[V]**

## 30.5 Section 8.4's open item, resolved: the `ir`/`sr` pair is a bug

Section 8.4 recorded that the group-0 fix-up at 0x0054CA-0x005546 "looks
transposed" and declined to assert it.  It can now be asserted.

The 68000 pushes a 14-byte frame for vectors 2 and 3: SSW at +0,
access address at +2, **IR at +6, SR at +8**, PC at +10.  The stub at
0x0055CA pops it in the *six*-byte order regardless — `move.w (a7)+`
then `move.l (a7)+` — so for a group-0 fault it leaves

| ctx offset | holds |
|---|---|
| +0x18 | the special status word |
| +0x14 | the access address |
| +0x0C (word) | **IR** |
| +0x0E (word) | **SR** |
| +0x08 | the real program counter |
| +0x04 | the supervisor stack pointer |

The fix-up then re-sorts those into the 12-byte sub-record
`{ short ir; long aa; short fc; long ssp; }` at +0x04..+0x0F — which fits
the block exactly, since `c_flt` begins at +0x10 — and moves the real pc
to `c_pc`.  Read literally:

    +0x04 (w) <- +0x0E      +0x0C (l) <- +0x04
    +0x0A (w) <- +0x18      +0x14 (l) <- +0x08
    +0x18 (w) <- +0x0C      +0x06 (l) <- +0x14

Five of the six are right.  The sixth takes the word at **+0x0C, the
instruction register**, and writes it to **+0x18, `c_sr`** — the field
the stub reloads into the RTE frame and the field `ptwait()` ORs the
trace bit into — while the status register at +0x0E goes to +0x04, the
slot declared `c_ir`.  **The two are exchanged.**

So after a bus or address error in the child, DB's saved SR for that
child is the faulting instruction word: displaying `sr` shows the opcode,
and continuing resumes with a fabricated status register.  **[V]** on the
placement, **[S]** on the consequence, which was reasoned from the stub
rather than observed on hardware.

## 30.6 Landmark corrections

Three claims in the brief for this range did not survive reading:

* **`"%-14s %s"` at DATA 0x9631 is not `mapprint()`'s format.**  0x9631
  has exactly one reference in TEXT, 0x002D48, inside `doformat()`.
  `mapprint()` (0x0039F0) uses `"%s"` 0x9704, `" == %s"` 0x9707, `"\n"`
  0x970E, `"["` 0x9710, `", "` 0x9712, `"] => "` 0x9715 and `" (%d)\n"`
  0x971B, printing lo, hi, file offset and handle per region and
  collapsing spaces that share a region list with `" == "`.  **[V]**
* **There is no verb function-pointer table at DATA 0x0047AC.**  0x47AC
  is inside the code of `lookupaddr()` (0x004798), no instruction
  anywhere references it, and a scan of DATA for runs of longs in TEXT
  range finds no table there.  The routines in this range that funcmap
  misses are reached through `struct map`'s `m_get`/`m_put` slots
  (0x004874, 0x0048C6), through a fabricated context's saved pc
  (0x004F84), through `Setexc` (0x00501C, 0x0055CA), or not at all
  (0x004A8A, 0x0055B2).  **[V]**
* **0x00403C and 0x004068 are not "the `a` command's line/arg
  printers".**  They are `vspace()` and `vlong()`, the two-line operand
  accessors of section 20.3.  0x004266 *is* a printer (`printaddr()`).
  **[V]**

## 30.7 Two more funcmap size-column failures, for the record

BRIEF.md's warning applies twice here, both times because the hidden
routine is reached only through a pointer:

| funcmap row | funcmap size | real size | what it absorbed |
|---|---|---|---|
| 0x004A60 | 84 | 42 | 0x004A8A, an uncalled twin of itself with a 20-byte buffer instead of 40 |
| 0x005554 | 212 | 118 | 0x0055B2 (16) *and* the exception stub 0x0055CA (94), which has no `link` at all |

## 30.8 A calibration correction for `prologue.py` — **[V]**

`prologue.py` refuses any prologue whose saved-register mask is not a
prefix of `d7 d6 d5 d4 d3` / `a5 a4 a3`, on the grounds that a hole means
hand-written assembly.  For the **data** run that holds.  For the
**address** run it does not, and DB.PRG proves it twice.

Counting every `movem.l <regs>,(a7)` in DB.PRG's 10,132 instructions:

| mask | count |
|---|---|
| a5 | 33 |
| d7/a5 | 25 |
| d7 | 17 |
| d7/a4-a5 | 16 |
| d6-d7/a5 | 12 |
| a4-a5 | 7 |
| d6-d7/a4-a5, a3-a5, d6-d7 | 5 each |
| d6-d7/a3-a5, d5-d7/a5, d4-d7/a5, d3-d7/a5 | 3 each |
| d3-d7/a3-a5 | 2 |
| d7/a3-a5, d4-d7, **d7/a3**, **d6-d7/a3/a5**, **d3/d5-d7** | 1 each |

Three masks are not prefixes.  `d3/d5-d7` at 0x007E68 is inside the
library (`_dos2time`) and may well be hand-written.  The other two are
not:

* **0x001E0A** — `d7/a3`, a hole at **both** a5 and a4.  This is
  `mapreset()`, transcribed as ordinary C by the second pass.
* **0x004B2A** — `d6-d7/a3/a5`, a hole at a4.  This is `readobjhdr()`,
  transcribed as ordinary C by the first pass; a4 is not referenced
  anywhere in its 326 bytes.

So an **address-register hole is not evidence of hand-written
assembly** — it occurs in 2 of roughly 145 compiled prologues here
(~1.4%) — and `prologue.py`'s note should be narrowed to the data run,
where no counter-example has yet appeared in any of these binaries.  Why
the allocator skipped a4 in two functions is not established; the
register is simply never used in either body, so nothing in the code
explains the gap.
