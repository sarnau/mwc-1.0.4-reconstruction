# Reconciling the shipped vendor source against the reconstructions

The distribution disks carry **29 files of Mark Williams source and headers**
plus **five archives**. They are ground truth in plain text. This file is the
result of checking every reconstruction claim that a shipped file can settle.

**Summary: the reconstructions held up.** Nine claims confirmed exactly, four
open questions closed, one bug upgraded from "observation" to confirmed, one
apparent conflict shown to be no conflict, and one claim the headers cannot
settle either way. No reconstruction claim was contradicted.

The uncomfortable part is that several of these were derived at length from
disassembly when the answer shipped in the box. See "Method" at the end.

---

## 1. Confirmed exactly

| Claim | Where it was derived | What the vendor file says |
|---|---|---|
| `FILE` is **26 bytes** | AR.PRG disassembly | `STDIO.H`: `*_cp,*_dp,*_bp` (12) + `_cc` (2) + `(*_gt)(),(*_pt)()` (8) + `_ff`,`_fd` (2) + `_uc` (2) = **26** |
| error flag at **FILE+0x16**, tested with mask **0x80** | AR.PRG, 0x00144A / 0x0011C8 | `_ff` is at offset **22 = 0x16**; `_FERR` is **0200 = 0x80** |
| `struct stat` is the **v7 30-byte** one | AR.PRG | `STAT.H`: 2+2+2+2+2+2+2+4+4+4+4 = **30** |
| object machine word **10 = 68000** | LD.PRG header read | `MTYPE.H`: `#define M_68000 10` |
| LD dispatches machines **1..10** | LD.PRG bound `subq #1 / cmp 9` | `MTYPE.H` defines exactly M_PDP11=1 … M_68000=10 |
| DB's `faultname[]` index **is the 68000 vector number** | DB.PRG 0x001C50 | `SIGNAL.H`: SIGBUS=2, SIGADDR=3, SIGILL=4, SIGDIV=5, SIGCHK=6, SIGOVF=7, SIGPRIV=8, SIGTRAC=9, SIGLINA=10, SIGLINF=11 — **10 for 10** |
| DB's faults 35–43 (Hangup, Interrupt, Quit, Alarm, Terminated, Restart, Bad argument, Pipe broken, Killed) | DB.PRG string table | `SIGNAL.H` SIGHUP..SIGKILL = SIGT3..SIGT11 = 35..43 — **9 for 9**, under the header comment *"coherent/v7 assignments"* |
| DB's fault bound `cmpi.w #$30` (48) | DB.PRG 0x001C50 | `SIGNAL.H`: `#define NSIG 48`. **The binary's magic number is the header's constant.** |
| `int` is 16 bits | the whole ABI analysis | `STDIO.H`: `#define wdleng() (16)` |

## 2. Open questions the headers closed

**The scratch-register set.** `disk1/SETRTE.S` — vendor assembly — saves
exactly `a0, a1, a2, d0, d1, d2` around an exception handler, calling them
"**the unsafe registers**" in its header comment and "garbaged registers" at
the restore. This settles `d2`, which had been downgraded when the ME
ground-truth application turned out never to use it. Both facts stand:
**d2 is architecturally scratch but is never allocated by this code
generator.**

**The byte-swapping machinery has a name.** `CANON.H` declares `_canw()` and
`_canl()` with macros `canshort/canint/canlong/canvaddr/cansize/candaddr/
cantime/candev/canino`. The functions this project called `swabl`/`swapl`
across cc2, AS, LD and AR are the vendor's **canonicalisation** layer, and
`LIBC.A` contains `canon.o`. "Canonical" is the PDP-11 order; every port bolts
`_canw`/`_canl` on at the I/O boundary.

**crt0's `a5` offsets.** `BASEPAGE.H` decodes them directly: `CRTS0.S`'s
`adda.l 28(a5),a0` is `p_blen` at 0x1C (bss length — matching its own comment
"+ size of bss"), and `movea.l 44(a5),a2` is `p_env` at 0x2C.

**`main` has a fourth parameter.** Both `CRTS0.S` and `CRTSG.S` push
**basepage, envp, argv, argc** = 14 bytes and pop only 10. In the GEM variant
`CRTSG.S`, argc/argv/envp are all pushed as **zero**, so the basepage is the
only meaningful argument — which makes it clearly deliberate rather than
residue. Note that none of this says what any given `main` *declares*: K&R
callers push and callees ignore the surplus.

## 3. A bug upgraded from observation to confirmed

AR.PRG's `mkhdr()` (0x000F96) writes `stat+8` to `hdr+20` and `stat+10` to
`hdr+18`, while `ar tv` prints `hdr+18` first. `STAT.H` gives the canonical
order — `st_uid` at +8, `st_gid` at +10 — so the write path really does invert
uid and gid relative to the display path. Still unobservable on the ST, where
GEMDOS leaves both zero.

## 4. No conflict, but easy to conflate

**AS.PRG's `ctype[]` is not libc's `_ctype[]`.** They share a name and nothing
else:

| | libc `_ctype[]` (`CTYPE.H`) | AS's `ctype[]` (DATA 0x00648C) |
|---|---|---|
| indexing | `_ctype[(c)+1]` — EOF lives at index 0 | `ctype[c]`, raw character |
| entries | 129 | 128 |
| values | bit flags `_U 01, _L 02, _D 010, _S 020, _P 040, _C 0100, _X 0200` | small ints: 0 digit, 1 operator, 2 punct, 3 control, 4 space, −1 identifier |

