# CPP.PRG static tables

Mark Williams C 1.0.4 for the Atari ST, `CPP.PRG`, the C preprocessor.

    TEXT 0x004992 = 18,834   (based at 0x000000)
    DATA 0x0009E2 =  2,530   (0x004992 .. 0x005374)
    BSS  0x000E3C =  3,644   (0x005374 .. 0x0061B0)
    file offset = 28 + address    5,730 instructions    105 functions

Build stamp, DATA `0x004BD4` (obfuscated head/tail stripped):
`/usr/src/c/m68000/st/cpp/cpp   1986/6/10 21:11`.

Every count below comes from the dispatch site that indexes the table — the
`cmpi.w` bound for a computed jump, the `move.w #N, d1` loop counter for a
`cmp.w (a0)+ / dbeq` key scan. No table here was found by scanning DATA.

Two scan idioms are used, and they matter for reading the counts:

* **Computed jump** — `subq/cmpi.w #N, d0; bhi default; lsl.w #2; adda.l
  #base; movea.l (a0),a0; jmp (a0)`. Entries are 4 bytes, and the count is
  `N + 1` because the bound is inclusive.
* **Keyed scan** — `movea.l #base, a0; move.w #N, d1;` then
  `cmp.w (a0)+, d0; dbeq d1, back; addq.w #4, a0`. Entries are 6 bytes
  (`short key; long handler`) and there are `N + 1` of them. Because `dbeq`
  also falls out when `d1` expires, **the last entry is the default arm and
  its key is never examined** — in table 1 that stale key is `'C'`.

---

## 1. Command-line option table — `0x004992`, 15 × 6 = 90 bytes

* Dispatch `0x000174` (`jmp (a0)`), scan at `0x00015E`–`0x00016E`.
* Count: `move.w #$e, d1` → 15 entries. Keyed scan, so entry 14 is the
  default and its key (`'C'`) is dead.
* Index expression: `d0 = (short)argv[i][1]` (`move.b $1(a0),d0; ext.w d0`
  at `0x000158`). Only the second character of the argument is examined; the
  rest of the argument is the handler's business.

| # | addr | key | handler | meaning |
|---|---|---|---|---|
| 0 | 0x004992 | `'C'` 0x43 | 0x00017A | `Cflag = 1` (BSS 0x0060DE) — allow **nested comments** |
| 1 | 0x004998 | `'D'` 0x44 | 0x0001A6 | `-Dname[=value]`, value defaults to `"1"` |
| 2 | 0x00499E | `'E'` 0x45 | 0x000186 | `Eflag = 1` (BSS 0x0060E0) — no `#` line markers |
| 3 | 0x0049A4 | `'I'` 0x49 | 0x000232 | `-Idir` → `adddir(arg+2)` |
| 4 | 0x0049AA | `'O'` 0x4F | 0x000256 | `-O out` — the file name is a **separate argv element** |
| 5 | 0x0049B0 | `'Q'` 0x51 | 0x000192 | `qflag = 1` **and** `diagflags(0x0053D3) |= 0x40` |
| 6 | 0x0049B6 | `'U'` 0x55 | 0x00020A | `-Uname` → remove that macro |
| 7 | 0x0049BC | `'c'` 0x63 | 0x00017A | alias of `-C` |
| 8 | 0x0049C2 | `'d'` 0x64 | 0x0001A6 | alias of `-D` |
| 9 | 0x0049C8 | `'e'` 0x65 | 0x000186 | alias of `-E` |
| 10 | 0x0049CE | `'i'` 0x69 | 0x000232 | alias of `-I` |
| 11 | 0x0049D4 | `'o'` 0x6F | 0x000256 | alias of `-O` |
| 12 | 0x0049DA | `'q'` 0x71 | 0x000192 | alias of `-Q` |
| 13 | 0x0049E0 | `'u'` 0x75 | 0x00020A | alias of `-U` |
| 14 | 0x0049E6 | *(dead `'C'`)* | 0x0002B0 | **default:** `fatal("%s: unknown option", argv[i])` |

