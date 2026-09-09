# CC1.PRG — static tables

Mark Williams C for the Atari ST 1.0.4, pass 1.
Build stamp in DATA at `0x00A68A`: `/usr/src/c/m68000/st/n1/cc1` **1986/6/19 22:55**.

| Segment | Range | Size |
|---|---|---|
| TEXT | `0x000000`–`0x00A074` | 41,076 (12,476 instructions) |
| DATA | `0x00A074`–`0x00D554` | 13,536 |
| BSS  | `0x00D554`–`0x00D8B0` | 860 |
| reloc | — | 2,412 bytes, **no symbol table** |

206 call targets in `funcmap.txt` plus the crt0 at `0x000000`.
Every name in this file is ours.

**Rule followed throughout:** no table was read out of DATA until the code that
indexes it had been found and read. Entry counts come from the `cmpi` bound at
the dispatch, from the `dbeq` count for linear tables, or from the address of
the next table — each row below says which. Where a count could only be got one
way, that is said too.

---

## 0. The one number that unlocks the rest

> **A cc1 node opcode minus `0x14` is exactly the index into cc3's
> `opname[48]`.** Node ops `0x00`–`0x13` are leaves; `0x14`–`0x4B` are
> operators.

Established three independent ways, not by pattern-matching DATA:

1. The 56-entry dispatch at `0x000A72` computes `op - 0x14` and bounds it with
   `cmpi.w #$37` (55). 55 + 1 = 56 slots, so ops `0x14`–`0x4B`.
2. The arms group exactly as operator semantics demand: `+ - & | ^ << >>` share
   one arm, `/` and `%` share another, all ten comparisons share a third, the
   ten compound assignments share a fourth. That cannot happen by coincidence.
3. The commute table at `0x00A4CE` sends exactly `{+, *, &, |, ^}` and the ten
   comparisons to the "try to swap" arm and everything else to a `return` —
   i.e. precisely the commutative operators, at precisely the opname indices.

A fourth confirmation arrived later from `0x00D120`: at `op = 0x2A` ("`>`") the
machine opcode is `0x59` and the ten comparisons occupy `0x57`–`0x60`, with
`emitjump`'s unconditional `0x61` closing the run.

So, for reference:

```
0x14 +    0x15 -    0x16 *    0x17 /    0x18 %    0x19 &    0x1A |    0x1B ^
0x1C <<   0x1D >>   0x1E +=   0x1F -=   0x20 *=   0x21 /=   0x22 %=   0x23 &=
0x24 |=   0x25 ^=   0x26 <<=  0x27 >>=  0x28 ==   0x29 !=   0x2A >    0x2B >=
0x2C <=   0x2D <    0x2E +>   0x2F +>=  0x30 +<=  0x31 +<   0x32 *@   0x33 &@
0x34 -@   0x35 ~@   0x36 !@   0x37 ?    0x38 :    0x39 ++@  0x3A --@  0x3B @++
0x3C @--  0x3D ,    0x3E Call 0x3F &&   0x40 ||   0x41 Cast 0x42 Conversion
0x43 Field                    0x44..0x4B  no opname entry
```
(`+>` `+>=` `+<=` `+<` are the *unsigned* comparisons in MWC's notation.)

---

## 1. Jump tables (`adda.l #T,a0 / movea.l (a0),a0 / jmp (a0)`)

`scripts/xref.py CC1 jumptabs` finds eleven dispatch sites. Nine are cc1's;
the last two are inside the linked libc.

| # | Table | Entries | Entry size | Dispatch | Index expression | Count established by |
|---|---|---:|---:|---|---|---|
| 1 | `0x00A074` | 29 | 4 | `0x000252` | `tag + 1`, bound `cmpi.w #$1C` | bound; ends exactly at table 2 |
| 2 | `0x00A0E8` | 56 | 4 | `0x000A72` | `n_op - 0x14`, bound `#$37` | bound; ends exactly at table 3 |
| 3 | `0x00A1C8` | 45 | 4 | `0x00174E` | `n_op - 0x14`, bound `#$2C` | bound; ends exactly at table 4 |
| 4 | `0x00A27C` | 9 | 4 | `0x002200` | `x - 0x28`, bound `#$8` | bound; ends exactly at table 5 |
| 5 | `0x00A2A0` | 45 | 4 | `0x00267C` | `mop - 0xC9`, bound `#$2C` | bound; ends exactly at table 6 |
| 6 | `0x00A354` | 9 | 4 | `0x0031D6` | `x - 0x28`, bound `#$8` | bound; ends exactly at table 7 |
| 7 | `0x00A4CE` | 30 | 4 | `0x006CF6` | `n_op - 0x14`, bound `#$1D` | bound; ends exactly at table 8 |
| 8 | `0x00A546` | 19 | 4 | `0x006F0C` | `n_op - 0x1B`, bound `#$12` | bound; ends exactly at table 9 |
| 9 | `0x00A592` | 20 | 4 | `0x007750` | type-chain byte, bound `#$13` | bound |
| — | `0x00A66C`, `0x00A678` | 3, 3 | 4 | `0x009450`, `0x0094E0` | libc (`0x009406`–`0x009554`) | not cc1's |

### 1.1 `0x00A074` — the record-tag dispatch, 29 entries `[V]`

`translate()` at `0x00022C`. `op = getbyte()` (signed), index `op + 1`, so the
tag space cc1 **reads** is `-1..27`. Same space cc2 reads, a subset of cc3's
`-1..29`.

| Tag | Handler | What cc1 does | Forwarded? |
|---:|---|---|---|
| −1 | `0x0005CA` | `fatal("unexpected EOF")` | — |
| 0 | `0x0005D8` | `interr("bad temporary file opcode %d")` | — |
| 1 | `0x0002B6` | read filename into BSS `0xD55C` | **no** (diagnostics only) |
| 2 | `0x00032C` | tag + word | yes |
| 3 | `0x0005BE` | tag, then **return** — end of stream | yes |
| 4 | `0x0002CC` | tag + string (global label) | yes |
| 5 | `0x0002CC` | tag + string (static label) — shares tag 4's arm | yes |
| 6 | `0x00032C` | tag + word (block) | yes |
| 7 | `0x000366` | tag 7, then `doprolog()` | yes |
| 8 | `0x00039A` | `doepilog()` (emits a tag 10), then tag 8 | yes |
| 9 | `0x0005D8` | rejected | — |
| 10 | `0x00035C` | `doframe()`: read {frame size, reg mask}, accumulate | **no**, re-emitted at the epilog |
| 11 | `0x000338` | `emitjump(getword())` → tag 12 opcode `0x61` | rewritten |
| 12 | `0x0005D8` | rejected on input — cc1 *writes* tag 12 | — |
| 13 | `0x00025E` | line number → BSS `0xD5DC` | **no** (diagnostics only) |
| 14 | `0x00044A` | `gen(simplify(readtree(),6), 6,0,0)` | rewritten |
| 15 | `0x0003A4` | `gen(simplify(readtree(),0), 0,0,0)` | rewritten |
| 16 | `0x000468` | push a new label, `gen(...,7,...)`, `emitjump(label)` | rewritten |
| 17 | `0x0004D2` | pop the label, `outlabel`, read + **sort** cases, `doswitch` | rewritten |
| 18 | `0x0003E0` | `doinit(simplify(tree->left,8), tree->type)` | rewritten |
| 19 | `0x0003CE` | `doabsinit(getbyte())` | rewritten |
| 20 | `0x00037C` | tag 20 + byte (align) | yes |
| 21 | `0x000410` | `gen(...,9, 1, label)` — jump if true | rewritten |
| 22 | `0x000410` | `gen(...,9, 0, label)` — shares tag 21's arm | rewritten |
| 23 | `0x00034A` | `setseg(getbyte())` — emits only on change | conditionally |
| 24 | `0x00028A` | tag 24 + string (module name) | yes |
| 25 | `0x0002F0` | tag 25 + string + word (common) | yes |
| 26 | `0x0005D8` | rejected | — |
| 27 | `0x00026C` | tag 27, then `tcpy(getbyte())` — verbatim copy | yes |

Handler addresses are the arms *inside* `translate()`, not separate functions.

### 1.2 `0x00A0E8` — the tree-normaliser dispatch, 56 entries `[V]`

`simpl()` at `0x000978`. Index `n_op - 0x14`. Twelve distinct arms:

| Handler | Node ops (opname) |
|---|---|
| `0x000E9C` | `+ - & \| ^ << >>` |
| `0x000E32` | `*`, `*=` |
| `0x000D94` | `/ % /= %=` |
| `0x000F60` | `+= -= &= \|= ^= <<= >>=` |
| `0x000FA8` | all ten comparisons `== != > >= <= < +> +>= +<= +<` |
| `0x000D64` | `*@` (indirection) |
| `0x000D3C` | `&@` (address-of) |
| `0x000B84` | `-@`, `~@` |
| `0x000B68` | `!@` |
| `0x000AC8` | `?` |
| `0x000B22` | `:` (misplaced — warns, rewrites to `,`) |
| `0x000C9A` | `++@`, `--@` |
| `0x000C94` | `@++`, `@--` (falls into `0x000C9A`) |
| `0x000B34` | `,` |
| `0x000A9E` | `Call` → `docall()` `0x0064D0` |
| `0x000C6E` | `&&`, `\|\|` |
| **`0x000BC4`** | **`Cast` (0x41) and `Conversion` (0x42) — the same arm** |
| `0x000AB0` | `Field` |
| `0x000D8C` | op `0x45` |
| `0x000A80` | op `0x4B` |
| `0x00104C` | ops `0x44`, `0x46`–`0x4A` — the "leave it alone" exit |

### 1.3 `0x00A1C8` — constant folding, 45 entries `[V]`

`foldconst()` at `0x00165E`, index `op - 0x14`, ops `0x14`–`0x40`.
`0x0018CA` is `return 0` = "not folded".

| Folded | Not folded (`0x0018CA`) |
|---|---|
| `+ - * / % & \| ^ << >>` (`0x17C4`…`0x1850`) | the ten compound assignments |
| `== != > >= <= <` (`0x185C`…`0x18A6`) | **`+> +>= +<= +<` — the unsigned comparisons** |
| `-@ ~@ !@` (`0x17BC`, `0x17A2`, `0x17AE`) | `*@ &@ : ++@ --@ @++ @-- , Call` |
| `&&` `0x18B4`, `\|\|` `0x18C0` | `?` (handled before the dispatch, at `0x0016C4`) |

So **cc1 constant-folds signed comparisons but not unsigned ones.** Read, not
inferred: those four slots hold the `return 0` address.

`?:` with a constant condition *is* folded, earlier, at `0x0016C4`: the
result is `right->left` or `right->right` (the `:` node's arms).

### 1.4 `0x00A27C` and `0x00A354` — condition-code dispatches, 9 entries each `[V]`

Guarded at `0x0021D0` / `0x0031AA` by `op` in `0x28..0x31`, or `0x36` (`!@`), or
`0x3F`/`0x40` (`&&`/`||`) — i.e. the boolean-valued nodes. The index is then
`x - 0x28` with bound 8, so only `0x28`–`0x30` reach the table.

| idx | op | `0x00A27C` (in `emit`, `0x001F92`) | `0x00A354` (in `match`, `0x002F40`) |
|---:|---|---|---|
| 0 | `==` | `0x00220C` | `0x003348` |
| 1 | `!=` | `0x001F9E` | `0x003358` |
| 2 | `>`  | `0x001F9E` | `0x003358` |
| 3 | `>=` | `0x002220` | `0x0031E0` |
| 4 | `<=` | `0x00220C` | `0x003348` |
| 5 | `<`  | `0x002220` | `0x0031E0` |
| 6 | `+>` | `0x001F9E` | `0x003358` |
| 7 | `+>=`| `0x002220` | `0x0031E0` |
| 8 | `+<=`| `0x00220C` | `0x003348` |

**Open, stated as open:** op `0x31` (`+<`) is inside the guard but outside the
9-entry bound, so it falls to the default arm in both functions. There is no
room for a tenth entry — `0x00A27C + 9*4 = 0x00A2A0` and
`0x00A354 + 9*4 = 0x00A378`, both the next table — so the table really is nine
long. Whether `+<` is normalised away earlier (`swapcmp`/`negcmp` could do it)
or this is a bug has **not** been established. Do not assume either.

### 1.5 `0x00A2A0` — the macro byte-code dispatch, 45 entries `[V]`

`macro()` at `0x0022E8`. The interpreted program is a byte stream; each byte is
an opcode. `0xC8` (200) ends the program; `0xC9`–`0xF5` (201–245) index this
table as `mop - 0xC9`; anything below `0xC8` is handled before the dispatch.
The bad-opcode diagnostic is `"bad macro %d"` (`0x00A80A`, raised at
`0x002796`).

Four opcodes are special-cased at `0x002642`–`0x002666` so that they run even
while the interpreter's *skip* flag is set — a conditional-assembly facility:

| Opcode | idx | Arm | What it does |
|---:|---:|---|---|
| `0xDE` (222) | 21 | `0x002624` | clears the skip flag / continue |
| `0xF3` (243) | 42 | `0x002688` | `pc = 0x00A91E + (unsigned char)*pc` |
| `0xF4` (244) | 43 | `0x0026BC` | (third pc-modifying form, not transcribed) |
| `0xF5` (245) | 44 | `0x0026A4` | `pc = 0x00A91E + ((pc - 0x00A91E) - 1 - *pc)` |

The `addi.l #$A91E` / `subi.l #$A91E` pair at `0x00269A` / `0x0026B0` is what
identifies **DATA `0x00A91E` as the base of the macro byte-code area**. The
remaining 41 arms are not transcribed.

*Noted, not resolved:* the jump operand is a single byte, so a forward jump can
only reach `0x00A91E`–`0x00AA1D`, while the byte-code area runs to `0x00B11A`.
Either only a shared prologue region is jumped to, or the per-pattern programs
are shorter than the region. Not established.

### 1.6 `0x00A4CE` — commutativity, 30 entries `[V]`

`commute()` at `0x006CD8`, index `n_op - 0x14`, ops `0x14`–`0x31`.
`0x006D04` = "try to swap"; `0x006DA4` = "return".

Swappable: indices 0 (`+`), 2 (`*`), 5 (`&`), 6 (`|`), 7 (`^`) and 20–29 (all
ten comparisons). Everything else returns.

### 1.7 `0x00A546` — `getrdown()`, 19 entries `[V]`

`getrdown()` at `0x006EE6`, index `n_op - 0x1B`, ops `0x1B`–`0x2D`.
Returns the *goal* code to use for the right operand.

| idx | ops | Arm | Result |
|---:|---|---|---|
| 0, 10 | `^`, `^=` | `0x006F18` | `(right->n_mode & 0x10003800) ? 5 : 2` |
| 1, 2, 11, 12 | `<<` `>>` `<<=` `>>=` | `0x006F2A` | `(right->n_mode & 0x4200) ? 5 : 2` |
| 3–9 | `+= -= *= /= %= &= \|=` | `0x006F4E` | `fatal("Bad getrdown call: op=%d")` |
| 13–18 | `== != > >= <= <` | `0x006F34` | `(typeflags[right->n_type] & 8) ? 2 : 5` |

### 1.8 `0x00A592` — `tcpy()`'s type-chain classes, 20 entries `[V]`

`tcpy()` at `0x0076DC` dispatches on the base-type byte of a tag-27
(type-descriptor) record.

| idx | Arm | Meaning |
|---:|---|---|
| 0–11 | `0x00778E` | terminal — the descriptor ends |
| 12–17 | `0x007734` | the chain continues: read another `{byte, word}` pair |
| 18 | `0x00775C` | aggregate: recurse `count + 1` times |
| 19 | `0x007772` | copy a NUL-terminated string |

---

## 2. Linear key tables (`{short key; void (*fn)();}`, 6 bytes)

The idiom, read at `0x007940` and identical at every site:

```
movea.l #TABLE, a0
move.w  #(N-1), d1
bra     test
loop:   addq.w #4, a0
test:   cmp.w  (a0)+, d0
        dbeq   d1, loop
        movea.l (a0), a0
        jmp    (a0)
```

The `dbeq` count gives N. When nothing matches, `a0` ends on the **last**
entry's function pointer, so **the last entry is the default** and its key is
filler (usually a repeat of the first key).

| Table | N | `dbeq` count | Ends at | Site | Keys |
|---|---:|---:|---|---|---|
| `0x00A378` | 10 | `#$9` @`0x00476A` | `0x00A3B4` | `0x004764` | 1,2,3,5,6,7,8,9,`0x43`, default |
| `0x00A3B4` | 10 | `#$9` | `0x00A3F0` | `0x00490A` | same key set, different handlers |
| `0x00A3F0` | 7 | `#$6` @`0x004F68` | `0x00A41A` | `0x004F62` (`emitcond`) | `0x21,0x23,0x4B,0x4D,0x51,0x53`, default |
| `0x00A41A` | 6 | — | `0x00A43E` | `0x0057C4` | 0, 8, `0x10`, `0x18`, `0x20`, default |
| `0x00A43E` | 12 | — | `0x00A486` | `0x005702` | 1,2,5,6,7,`0x14`,`0x15`,`0x32`,`0x33`,`0x3A`,`0x3B`, default |
| `0x00A486` | 12 | — | `0x00A4CE` | `0x00621E` | `0x19,0x1C,0x1D,0x2A,0x2B,0x2C,0x2D,`**`0x41,0x42`**`,0x43,0x45`, default |
| `0x00A5E2` | 4 | `#$3` @`0x007946` | `0x00A5FA` | `0x007940` | `'d'`,`'p'`,`'s'`, default (report's mini-printf) |
| `0x00A602` | 15 | — | `0x00A65C` | `0x0081EA` | `D O U X c d e f g o r s u x`, default — **libc `printf`** |

Counts for the four unmarked rows are from the distance to the next table
(60/36/72/72 bytes ÷ 6), which agrees with the key sequences ending in a
repeated key. The `dbeq` immediate was read for the four that are marked.

### 2.1 `0x00A378` — the leaf-payload reader, 10 entries `[V]`

`getnode()` at `0x004720`, the tree deserialiser, is worth spelling out because
it fixes the **expression-tree format in cc0's output**.

Header, always:

```
word  op            0 terminates a subtree (a missing child)
byte  type          the sizecode, 0..13
word  size          ONLY when type == 9 (Blk)      -- 0x004750
```

then a payload selected by `op` through this table:

| Key | Arm | Payload |
|---|---|---|
| 1 | `0x004780` | `word` — int constant |
| 2 | `0x00478E` | `long` — long constant |
| 3 | `0x00479C` | **8 bytes** — a `double` constant, read by `getbytes()` |
| 5 | `0x0047AC` | `word`, `byte`, `word` |
| 6 | `0x0047CC` | `word`, `byte`, `string` — a named symbol. The byte is its **segment** (8 = `"alien"`, which is what the variant's alien bit tests), and the string is interned by `gidpool()`; the pool pointer lands in the node's `+0x16` field. |
| 7, 8, 9 | `0x004780` | `word` (share key 1's arm) |
| `0x43` | `0x004802` | `byte`, `byte`, subtree — `Field`: bit offset and bit width |
| default | `0x004820` | subtree, subtree — every operator |

`0x00A3B4` has the same ten keys with a different handler set
(`0x004926`…`0x0049C0`), reached from `0x00490A` — a second walk over the same
leaf vocabulary.

Two rows are load-bearing:

* **`0x00A486`**: keys `0x41` (Cast) and `0x42` (Conversion) both map to
  `0x006376`. A second, independent site treating them identically.
* **`0x00A3F0`**: the keys are **machine opcodes**, not node ops
  (`0x4D`, `0x51`, `0x53` are outside the node-op space). This is
  `emitcond()`, which writes `0x17`, `0x1F` or `0x27` into an open
  instruction.

---

## 3. Type tables

### 3.1 `typeinfo[14]` at DATA `0x00D1C8`, **10 bytes per entry** `[V]`

Stride from `muls.w #$A` at `0x000726`, `0x003B90`, `0x002E88`, `0x007072`.
Count 14: the table runs to `0x00D254`, where `swapcmp` starts, and
`0x00D254 - 0x00D1C8 = 140 = 14 × 10`. Independently, column `+4` holds
`1 << index` for index 0…13 and stops, which fixes both the count and the fact
that the index is cc3's `sizecode[14]`.

| # | sizecode | `+0` reg | `+1` goal | `+2` push size | `+3` size | `+4` bit | `+6` rclass | `+8` |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | S8 | `0F` d0 | 2 | 2 | 1 | `0001` | `0001` | 0 |
| 1 | U8 | `0F` d0 | 2 | 2 | 1 | `0002` | `0001` | 0 |
| 2 | S16 | `0F` d0 | 2 | 2 | 2 | `0004` | `0002` | 0 |
| 3 | U16 | `0F` d0 | 2 | 2 | 2 | `0008` | `0002` | 0 |
| 4 | S32 | `0F` d0 | 2 | 4 | 4 | `0010` | `0004` | 0 |
| 5 | U32 | `0F` d0 | 2 | 4 | 4 | `0020` | `0004` | 0 |
| 6 | F32 | `FF` — | 2 | **8** | 4 | `0040` | `0000` | 0 |
| 7 | F64 | `10` fpac | 2 | 8 | 8 | `0080` | `0008` | 0 |
| 8 | Ptr | `0F` d0 | 2 | 4 | 4 | `0100` | `0010` | 0 |
| 9 | Blk | `FF` — | `FF` | 0 | 0 | `0200` | `0000` | 0 |
| 10 | Fld8 | `FF` — | `FF` | 0 | 0 | `0400` | `0000` | 0 |
| 11 | Fld16 | `FF` — | `FF` | 0 | 0 | `0800` | `0000` | 0 |
| 12 | Fld32 | `FF` — | `FF` | 0 | 0 | `1000` | `0000` | 0 |
| 13 | Ptb | `0F` d0 | 2 | 0 | 0 | `2000` | `0010` | 0 |

Columns, and where each is read:

* `+0` — the register a value of this type is **returned** in, in cc3's
  `regname[]` numbering (`0x0F` = `d0`, `0x10` = `fpac`, `0xFF` = none).
  Read at `0x00072C` for tag 14, and stored into `node->n_reg2` at `0x0032B2`.
* `+1` — the goal that goes with it. Read at `0x000744`.
* `+2` — the size this type occupies **when pushed as an argument**.
  Note F32 = 8: `float` is promoted to `double` in an argument list. Read at
  `0x004A00` (`stackdepth += ...`), `0x007078`, `0x00737C`.
* `+3` — natural size in bytes. Read at `0x004D46`.
* `+4` — `1 << index`, a type-set bit. Read at `0x003BCE`, `0x003C4E`,
  `0x003CE8`.
* `+6` — a **register-class mask**, ANDed against `regtab[].+0`/`+2` by
  `pickreg()` at `0x002E8E` and by `0x003B96`.
* `+8` — always zero.

The `+6` / `regtab` pairing is what makes the decode certain:
`0x0016` = `0x10|0x04|0x02` on every address register (pointer, long, word) and
`0x0017` on every data register (adds byte); `0x0008` on `fpac`, which is
exactly F64's bit. So address registers hold pointers, longs and words; data
registers hold those plus bytes; `fpac` holds only doubles.

### 3.2 `typeflags[14]` at DATA `0x00D268`, 1 byte per entry `[V]`

The most-referenced table in the binary: **33 index sites**, all of the form
`movea.w <type>,a0 / adda.l #$D268,a0 / move.b (a0),d0 / andi.w #<mask>,d0`.
Count is 14 by the same index space as `typeinfo` (the same `n_type` byte is
used, and the two are read side by side at `0x006F34`/`0x006F3C`).

```
idx  0    1    2    3    4    5    6    7    8    9   10   11   12   13
    S8   U8  S16  U16  S32  U32  F32  F64  Ptr  Blk Fld8 Fl16 Fl32  Ptb
    30   34   12   16   11   15   08   08   80   C0   20   02   01   C5
```

Bit meanings, each derived from the set of types that carry it and from the
mask actually tested at the sites listed:

| Bit | Set for | Read at | Reading |
|---:|---|---|---|
| `0x01` | S32 U32 Fld32 Ptb | `0x00132C 0x001CE4 0x0060B0 0x0060EA 0x005C00 0x006FBA 0x006FCC` | 4 bytes wide |
| `0x02` | S16 U16 Fld16 | `0x006A12 0x006B48 0x0073EE` | 2 bytes wide |
| `0x04` | U8 U16 U32 Ptb | `0x000DD8 0x000F20 0x0011B4 0x001ED6 0x006BFA` | **unsigned** (the `/` and `%` arms use it to pick the unsigned opcode) |
| `0x08` | F32 F64 | `0x000CB2 0x0012DC 0x005B22 0x006178 0x0061AE 0x0061D2 0x006F3C` | **floating** |
| `0x10` | S8 U8 S16 U16 S32 U32 | never tested alone | integer |
| `0x20` | S8 U8 Fld8 | `0x005C24 0x006B30 0x006B86 0x0073D8` | 1 byte wide |
| `0x40` | Blk Ptb | `0x001D66` | aggregate — `mknode1` stores `n_val` only for these |
| `0x80` | Ptr Blk Ptb | `0x001B86 0x004CAE 0x0069DA 0x006F92 0x006FA4` | pointer-ish; wins the usual-arithmetic-conversion in `mergetype()` |

`0x08` is the one with an immediately visible consequence: it is the gate on the
`++`/`--` rewrite in `simpl()` at `0x000CB2`. Set only for F32 and F64, so
**`f++` becomes `(f += 1) - 1` and `++f` becomes `f += 1`, while integer and
pointer `++`/`--` survive as their own node kinds.**

### 3.3 `typewords[14]` at DATA `0x00A8DC`, 1 byte `[V]`

Indexed by `node->n_type` at `0x005478` (`movea.w <type>,a0 / adda.l #$A8DC`).
Count 14 by adjacency: `0x00A8DC + 14 = 0x00A8EA`, where the string
`"genadr: bad address: op=%d"` begins.

```
S8 0  U8 0  S16 1  U16 1  S32 2  U32 2  F32 2  F64 4
Ptr 2  Blk 0  Fld8 0  Fld16 1  Fld32 2  Ptb 2
```

Size in **16-bit words** (i.e. `t_size / 2`). The caller at `0x00546C` uses it
as a loop count while moving a value, which is what fixes the reading.

### 3.4 `typerank[14]` at DATA `0x00CFF2`, 1 byte `[V]`

Indexed by `node->n_type` twice in a row at `0x003AAA` and `0x003ABC`, and the
two results are then compared (`cmp.w d1,d0` at `0x003AC6`). Count 14 by
adjacency: `0x00CFF2 + 14 = 0x00D000` = `regtab`.

```
S8 0  U8 0  S16 1  U16 1  S32 2  U32 2  F32 3  F64 4
Ptr 2  Blk 5  Fld8 0  Fld16 1  Fld32 2  Ptb 0
```

A **conversion rank**: byte < word < long/pointer < float < double, with `Blk`
above everything. Because it is only ever used in a comparison, "rank" is what
the code supports; nothing was read about what the caller does with the answer.

### 3.5 `typeletter[14]` at DATA `0x00B11A` `[V]`

`"iuiulvfdbiippp"` — 14 bytes, same index space. Read at `0x0066FC`,
`0x006714`, `0x00673C`, `0x0067BA`. It is the **first character of a runtime
helper's name**:

```
S8 'i'  U8 'u'  S16 'i'  U16 'u'  S32 'l'  U32 'v'  F32 'f'  F64 'd'
Ptr 'b' Blk 'i' Fld8 'i' Fld16 'p' Fld32 'p' Ptb 'p'
```

`'l'` = signed long, `'v'` = unsigned long — which is exactly the prefix pair of
the six precomputed names in §5.

---

## 4. Comparison-operator transforms

Two adjacent 10-byte arrays, both indexed by `op - 0x28`. They read as one
22-character string in `strings.txt` (`'()-,+*10/.)(,-*+01./04'`) because the
scanner ran them together with the two printable bytes that follow; the split at
`0x00D25E` is from the code, which uses the two base addresses separately.

### 4.1 `swapcmp[10]` at DATA `0x00D254` `[V]`

Read at `0x000FF4`, `0x002AA8`, `0x0067A0`, and — decisively — at `0x006DDE`
inside `swapkids()`, which swaps a node's children and then rewrites the
comparison. So this is the **operand-swap** transform.

| op | | maps to |
|---|---|---|
| `0x28 ==` | `(` `0x28` | `==` |
| `0x29 !=` | `)` `0x29` | `!=` |
| `0x2A >`  | `-` `0x2D` | `<`  |
| `0x2B >=` | `,` `0x2C` | `<=` |
| `0x2C <=` | `+` `0x2B` | `>=` |
| `0x2D <`  | `*` `0x2A` | `>`  |
| `0x2E +>` | `1` `0x31` | `+<` |
| `0x2F +>=`| `0` `0x30` | `+<=`|
| `0x30 +<=`| `/` `0x2F` | `+>=`|
| `0x31 +<` | `.` `0x2E` | `+>` |

`a > b` ≡ `b < a` throughout. Self-consistent for all ten.

### 4.2 `negcmp[10]` at DATA `0x00D25E` `[V]`

Read at `0x002230` and `0x0031F0` — the two condition-code sites of §1.4. This
is the **logical-negation** transform.

| op | maps to |
|---|---|
| `==` | `!=` |
| `!=` | `==` |
| `>`  | `<=` |
| `>=` | `<`  |
| `<=` | `>`  |
| `<`  | `>=` |
| `+>` | `+<=`|
| `+>=`| `+<` |
| `+<=`| `+>` |
| `+<` | `+>=`|

Also self-consistent for all ten.

---

## 5. Machine-opcode tables

### 5.1 `opcodetab[56][3]` at DATA `0x00D120` `[V]`

Stride 3 from `muls.w #$3` at `0x00500C`, `0x002ABE`, `0x0050E2`.
Base `0x00D120` (column 0) read at `0x00500C` and `0x002A3C`; column 2
(`0x00D122`) read at `0x002AC4`. Count 56: the table ends exactly at
`typeinfo` (`0x00D1C8 − 0x00D120 = 168 = 56 × 3`) and the index is
`n_op − 0x14`, the same 56-slot operator space as §1.2.

Column 0 = the **signed** machine opcode; column 1 = the **unsigned** variant;
column 2 is zero in every row.

| node op | col 0 | col 1 | reading |
|---|---:|---:|---|
| `+` `+=` `++@` `@++` | `00` | `00` | add |
| `-` `-=` `--@` `@--` | `0C` | `00` | subtract |
| `*` `*=` | `67` | `68` | multiply — signed / unsigned |
| `/` `%` `/=` `%=` | `65` | `66` | divide / remainder — signed / unsigned |
| `&` `&=` | `2A` | `00` | |
| `\|` `\|=` | `30` | `00` | |
| `^` `^=` | `36` | `00` | |
| `<<` `<<=` | `3C` | `3C` | shift left, same either way |
| `>>` `>>=` | `3F` | `42` | **arithmetic vs logical shift right** |
| `==` | `57` | `00` | |
| `>=` | `58` | `00` | |
| `>`  | `59` | `00` | |
| `+>` | `5A` | `00` | |
| `+>=`| `5B` | `00` | |
| `<=` | `5C` | `00` | |
| `+<` | `5D` | `00` | |
| `+<=`| `5E` | `00` | |
| `<`  | `5F` | `00` | |
| `!=` | `60` | `00` | |
| `-@` | `4B` | `00` | negate |
| `~@` | `4E` | `00` | complement |
| everything else | `00` | `00` | no opcode |

`0x57`–`0x60` are the ten conditional branches and `emitjump` (`0x004FE4`)
uses `0x61`, so `0x57`–`0x61` is a contiguous run of eleven branch forms.
`0x67`/`0x68` and `0x65`/`0x66` are the calls to the long multiply and divide
helpers named in §5.3 — the 68000 has neither in hardware.

Two further opcodes are hard-coded in the binary: `0x74` is the **alien** call
(`0x0070EE`), and `0x1F`/`0x21`/`0x23` are the stack adjustments after one
(`0x00711C`, `0x004F7C`–`0x004F92`).

### 5.2 `opsuffix[5]` at DATA `0x00B128`, `char *`, 20 bytes `[V]`

Read at `0x0067EE` with index `op - 0x1E` (`+= -= *= /= %=`) and, via the same
code path from `0x006820`, with `op - 0x14` (`+ - * / %`). Points at the
in-line strings that follow at `0x00B13C`:

```
"add" 0x00B13C   "sub" 0x00B140   "mul" 0x00B144   "div" 0x00B148
"rem" 0x00B14C   ("cvt" 0x00B150 and "cmp" 0x00B154 are used directly)
```

### 5.3 `rtname[6]` at DATA `0x00CF42`, `char *`, 24 bytes `[V]`

Read at `0x00293A`. Ends exactly where its strings begin (`0x00CF5A`).

| idx | pointer | string |
|---:|---|---|
| 0 | `0x00CF5A` | `lrmul` |
| 1 | `0x00CF60` | `vrmul` |
| 2 | `0x00CF66` | `lrdiv` |
| 3 | `0x00CF6C` | `vrdiv` |
| 4 | `0x00CF72` | `lrrem` |
| 5 | `0x00CF78` | `vrrem` |

(`strings.txt` reports `'xlrmul'`; the leading `x` is `0x78`, the low byte of
the sixth pointer.)

`l` = signed long, `v` = unsigned long — the same letters `typeletter[]`
assigns to S32 and U32. So the six names in this table are the precomputed
special cases of the general name-building rule in `modxfun` (`0x006698`),
which composes `typeletter[type]` with an `opsuffix[]` string.

---

### 5.4 `opprops[56]` at DATA `0x00CF82`, 1 word `[V]`

Indexed at `0x001A34` (`adda.l #$CF82`) — the only site. Count 56 by
adjacency: `0x00CF82 + 56 × 2 = 0x00CFF2` = `typerank`, and the index space is
the same `n_op − 0x14` used by §1.2 and §5.1. A per-operator property mask;
the individual bits were **not** traced, so only the grouping is offered:

| Value | Node ops |
|---|---|
| `0x0045` | `+ - * / % & \|` and the four unsigned comparisons `+> +>= +<= +<` |
| `0x004C` | `^ << >>` and the six signed comparisons `== != > >= <= <` |
| `0x0082` | `+= -= *= /= %= &= \|=` |
| `0x008C` | `^= <<= >>=` |
| `0x00AB` | `*@` |
| `0x008B` | `&@` |
| `0x004B` | `-@ ~@` and ops `0x49`, `0x4A` |
| `0x012B` | `!@` |
| `0x012A` | `?` |
| `0x014A` | `:` |
| `0x0085` | `++@ --@ @++ @-- Field` |
| `0x000A` | `,` |
| `0x0083` | `Call` |
| `0x0129` | `&& \|\|` |
| **`0x00A5`** | **`Cast` and `Conversion`** |
| `0x016B` | ops `0x44`, `0x46`, `0x47` |
| `0x0182` | op `0x45` |
| `0x0063` | op `0x48` |
| `0x0042` | op `0x4B` |

Note the last-but-four row: this is a **fourth** independent place where
`Cast` (`0x41`) and `Conversion` (`0x42`) are indistinguishable — here they
carry the same property word.

Also worth noting: the four unsigned comparisons group with the *arithmetic*
operators (`0x0045`) while the six signed ones group with the shifts
(`0x004C`). Whatever the bits mean, the unsigned comparisons are treated as a
different class throughout cc1 — the same split that shows up in the constant
folder (§1.3) and in the 9-entry condition tables (§1.4).

### 5.5 `goalmask[23]` at DATA `0x00A892`, 1 word `[V]`

Indexed by the *goal* code at `0x003BAE` (`lsl.l #1` then `adda.l #$A892`).
Count 23 by adjacency: `0x00A892 + 23 × 2 = 0x00A8C0`, where the string
`"no rofs"` begins.

```
idx  0    1    2    3   4..12   13   14   15   16   17    18    19    20    21    22
   0001 0002 0004 0008  0000  0010 0020 0040 0080 0100  0200  0400  0800  1000  2000
```

One bit per code, with 4–12 blank. Indices 13–22 are also `regname[]` codes
(`d2 d1 d0 fpac None Anyr Anyl Pair Temp Lo`), and goal codes `0x0F` (15) and
`0x12` (18) *are* register codes, so this is a single bit-set namespace over
both. Not decoded further.

---

## 6. The register table

### `regtab[17]` at DATA `0x00D000`, **12 bytes per entry** `[V]`

Stride 12 from `suba.w #$C,a5` (`0x002EB2`), `muls.w #$C` (`0x003B7A`) and
`divs.w #$C` (`0x002EE6`). Count 17 from the explicit bound
`cmpi.w #$11,$E(a6)` at `0x003B6E`, and confirmed by the scan limit
`cmpi.l #$D0CC` at `0x002EB8` — `(0xD0CC − 0xD000)/12 = 17`. The index is
cc3's `regname[]` numbering.

| # | regname | `+0` hold A | `+2` hold B | `+4` class | `+6` mask | `+8` hw | `+A` conflict |
|---:|---|---:|---:|---:|---:|---:|---:|
| 0 | a7 | `0016` | `0000` | 1 | `FFFF` | `00` | `8000` |
| 1 | a6 | `0016` | `0000` | 1 | `FFFF` | `01` | `4000` |
| 2 | a5 | `0016` | `0000` | 1 | `FFFF` | `02` | `2000` |
| 3 | a4 | `0016` | `0000` | 1 | `FFFF` | `03` | `1000` |
| 4 | a3 | `0016` | `0000` | 1 | `FFFF` | `04` | `0800` |
| 5 | a2 | `0016` | `0000` | 1 | `FFFF` | `05` | `0400` |
| 6 | a1 | `0016` | `0000` | 1 | `FFFF` | `06` | `0200` |
| 7 | a0 | `0016` | `0000` | 1 | `FFFF` | `07` | `0100` |
| 8 | d7 | `0000` | `0017` | 2 | `FFFF` | `08` | `0080` |
| 9 | d6 | `0000` | `0017` | 2 | `FFFF` | `09` | `0040` |
| 10 | d5 | `0000` | `0017` | 2 | `FFFF` | `0A` | `0020` |
| 11 | d4 | `0000` | `0017` | 2 | `FFFF` | `0B` | `0010` |
| 12 | d3 | `0000` | `0017` | 2 | `FFFF` | `0C` | `0008` |
| 13 | d2 | `0000` | `0017` | 2 | `FFFF` | `0D` | `0004` |
| 14 | d1 | `0000` | `0017` | 2 | `FFFF` | `0E` | `0002` |
| 15 | d0 | `0000` | `0017` | 2 | `FFFF` | `0F` | `0001` |
| 16 | fpac | `0000` | `0008` | 2 | `FF0F` | `0E` | `0003` |

Three things fall out of this, all verified rather than inferred:

* **`fpac` is the `d0`/`d1` pair.** Its conflict mask is `0x0003` = the bits of
  `d0` and `d1`, and its hardware number is `0x0E` (`d1`). So MWC's software
  floating-point accumulator lives in `d0:d1`.
* **`a7` and `a6` are never allocated.** `pickreg()` scans from index 16
  downwards and stops when `a5 < 0xD018` — that is index 2. The stack pointer
  and frame pointer are in the table only so that their conflict bits exist.
* The conflict bit is `1 << (15 − index)`, which makes `regtab[].+A` and the
  `movem` mask in the tag-10 record the same bit numbering.

### The callee-saved set `[V]`

`doepilog()` at `0x004EDE` does `savedregs &= 0x38F8` before emitting it. In the
bit numbering above:

```
0x3800 -> a5 a4 a3          0x00F8 -> d7 d6 d5 d4 d3
```

so **MWC 1.0.4's 68000 ABI saves `a3`–`a5` and `d3`–`d7` in the callee, and
treats `a0`–`a2` and `d0`–`d2` as scratch**, with `a6` the frame pointer and
`a7` the stack pointer. That is the register convention for any object this
compiler produced.

---

## 7. BSS map (`0x00D554`–`0x00D8B0`, 860 bytes)

Every entry below was read from at least one instruction that uses it.

| Address | Size | Contents |
|---|---:|---|
| `0x00D554` | 4 | `infp` — `fopen(argv[2],"rb")` |
| `0x00D558` | 4 | `outfp` — `fopen(argv[3],"wb")` |
| `0x00D55C` | 64 | source file name (tag 1); printed by `report()` |
| `0x00D59C` | 64 | module name (tag 24) |
| `0x00D5DC` | 2 | current line number (tag 13); printed by `report()` |
| `0x00D5DE` | 128 | symbol-name buffer (tags 4, 5, 25) |
| **`0x00D65E`** | **6** | **the variant flag bytes — see §8** |
| `0x00D664` | 256 | `gidpool()`'s 64 hash buckets |
| `0x00D764` | 2 | switch nesting depth, bound 10 |
| `0x00D766` | 20 | the switch label stack, 10 words |
| `0x00D77A` | 4 | `cases` — the malloc'd `{value,label}` array |
| `0x00D77E` | 2 | busy-register mask |
| `0x00D780` | 2 | second busy mask |
| `0x00D782` | 2 | accumulated save mask (masked with `0x38F8` at the epilog) |
| `0x00D784` | 2 | number of hoisted stores, bound 20 at `0x0038CC` |
| `0x00D786` | 80 | `stores[20]` — hoisted subtrees |
| `0x00D7D6` | 4 | node-arena bump pointer |
| `0x00D7DA` | 4 | node-arena base (one `malloc(0x238C)`) |
| `0x00D7DE` | 2 | current frame size (from tag 10) |
| `0x00D7E0` | 2 | running maximum frame size (emitted at the epilog) |
| `0x00D7E2` | 2 | argument-push depth |
| `0x00D7E4` | 2 | register mask from tag 10 |
| `0x00D7EE` | 2 | cleared by `doprolog()`, not otherwise traced |
| `0x00D7F0` | 2 | label counter, set to 10000 by `main` |

Three DATA (not BSS) variables belong with these because they are compiler
state, not tables: `0x00D292` current segment (initialised to −1 by `main`),
`0x00D2AA` error count, `0x00D2AC` `progname` (`= "cc1"`).

**The node arena.** `newnode()` (`0x001DE6`) bumps by `0x1A` = 26 bytes and
fatals with `"expression too complex"` when it passes `base + 0x238C` (9100).
`9100 / 26 = 350`, so **one expression may contain at most 350 nodes** —
including every node cc1 synthesises while normalising it.

---

## 8. The variant string `[V]`

`setvariant()` at `0x0079F0`. `argv[1]` is a **hex string**: one hex digit per
character, each *pair* filling one byte, high nibble first, OR-ed in and never
cleared, six bytes maximum. Parsing stops at the first NUL or non-hex digit,
leaving later bytes zero. Only upper-case `A`–`F` are accepted (the
`- '0'`, then `- 7`, then `>= 16` test at `0x007A2E` rejects lower case).

**Base address: BSS `0x0000D65E`**, from `adda.l #$D65E,a0` at `0x007A36`.

```
argv[1] chars  0-1  -> 0xD65E        chars  6-7  -> 0xD661
argv[1] chars  2-3  -> 0xD65F        chars  8-9  -> 0xD662
argv[1] chars  4-5  -> 0xD660        chars 10-11 -> 0xD663
```

A grep of the whole disassembly for `$d65e`…`$d663` finds the one write site
and **exactly three read sites**, so the following map is complete rather than a
sample:

| Byte | Bit | Variant chars | Read at | Effect |
|---|---:|---|---|---|
| `0xD65F` | `0x40` | 2–3 | `0x007884` | **Suppress every diagnostic.** `report()` returns before printing anything, so warnings, errors and fatals are all silent. `fatal` still `exit(2)`s. |
| `0xD661` | `0x01` | 6–7 | `0x0064DE`, `0x007010` | **Alien calling convention.** A call whose callee leaf is node op 6 with segment 8 (`"alien"` in cc3's `segname[]`) is emitted with machine opcode `0x74` and its argument area is removed with opcode `0x1F`/`0x21`/`0x23` rather than by the caller. This is the driver's `-VALIEN` switch. |

`0xD65E`, `0xD660`, `0xD662` and `0xD663` are written and never read.

**Consequence, stated plainly because it is a negative result and the brief
asked for the positive one:** cc1 has **no** flag that turns an optimisation
off, and **no** dump mode. Unlike cc2 (`0x7D45 & 0x04` → statistics,
`0x7D47 & 0x04` → skip tail merging) and cc3 (`0x514C & 0x02` → dump the record
stream instead of emitting assembly), cc1's transformations are unconditional.
The diagnostic instrument the brief hoped for does not exist in this binary.

What *is* available instead, and it is nearly as good: cc3's dump mode reads
cc1's output, and the same tag vocabulary is what cc1 reads from cc0. So
dumping cc0's output and cc1's output and diffing them isolates every decision
cc1 makes, without any variant flag.

If the driver hands cc1 the same variant it hands cc3 (`D23402000000`), then
for cc1 that is `0xD65F = 0x34` (bit `0x40` clear, diagnostics on) and
`0xD661 = 0x00` (alien off).

---

## 9. Diagnostics, and why most of them never print `[V]`

`fatal` (`0x00784C`), `error` (`0x0077E4`), `warning` (`0x007808`) and `strict`
(`0x00782A`) all funnel into `report()` at `0x00787C`, which prefixes
`"<line>: "`, `"<file>: "`, `"In <prog>: "` and `"<severity>: "` and then runs
its own printf supporting exactly `%d` (a word), `%s` and `%p` (a long, printed
as `%lx`).

`interr()` at `0x0079B6` is different, and this matters when reading cc1's
output:

```
0079BA  move.l  $8(a6), d0          ; the message pointer
0079BE  subi.l  #$0, d0
0079C4  ext.l   d0                  ; truncated to 16 bits, sign-extended
0079C6  move.l  d0, -(a7)
0079C8  move.l  #$D2EC, -(a7)       ; "Internal compiler error: %p"
0079CE  jsr     $784C               ; fatal
```

**`interr()` never prints its message.** It passes the message's *address* as
the `%p` argument of a different format string, and drops the caller's intended
`%d` argument entirely. Fifteen call sites go through it, so the following
diagnostics only ever appear as `Internal compiler error: <hex>`:

| Message | DATA address | Raised at |
|---|---|---|
| `switch underflow` | `0x00A729` | `0x0004E0` |
| `bad temporary file opcode %d` | `0x00A758` | `0x0005E0` |
| `gidpool` | `0x00A776` | `0x000698` |
| `no match, op=%d` | `0x00A77E` | `0x0007CA` |
| `no ':'` | `0x00A78E` | `0x000AEA` |
| `clearnode` | `0x00A7E7` | `0x001E78` |
| `grabnval` | `0x00A7F1` | `0x001F02` |
| `no patp` | `0x00A802` | `0x002328` |
| `bad macro %d` | `0x00A80A` | `0x002796` |
| `bad bit` | `0x00A817` | `0x002B44` |
| `pool malloc` | `0x00A824` | `0x002D64` |
| `unpoolable tree` | `0x00A830` | `0x002D72` |
| `more than %d stores` | `0x00A877` | `0x0038DA` |
| `store` | `0x00A88B` | `0x003908` |
| — plus one more at `0x001F08` | | |

These print their real text (they call `fatal`/`error` directly):

| Message | Address | Raised at |
|---|---|---|
| `switch overflow` | `0x00A719` | `0x000478` |
| `too many cases` | `0x00A73A` | `0x000540` |
| `unexpected EOF` | `0x00A749` | `0x0005D0` |
| `misplaced ':' operator` | `0x00A795` | `0x000B28` (warning) |
| `associative expression too complex` | `0x00A7AC` | `0x001568`, `0x0015E2` |
| `expression too complex` | `0x00A7D0` | `0x001E0C` |
| `call not ofs` | `0x00A840` | `0x003266` |
| `node will not fix` | `0x00A84D` | `0x0033FE` |
| `sellv: not an ofs` | `0x00A85F` | `0x0036C8` |
| `sellv` | `0x00A871` | `0x003890` |
| `no rofs` / `no lofs` / `goal` | `0x00A8C0`/`0x00A8C8`/`0x00A8D0` | `0x004130`/`0x0041AE`/`0x0046E2` |
| `genadr: bad address: op=%d` | `0x00A8EA` | `0x005A00` |
| `Initializer too complex` | `0x00A906` | `0x005B80`, `0x005D02` |
| `Bad getldown call: op=%d` | `0x00B160` | `0x006ECA` |
| `Bad getrdown call: op=%d` | `0x00B179` | `0x006F50` |
| `outcall` | `0x00B192` | `0x0070C6` |
| `temporary file write error` | `0x00D276` | `0x007518` |
| `bad type in tcpy: %d` | `0x00D294` | `0x007780` |
| `Out of space` | `0x00D308` | `0x0079DE` |

---

## 10. The output format cc1 writes

Same framing as cc3 reads (see `../CC3/intermediate-format.md`): a stream of
one-byte-tagged records, all multi-byte quantities big-endian and unaligned,
read and written a byte at a time (`0x00757E`, `0x0075A6`, `0x0075D6`,
`0x0075FE`).

Two of that file's open items are settled from this side:

* **Tag 10 is the function frame descriptor**, not "symbol". `doepilog()`
  (`0x004EDE`) writes `putbyte(10); putword(maxframe); putword(savedregs)`
  once per function, at the epilog. The tag 10 cc1 *reads* from cc0 has the
  same two-word shape and is accumulated, not forwarded.
* **Tag 12 is one 68000 instruction**, not "data":

```
byte  12
byte  opcode                 §5.1's opcode space
operand [operand]            0, 1 or 2
```

with an operand written by `putoperand()` (`0x007AB8`):

```
word  flags                              always
word                                     if (flags & 0x1000)
long                                     else if (flags & 0x2000)
word                                     if (flags & 0x4000)
NUL-terminated string                    else if (flags & 0x8000)
```

The two `flags` values hard-coded in the binary are `0x4039` (`emit_lab`, a
following word — a label number) and `0x103C` (`emit_imm`, an immediate).
`0x39` and `0x3C` are the 68000 effective-address encodings for absolute-long
and immediate, so `flags & 0x3F` is very probably the 68000 mode/register
field — **inference, not read**, and the only inference of its kind in this
document.

> **Superseded by §12.1 and §12.2.** It is now read, not inferred: `genadr()`
> and `addrmode()` both *compute* the field arithmetically. §12.2 also shows
> that the `0x1000`/`0x2000` slot is a literal value and the `0x4000`/`0x8000`
> slot is a relocatable reference, and that an operand may carry one of each.

Tag 23 (enter segment) is emitted **only when the segment changes**
(`setseg`, `0x007642`), and cc1's own labels start at 10001 (`newlabel`,
`0x00762E`, over the counter `main` sets to 10000), so they cannot collide with
cc0's.

---

## 11. What is not reconstructed

Listed with address, size and what is known, so the next person starts here.

### 11.1 The engines

| Address | Size | What it is | What is known |
|---|---:|---|---|
| `0x000978` | 1816 | `simpl()` — the tree normaliser | Loop shape and 8 of its 56 arms transcribed (§1.2, and `cc1.c` §10). The other 48 arms are not. |
| `0x002F40` | 1098 | `match()` — the pattern matcher | 12 callers. Uses `pickreg()`, the 9-entry condition table `0x00A354`, and sets `node->n_patp`. Its pattern *table* has not been located: `n_patp` is set inside it and consumed as `patp->l[0x0A]` by `macro()`. |
| `0x0022E8` | 2032 | `macro()` — the byte-code interpreter | Framing and 4 of its 45 opcodes read (§1.5). Program area base `0x00A91E` established. |
| `0x003B5E` | 2908 | the largest function in cc1 | Called from `0x003306`, `0x003338`, `0x003C2C`, `0x003CC6`. Reads `regtab` and `typeinfo` (`0x003B80`, `0x003B96`, `0x003BCE`) and the word table at `0x00A892`. Almost certainly the tree-to-pattern matcher's core. |

### 11.2 Other untranscribed functions of substance

`0x001298` (654, `pass0`), `0x001526` (312), `0x00165E` body beyond its
dispatch (632), `0x00198E` (758, `rescan`), `0x001F92` (854, `emit`, 18
callers), `0x002B2C` (140), `0x002BB8` (508), `0x0034EE` (376), `0x003666`
(606), `0x0038C4` (446, `addstore`), `0x0048BA` (296), `0x004A8E` (902,
`prepass`, called through `walk`), `0x00502A` (912, `doswitch`), `0x0053BA`
(802, `genadr`), `0x0056DC` (796), `0x005BD2` (414), `0x005E86` (1426),
`0x006698` (718, `modxfun`'s enclosing function — only the name-building arm at
`0x006790` was read), `0x006B6A` (580), `0x006A2E` (316), `0x007002` (348,
`outcall` — control flow read, body not), `0x007232` (374, `pushargs`).

### 11.3 DATA regions identified but not decoded

| Address | Size | Indexed at | What is known |
|---|---:|---|---|
| `0x00A684` | 2 | `0x0089F2` etc. | a libc word variable (9 refs, all above `0x008000`) |
| `0x00A686` | 4 | `0x0000AE`, `0x009FBE` | set by the crt0; a libc pointer |
| `0x00A820` | 4 | `0x002BEC`, `0x002C9C`, `0x002CA2` | cc1's node-pool free list head ("pool malloc", "unpoolable tree" are the adjacent strings) |
| **`0x00A91E`** | **2044** | `0x00269A`, `0x0026B0` | **the macro byte-code programs.** The single largest unread block. Base confirmed by the jump arithmetic in `macro()`. |
| `0x00CE34`–`0x00CE7C` | 72 | `0x003D78` | word table |
| `0x00CE7C`–`0x00CEC4` | 72 | `0x003DA2`, `0x003DC4`, `0x003DE8` | word table, 3 index sites |
| `0x00CEC4`–`0x00CF34` | 112 | `0x00238A`, `0x0023C8`, `0x003E10` | 4 index sites, two of them inside `macro()` |
| `0x00CF34`, `0x00CF3A` | 6, 8 | `0x0028A2`, `0x0028EC` | `{0008,0001,00FF}` and `{0000,FFFF,8000}` — mask triples used by `macro()` |
| `0x00CF7E` | 4 | crt0 `0x00009A` | `0x00002000` — the libc stack size |
| `0x00D004`–`0x00D00A` | — | `0x0046D4`, `0x002DFA`, `0x002DC2`, `0x002DDE`, `0x002E16` | further **columns** of `regtab` (`+4`, `+6`, `+7`, `+8`, `+A`), each read by its own small accessor at `0x002DB4`–`0x002E72` |
| `0x00D31A`–`0x00D554` | 570 | — | libc: malloc arena head, `stdin`/`stdout`/`stderr` `FILE` structures at `0x00D33C`–`0x00D38C`, the `ctime` scratch at `0x00D480`, `"TIMEZONE"` |

### 11.4 The libc boundary `[V]`

cc1's own code ends at **`0x007B2A`**, the `rts` of `putoperand()` (`0x007AB8`, 114 bytes). The statically
linked C library occupies **`0x007B2A`–`0x00A074`, 9,546 bytes — 23% of TEXT**,
plus the crt0 at `0x000000`–`0x000110`.

Landmarks: `0x007B2A` sbrk/morecore (called only from inside malloc);
`0x007BD0` malloc, free list at DATA `0x00D316`; `0x007CCC` a short-argument
malloc wrapper; `0x007CE4` free; `0x007D4A` qsort; `0x007F92` strcmp;
`0x007FCA` strcpy; `0x007FEC` strlen; `0x00800E` printf; `0x008028` fprintf;
`0x00807C` doprnt; `0x0084C8` getc; `0x00850E` putc; `0x008564` fopen;
`0x008D7E` exit. From `0x009176` up are the long-arithmetic helpers and the
date/time code that stdio drags in (`TIMEZONE`, `SunMonTue…`, `JanFebMar…`, the
`.CCAP????????` mktemp template) — none of it reachable from cc1's own code.
No function above `0x007B2A` references any of cc1's globals.

---

## 12. The macro byte-code: the 45 operations, and the pool `[V]`

Everything in this section was read from the interpreter at TEXT
`0x0022E8` (transcribed in `cc1.c` §22a) and then **validated against the
byte-code itself**, which is the strongest confirmation any table in this
project has:

* the pool was disassembled linearly with these 45 operations and their
  operand widths, from `0x00A91E` to the end;
* it decodes into **1773 instructions with no invalid byte**;
* **all 283 distinct rule entry points** (`rule->+0x0A`, over the 499
  rules) land exactly on an instruction boundary;
* **all 161 distinct jump targets** land exactly on an instruction
  boundary.

A single wrong operand width anywhere would desynchronise the stream and
break all four of those at once.

### 12.1 The pool itself

| | |
|---|---|
| Base | `0x00A91E` — from `addi.l #$a91e` at `0x00269A` and `subi.l #$a91e` at `0x0026B0` |
| End | `0x00B118`, the `0xC8` of the last program |
| Size | **2043 bytes**, then one `0x00` pad byte at `0x00B119` |
| Next object | `typeletter[14]` at `0x00B11A` — so the pool tiles exactly |
| Programs | 283 distinct entry points, 87 of them terminating in `0xC8`; the rest end in a jump into a shared tail |

The pool is heavily **tail-merged**: 143 of the 1773 instructions are
short backward jumps (`0xF5`) and 13 are 16-bit absolute jumps, all of
them into the middle of another program. That is why the interpreter
keeps executing jumps while it is skipping a conditional region (see
12.3) — a skipped arm still has to reach the shared `0xDE` that ends it.

### 12.2 `macroops[45]` at DATA `0x00A2A0`, 4 bytes per entry `[V]`

Index `c - 0xC9`, bound `0x2C` at `0x002670`, so opcodes `0xC9`–`0xF5`.
Count 45 confirmed by tiling: `0x00A2A0 + 45 × 4 = 0x00A354`, which is
`match()`'s own 9-entry table.

`p` is the node, `l`/`r` its children (with a `Field` node's left child
already stepped through), `goal` and `lab` are `macro()`'s other two
arguments. "operand" means "hand this to `genadr()` and count it".

| Op | Arm | Name | What it does |
|---|---|---|---|
| `C9` | `0x00270C` | `OPC0` | emit `opcodetab[p->n_op-0x14][0]`, size-adjusted |
| `CA` | `0x00270C` | `OPC1` | same, column 1 (the unsigned variant) |
| `CB` | `0x00270C` | `OPC2` | same, column 2 (all rows are zero; never used) |
| `CC` | `0x00281E` | `LEFT` | operand = the left child |
| `CD` | `0x002824` | `RIGHT` | operand = the right child |
| `CE` | `0x00284A` | `LREG2` | operand = register leaf `{op 7, l->n_type, l->n_reg2}` |
| `CF` | `0x00285C` | `RREG2` | operand = register leaf `{op 7, r->n_type, r->n_reg2}` |
| `D0` | `0x00282A` | `NREG1` | operand = register leaf `{op 7, p->n_type, p->n_reg1}` — the result register |
| `D1` | `0x0027AC` | `MOD1` | push the byte `0xD1` into `genadr()`'s modifier buffer |
| `D2` | `0x0027AC` | `MOD2` | push the byte `0xD2` into the same buffer |
| `D3` | `0x002902` | `FMASK` | operand = long constant, the Field node's bit mask |
| `D4` | `0x002A0A` | `LABARG` | operand = label leaf for `macro()`'s `lab` argument |
| `D5` | `0x002988` | `LAB1` | operand = label leaf for local label 1 (allocated on first use) |
| `D6` | `0x0029A6` | `LAB2` | ditto, local label 2 |
| `D7` | `0x0027A4` | `NMOD` | increment the modifier count passed to `genadr()` |
| `D8` | `0x0026F8` | `IFBRANCH` | skip until `0xDE` unless `goal >= 13`, i.e. unless this is a conditional branch |
| `D9` | `0x0026D4` | `IFGOAL12` | skip until `0xDE` unless `goal` is 1 or 2 (a value in a register) |
| `DA` | `0x00290A` | `NFMASK` | operand = long constant, the Field mask complemented and zero-extended |
| `DB` | `0x0028BC` | `NVAL` | operand = int constant `p->n_val` (a Blk size / field width) |
| `DC` | `0x00295C` | `LBITNUM` | operand = int constant `bitnum(l)` — the bit number of a one-bit mask |
| `DD` | `0x00296A` | `RBITNUM` | ditto for the right child |
| `DE` | `0x002624` | `ENDIF` | ends a skipped region; a no-op otherwise |
| `DF` | `0x0029BE` | `DEFLAB1` | `putbyte(2); putword(lab1)` — define local label 1 here |
| `E0` | `0x0029E8` | `DEFLAB2` | ditto for local label 2 |
| `E1` | `0x002886` | `ICON n` | operand = int constant `icons[n-1]` (`0x00CF34`); takes one operand byte |
| `E2` | `0x00286E` | `REG n` | operand = register leaf with hardware register `n`; one operand byte. **`n_type` is not written**, so the type is whatever the previous operand left in the frame |
| `E3` | `0x0027CC` | `SELF` | operand = the node itself |
| `E4` | `0x00296E` | `CCOND` | `emitcond(opc, nopnd++)` — emit the condition/size word for the opcode just emitted |
| `E5` | `0x0027C4` | `IND` | the next operand is built as an indirection: `genadr()` is reached through `0x004FA2`, which wraps it in a synthetic `{op 0x32, type 8}` node |
| `E6` | `0x002918` | `RTSYM n` | operand = external symbol `gidpool(rtname[n-1])`, segment 6; one operand byte |
| `E7` | `0x0026EE` | `IFGOAL0` | skip until `0xDE` **unless** `goal == 0`, i.e. unless the value is unused |
| `E8` | `0x002A12` | `CMPOP0` | `putbyte(12); putbyte(opcodetab[goal+7][0])` — the branch opcode for the comparison encoded in `goal` |
| `E9` | `0x002A12` | `CMPOP1` | same, column 1 |
| `EA` | `0x002A54` | `CMPOP2` | same comparison, column 2 |
| `EB` | `0x002A54` | `SWAPOP2` | operand-swapped comparison (`swapcmp[]`), column 2 |
| `EC` | `0x002A54` | `UCMPOP0` | the comparison forced unsigned (`0x2A..0x2D` become `0x2E..0x31`), column 0 |
| `ED` | `0x002774` | `POPARGS` | `putbyte(12); putbyte(0x64)` via `0x007212` — the argument-area pop |
| `EE` | `0x0028D0` | `LCON n` | operand = long constant `lcons[n-1]` (`0x00CF3A`); one operand byte |
| `EF` | `0x002702` | `SZSELF` | the next opcode's size comes from `p`'s type |
| `F0` | `0x002702` | `SZRIGHT` | …from the right child's type |
| `F1` | `0x002702` | `SZLEFT` | …from the left child's type |
| `F2` | `0x0028C4` | `NVALEVEN` | operand = int constant `(p->n_val + 1) & ~1` |
| `F3` | `0x002688` | `JMP8 n` | `pc = 0x00A91E + n`; one operand byte |
| `F4` | `0x0026BC` | `JMP16 n` | `pc = 0x00A91E + (lo | hi<<8)`; **two operand bytes, low byte first** |
| `F5` | `0x0026A4` | `JBACK n` | `pc = pc - 1 - n`; one operand byte — a short backward jump |

Any byte **below `0xC8`** is a literal machine opcode: it is size-adjusted
by `0x0073A8` and emitted as `putbyte(12); putbyte(opcode)`. `0xC8` ends
the program. Anything else is `interr("bad macro %d")`.

### 12.3 The size modifier — how one macro op emits three instructions

`0x0073A8` is what makes the byte-code compact. `EF`/`F0`/`F1` name an
operand; the *next* opcode emitted is then adjusted by that operand's
type through `typeflags[]`:

```
byte-sized type (typeflags & 0x20)  ->  opcode + 1
word-sized type (typeflags & 0x02)  ->  opcode
anything else                       ->  opcode + 2
```

with the adjustment suppressed outside `0 <= opcode <= 0x54`. So cc2/cc3's
opcode space is laid out in **`{word, byte, long}` triples**, and one
byte-code opcode covers all three widths.

### 12.4 Which operations are actually used

Eight of the 45 never appear anywhere in the pool:

`DC` `DD` (bit numbers), `E9` `EA` `EB` `EC` (three of the five
comparison-opcode forms), `ED` (pop args), `F2` (rounded `n_val`).

Two consequences worth recording:

* `bitnum()` at TEXT `0x002B2C` (140 bytes) is **dead code** — `DC`/`DD`
  are its only callers. Its `interr("bad bit")` can never fire.
* Column 2 of `opcodetab[56][3]` is zero in every row (§5.1), and the
  only code that reads it (`CB`, `EA`, `EB`) is unreachable. So the third
  column is dead in both directions — that is a stronger statement than
  §5.1 could make on its own.

`0x007212` is *not* dead: `pushargs`' region calls it from `0x007130` as
well.

Usage counts over the pool, for the ops that are used, give a fair
picture of what cc1 emits: `JBACK` 143, `NMOD` 67, `IFGOAL12` 45, `CCOND`
47, `RREG2` 42, `MOD2` 35, `LREG2` 32, `FMASK` 24, `IFBRANCH` 14,
`JMP16` 13, `MOD1`/`ICON` 12, `IFGOAL0` 11, `NFMASK` 10, `RTSYM` 9,
`IND` 8, `REG` 5, `LABARG` 4, `CMPOP0`/`LCON` 3, `LAB1`/`LAB2`/
`DEFLAB1`/`DEFLAB2`/`SELF` 2 each.

The most-emitted literal opcodes are `0x21` (87), `0x23` (66), `0x2A`
(33), `0x51` (32), `0x72` (28), `0x70` (19), `0x22` (16), `0x53` (15).

### 12.5 The three constant pools `macro()` indexes `[V]`

All three tile exactly against their neighbours.

| Address | Entry | Count | How counted | Contents |
|---|---|---:|---|---|
| `0x00CEC4` | 4 | **28** | `0x00CF34 − 0x00CEC4 = 112 = 28 × 4`, and entries 28–29 decode as the word pool below | the addressing-mode requirement masks, indexed `rule->b − 1` |
| `0x00CF34` | 2 | **3** | ends exactly at `0x00CF3A` | `{0x0008, 0x0001, 0x00FF}` |
| `0x00CF3A` | 4 | **2** | ends exactly at `0x00CF42` = `rtname[]` | `{0x0000FFFF, 0x80000000}` |

> **Correction to §11.3.** That section listed `0x00CF34` and `0x00CF3A`
> as "6, 8 bytes … `{0008,0001,00FF}` and `{0000,FFFF,8000}` — mask
> triples". The second is not three words: `0x0028EC` reads it with
> `lsl.l #2` and `move.l`, so it is **two longs**, `0x0000FFFF` and
> `0x80000000` — a word mask and a sign bit, which is what the macro ops
> that use them (`LCON 1`, `LCON 2`) need.

#### `modemask[28]` at `0x00CEC4`

```
 0 00008010   7 10013810  14 00000090  21 10000010
 1 00000210   8 00004010  15 00000110  22 0000C010
 2 0C004004   9 0C004010  16 00020010  23 10013811
 3 00001010  10 10017810  17 00000050  24 0C01F801
 4 20000010  11 0C004000  18 0C01F811  25 01000010
 5 0C017801  12 1C017800  19 0C017811  26 00400010
 6 00000002  13 10013800  20 00000410  27 0000C010
```

Two of these values are hard-coded in `macro()`'s fix-up tests —
`0x0C004004` (entry 2) and `0x0C004000` (entry 11) — which is an
independent check that the table is being read at the right base.

> **Correction to `pattern-table.md`.** It records the rule structure's
> byte `+0x08` as selecting a mask out of `0x00CEC4`. There are **two**
> such fields: `rule->+0x06` selects the requirement mask for the **left**
> child (read at `0x002372`–`0x002390`) and `rule->+0x08` for the
> **right** child (read at `0x0023B0`–`0x0023CE`). Both use `0x00CEC4`
> and both are guarded by `tst.b`, i.e. zero means "no requirement".

### 12.6 What the fix-up passes mean

Before any byte-code runs, `macro()` performs five checks per operand.
The three requirement patterns it tests for are:

| Requirement | Operand's own mode | Action |
|---|---|---|
| `(req & 0x0C004004) == 0x0C004004` | lacks `0x0C004000` and bit 3 | `0x002AD8`: evaluate the subtree into a register and replace the node with `{op 7, reg}` |
| `(req & 0x0C004004) == 0x0C004000` | lacks `0x0C004000` | evaluate the **address** (or, when mode bit 0 is set, the leftmost base of the `+`/`-` spine) into a register and re-run `prepass` |
| `req & 0x00000002` | — | evaluate it now, with goal 2 |
| `mode & 0x00000008` | — | force it into a register |

So the rule's requirement bytes are not only a *filter* used by the
matcher, they are also an *instruction to the emitter* about what has to
be materialised before the pattern's code can run. That is why matching
and emitting can be separated at all.

---

## 13. Other tables read while transcribing 0x000978–0x002AD8

### 13.1 `0x00A27C` — `emit()`'s comparison dispatch, 9 entries `[V]`

Bound `8` at `0x0021F6`, index `cmp - 0x28`; `0x00A27C + 9 × 4 =
0x00A2A0` = the macro table, so 9 exactly. Entry 9 (op `0x31`, `+<`) is
therefore *outside* the table — the bound rejects it and it takes the
default path. Three arms:

| Comparison | Arm | Meaning |
|---|---|---|
| `==` `<=` `+<=` | `0x00220C` | invert `sense` and re-enter `emit()`'s loop on the child |
| `!=` `>` `+>` | `0x001F9E` | re-enter the loop with `sense` unchanged |
| `>=` `<` `+>=` | `0x002220` | not foldable: fall through to the ordinary branch path |

This is the "`(x relop 0)` where `x` is itself a condition" collapse.

### 13.2 `opprops[56]` at `0x00CF82` — two of its fields decoded `[V]`

§5.4 gave the values but not the meaning. `rescan()` (`0x001A40`,
`0x001A6E`) reads exactly two 5-bit fields out of the word:

```
lgoal = (props >> 5) & 0x1F      the goal for the LEFT child
rgoal =  props       & 0x1F      the goal for the RIGHT child
```

with two escape values in both fields:

* **10** — inherit the caller's goal (mapped through the `8/6/7 -> 2`
  normalisation at the top of `rescan()`); for `?` an inherited 4 or 5
  is further forced to 2;
* **12** — ask `getldown()` / `getrdown()`.

Bits 10 and upward of the property word are still unread.

### 13.3 `0x00A0E8` — `simpl()`'s 56-way dispatch, arm grouping `[V]`

§1.2 records the table. The grouping, now that the arms are transcribed,
is:

```
0x000A80  op 0x4B                     0x000D64  *@
0x000A9E  Call                        0x000D8C  op 0x45   (plain "=")
0x000AB0  Field                       0x000D94  /  %  /=  %=
0x000AC8  ?                           0x000E32  *  *=
0x000B22  :   (error, then comma)     0x000E9C  +  -  &  |  ^  <<  >>
0x000B34  ,                           0x000F60  += -= &= |= ^= <<= >>=
0x000B68  !@                          0x000FA8  the ten comparisons
0x000B84  -@  ~@                      0x00104C  ops 0x44, 0x46..0x4A
0x000BC4  Cast  Conversion                      (no rewrite)
0x000C6E  &&  ||
0x000C94  @++ @--
0x000C9A  ++@ --@   (@++/@-- fall in)
0x000D3C  &@
```

**Node op `0x45` is plain assignment (`=`).** It has no `opname[]` entry,
because cc0 never emits it — cc1 *creates* it, at `0x0010BA`
(`x *= 0` → `x = 0`) and `0x000FA2` (`x &= 0` → `x = 0`). Three
independent readings agree: `getldown()` accepts only op `0x45` and
answers goal 4 (an lvalue) for its left child; `simpl()`'s `0x45` arm
descends left with goal 4 and right with goal 2; and `opprops[0x45]` is
`0x0182`, a value no other operator carries.


### 13.4 Updates to §11 "What is not reconstructed", for `0x000110`–`0x002AD8`

§11 is left as written; these rows are now superseded.

| Address | §11 said | Now |
|---|---|---|
| `0x000978` | `simpl()`, 8 of 56 arms | **all 56 arms transcribed**, `cc1.c` §22a |
| `0x0022E8` | `macro()`, 4 of 45 opcodes | **all 45 transcribed and validated against the pool**, §12 |
| `0x00A91E` | "the single largest unread block" | **fully disassembled**, 1773 instructions |
| `0x001298` `0x001526` `0x00165E` `0x0018D6` `0x00198E` `0x001F92` | not transcribed | all transcribed |
| `0x002B2C` (140 bytes) | not transcribed | `bitnum()` — transcribed, and **dead code**: its only callers are macro ops `0xDC`/`0xDD`, which appear nowhere in the pool |

Two functions in this range were **absent from `funcmap.txt`** and would
have been missed by trusting it, exactly as `BRIEF.md` warns:

* `0x0005F4` — `casecmp()`, passed to `qsort` at `0x000580` (already
  known);
* `0x00118A` — `pass2()`, passed to `walk()` at `0x000948`. `funcmap.txt`
  gives `0x001162` a size of **136 bytes**, which swallows it;
  `0x001162` actually ends at its `rts` at `0x001188` and is **40 bytes**.

So the range `0x000110`–`0x002AD8` holds **37 functions**: 35 in
`funcmap.txt` plus those two. All 37 now have bodies in `cc1.c`.

---

## 12. The rule table, fully decoded `[V]`

Everything in this section was read out of `matchtree()` (`0x003B5E`, 2908
bytes) instruction by instruction, at `0x003D68`–`0x0046AE`. It supersedes the
partial field list in `pattern-table.md`; the corrections are listed in §12.7.

> **Supersedes part of §11.** Everything in TEXT `0x002AD8`–`0x004E14` now has
> a transcribed body in `cc1.c`'s INSTRUCTION SELECTOR section, so these entries of §11.1/§11.2 are
> no longer "not reconstructed": `0x002AD8`, `0x002B2C`, `0x002BB8`,
> `0x002DB4`–`0x002EF8` (the seven register helpers), `0x002F40` `match`,
> `0x00338A`, `0x003436`, `0x003458`, `0x0034EE`, `0x003666`, `0x0038C4`
> `addstore`, `0x003A82`, `0x003AD6`, `0x003AF4`, `0x003B5E` `matchtree`,
> `0x0046BA`, `0x004840`/`0x00485C` `walk`, `0x0049E2`, `0x004A8E` `prepass`.
> Still not transcribed inside that window: `0x0048BA` only, and §13.4 explains
> why it does not matter. The thirty funcmap entries starting in the window
> tile it exactly, so nothing is reached by pointer alone here.

### 12.1 `ruleindex[56]` at DATA `0x00CCE4`, 6 bytes per entry

```c
struct { struct pat *r_pat; short r_count; } ruleindex[56];   /* n_op - 0x14 */
```

Indexed at `0x003CFA` (`(op-0x14) * 6 + 0xCCE4`). Count 56 established two
ways: the twenty *distinct* rule lists it points at tile `0x00B19A`–`0x00CCE4`
end to end with no slack (499 × 14 = 6986 bytes), and `0x00CCE4 + 56 × 6 =
0x00CE34`, which is where `goalclass[]` begins. Entries `0x4C`.. would decode
as counts of 16369 and pointers outside DATA.

Twenty distinct lists, several shared by pairs of operators:

| Rules at | Count | Operators sharing the list |
|---|---:|---|
| `0x00B19A` | 82 | `+= -=` and `++@ --@` |
| `0x00B616` | 9 | `*=` |
| `0x00B694` | 9 | `/=` |
| `0x00B712` | 9 | `%=` |
| `0x00B790` | 34 | `&= \|=` |
| `0x00B96C` | 36 | `^=` |
| `0x00BB64` | 24 | `@++ @--` |
| `0x00BCB4` | 42 | `<<= >>=` |
| `0x00BF00` | 82 | op `0x45` — cc1's internal **assignment** node |
| `0x00C37C` | 29 | `+ -` |
| `0x00C512` | 4 | `*` |
| `0x00C54A` | 3 | `/` |
| `0x00C574` | 3 | `%` |
| `0x00C59E` | 3 | `&` |
| `0x00C5C8` | 3 | `\|` |
| `0x00C5F2` | 7 | `^` |
| `0x00C654` | 73 | `Cast Conversion` and ops `0x49` (fetch), `0x4A` (coerce) |
| `0x00CA52` | 28 | all ten comparisons |
| `0x00CBDA` | 16 | `<< >>` |
| `0x00CCBA` | 3 | `-@ ~@` |

Sixteen operators have **count 0** — `*@ &@ !@ ? : , Call && \|\| Field` and
ops `0x44 0x46 0x47 0x48 0x4B`. Those are exactly the ones `match()`
(`0x002F40`) handles itself before ever calling `matchtree()`, which is the
cleanest available confirmation that the split between the two functions is the
one the table implies.

### 12.2 `struct pat` — the rule, 14 bytes, 499 of them at `0x00B19A`

| Off | Size | Field | Read at | Meaning |
|---|---|---|---|---|
| +0 | byte | `p_goal` | `0x003D6C` | 1‑based index into `goalclass[36]`; the class must intersect `goalmask[goal]`. **Never zero** in any of the 499 rules. |
| +1 | byte | `p_type` | `0x003D94` | 1‑based index into `typeclass[36]`; must intersect `typeinfo[node->n_type].t_bit`. 0 = no constraint. |
| +2 | byte | `p_reg` | `0x003FAC` | result register code → `node->n_reg1`. Values used: 7, 15, 16, 17, 18, 19. |
| +3 | byte | `p_lreg` | `0x003F40` | register the **left** operand must occupy. Values used: 6, 7, 16, 17, 18, 19. |
| +4 | byte | `p_rreg` | `0x003EC2` | register the **right** operand must occupy. Values used: 6, 16, 17, 18, 19. |
| +5 | byte | `p_reg2` | `0x004636` | second result register code → `node->n_reg2`. Values used: 15, 17, 21. |
| +6 | byte | `p_lmode` | `0x003E02` | 1‑based index into `modeclass[]`, tested against the **left** child's `n_mode`. |
| +7 | byte | `p_ltype` | `0x003DB6` | 1‑based index into `typeclass[36]` for the **left** child's type bit. |
| +8 | byte | `p_rmode` | `0x003E68` | 1‑based index into `modeclass[]`, tested against the **right** child's `n_mode`. |
| +9 | byte | `p_rtype` | `0x003DDA` | 1‑based index into `typeclass[36]` for the **right** child's type bit. |
| +A | long | `p_macro` | `0x003EA4` → `node->n_patp`, read back by `macro()` | the byte-code program. All 499 pointers land in `0x00A91E`–`0x00B113`. |

Field ranges were obtained by scanning all 499 records, which is also how the
mask-table sizes below were pinned.

**Matching order** (`0x003D68` onward), first rule that passes wins, no cost
model and no backtracking:

```
goalclass[p_goal-1]  & goalmask[goal]                        != 0   (always tested)
typeclass[p_type-1]  & typeinfo[node ->n_type].t_bit         != 0   (if p_type)
typeclass[p_ltype-1] & typeinfo[left ->n_type].t_bit         != 0   (if p_ltype)
typeclass[p_rtype-1] & typeinfo[right->n_type].t_bit         != 0   (if p_rtype)
modeclass[p_lmode-1] vs left ->n_mode          soft unless the class has bit 0x10
modeclass[p_rmode-1] vs right->n_mode          soft unless the class has bit 0x10
```

Each attempt restores `busymask`/`busymask2` first (`0x003D40`) and clears
`node->n_patp`, so a failed attempt leaves nothing behind. Exhausting the list
returns 0, and `gen()` then reaches `nomatch()` → `interr("no match, op=%d")`.

A **soft** mode-class failure does not reject the rule. It means the operand
has to be brought into range, which is what the block at `0x0044CA` does with
`getoperand()` (`0x0034EE`) and `sellv()` (`0x003666`); if either of those has
to hoist the operand into the store list, `matchtree()` strips its own 0x4A
wrappers and **restarts the whole scan from rule 0** (`0x0045F2`).

### 12.3 `goalclass[36]` at DATA `0x00CE34`, 1 word

Count 36 from the maximum `p_goal` over all 499 rules (36) **and** by tiling:
`0x00CE34 + 36 × 2 = 0x00CE7C`, the next table. Indexed at `0x003D78`.

Bits 0–13 are goal bits and pair with `goalmask[]` (§5.5). Bits 14 and 15 are
not goals:

* `0x8000` — the **right** operand is also the destination
* `0x4000` — the **left** operand is also the destination

No entry has both, which is the table saying "this is a two-address machine".
They are consumed at `0x003EF4`, `0x003F72`, `0x004210`, `0x00429E`,
`0x004320` and `0x0043AE`, where they make the operand match reuse the result
register rather than allocate its own.

```
 1 0003   2 3FF5   3 3FF1   4 0004   5 0002   6 3FF3   7 BFF5   8 BFF1
 9 8004  10 0005  11 8005  12 03F5  13 03F1  14 4005  15 0001  16 3FF4
17 BFF4  18 8002  19 3FF2  20 8003  21 8005  22 0008  23 4003  24 7FF7
25 7FF5  26 4002  27 0007  28 43F5  29 03F0  30 0800  31 2000  32 3FF0
33 BFF0  34 7FF0  35 43F5  36 4004
```

`0x3FF0` is "all ten condition goals", `0x03F0` is the six signed ones.

### 12.4 `typeclass[36]` at DATA `0x00CE7C`, 1 word

Count 36 from the maximum of `p_type`/`p_ltype`/`p_rtype` (36) and by tiling to
`0x00CEC4`. Three index sites: `0x003DA2`, `0x003DC4`, `0x003DE8`. Each entry
is a set of `typeinfo[].t_bit` values, i.e. `1 << typecode`:

| # | Value | Types |
|---:|---|---|
| 1 | `2130` | S32 U32 Ptr Ptb — the 32-bit set |
| 2 | `000C` | S16 U16 |
| 3 | `0003` | S8 U8 |
| 4 | `0001` | S8 |
| 5 | `0002` | U8 |
| 6 | `2100` | Ptr Ptb |
| 7 | `0010` | S32 |
| 8 | `2134` | S16 S32 U32 Ptr Ptb |
| 9 | `0008` | U16 |
| 10 | `0004` | S16 |
| 11 | `213F` | every integer and pointer type |
| 12 | `213C` | ditto, minus the two byte types |
| 13 | `0400` | Fld8 |
| 14 | `0800` | Fld16 |
| 15 | `1000` | Fld32 |
| 16 | `0020` | U32 |
| 17 | `213F` | (duplicate of 11) |
| 18 | `0C00` | Fld8 Fld16 |
| 19 | `0100` | Ptr |
| 20 | `0C00` | (duplicate of 18) |
| 21 | `0120` | U32 Ptr |
| 22 | `2000` | Ptb |
| 23 | `213F` | (duplicate of 11) |
| 24 | `0017` | S8 U8 S16 S32 |
| 25 | `0028` | U16 U32 |
| 26 | `0007` | S8 U8 S16 |
| 27 | `000F` | S8 U8 S16 U16 |
| 28 | `0040` | F32 |
| 29 | `0080` | F64 |
| 30 | `2100` | (duplicate of 6) |
| 31 | `0110` | S32 Ptr |
| 32 | `0015` | S8 S16 S32 — the signed set |
| 33 | `002A` | U8 U16 U32 — the unsigned set |
| 34 | `0005` | S8 S16 |
| 35 | `000A` | U8 U16 |
| 36 | `00C0` | F32 F64 |

### 12.5 `modeclass[]` at DATA `0x00CEC4`, 1 long, **28 entries used**

Maximum `p_lmode`/`p_rmode` over the 499 rules is 28, so indices 0..27 exist:
`0x00CEC4`–`0x00CF34`, 112 bytes. Three further longs sit at `0x00CF34`,
`0x00CF38` and `0x00CF3C` before `rtname[]` at `0x00CF42`; cc1-tables.md §11.3
already lists `0x00CF34`/`0x00CF3A` as mask triples used by `macro()`, and
whether they are entries 29–31 of this table or a separate object **was not
determined** — the two readings overlap and neither is supported by an index
site. `[I]` for the boundary, `[V]` for the 28 entries.

```
 1 00008010   2 00000210   3 0C004004   4 00001010   5 20000010
 6 0C017801   7 00000002   8 10013810   9 00004010  10 0C004010
11 10017810  12 0C004000  13 1C017800  14 10013800  15 00000090
16 00000110  17 00020010  18 00000050  19 0C01F811  20 0C017811
21 00000410  22 10000010  23 0000C010  24 10013811  25 0C01F801
26 01000010  27 00400010  28 0000C010
```

The high bits are `n_mode` bits (§12.6). The **low five bits are directives,
never set by `prepass()`**:

| Bit | Meaning | Read at |
|---|---|---|
| `0x01` | the operand is an addressing expression (also a real `n_mode` bit) | `0x00412E`, `0x0041A2`, `0x0036C0` |
| `0x02` | put this operand in a register — drives the `p_lreg`/`p_rreg` allocation | `0x003EB6`, `0x003F34`, `0x004202`, `0x004312` |
| `0x04` | this operand needs an **index** register as well | `0x00410A`, `0x00455C` |
| `0x08` | distinguishes the `getoperand()` arm from the `sellv()` arm | `0x00410A` |
| `0x10` | **hard** requirement: reject the rule when the mode does not match | `0x003E30`, `0x003E92` |

### 12.6 `n_mode`, the addressing-mode vocabulary — from `prepass()` `[V]`

`prepass()` (`0x004A8E`, run bottom-up by `walk()`) computes the long at node
`+0x0A`. This is the complete list; every bit was read at the instruction that
sets it.

| Bit | Set when |
|---|---|
| `0x00000001` | the node is `*@` (`O_IND`) — "is an addressing expression" |
| `0x00000040` | constant 0, or an all-zero 8-byte constant |
| `0x00000080` | constant 1 |
| `0x00000100` | constant 2 |
| `0x00000200` | constant in 1..8 (`addq`/`subq`/`moveq` range) |
| `0x00000400` | constant in −128..127 |
| `0x00000800` | is a constant at all (op 1 or 2) |
| `0x00001000` | constant fits a signed word |
| `0x00002000` | the node is `&@` (`O_ADDR`) |
| `0x00004000` | register leaf (op 7) whose register is ≥ 8 → a **data** register |
| `0x00008000` | register leaf whose register is < 8 → an **address** register |
| `0x00010000` | op 3, the 8-byte constant |
| `0x00020000` | `<pointer> ± <word constant>` → `d16(An)` is available |
| `0x00040000` | long constant, high half has exactly one bit **set** |
| `0x00080000` | long constant, high half has exactly one bit **clear** |
| `0x00100000` | low half has exactly one bit **set** |
| `0x00200000` | low half has exactly one bit **clear** |
| `0x00400000` | long constant, high half == 0 |
| `0x00800000` | low half == 0 |
| `0x01000000` | long constant, high half == 0xFFFF |
| `0x02000000` | low half == 0xFFFF |
| `0x04000000` | `-(An)` / `(An)+` is available: an `@++`/`--@` on an address register whose step equals `typeinfo[].t_size` |
| `0x08000000` | absolute memory — a named static/extern (ops 5, 6), or an `*@` that resolves onto an address register |
| `0x10000000` | the −128..127 constant is ≥ 0 |
| `0x20000000` | the signed-word constant is ≥ 0 |

The four "single bit set/clear" flags are consumed by `bitnum()`
(`0x002B2C`), which turns a mask constant into a bit number for
`btst`/`bset`/`bclr`/`bchg`. It complements first when
`n_mode & 0x00280000` (the two "clear" flags) and reads the **high** half when
`n_mode & 0x000C0000`.

`n_mode` is also `commute()`'s only input (§11 of `cc1.c`): `0x0800` pushes a
constant to the right, `0x4000` and `0x20000` pull a register or a `d16(An)`
form to the left.

### 12.7 Corrections to `pattern-table.md`

All five are `[V]`, from the instructions cited above.

1. **`+0x00` is not the node's attribute mask.** It selects a `goalclass[]`
   entry which is tested against `goalmask[goal]` — the *goal*, not the node.
2. **`+0x01` is not the left child.** It is the **node's own** type class.
3. **`+0x07` is not the right child.** It is the **left** child's type class;
   the right child's is `+0x09`.
4. **`+0x08` is not "a register/constraint mask checked against the live
   set".** `+0x06` and `+0x08` are the left and right **mode** classes; the
   `0x10` test is "this class is mandatory", not a register check.
5. **`+0x02`, `+0x03`, `+0x04`, `+0x05` are the four register fields**, and
   `+0x0C..+0x0D` are not a separate field — `p_macro` at `+0x0A` is a long, so
   it occupies `+0x0A..+0x0D`. All fourteen bytes are now accounted for.

Two smaller ones, also `[V]`:

* `typeinfo[]` at `0x00D1C8` has **14** entries, not 15 — `0x00D1C8 + 14 × 10 =
  0x00D254`, which is `swapcmp[]`. (`cc1-tables.md` §3.1 already said 14.)
* The "byte opcode-remap table at `0x00D25E`" that `match()` indexes by
  `op - 0x28` is `negcmp[]` (§4.2), used at `0x0031F0` to invert the comparison
  when the branch sense is false.

### 12.8 What the goal codes 13–22 are `[V]`

`goalmask[]` (§5.5) was documented but not decoded. `match()` at `0x003202`
computes `goal = cmpop - 0x1B` after normalising and possibly negating the
comparison, so:

| goal | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 |
|---|---|---|---|---|---|---|---|---|---|---|
| condition | `==` | `!=` | `>` | `>=` | `<=` | `<` | `+>` | `+>=` | `+<=` | `+<` |

and goal 9 ("condition") never reaches `matchtree()` — it is always refined
into one of these ten first. Goals 0–3 are `for effect`, `into an address
register`, `into a data register`, `as a call argument`; goals 4–12 have a zero
`goalmask[]` entry, so **no rule can ever match them** and `match()`'s fallback
at `0x00332E` (retry with goal 2, register 18, then `fixnode()`) is the only
way a node with such a goal gets code.

`regclassgoal()` (`0x0046BA`) is what makes goals 1 and 2 mean what they mean:
it returns `regtab[reg].r_class`, which is 1 for `a0`–`a7` and 2 for `d0`–`d7`
and `fpac`.

---

## 13. Findings from TEXT `0x002AD8`–`0x004E14`

### 13.1 Three more confirmations of the register numbering `[V]`

§6 derived `regtab[]`'s index → register mapping from the conflict masks. Three
independent confirmations fall out of this range:

* `prepass()` at `0x004C58` splits register leaves at index **8**: `< 8` sets
  `n_mode` bit `0x8000` and `>= 8` sets `0x4000`. Everything downstream treats
  `0x8000` as "address register" (`d16(An)` formation at `0x004CBE`, `-(An)` at
  `0x004D1E`), so indices 0–7 are `a7`..`a0` and 8–15 are `d7`..`d0`.
* `tempslot()` (`0x0049E2`) builds the frame-pointer reference out of register
  **1**, so index 1 is `a6`.
* `match()` at `0x0032A6` puts a call's result in `typeinfo[].t_reg`, which is
  `0x0F` for every integer type and `0x10` for `double` — index 15 = `d0`,
  index 16 = `fpac`.

### 13.2 `regtab[].+6` is two byte fields, not a word `[V]`

§6 lists `+6` as a word `r_mask` (`FFFF`, `FF0F` for `fpac`). Three one-line
accessors read it as **signed bytes**:

| Fn | Byte | Value | Register code it answers |
|---|---|---|---|
| `0x002DEC` | `+6` | −1 for every entry including `fpac` | 20 (`Pair`) |
| `0x002DB4` | `+7` | −1 everywhere, **15** (`d0`) for `fpac` | 23 (`Hi`) |
| `0x002DD0` | `+8` | the index itself, **14** (`d1`) for `fpac` | 22 (`Lo`) |

So `+8` is not a hardware encoding — it is a `regtab` index, the identity for
every real register and "the low half" for the `fpac` pair. Reading it as
"`hw`" gives the same numbers but the wrong idea.

### 13.3 Code that cannot execute in this build `[V]`

Four separate things in the selector are inert, and all four are visible
without running anything:

* **`0x0074B6` returns 1 unconditionally** (`moveq #1,d4 / move.w d4,d0`) after
  loading its third argument into `d7` and doing nothing with it. It is called
  from six places in `matchtree()` as the predicate "may this node's result go
  in that register", so every one of those tests always succeeds.
* **`0x0074D0` returns 0 unconditionally.** Its only caller is `0x003E3A`, in
  the soft-mode-class arm, so the branch it guards is dead.
* **`n_cost` (node `+0x03`) is identically zero.** `prepass()` is the only
  writer in the whole binary (`0x004AB4`, `0x004E06`) and it propagates the
  maximum of the children's, starting from 0 at every leaf. So `commute()`'s
  `l->n_cost > r->n_cost` at `0x006D96` is permanently false and the
  "swap the more complex operand to the left" heuristic never fires.
* **Register codes 20, 22 and 23 are unreachable.** No rule has `p_reg == 20`,
  and `p_reg2` is only ever 15, 17 or 21, so `mapreg()` (`0x002EF8`) always
  returns its first argument and `R_HI`/`R_PAIR` are never read with a valid
  index. That is why `regtab[].+6` looks like a constant `FFFF`: nothing this
  build does ever consults it.

### 13.4 `0x0048BA` (296 bytes) is unreachable `[V]`

A complete tree **writer**, the exact mirror of `getnode()` (`0x004720`), with
its own 10-entry sparse switch at DATA `0x00A3B4` pairing one for one with
`getnode()`'s at `0x00A378`. Its only two callers are its own recursive calls
at `0x0049C4` and `0x0049D0`; nothing else in TEXT references `0x0048BA` and it
is in no pointer table. So cc1 carries a serialiser it never uses.

### 13.5 A latent off-by-one in `addstore()` `[V]`

`0x003980`: `move.w #$1A,d0` then a `dbra` loop — 27 iterations over a node
that `newnode()` (`0x001DE6`) allocates and clears as **26** bytes. One byte is
written past the destination node, into the high byte of the next arena node's
`n_op`. Harmless, because ops are < 0x100 and that byte is zero on both sides,
but it is a `for (i = 0; i <= sizeof(struct node); i++)` in the original source.

### 13.6 New DATA entries

| Address | Size | Indexed at | Contents |
|---|---:|---|---|
| `0x00A354` | 9 × 4 | `0x0031D6` | `match()`'s condition dispatch — see §1.4. Entry 10 (`0x00010000`) is out of TEXT, which fixes the count at 9. |
| `0x00A820` | 4 | `0x002BEC` | head of the **literal pool** list. Entries are 16 bytes from `galloc()`: `+0` next, `+4` kind (node op 1/2/3/5/6/0x33), `+6` label, `+8` value, `+A`/`+C` extra words for kinds 5 and 6. `poolconst()` (`0x002BB8`) interns, emits into segment 1 behind a fresh label, and rewrites the node into leaf op 5. `&@` entries are unlinked and `free()`d immediately, so they are never shared. |
| `0x00CE34` | 36 × 2 | `0x003D78` | `goalclass[]`, §12.3 |
| `0x00CE7C` | 36 × 2 | `0x003DA2` etc. | `typeclass[]`, §12.4 |
| `0x00CEC4` | 28 × 4 | `0x003E10`, `0x003E76` | `modeclass[]`, §12.5 |
| `0x00CCE4` | 56 × 6 | `0x003CFA` | `ruleindex[]`, §12.1 |
| `0x00B19A` | 499 × 14 | `0x003D60` | the rules, §12.2 |

### 13.7 Node ops that only cc1 creates `[V]`

Reading this range fixes six op numbers that cc0 never emits:

| Op | Built at | Meaning |
|---|---|---|
| leaf 7 | `0x002B04`, `0x0033AC`, `0x0049E2` | a value **already in a register**; the register index is the WORD at `+0x12` |
| `0x45` | `0x0039D6` | cc1's internal **assignment**, `left = right`; it has its own 82-rule list |
| `0x48` | (from cc0) | the argument-list link, walked by `matchargs()` (`0x003458`) |
| `0x49` | `mkfetch()`, `0x001F60` | **fetch**: "the value of". Transparent to `prepass()`, which copies the child's `n_mode` straight through |
| `0x4A` | `0x0033C8` | **coerce**: "get my child into my register". Built on the stack by `fixnode()`, matched, then the real subtree is swapped back underneath it |
| `0x4B` | — | no rules, no handler beyond the dispatch slot |

---

## 12. Added from TEXT `0x004E00`–`0x007B2A` (the output side)

Everything in this section was read instruction by instruction. Where it
corrects §3, §5 or §10 the correction is stated with its evidence rather than
applied silently.

### 12.1 The operand encoding is the 68000 effective address — now `[V]`

§10 called `flags & 0x3F` "very probably the 68000 mode/register field —
inference, not read". It is now read, at two sites that **compute** the field
instead of using a constant:

* `genadr()`'s register leaf (`0x00544E`) and `addrmode()`'s register leaf
  (`0x005950`) both do `flags = (~regindex) & 0x0F`. `regtab[]` runs
  a7,a6,a5,a4,a3,a2,a1,a0,d7…d0,fpac, so `(~i) & 0x0F` maps `d0→0x00 … d7→0x07`
  and `a0→0x08 … a7→0x0F` — the 68000 "mode 0 = Dn, mode 1 = An" encoding
  exactly.
* `addrmode()` edits the field arithmetically: `& 0xFFC7 | 0x10` → mode 2
  `(An)`; `| 0x28` → mode 5 `d16(An)`; `+ 8` → mode 3 `(An)+`; `+ 0x10` →
  mode 4 `-(An)`; and it **dispatches on `flags & 0x38`**, the mode field
  alone (table §12.5).

Effective addresses cc1 actually emits:

```
0x00-0x07 d0-d7      0x08-0x0F a0-a7      0x10-0x17 (a0)-(a7)
0x18-0x1F (a0)+      0x20-0x27 -(a0)      0x28-0x2F d16(a0)-d16(a7)
0x38 abs.w           0x39 abs.l           0x3C immediate
```

### 12.2 The two payload slots are independent, and mean different things

§10 lists the four `flags` bits correctly but does not say what they carry.
`putinitval()` (`0x005BD2`) settles it, because it emits both slots at once:

| flags | payload | meaning |
|---|---|---|
| `0x1038` | word | a literal 16-bit value |
| `0x2039` | long | a literal 32-bit value |
| `0x403C` | word | `&label` |
| `0x603C` | long + word | `&label + n` |
| `0x803C` | string | `&symbol` |
| `0xA03C` | long + string | `&symbol + n` |
| `0x103C` | word | `#immediate` |

So **`0x1000`/`0x2000` is a literal displacement and `0x4000`/`0x8000` is a
relocatable reference**, and an operand may carry one of each. `genadr()`'s
tail (`0x005644`) chooses `0x1000` or `0x2000` purely on whether the
accumulated displacement fits a signed word.

### 12.3 The machine-opcode number space `[V]` — extends §5.1

`sizeop()` at `0x0073A8` (the macro interpreter's only opcode helper) is the
key: for any opcode `0 ≤ op ≤ 0x54` it returns

```
op + 1   if typeflags[t] & 0x20   (8-bit)
op + 2   if !(typeflags[t] & 0x02) and not 8-bit   (32-bit)
op       otherwise                (16-bit)
```

So **opcodes come in triples whose base is the WORD form**: `+0 = .w`,
`+1 = .b`, `+2 = .l`, for the whole range `0x00`–`0x56`. `0x57` upward
(the branches, the calls and the data directives) is not size-adjusted.
Applying that rule to §5.1 and to every literal emitter in `0x004E00`–`0x007B2A`
names most of the space:

| opcode | reading | where read |
|---|---|---|
| `0x00`/`0x0C` | `add` / `sub` (word base) | §5.1; `adjstack` `0x0071BC`, `0x0071DE` |
| `0x08` | `adda.l` | `doswitch` `0x005180` (`#table,a0`) |
| `0x09` | add, word form, to an address register | `doswitch` `0x00529C` (`#4,a0`) |
| `0x18` | `cmp` | `doswitch` `0x005072`, `0x0052B4` |
| `0x2A` | `and` (word base; `and.w`/`.b`/`.l` = `0x2A`/`0x2B`/`0x2C`) — opcodetab op 0x19 `&` col0 | `unsigned char` widen conv rule 17, `0x00AFC1` (`CC1/optimizations.md` §4d); `and.l` (`0x2C`) is the divide-widen `and.l #$FFFF`, `/` rule 2 `0x00AF78` (§4b) |
| `0x30` | `or` (word base) — opcodetab op 0x1A col0 | § op tables |
| `0x36` | `eor`/`xor` (word base) — opcodetab op 0x1B col0 | § op tables |
| `0x21`/`0x23` | `move.w` / `move.l` | `doswitch` `0x005258`; `pushargs` `0x0072DA`, `0x00732A`; `outcall` `0x00711C` |
| `0x27`/`0x29` | `movea.w` / `movea.l` | `doswitch` `0x005162`, `0x005198`, `0x00524C` |
| `0x3C` | shift left | §5.1; `doswitch` `0x005150` |
| `0x51` | `clr` (word base of `clr.w`/`.b`/`.l`, `0x51`–`0x53`) | shift-widen rule 14, `0x00B102` (`CC1/optimizations.md` §4a) |
| `0x54` | `tst` (word form; last sizeable base) | `doswitch` `0x005060` |
| `0x57`–`0x60` | the ten `Bcc`, in opname order | §5.1 |
| `0x61` | branch to a label | `emitjump` `0x004FEC` |
| `0x62` | `jmp <ea>` | `doswitch` `0x00513E`, `0x0052EE` |
| `0x64` | `jsr <ea>` — the native call | `0x007222` |
| `0x69` | `lea` | `adjstack` `0x007202` |
| `0x6F` | `ext.w` (fixed byte→word) | `/=` rule 3 (S8), `0x00AAF5` (§4b) |
| `0x70` | `ext` (fixed `.l`; ≥ 0x57, not size-adjusted) | shift-widen rule 12, `0x00B0F3` (§4a) |
| `0x72` | `swap` (fixed) | shift-widen rule 14, `0x00B100`/`0x00B104` (§4a) |
| `0x73` | `.byte` | `doabsinit` `0x005AEE`; `doinit` `0x005BB8` |
| `0x74` | `.word` | `doswitch` `0x00534C`; `putinitval` `0x005C50` |
| `0x74` | **also** the alien call | `outcall` `0x0070EE` |
| `0x75` | `.long` | `putinitval` `0x005C1C` |
| `0x76` | `.long <label>` | `doswitch` `0x00536C`, `0x005152` |
| `0x77` | pointer datum | `putinitval` `0x005BF8` |
| `0x78` | a `dbcc` loop, one operand (a label) | `doswitch` `0x0052CA` |
| `0x79` | a `dbcc` loop, one operand (a label) | `pushargs` `0x00730E` |

**The `0x74` collision is real and both readings are `[V]`.** Either cc2
disambiguates by segment, or one of the two emitters is a bug. cc1 cannot say;
CC2's opcode table can. §5.1's note "`0x1F`/`0x21`/`0x23` are the stack
adjustments after an alien call" is half right: `0x21`/`0x23` are the `move.w`
/ `move.l` opcodes and `0x1F` is the **operand** `(a7)+`, not an opcode.

`0x78` and `0x79` each write exactly ONE operand (a label), so the loop-counter
register is implicit in cc2's decoding. cc1 loads `d1` before every `0x78`
(`doswitch` `0x005258`) and `d0` before every `0x79` (`pushargs` `0x0072DA`),
which suggests `0x78` = `dbeq d1` and `0x79` = `dbra d0`. **`[I]`** — the
register is nowhere written into the record.

### 12.4 `emitcond()`'s table at DATA `0x00A3F0` — 7 × 6 = 42 bytes `[V]`

Sparse-switch form, scanned by `cmp.w (a0)+,d0 / dbeq d1,…` with `d1 = 6`, so
**7 slots, of which the last is the default and its key word is dead** — the
idiom BRIEF.md documents. Ends exactly at `0x00A41A`, the next table.

| slot | key | target | writes |
|---:|---:|---|---|
| 0 | `0x21` | `0x004F84` | `sense > 0 ? 0x27 : 0x1F` |
| 1 | `0x23` | `0x004F84` | ditto |
| 2 | `0x4B` | `0x004F80` | `0x17` |
| 3 | `0x4D` | `0x004F80` | `0x17` |
| 4 | `0x51` | `0x004F7C` | `0x27` |
| 5 | `0x53` | `0x004F7C` | `0x27` |
| 6 | `0x21` **dead** | `0x004F8C` | default: `sense > 0 ? 0x17 : 0x1F` |

The word written is an **operand**, not raw data: `0x17` = `(a7)`,
`0x1F` = `(a7)+`, `0x27` = `-(a7)`. `emitcond` appends a stack operand to an
instruction that is already open. `cc1.c` had arms 2–5 the wrong way round and
claimed the default writes nothing; both are corrected inline there.

### 12.5 `addrmode()`'s two tables `[V]`

**`0x00A41A`, 6 × 6 = 36 bytes**, ends exactly at `0x00A43E`. `d1 = 5`, so 5
live keys + the dead default. Index = `flags & 0x38`, the 68000 **mode** field.

| key | mode | target | effect of a `*@` over it |
|---:|---|---|---|
| `0x00` | `Dn` | `0x0059EC` | fail |
| `0x08` | `An` | `0x005802` | `(An)`, or `d16(An)` if a displacement is pending |
| `0x10` | `(An)` | `0x0057E4` | unchanged, or `d16(An)` |
| `0x18` | `(An)+` | `0x0057DC` | succeeds only with no displacement |
| `0x20` | `-(An)` | `0x0057DC` | ditto |
| `0x00` **dead** | — | `0x00571A` | default: succeed unchanged |

**`0x00A43E`, 12 × 6 = 72 bytes**, ends exactly at `0x00A486`. `d1 = 0x0B`, so
11 live keys + the dead default (`key 0x0001`, target `0x0059EC` = fail).

| keys | target | arm |
|---|---|---|
| `1`, `2` | `0x005898` | a constant folds into the displacement (negated under a `-`) |
| `5` | `0x0058BC` | label + offset → sets the `0x4000` slot |
| `6` | `0x0058EA` | symbol + offset → sets the `0x8000` slot |
| `7` | `0x00592A` | a register → EA `(~i) & 0x0F`, and `savedregs \|= r_conflict` |
| `0x14`, `0x15` | `0x00581E` | `+`/`-`: recurse both children, flipping `neg` for `-`'s right |
| `0x32` | `0x005768` | `*@`: table `0x00A41A` above |
| `0x33` | `0x005720` | `&@`: EA becomes immediate (unless the `c` argument is set) |
| `0x3A`, `0x3B` | `0x005980` | `--@`/`@++` on a bare `An` → `-(An)` / `(An)+` |

### 12.6 `xform()`'s table at DATA `0x00A486` — 12 × 6 = 72 bytes `[V]`

`d1 = 0x0B`; 11 live keys + a dead duplicate (`key 0x0019`, target `0x005F38`,
the default). Ends **exactly** at `0x00A4CE`, where §1.6's commutativity table
begins — the tiling is what fixes the count.

| keys | target | arm |
|---|---|---|
| `0x19` `&` | `0x00639E` | **dead code**: both branches jump to the default |
| `0x1C` `0x1D` `<<` `>>` | `0x0063BE` | a constant shift > 8 splits into `(x << 8) << (n-8)` — the 68000 shifts by 1..8 only |
| `0x2A` `0x2B` `0x2C` `0x2D` | `0x00623A` | a signed 16-bit comparison with a widened `unsigned char` on either side becomes the unsigned form (`op + 4`) |
| `0x41` `0x42` Cast/Conv | `0x006376` | deleted when `basetype(src) == basetype(dst)` — i.e. a signedness-only conversion |
| `0x43` Field | `0x00627C` | `getfield()` unless the goal is 4 (lvalue) |
| `0x45` `=` | `0x0062A2` | chained assignment for effect, and the Blk store |

### 12.7 `halfsize[14]` at DATA `0x00A8DC` — correction to §3.3

§3.3 names this `typewords[]` and reads it as "size in 16-bit words … used as a
loop count while moving a value". The count and the values are right, but the
use is not. `genadr()` at `0x005484` runs

```c
half = halfsize[type];
for (i = n; i-- != 0; ) { if (ops[i] == 0xD2) offs += half; half >>= 1; }
```

so it is the **starting half-size for the macro interpreter's half-selection
bytes**: `0xD2` selects the LOW half and anything else the HIGH half, and the
amount halves at each nesting level, so two `0xD2`s on an F64 give byte offset
6. `genadr()`'s `op == 2` and `op == 3` arms then use `offs` directly to pick
the high or low word of a long (`0`/`2`) or the high or low long of a double
(`0`/`4`), which is what proves the reading.

For a **register** operand the same bytes walk `regtab[]`'s sub-register
columns instead (`0x0053FA`), and that decodes three previously unread bytes of
`regtab` (see §6): `+7` = the register holding the value's HIGH half, `+8` =
the LOW half. Every ordinary register has `+7 = 0xFF` ("no separate high half")
and `+8 = its own index`; only the fpac differs, with `+7 = 0x0F` (d0) and
`+8 = 0x0E` (d1). **So the floating accumulator is the register pair d0:d1.**

### 12.8 `typeinfo[]` is 14 entries, and column `+2` is the push size `[V]`

`0x00D1C8 + 14 × 10 = 0x00D254`, exactly where `swapcmp[]` begins (§4.1), so
the count is fixed by tiling. `outcall()` (`0x007072`) and `pushargs()`
(`0x007376`) both read **byte `+2`** as the number of bytes an argument of that
type occupies on the stack, which confirms §3.1's `t_pushsize`.

Two consequences worth stating:

* `typeinfo[6]` (F32) has `t_reg = 0xFF` and `t_rclass = 0x0000`: **no register
  in `regtab[]` can hold an F32.** That is why `promote()` (`0x004E78`) maps
  F32 → F64 and why `modxfun()` rewrites an F32 source type to F64 when
  building a `cvt` helper name.
* `t_rclass` (`+6`) is matched against `regtab[].r_hold1` (address registers,
  `0x16` = word|long|pointer classes) or `.r_hold2` (data registers, `0x17`;
  the fpac's is `0x08` = F64 only). Both allocators select the column by their
  register argument, not by the type.

### 12.9 MWC's floating-point format `[V]`

Not a table, but static data cc1 *generates*, and it is decoded exactly by
`ltodouble()` at `0x005D70` (the only integer→float converter in the pass):

```
byte 0 bit 7        sign
byte 0 bits 6..0    exponent, high 7 bits
byte 1 bit 7        exponent, low bit          -> 8-bit exponent
byte 1 bits 6..0 and bytes 2..7   fraction     -> 55 bits, hidden leading 1
value = 0.1fff… × 2^(exponent − 128)
```

This is **not IEEE 754** (which would be 1+11+52); it is the PDP-11 / VAX
D-float shape, 1+8+55, big-endian. The bias falls out of the constant `0xB8`
in the normalise loop: the integer is planted at bit 31 of the 64-bit buffer
and shifted up to bit 55, so `v == 1` takes 55 shifts and yields exponent
`184 − 55 = 129`, i.e. excess-128 with an exponent of 1. A `float` is the
first four bytes only (`doinit()`, `0x005B94`), giving 1 + 8 + 23.

### 12.10 The register-mask pair, and cc1's second allocator `[V]`

A full grep of `text2.asm` finds 24 references to `0x00D77E`/`0x00D780`.

`busymask` (`0x00D77E`) is the **live** set. It has a complete accessor trio,
all keyed on `regtab[r].r_conflict` (`+0x0A`):

```
0x002E08  isbusy(r)    -> busymask & regtab[r].r_conflict
0x002E30  markbusy(r)  -> busymask |= regtab[r].r_conflict
0x002E50  freereg(r)   -> busymask &= ~regtab[r].r_conflict
```

`busymask2` (`0x00D780`) is the **reserved** set and has no clear-one-bit
accessor anywhere in the binary. It is OR-ed at exactly two sites (`0x00417E`
and `0x0041FC`), each immediately after a successful `pickreg()`, zeroed
wholesale in `gen()` (`0x000766`) and per store in `trymatch()` (`0x00085C`),
and saved/restored as a pair with `busymask` at `0x003D30`/`0x003D40` and
`0x00460A`/`0x00469E`.

So: `busymask` holds registers a subtree really owns and can hand back;
`busymask2` holds registers a match *attempt* has claimed, released only by
rolling the whole pair back. Both allocators read the union.

**`allocreg()` at `0x007424`** is the reader of the pair inside this range, and
cc1's second allocator:

```c
if (kind == 0) return reg;                       /* do not allocate */
want = typeinfo[p->n_type].t_rclass;
busy = busymask | busymask2;
for (r = &regtab[16]; r >= &regtab[2]; r--) {    /* fpac, d0..d7, a0..a5 */
    if (busy & r->r_conflict) continue;
    if (reg == 19) { if (want & r->r_hold1) return r - regtab; continue; }
    if (want & r->r_hold2) return r - regtab;
}
return 0xFF;
```

`reg == 19` is "any address register" (`r_hold1`); anything else means a data
register or the fpac (`r_hold2`). Same table, bounds and direction as
`pickreg()` (`0x002E72`), but `pickreg` ORs an explicit `want` mask into the
busy set and consults `busymask2` only when its `kind != 2`; `allocreg` always
consults both.

### 12.11 Three operator numbers above `opname[]`, named `[V]`

`0x44`–`0x4B` had no names. Three now do, each from more than one site:

| op | name | evidence |
|---|---|---|
| `0x45` | **assignment `=`** | `mkblkmove()` builds one (`0x0064B4`); `xform()`'s `0x45` arm handles the Blk store and the chained assignment; `dofield()` masks its right operand like `\|=`; `getldown()` (§ `cc1.c`) handles op `0x45` and fatals on everything else |
| `0x48` | **argument list** | `doargs()` (`0x006594`) and `pushargs()` (`0x007248`) both recurse on it and nothing else builds one |
| `0x49` | **transparent wrapper** | `genadr()` (`0x0053CA`) and `addrmode()` (`0x0056EC`) both open with `while (op == 0x49) p = p->n_left;`; no other site mentions it |

### 12.12 Correction: the Field node's two bytes are WIDTH then OFFSET

`cc1.c` §19a labels the Field node's `+0x16` as the bit offset and `+0x17` as
the width. It is the other way round, proved twice:

* `dofield()` `0x006AB8`: `mask = (1 << p[0x16]) - 1; if (p[0x17]) mask <<= p[0x17];`
* `getfield()` `0x006C68`: `<< (width - (p[0x16] + p[0x17]))` then
  `>> (width - p[0x16])` — the classic two-shift sign extension.

Only `+0x16` can be the width in either expression.

### 12.13 The calling conventions `[V]`

Read out of `docall()` (`0x0064D0`), `doargs()` (`0x00657E`), `outcall()`
(`0x007002`) and `pushargs()` (`0x007232`). This is what the `-VALIEN` variant
bit (§8, `vflags[3] & 0x01`) actually selects.

| | native | alien |
|---|---|---|
| argument order | pushed **right to left** | pushed **left to right** |
| struct argument | copied onto the stack, `move -(a0),-(a7)` from its END | passed **by address** |
| struct return | the call returns a **pointer**; cc1 wraps it in `*@` when the value is wanted | 1–4 bytes come back in a register (`narrowblk`); larger falls back to the pointer form |
| the call | opcode `0x64` | opcode `0x74` |
| cleanup | **caller** pops, via `adjstack()` | **callee** pops; the result is popped with `move (a7)+,d0` |
| symbol name | as interned | **last character dropped** (`alienname()`, `0x00715E`) |

Room for an alien call's return value is reserved *before* the arguments are
pushed (`adjstack(-n)` at `0x007088`).

### 12.14 When cc1 calls a runtime helper `[V]`

The complete rule, from `xform()` `0x0060A8`–`0x006206`:

* 32-bit `*`, `/`, `%` → helper. (For `long * short-constant` the constant is
  first widened to a long in place.)
* 32-bit `*=`, `/=`, `%=` → **not** a helper: rewritten as `a = a op b` and
  re-simplified.
* float/double `+ - * / %` and their `op=` forms → helper.
* float/double ← non-float conversion → helper.
* a float/double operand in any comparison → helper.
* a float/double operand converted to a non-float → helper.

32-bit `+` and `-` are absent because the 68000 has `add.l`/`sub.l` — which is
why `rtname[]` (§5.3) holds exactly **six** names: `lrmul` `vrmul` `lrdiv`
`vrdiv` `lrrem` `vrrem`.

The name is built by `modxfun()` (`0x006698`) and completes §5.2/§5.3:

```
binary + - * / % and the ten comparisons
    typeletter[result]                    <'l'|'r'>  <suffix>
compound assignment += -= *= /= %=
    typeletter[result] typeletter[lhs]    <'l'|'r'>  <suffix>
Cast / Conversion
    typeletter[dest]   typeletter[src]    "cvt"
```

`suffix` is `opsuffix[]` or the literal `"cmp"`. The middle character —
undetermined until now — is decided by `memarg()` (`0x006966`): **`'l'` when
the right operand is a memory reference of the expected type, and is therefore
passed by address; `'r'` when it is passed by value.** So `lrmul` is `'l'`
(S32 result) + `'r'` (right operand by value) + `"mul"`, and `vrmul` its
unsigned twin — which is exactly what `rtname[]` contains. Three tables
agreeing is the strongest cross-check in this document.

### 12.15 Tag 6 is "reserve N bytes" `[V]`

`xform()`'s struct-return arm (`0x005F4C`) emits, once per function,

```
setseg(5); outlabel(lastsym); putbyte(6); putword(size);
```

for the buffer a by-value struct return is copied into. `translate()` forwards
a tag 6 unchanged as `{byte 6, word}`, so cc1 both reads and writes the same
shape, and this is the only site that constructs one from nothing — which fixes
its meaning.

### 12.16 The sparse-switch idiom, from the generator side `[V]`

`doswitch()` (`0x00502A`) picks one of three shapes:

* `ncase < 3` — a compare chain (`tst`/`cmp #v` then `beq`), then a jump to the
  default.
* `range > 0 && ncase * 3 >= range` — a dense jump table of `.long <label>`
  in segment 2, entered with `sub #lo / cmp #range / bhi default / asl #2 /
  movea.w d0,a0 / adda.l #tab,a0 / movea.l (a0),a0 / jmp (a0)`.
* otherwise — a **searched table of `{word value; long label}` pairs**:

```
      movea.l #tab,a0
      move.w  #ncase,d1
      bra     2f
1:    addq    #4,a0
2:    cmp.w   (a0)+,d0
      dbeq    d1,1b
      movea.l (a0),a0
      jmp     (a0)
```

and the table is written as `ncase` real entries **plus one sentinel whose
value word is `cases[0].value` again and whose target is the default label**
(`0x00537E`).

This is the exact idiom BRIEF.md warns about — "the last entry doubles as the
`default:` arm, its value word is dead, and in several tables the dead word is
a duplicate of an earlier key". Reading the generator explains *why* the
duplicate is chosen: entry 0 always matches that value first, so the sentinel's
key can never win, and the slot exists only so that a `dbeq` which falls off
the end still lands on a `{value, target}` pair whose target is the default.
**Every sparse switch in every MWC-compiled binary in this project has one more
slot than it has cases, and its last key is dead by construction.**

### 12.17 Two stubs, and one debug leftover `[V]`

Reached only through `bsr`, so they are in `funcmap.txt`, but they are the
clearest surviving evidence of conditional compilation in cc1:

| Address | Callers | Body |
|---|---|---|
| `0x0074B6` | 5, all in `matchtree` (`0x004082`, `0x00423E`, `0x0042C8`, `0x00434E`, `0x0043D8`) | full MWC prologue saving `d4-d7`, loads the third argument into `d7`, ignores it, **returns 1** |
| `0x0074D0` | 1 (`0x003E3E`) | **returns 0** |
| `0x004E5E` | 1 (`macro()`, `0x00230C`) | `printf("%08X", v)` — a debug print on the "no patp" path, whose `interr()` then discards the message text anyway (§9) |

`macro()`'s prologue also settles its signature: `0x0022F0`–`0x0022F4` reads
`n_patp` out of its argument, so `macro()` takes the **node**, not the rule.
`cc1.c` §4 declares `void macro(struct pat *tp)`; that is wrong.

### 12.18 Function inventory for `0x004E00`–`0x007B2A`

**73 `funcmap.txt` call targets + 1 pointer-reached routine = 74 functions.**

The pointer-reached one is **`commute()` at `0x006CD8`**, passed to `walk()` as
an immediate (`move.l #$6cd8,-(a7)` at `0x000940`) and never `bsr`-ed. It is
exactly the failure mode BRIEF.md warns about, and `funcmap.txt` hides it by
crediting `0x006B6A` with 580 bytes: that span is really `getfield()`
(`0x006B6A`, 366 bytes) followed by `commute()` (`0x006CD8`, 214 bytes).

The search for others was done two ways and both came back empty:

* every long in DATA that falls in this range was enumerated — 49 of them are
  not `funcmap` entries, and all 49 are **labels inside** `emitcond`,
  `addrmode`, `xform`, `commute`, `getrdown` and `tcpy`, i.e. arms of the jump
  tables at `0x00A3F0`, `0x00A41A`, `0x00A43E`, `0x00A486`, `0x00A4CE`,
  `0x00A546` and `0x00A592`, plus a handful of unaligned false positives;
* every `#$xxxx` immediate in TEXT that falls in this range was enumerated —
  only two, `0x603C` (an operand flags word in `putinitval`) and `0x6CD8`
  itself.

`funcmap`'s sizes hide two more functions the same way: `error` (`0x0077E4`) is
credited with 104 bytes, but `warning` (`0x007808`) and `strict` (`0x00782A`)
live inside that span and are **never called anywhere in the binary** — cc1
issues no warnings and no strict diagnostics in this build.

All 74 now have bodies in `cc1.c` or are explicitly accounted for. The only
partial body is `xform()` (`0x005E86`, 1426 bytes): its dispatch, all six arms,
the leaf rewrite, the struct-return tail and the complete runtime-call rule are
`[V]`; a few guard expressions in the `needcall` cascade are transcribed as read
rather than independently re-derived.