Both readings are correct for their own table. Do not "fix" one against the
other.

## 5. What the headers do NOT settle

**The float ABI — not from the headers, but the headers pointed at the answer.**
`MATH.H` gives format constants (`L2I 127.0`, `L10P 17`) and prototypes, but
says nothing about registers. What settled it was `LIBC.A`: its float modules
carry their **original names**, so `dadd`, `dl`/`dr`, `llmul`/`lrmul` and
`dfpack`/`fdpack` could be read directly. **[`FLOAT-ABI.md`](FLOAT-ABI.md)**
has the result — d0:d1 confirmed as the return pair, operands by pointer in
a0/a1, and the format identified as PDP-11 `D_floating` rather than IEEE.
`L2I 127.0` reads as a clue in hindsight: an 8-bit exponent, not IEEE double's
eleven.

**One place the binary is ahead of the header.** LD.PRG knows machine 11,
NS16000, and prints "not yet" for it. `MTYPE.H` stops at 10. The shipped
header is behind the shipped linker.

---

## 6. New capability: name the libc in any MWC binary

Every MWC `.PRG` statically links objects out of `disk1/LIBC.A` — **176
members, 258 symbols** — and the archive is still on the disk. So the libc half
of a stripped binary need not be reverse-engineered at all. `scripts/libcmatch.py`
matches it.

The obstacle is link-time relocation, and the reconstructed relocation format
removes it: compute which byte spans were patched and ignore them. That raises
the hit rate from ~8 exact matches per binary to ~50 — **which is itself the
strongest available check on the relocation record**, because a wrong record
size or class test would put the masks on the wrong bytes and the matches would
not appear at all. 171 of 175 relocation streams parse cleanly.

Results, with each binary's libc boundary as derived earlier by call-graph
reasoning:

| binary | libc boundary | objects named | below the boundary |
|---|---|---|---|
| CPP | 0x002668 | 44 | 0 |
| CC0 | 0x007DA8 | 44 | 0 |
| AS  | 0x003DD8 | 44 | 0 |
| LD  | 0x00311C | 54 | 0 |
| AR  | 0x001DA2 | 55 | 0 |
| DB  | 0x005638 | 54 | 0 |
| ME  | 0x005E96 | 42 | 0 |

**Every named object in every binary lands above that binary's boundary**, and
the boundaries were derived independently. That is a clean mutual validation of
seven separate analyses and of the object format at once.

### The false positive, because it will happen to you

At a lower threshold, `getc.o` matched inside DB.PRG's *own* code at 0x000240.

> **Closed, and the diagnosis was right.** DB.PRG has since been transcribed,
> and 0x000240 really is a **20-byte one-argument forwarding wrapper** —
> `link a6,#0 / move.l 8(a6),-(a7) / jsr $1ea / addq #4,a7 / unlk / rts` —
> which is `getc.o`'s shape byte for byte. It is DB's own, it is uncalled, and
> it is not `getc`. So the matcher was not confused about the *shape*; there
> simply is not enough shape there to identify anything once the call target
> is masked. That is what `--min-bytes` is for, and 24 was the right cut.
It is 20 bytes — `link a6,#0 / move.l 8(a6),-(a7) / jsr <relocated> / addq #4,a7
/ unlk / rts`, i.e. `getc(fp){return fgetc(fp);}` — and once the call target is
masked, what remains matches **any** one-argument forwarding wrapper. Hence
`--min-bytes` (default 24): an object must retain that many distinguishing
bytes to be reported. Masked matching is only as good as what survives the
mask, and short wrappers survive it badly.

---

## 7. Method: read the box before reading the binary

Two of the confirmations above (`FILE`, `struct stat`) were reached by careful
disassembly of AR.PRG and were exactly right — and entirely unnecessary. The
lesson is not that the analysis was bad; it is that **the cheap source of truth
was never checked first.**

Use the binaries for what the headers cannot tell you: code generation,
optimisation, table layouts, the intermediate format, the object format's
*writer* side. Do not use them for interface facts that shipped in a header.

Inventory, so the next person can check first:

* **Layout and interface**: `STDIO.H` `STAT.H` `TYPES.H` `SETJMP.H`
  (`jmp_buf` = `long[3]`) `BASEPAGE.H` `TIMEB.H` `TIME.H` `MATH.H` `ASSERT.H`
* **Numbering**: `ERRNO.H` (GEMDOS codes as **longs**; two entries commented
  "ala Coherent") `SIGNAL.H` (`NSIG` 48) `MTYPE.H` (machine numbers)
* **Mechanism**: `CANON.H` (byte order) `CTYPE.H` `SETRTE.S` (scratch set)
* **Startup**: `CRTS0.S` `CRTSG.S` (GEM variant) `CRYSTAL.S` (AES entry)
* **Bindings**: `OSBIND.H` `GEMDEFS.H` `VDIBIND.H` `AESBIND.H` `OBDEFS.H` `LINEA.H`
* **Archives**: `LIBC.A` `LIBM.A` `LIBAES.A` `LIBVDI.A` `ME.A`, and the
  objects `CRTS0.O` / `CRTSG.O` — which are `CRTS0.S` / `CRTSG.S` compiled,
  i.e. a **source/object pair** for testing any object-format decoder.