There is one unreachable arm at `0x000176` (`bra.w $2EA`, i.e. "ignore this
argument"). No table entry points at it; it is dead code between the `jmp`
and the first case.

`0x000110`–`0x000130` shows the whole option scan is `for (i = 1; i < argc;
i++)`, so options and file names may be interleaved. Non-option arguments go
into a 19-slot local array at `-0x50(a6)`; the bound `cmpi.w #$13, d6` at
`0x0002C6` **silently drops** the 20th and later files.

---

## 2. Directive dispatch — `0x0049EC`, 22 × 4 = 88 bytes

*This is the `#define` / `#include` / `#ifdef` / … table the brief asked for.*

* Dispatch `0x000806`, in `control()`.
* Count: `subq.w #$3, d0; cmpi.w #$15, d0; bhi.w $9CE` → indices 0…21,
  **22 entries**.
* Index expression: `d0 = sym->m_type - 3`, where `sym` is the symbol table
  entry returned by `getid(namebuf, '#')` at `0x0007B8`.

**The directive *names* are not in DATA as a table.** `init()` (`0x0003D0`)
installs them one at a time into the ordinary macro hash table with
`install(name, code)`, so a directive is just a symbol whose `m_type` is
3…24 instead of 0…2. Ten `install()` calls, in this order:

| call site | name | code | DATA addr of the string |
|---|---|---|---|
| 0x00043E | `#define`  | 3  | 0x004DB4 |
| 0x000450 | `#include` | 4  | 0x004DBC |
| 0x000462 | `#ifdef`   | 21 | 0x004DC5 |
| 0x000474 | `#ifndef`  | 22 | 0x004DCC |
| 0x000486 | `#else`    | 23 | 0x004DD4 |
| 0x000498 | `#endif`   | 24 | 0x004DDA |
| 0x0004AA | `#undef`   | 5  | 0x004DE1 |
| 0x0004BC | `#line`    | 6  | 0x004DE8 |
| 0x0004CE | `#if`      | 20 | 0x004DEE |
| 0x0004E0 | `#assert`  | 7  | 0x004DF2 |

Because the name is looked up *with the `#` attached* (`getid()` is seeded
with `'#'` at `0x0007AE`), `#   define` and `#define` both hash to the same
string, and a directive can never be expanded as a macro in ordinary text —
`process()` and `iflex()` both reject `m_type > 2`.

The split at code 20 is the skip test: `control()` at `0x0007D0` compares
`m_type` against `0x14` and, while `skipping != 0`, swallows the line for any
directive below 20. So codes 3…7 are the "text" directives and 20…24 are the
conditionals.

| idx | addr | code | directive | handler |
|---|---|---|---|---|
| 0  | 0x0049EC | 3  | `#define`  | 0x00080C → `dodefine()` 0x0009FA |
| 1  | 0x0049F0 | 4  | `#include` | 0x000816 → `doinclude()` 0x000E70 |
| 2  | 0x0049F4 | 5  | `#undef`   | 0x00095A |
| 3  | 0x0049F8 | 6  | `#line`    | 0x000996 |
| 4  | 0x0049FC | 7  | `#assert`  | 0x000820 |
| 5–16 | 0x004A00–0x004A2F | 8–19 | *unassigned* | 0x0009CE `error("illegal control line")` — twelve identical slots |
| 17 | 0x004A30 | 20 | `#if`      | 0x0008B4 |
| 18 | 0x004A34 | 21 | `#ifdef`   | 0x000846 |
| 19 | 0x004A38 | 22 | `#ifndef`  | 0x000848 |
| 20 | 0x004A3C | 23 | `#else`    | 0x0008CE |
| 21 | 0x004A40 | 24 | `#endif`   | 0x000922 |

Twelve reserved-but-unused codes is a strong hint that codes 8…19 were
directives in a sibling Mark Williams product built from the same source
(the `n0`/`n2`/`n3` tree shares an 8086 back end; see the `8087 item` string
in cc2). Nothing in this binary says what they were, so that stays a hint.

---

## 3. `#if` reduce dispatch — `0x004A44`, 4 × 6 = 24 bytes

* Dispatch `0x001DA4`, inside `evalexpr()`.
* Count: `move.w #$3, d1` → 4 entries; keyed scan, so entry 3 is the default.
* Index expression: the operator code popped off the operator stack,
  `d0 = *(char *)opstack_top` (`0x001D86`).

| # | addr | key | handler | action |
|---|---|---|---|---|
| 0 | 0x004A44 | 1 (`(`) | 0x001DB6 | must be closed by `)`, else `unbalanced parentheses` |
| 1 | 0x004A4A | 5 (sentinel) | 0x001DA8 | if the incoming token is `OP_END`, pop the value and return |
| 2 | 0x004A50 | 30 (`:`) | 0x001DC8 | the entry below must be 29 (`?`), else `mismatched conditional` |
| 3 | 0x004A56 | *(dead 1)* | 0x001DDC | **default:** `fold(vp, op)` |

---

## 4. `#if` operator fold dispatch — `0x004A5C`, 31 × 4 = 124 bytes

* Dispatch `0x001E2A`, in `fold()` (`0x001DFA`).
* Count: `cmpi.w #$1e, d0; bhi.w $1EFE` → indices 0…30, **31 entries**.
* Index expression: `d0 = op`, the operator code, passed as `$c(a6)`.
* `fold()` pops one operand for `op < 10`, two for `op >= 10`
  (`cmpi.w #$a, $c(a6); blt` at `0x001E06`), and three for `op == 30`.
  All arithmetic is **16-bit signed**; there is no `long` in `#if`.

| code | operator | arm | fold |
|---|---|---|---|
| 0 | *(end of expression)* | 0x001F1E | push left unchanged |
| 1 | `(` | 0x001EFE | error arm (never reached; table 3 handles it) |
| 2 | `)` | 0x001EFE | error arm |
| 3,4 | *unused* | 0x001EFE | `fold botch` |
| 5 | *stack sentinel* | 0x001EFE | error arm |
| 6 | *constant* | 0x001EFE | error arm (constants never reach `fold`) |
| 7 | unary `-` | 0x001E46 | `-l` |
| 8 | `~` | 0x001E30 | `~l` |
| 9 | `!` | 0x001E3A | `!l` |
| 10 | `+` | 0x001E52 | `l + r` |
| 11 | `-` | 0x001E58 | `l - r` |
| 12 | `*` | 0x001E5E | `muls.w` |
| 13 | `/` | 0x001E64 | `divs.w`, `divide by zero` if `r == 0` |
| 14 | `%` | 0x001E7A | `divs.w` + `swap`, `zero modulus` if `r == 0` |
| 15 | `<<` | 0x001EB4 | `lsl.w d6, d7` |
| 16 | `>>` | 0x001EB8 | `asr.w d6, d7` — **arithmetic** shift |
| 17 | `&` | 0x001E92 | `l & r` |
| 18 | `\|` | 0x001E98 | `l \| r` |
| 19 | `^` | 0x001EAE | `l ^ r` |
| 20 | `==` | 0x001EBC | |
| 21 | `!=` | 0x001EC2 | |
| 22 | `<=` | 0x001ED0 | |
| 23 | `<` | 0x001EC6 | |
| 24 | `>=` | 0x001EE4 | |
| 25 | `>` | 0x001EDA | |
| 26 | `&&` | 0x001E9E | |
| 27 | `\|\|` | 0x001EA8 | |
| 28 | `,` | 0x001E4C | `d7 = d6` — yields the **right** operand |
| 29 | `?` | 0x001EFE | falls into the default, which special-cases 29 to say `mismatched conditional` |
| 30 | `:` | 0x001EEE | pops a third value: `cond ? l : r` |

Codes 22/23 and 24/25 are deliberately out of numeric order relative to the
source characters, because `<` and `>` get their code straight from
`cclass[]` (23 and 25) while `<=`/`>=` are synthesised by the lexer as 22/24.

---

## 5. `#if` character-constant escape table — `0x004AD8`, 6 × 6 = 36 bytes

* Dispatch `0x00217C`, in `charconst()` (`0x002146`).
* Count: `move.w #$5, d1` → 6 entries; keyed scan, entry 5 is the default.
* Index expression: the character after the backslash, `d0 = getch()`.

| # | addr | key | handler | value |
|---|---|---|---|---|
| 0 | 0x004AD8 | `'b'` | 0x002180 | 8 |
| 1 | 0x004ADE | `'f'` | 0x002184 | 12 |
| 2 | 0x004AE4 | `'n'` | 0x002188 | 10 |
| 3 | 0x004AEA | `'r'` | 0x00218C | 13 |
| 4 | 0x004AF0 | `'t'` | 0x002190 | 9 |
| 5 | 0x004AF6 | *(dead `'b'`)* | 0x002194 | **default:** up to three octal digits, otherwise the character itself |

There is no `\0`, `\a`, `\v`, `\\` or `\'` entry — those all land in the
default arm, which handles `0`–`7` as octal and passes anything else
through unchanged, so `\\` and `\'` still work.

---

## 6. `putch()` output-balance table — `0x004AFC`, 8 × 6 = 48 bytes

* Dispatch `0x002362`, in `putch()` (`0x0022CC`).
* Count: `move.w #$7, d1` → 8 entries; keyed scan, entry 7 is the default.
* Index expression: `d0 = c`, the character about to be written.

| # | addr | key | handler | action |
|---|---|---|---|---|
| 0 | 0x004AFC | `0xFFFF` (EOF) | 0x0023B0 | report `nonterminated comment`, `missing closing quote`, then drain `missing '}'`, and fall into the paren/bracket drains |
| 1 | 0x004B02 | `'"'` | 0x0023A6 | `inquote = c` |
| 2 | 0x004B08 | `'\''` | 0x0023A6 | `inquote = c` |
| 3 | 0x004B0E | `'*'` | 0x002392 | if the previous char was `/`, `incomment++` |
| 4 | 0x004B14 | `';'` | 0x002418 | drain `missing ']'` |
| 5 | 0x004B1A | `'{'` | 0x002368 | `bracedepth++` |
| 6 | 0x004B20 | `'}'` | 0x002372 | `bracedepth--`, or `missing '{'` |
| 7 | 0x004B26 | *(dead `0xFFFF`)* | 0x002436 | **default:** just emit |

Note what is **absent**: `(`, `)`, `[`, `]`. The counters at BSS `0x0060E8`
(paren) and `0x0060EC` (bracket) are tested and decremented at `0x0023FA`
and `0x002418` but nothing ever increments them, so the `missing ')'` and
`missing ']'` diagnostics can never fire. Dead code.

DATA `0x004D40` is a word constant `0`; `putch()` tests it at `0x0022D8` and
skips the whole checker when it is non-zero. Nothing in TEXT writes it, so
the checker is unconditionally on. (`xref refs 0x4d40` yields exactly one
hit.)

---

## 7. `diag()` conversion table — `0x004B2C`, 4 × 6 = 24 bytes

* Dispatch `0x0025CE`, in `diag()` (`0x0024F4`).
* Count: `move.w #$3, d1` → 4 entries; keyed scan, entry 3 is the default.
* Index expression: the character after `%` in the diagnostic format string.

| # | addr | key | handler | conversion |
|---|---|---|---|---|
| 0 | 0x004B2C | `'d'` | 0x0025D2 | one **word** argument, printed `%d` (0x0050FE) |
| 1 | 0x004B32 | `'p'` | 0x0025FE | one long, printed `%lx` (0x005104) |
| 2 | 0x004B38 | `'s'` | 0x0025EA | one `char *`, printed `%s` (0x005101) |
| 3 | 0x004B3E | *(dead `'d'`)* | 0x002596 | **default:** the letter is silently discarded |

`diag()` is cpp's own mini-printf, not libc's, and it walks the argument
block by hand (`addq.l #$2` for `%d`, `#$4` for `%s`/`%p`). Everything it
prints goes to `_iob[1]` at DATA `0x0051C2` — **stdout**, not stderr.

---

## 8. `_doprnt()` conversion table — `0x004B4C`, 15 × 6 = 90 bytes *(libc)*

* Dispatch `0x002B6A`, inside `0x0029E6` (876 bytes) — the bundled
  `_doprnt`. Listed for completeness; not part of cpp.
* Count: `move.w #$e, d1` → 15 entries; entry 14 is the default.

Keys, in table order: `'D'`, `'O'`, `'U'`, `'X'`, `'c'`, `'d'`, `'e'`,
`'f'`, `'g'`, `'o'`, `'r'`, `'s'`, `'u'`, `'x'`, and a dead `'D'` for the
default arm at `0x002A12`. `%r` is the Mark Williams "recursive format"
conversion. `%e`/`%f`/`%g` all point at the same arm (`0x002C22`), which is
the one guarded by the string at `0x0051F6`, `You must compile with the -f
flag to include printf() floating point.`

---

## 9. `prectab[32]` — `0x004C18` .. `0x004C38`, 1 byte per entry

* Read at `0x001D2E` (`movea.w d7,a0; adda.l #$4c18,a0`), plus two absolute
  reads of single entries: `0x004C1D` at `0x001C4E` and `0x004C1A` at
  `0x001D50`.
* Count: no bound check — the index is the operator code, which the fold
  dispatch has already bounded at 30, so 31 entries are live. Entry 31 is a
  zero pad that aligns `cclass` to `0x004C38`.
* Index expression: `prec = prectab[op]`. Two special reads:
  * `0x001C4E` loads `prectab[5] = 0x06` as the bottom-of-stack sentinel's
    precedence.
  * `0x001D50` loads `prectab[2] = 0x02` and stores it as the precedence of
    a `(` **after** it has been pushed, so only `)` can reduce past it.
* Shift/reduce test at `0x001D42`: shift while `prectab[incoming] >
  stored_prec`, otherwise reduce.

| prec | operators |
|---|---|
| 0x1E | `(` as an incoming token (always shifts) |
| 0x1C | unary `-`, `~`, `!` (7, 8, 9) |
| 0x1A | `*` `/` `%` (12–14) |
| 0x18 | `+` `-` (10, 11) |
| 0x16 | `<<` `>>` (15, 16) |
| 0x14 | `<=` `<` `>=` `>` (22–25) |
| 0x12 | `==` `!=` (20, 21) |
| 0x10 | `&` (17) |
| 0x0F | `\|` (18) **and** `^` (19) |
| 0x0E | `&&` (26) |
| 0x0D | `\|\|` (27) |
| 0x0C | `:` (30) |
| 0x0B | `?` (29) |
| 0x07 | `,` (28) |
| 0x06 | stack sentinel (5) |
| 0x02 | `)` (2), and a stacked `(` |
| 0x00 | end of expression (0), and unused codes 3, 4, 6 |

Raw bytes, index 0 first:

    00 1e 02 00 00 06 00 1c  1c 1c 18 18 1a 1a 1a 16
    16 10 0f 0f 12 12 14 14  14 14 0e 0d 07 0b 0c 00

**`|` and `^` share precedence 0x0F.** In C, `^` binds tighter than `|`.
This preprocessor therefore evaluates `1 | 2 ^ 3` left to right as
`(1 | 2) ^ 3` = 0, where C gives `1 | (2 ^ 3)` = 1. That is a genuine
difference between this `#if` evaluator and the language, read off the
table, not inferred.

---

## 10. `cclass[128]` — `0x004C38` .. `0x004CB8`, 1 byte per entry

The single most-used table in the binary; indexed from twenty-odd sites.
Representative reads: `0x0006B6`, `0x000868`, `0x00096A`, `0x000A1C`,
`0x000AE8`, `0x000B50`, `0x000B70`, `0x000C78`, `0x000CC6`, `0x000E0C`,
`0x0010EA`, `0x0010F8`, `0x001322`, `0x00135A`, `0x0013A4`, `0x001AC6`,
`0x001B00`, `0x001B1E`, `0x001F62`, `0x002038`.

* Count: **128**, established by the byte at `0x004CB7` being the last
  before the string `#define argument mismatch` at `0x004CB8`, cross-checked
  against the value runs — `'0'`–`'9'` is exactly ten `0x33` bytes at
  `0x004C68`, `'A'`–`'Z'` exactly twenty-six `0x32` bytes at `0x004C79`,
  `'a'`–`'z'` exactly twenty-six at `0x004C99`. Base = `0x004C68 - 0x30` =
  `0x004C38`.
* Index expression: `movea.w c, a0; adda.l #$4c38, a0; move.b (a0), d0` —
  i.e. `cclass[(short)c]`, **unmasked**. `getch()` can return 128…255 from
  an 8-bit source file, and `movea.w` sign-extends a 16-bit positive, so
  those indices read past the table into the string pool. Latent bug.

Lexical classes:

| value | meaning |
|---|---|
| 0x04 | not valid in a `#if` expression ("bad operator"); ordinary text elsewhere |
| 0x32 | identifier character — `A`–`Z`, `a`–`z`, `_` |
| 0x33 | digit — `0`–`9` |
| 0x34 | white space — space, tab (0x09), form feed (0x0C) |

Everything else **is** the `#if` operator code from table 4:

| char | value | char | value | char | value |
|---|---|---|---|---|---|
| `(` | 0x01 | `%` | 0x0E | `=` | 0x14 |
| `)` | 0x02 | `&` | 0x11 | `!` | 0x15 |
| `~` | 0x08 | `\|` | 0x12 | `<` | 0x17 |
| `+` | 0x0A | `^` | 0x13 | `>` | 0x19 |
| `-` | 0x0B | `,` | 0x1C | `?` | 0x1D |
| `*` | 0x0C | `:` | 0x1E | | |
| `/` | 0x0D | | | | |

Notably `\n` (0x0A) is class `0x04`, not white space — newline is handled
explicitly everywhere and must never be swallowed by `skipblank()`. `\r`
(0x0D) and `\v` (0x0B) are also `0x04`, so a CRLF source file leaves stray
`\r` in the output.

`iflex()` turns single characters into two-character operators by
re-examining `cclass[]` of the next character (`0x002038`): `&`+class-17 →
26, `|`+class-18 → 27; `<`/`>` doubled → 15/16; `<=`/`>=` → 22/24; `!=`/`==`
return `cclass[c]` itself (21/20).

Full listing, index → value:

    00 04 04 04 04 04 04 04 04 04 34 04 04 34 04 04 04
    10 04 04 04 04 04 04 04 04 04 04 04 04 04 04 04 04
    20 34 15 04 04 04 0e 11 04 01 02 0c 0a 1c 0b 04 0d
    30 33 33 33 33 33 33 33 33 33 33 1e 04 17 14 19 1d
    40 04 32 32 32 32 32 32 32 32 32 32 32 32 32 32 32
    50 32 32 32 32 32 32 32 32 32 32 32 04 04 04 13 32
    60 04 32 32 32 32 32 32 32 32 32 32 32 32 32 32 32
    70 32 32 32 32 32 32 32 32 32 32 32 04 12 04 08 04

---

## 11. Two libc file-mode tables — `0x004BB6` and `0x004BC2`, 3 × 4 each

* Dispatches `0x003DC2` and `0x003E52`.
* Count: `move.w $8(a6), d7; addq.w #$3, d7; cmpi.w #$2, d0; bhi` →
  indices 0…2, **3 entries** each.
* Index expression: `fd + 3`, so `fd` runs −3…−1. Those are the GEMDOS
  pseudo-handles (`CON:`, `AUX:`, `PRN:`). Both tables belong to the bundled
  libc read/write layer; `0x004BC2`'s arms are in descending order
  (`0x003E8C`, `0x003E88`, `0x003E84`), i.e. a three-way fall-through.
  Not part of cpp.

---

## Non-table DATA of interest

| addr | size | what |
|---|---|---|
| 0x004BA6 | 17 | `"0123456789ABCDEF"` — libc `_doprnt` digits |
| 0x004BD0 | 4 | `environ`, written by crt0 at `0x0000AE`, read by `getenv` (`0x002670`) |
| 0x004BD4 | 68 | build stamp |
| 0x004C14 | 4 | `"cpp"` — crt0's fallback `argv[0]` |
| 0x004D3E | 2 | `"1"` — default `-D` value, and the body of `GEMDOS`/`M68000`/`ST` |
| 0x004D40 | 2 | `rawmode`, constant 0, see table 6 |
| 0x004D56 | 2 | `"w"` — `fopen` mode for `-O` |
| 0x004D7D | 9 | `"\\include"` — appended to the search list by `main()` at 0x000308 |
| 0x004D86 | 2 | `"r"` — `fopen` mode for input and includes |
| 0x004D98 | 1 | `""` — `filename` when reading stdin |
| 0x004DA8 | 4 | `"cpp"` — `progname` |
| 0x004DAC | 1 | `""` — `dirs[0]`, the current directory |
| 0x004DAD | 7 | `"INCDIR"` — the environment variable consulted by `init()` |
| 0x004DFA | 9 | `"__FILE__"` |
| 0x004E04 | 9 | `"__LINE__"` |
| 0x004E0F | 7 | `"GEMDOS"` |
| 0x004E16 | 7 | `"M68000"` |
| 0x004E1D | 3 | `"ST"` — too short for `strings.txt`'s 3-char floor; found only via the `install` call at 0x000564 |
| 0x004E03 | 1 | `""` — initial `__FILE__` body |
| 0x004E0D | 2 | `"0"` — initial `__LINE__` body |
| 0x004EEE | 2 | `"\\"` — path separator used by `doinclude()` |
| 0x004FC0 | 3 | `"/*"` — re-emitted for a preserved comment |
| 0x004FC3 | 3 | `"*/"` |
| 0x005062 | 4 | `"#%d"` — **the output line marker** |
| 0x005066 | 4 | `" %s"` — the file-name half of the marker |
| 0x0050C6 | 2 | `nerrors` |
| 0x0050C8 | 4 | `progname` pointer |
| 0x0050CC / 0x0050D4 / 0x0050DB | | `"Warning"`, `"Strict"`, `"Fatal error"` |
| 0x0050E7 / 0x0050EC / 0x0050F1 / 0x0050F9 | | `"%d: "`, `"%s: "`, `"In %s: "`, `"%s: "` — the diagnostic prefix pieces |
| 0x0051A8 | 26 | `_iob[0]` — **stdin** (fd byte 0 at +0x17, flags 0x09 at +0x16) |
| 0x0051C2 | 26 | `_iob[1]` — **stdout**; `main()` initialises `outfile` to this |
| 0x0051DC | 26 | `_iob[2]` — stderr, flags 0x0B. cpp never uses it |
| 0x005248 .. 0x00536A | | libc string pool: `"?:\\*.*"`, `"RJCCAP…"` attribute letters, `"GMT"`, the `strftime`-style patterns, `"SunMonTue…"`, `"JanFebMar…"`, `"TIMEZONE"` |

---

## BSS map

Every boundary below is fixed by the address of the *next* referenced
global, which is why the array sizes are exact rather than guessed.

| addr | C | size | note |
|---|---|---|---|
| 0x005374 | `FILE *infile` | 4 | |
| 0x005378 | `FILE *outfile` | 4 | |
| 0x00537C | `char *filename` | 4 | the argv name of the outermost file |
| 0x005380 | `short lineno` | 2 | |
| 0x005382 | `char curfile[81]` | 81 | `doinclude()` `strcpy`s an 80-byte path into it |
| 0x0053D3 | `char diagflags` | 1 | bit 0x40 set by `-Q`, tested at 0x0024FC — silences every message |
| 0x0053D4 | *(pad)* | 4 | never referenced |
| 0x0053D8 | `char namebuf[202]` | 202 | `getid()` stores at most 200 + NUL; `dodefine()`'s frame copy at −0xD4(a6) is the same 202 |
| 0x0054A2 | `char *bodyp` | 4 | |
| 0x0054A6 | `char bodybuf[200]` | 200 | cap enforced in `putbody()` by `cmpi.l #$556e` |
| 0x00556E | `char argbuf[10][200]` | 2000 | stride from `muls.w #$c8` at 0x000AD2 / 0x00166F / 0x001792; count from `cmpi.w #$a` at 0x000AA6 |
| 0x005D3E | `short mlevel` | 2 | macro expansion depth |
| 0x005D40 | `struct estk estack[30]` | 600 | stride `muls.w #$14` = 20; 30 = (0x5F98−0x5D40)/20; the depth limit tested at 0x0017F8 is 29 |
| 0x005F98 | `struct istk *istack` | 4 | `#include` stack head |
| 0x005F9C | `short ndirs` | 2 | |
| 0x005F9E | `char *dirs[13]` | 52 | `adddir()` caps at 10 (`cmpi.w #$a`, 0x0005D4); `main()` appends one more unchecked, so 11 slots are live |
| 0x005FD2 | `struct macro *symtab[64]` | 256 | bucket = `hash(name) & 0x3F`, mask at 0x001120 |
| 0x0060D2 | `short ifval` | 2 | the `#if` constant `iflex()` just scanned |
| 0x0060D4 | `short skipping` | 2 | nesting depth of FALSE conditionals |
| 0x0060D6 | `short iftrue` | 2 | nesting depth of TRUE conditionals |
| 0x0060D8 | `short elseseen` | 2 | |
| 0x0060DA | `short instring` | 2 | suppresses comment recognition |
| 0x0060DC | `short needline` | 2 | emit a `#` marker before the next line |
| 0x0060DE | `short Cflag` | 2 | `-C` |
| 0x0060E0 | `short Eflag` | 2 | `-E` |
| 0x0060E2 | `short qflag` | 2 | `-Q` |
| 0x0060E4 | `short cmtlevel` | 2 | |
| 0x0060E6 | `short lastc` | 2 | `putch()` state |
| 0x0060E8 | `short parendepth` | 2 | decrement-only, dead |
| 0x0060EA | `short bracedepth` | 2 | |
| 0x0060EC | `short brackdepth` | 2 | decrement-only, dead |
| 0x0060EE | `short incomment` | 2 | |
| 0x0060F0 | `short inquote` | 2 | |
| 0x0060F2 … 0x0061B0 | libc | 190 | only referenced from ≥ 0x0039DE; includes the trap-thunk save slots 0x006196 and 0x00619A |
| 0x005246 | 4 | | the `ARGV=` value pointer, written by crt0 at 0x000046, read nowhere else |
| 0x005298 | 4 | | stack size, added to the break by crt0 at 0x00009A |

### `struct macro` — 12 bytes plus the in-line name

`install()` (`0x001162`) allocates `strlen(name) + 13`.

| off | field | note |
|---|---|---|
| +0x0 | `struct macro *m_next` | bucket chain; `undefine()` relinks it |
| +0x4 | `short m_hash` | the **full** 16-bit sum; compared before `strcmp` in `getid()` at 0x001138 |
| +0x6 | `char m_type` | 0 object, 1 function-like, 2 built-in, 3…24 directive |
| +0x7 | `char m_nargs` | |
| +0x8 | `char *m_body` | for type 2 this is a **function pointer**: `0x0018D2` for `__FILE__`, `0x001878` for `__LINE__` |
| +0xC | `char m_name[]` | |

`hash()` (`0x0015A0`) is a plain 16-bit sum of the characters. Only the low
six bits pick the bucket, but the whole sum is cached so most misses are
settled without a `strcmp`.

### `struct istk` — 10 bytes plus the in-line name

`doinclude()` allocates `strlen(curfile) + 11`.

| off | field |
|---|---|
| +0x0 | `struct istk *i_next` |
| +0x4 | `FILE *i_fp` |
| +0x8 | `short i_line` |
| +0xA | `char i_name[]` |

### `struct estk` — 20 bytes, 30 of them

| off | field | note |
|---|---|---|
| +0x0 | `char *e_ptr` | write cursor while `pushc()` fills level `mlevel+1`, read cursor once `mlevel` reaches it |
| +0x4 | `char *e_buf` | `malloc(200)`, allocated on first use at 0x0014A2, freed by `getch()` at 0x0019A6 |
| +0x8 | `short e_nback` | pushback count |
| +0xA | `char e_back[10]` | `ungetch()` writes here with **no bound check** |

---

## Two things the tables pin down that are worth stating plainly

**The include search order** (`init()` 0x0003D0, `main()` 0x0002F0,
`doinclude()` 0x000EEA):

    dirs[0] = ""                the current directory
    dirs[1] = getenv("INCDIR")  only if the variable is set
    dirs[2..] = each -Idir      in command-line order
    dirs[n] = "\include"        appended last, unconditionally

`#include "file"` starts the loop at index 0; `#include <file>` starts it at
index 1 (`d5 = 1` at 0x000E98). So `<>` skips the current directory and
*nothing else* — `$INCDIR` and every `-I` are searched for both forms. Each
candidate is `strcpy(dirs[i])`, then a `"\\"` if the directory does not
already end in one, then the file name.

**The output format handed to cc0** (`lineout()` 0x00224E): a plain
character stream, with position markers of the form

    #<decimal line>\n
    #<decimal line> <file name>\n

The file name is appended when the caller forces it or when `istack != NULL`
(i.e. inside an `#include`). `-E` suppresses markers entirely. `#line n
"f"` in the source is rewritten into the same syntax by stripping the
`line` keyword and every `"` (`control()`, 0x000996) — so the marker
vocabulary cpp emits and the marker vocabulary it accepts are the same one.

---

## What is not reconstructed

For the code side of this, see the same heading at the foot of `cpp.c`, which
carries the per-function detail. In short:

**Nothing of cpp itself.** cpp's own code is `0x000110` .. `0x002668`
(9,560 bytes, 46 functions). All 46 were read instruction by instruction and
all 46 have real bodies in `cpp.c`. No function in that range is left as a
bare declaration.

**The libc boundary is `0x002668`.** From there to the end of TEXT
(`0x004992`) is 9,002 bytes of statically linked Mark Williams libc, about
56 functions. Only the entry points cpp actually calls were identified, from
their call sites; no body was transcribed. Do not spend effort in there.

| addr | size | identified as | how |
|---|---|---|---|
| 0x002668 | 76 | `getenv(name)` | walks `environ` at DATA 0x004BD0; read in full because the include order depends on it |
| 0x0026B4 | 166 | malloc arena helper | only caller is 0x00282E, inside 0x00275A |
| 0x00275A | 252 | malloc/free core | recursive; owns `Bad pointer in free.` (0x00513C) |
| 0x002856 | 24 | `malloc(size)` — **word** size argument | callers 0x000FA0, 0x00105C, 0x00117C, 0x0014A6 |
| 0x00286E | 102 | `free(p)` | |
| 0x0028D4 | 40 | `strcat(d,s)` | `doinclude()` path building |
| 0x0028FC | 56 | `strcmp(a,b)` | |
| 0x002934 | 34 | `strcpy(d,s)` | |
| 0x002956 | 34 | `strlen(s)` — returns a word | |
| 0x002978 | 26 | `printf(fmt,…)` | hardwired to `_iob[1]` = 0x0051C2 |
| 0x002992 | 84 | `fprintf(fp,fmt,…)` | |
| 0x0029AA | 60 | `sprintf`-alike | **no callers** |
| 0x0029E6 | 876 | `_doprnt(fp, ap)` | holds the 15-entry table at 0x004B4C |
| 0x002E32 | 70 | `getc(fp)` | the only file read in cpp |
| 0x002E78 | 86 | `putc(c,fp)` | |
| 0x002ECE | 84 | `fopen(name,mode)` | |
| 0x0032E6 | 102 | `fclose(fp)` | |
| 0x0036E8 | 26 | `exit(status)` | called by crt0 and by `fatal()` |
| 0x00401E | 16 | GEMDOS `trap #1` thunk | return address saved in BSS 0x006196 |
| 0x00402E | 22 | BIOS/XBIOS `trap #13` thunk | return address in BSS 0x00619A |
| 0x004920 | 114 | 32-bit multiply/divide helpers | `jmp (a0)` tails at 0x0048E0/0x004900/0x00491E |

The remaining libc entries — `0x002D52`, `0x002DC0`, `0x002F22`,
`0x0030BE`, `0x003154`, `0x00321A`, `0x0032B4`, `0x00334C`, `0x003674`,
`0x003702`, `0x00373E`, `0x003756`, `0x0037A6`, `0x00382E`, `0x003886`,
`0x0038E8`, `0x003908`, `0x003934`, `0x0039C0`, `0x003AE0`, `0x003B4E`,
`0x003BD6`, `0x003D70`, `0x003DA0`, `0x003DFA`, `0x003E30`, `0x003E9C`,
`0x003EBE`, `0x00401E`, `0x004044`, `0x00406A`, `0x00408C`, `0x0040AC`,
`0x004186`, `0x00429C`, `0x00430E`, `0x0044DC`, `0x004656`, `0x0046E0`,
`0x0047B4`, `0x00482E`, `0x004874`, `0x0048A8` — are the stdio buffer layer,
the GEMDOS file/handle layer, floating-point formatting and the time/locale
code whose strings sit at DATA `0x005248` .. `0x00536A`. None is reachable
from cpp's own code except through the entries in the table above.

**crt0, `0x000000` .. `0x000110`, 272 bytes.** Read but not transcribed
(`[S]`): argv reconstruction from the basepage environment (`ARGV=`
convention, value stashed at BSS `0x005246`), `environ` stored to DATA
`0x004BD0`, fallback split of the 128-byte command tail at `bp+0x80` with
`argv[0]` forced to `"cpp"` (DATA `0x004C14`), `Mshrink` (GEMDOS 0x4A) to
top-of-BSS plus the stack size at DATA `0x005298`, then `main()` and GEMDOS
`0x4C`. When argv came from the command tail it also runs a dup/close pair
on handle 2 through `0x00382E`/`0x003886`.

**DATA regions left alone:** `0x004B4C` (libc `_doprnt` table, decoded but
not needed), `0x004BB6` and `0x004BC2` (libc, 3 × 4, index `fd + 3`),
`0x0051A8` .. `0x0051F6` (the three FILE structures — layout partly
recovered: 26 bytes, flags at +0x16, fd at +0x17), `0x005248` ..
`0x00536A` (libc string pool).

**BSS regions left alone:** `0x0060F2` .. `0x0061B0` (190 bytes of libc
state; only referenced from `0x0039DE` upward), plus the two crt0 slots
`0x005246` and `0x005298`. Four bytes at `0x0053D4` .. `0x0053D7` are
referenced by nothing at all — almost certainly alignment padding between
`diagflags` and `namebuf`.

**Deliberately not "corrected" in `cpp.c`,** because they are what the
binary does:

* `cclass[]` is 128 entries and the index is not masked, so 8-bit input
  reads past it (`movea.w c, a0; adda.l #$4c38, a0`).
* `struct estk.e_back[10]` has no overflow check in `ungetch()` (0x001916).
* `putch()`'s `parendepth`/`brackdepth` are decrement-only; the two
  diagnostics that use them are unreachable.
* `putnumber()` (macro bodies) accepts no `L` suffix while `number()`
  (ordinary text) does.
* `rawmode` (DATA `0x004D40`) is written by nothing.
* `main()` drops the 20th and later input files silently.
* `strict()` (0x0024A2) and `nospace()` (0x002652) have no callers.
