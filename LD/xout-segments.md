# The six segments of `x.out`, and where they go in a GEMDOS PRG

Companion to `xout-format.md`. Answers four questions about segment semantics,
with the evidence for each. Two of the answers come from **vendor source
shipped on the distribution disk**, which beats any inference from a binary.

---

## 1. What the six segments are

They are the first six of **nine**, named by LD.PRG's own segment-name table
(a NULL-terminated `char *[]` of exactly nine at DATA 0x005F84). Your SIZE
field order maps straight onto them:

| SIZE field | header | # | name | meaning |
|---|---|---|---|---|
| 1 | +0x08 | 0 | **SHRI** | **sh**a**r**ed **i**nstruction — pure text |
| 2 | +0x0C | 1 | **PRVI** | **pr**i**v**ate **i**nstruction |
| 3 | +0x10 | 2 | **BSSI** | uninitialised instruction space |
| 4 | +0x14 | 3 | **SHRD** | **sh**a**r**ed **d**ata — *read-only* data |
| 5 | +0x18 | 4 | **PRVD** | private data — writable initialised data |
| 6 | +0x1C | 5 | **BSSD** | uninitialised data |
| — | +0x20 | 6 | DEBUG | file-resident |
| — | +0x24 | 7 | SYM | symbol table |
| — | +0x28 | 8 | REL | relocations |

The scheme is `{shared, private, bss} × {instruction, data}` — the classic
PDP-11 **separate I&D with shareable pure text** model, which is where this
toolchain comes from. "Shared" means shareable between processes: pure code in
SHRI, read-only data in SHRD. Neither concept exists on the ST, which is why
they collapse on load.

Your empirical mapping was exactly right: seg2 = PRVI, seg3 = BSSI (zero, as it
almost always is), seg4 = SHRD.

AS.PRG's eight assembler directives line up against 0..7 as
`.shri .prvi .bssi .shrd .prvd .bssd .strn .symt` — the two tools agree on
every position.

## 2. Where seg2 and seg4 belong — and seg4 is **not** text

**Instruction segments fold into TEXT.** SHRI, PRVI and BSSI are all code
space, so seg2 (PRVI) goes where you assumed.

**SHRD does not.** It is read-only *data*, and the evidence is a shipped
MWC-built PRG on the same disks:

```
ME.TOS   GEMDOS 0x601a   TEXT 32756 (0x7FF4)   DATA 3598   BSS 1478
```

and its nine compiler switch/dispatch tables begin at **0x007FF4** — i.e. at
the very first byte of DATA — with every string literal *after* them. So in a
real linked artefact from this toolchain, SHRD is placed at the **head of
DATA**, and PRVD follows it.

That is the same content class you found in your seg4: anonymous
`(key, target)` dispatch pairs and address tables, with no symbols. In ME they
are the first thing in DATA, not the last thing in text.

> **This cannot crash you, but it does move your numbers.** GEMDOS loads TEXT
> and DATA contiguously and applies one delta to the whole image, so folding
> SHRD into text rather than data changes no address and breaks nothing at run
> time. What it changes is the *declared* text and data sizes — which is
> precisely the measurement you withdrew. Recompute the like-for-like split as
> **TEXT = SHRI + PRVI**, **DATA = SHRD + PRVD**, **BSS = BSSD** before
> concluding anything about the gap.
>
> If the shipped program genuinely has its jump tables inside text, that is a
> real difference in how it was built, not a conversion choice — see §4.

## 3. Why `crystal`/`i_ptr`/`i_ptr2` are a separate segment

**Not a `-r` artefact.** PRVI is an inherent segment class, and in this case it
is hand-declared. `disk2/CRYSTAL.S`, shipped in source on the distribution
disk:

```
     6      .globl  crystal_
     7      .globl  ctrl_cn_
     9      .prvi                    <-- line 9
    13  crystal_:
    22      .prvd
    24  ctrl_cn_:                    /  Application Manager
```

The file puts `crystal_` in `.prvi` and then switches to `.prvd` for
`ctrl_cn_`. So `crystal` is in PRVI because its author wrote `.prvi`, and
`nm` types it PI for that reason and no other. Changing the link will not move
it; only editing the assembler source would.

Your `i_ptr`/`i_ptr2` are not in any shipped source file, but they sit in the
same segment as `crystal_` and are described the same way, so the same
explanation is the likely one: hand-written assembler choosing its own section.

## 4. Does seg4 come from the linker or the compiler? — **the compiler**

LD does not gather tables. The compiler assigns them, in two steps:

**cc0** picks a compiler-internal segment per object. For a block-scope
`static` it is data (4), bss (5), or **pure (2) if `readonly`** — the MWC
`readonly` keyword, one of this compiler's three non-standard extensions
alongside `entry` and `alien`.

**cc2** then maps compiler segments to object segments through `segcode`
(DATA 0x007806, 6 bytes, `00 00 03 00 04 05`):

| compiler segment | → object segment |
|---|---|
| 0 code | 0 SHRI |
| 1 link | 0 SHRI |
| **2 pure** | **3 SHRD** |
| 3 string | **3 or 4** — see below |
| 4 data | 4 PRVD |
| 5 bss | 5 BSSD |

So anything the compiler considers *pure* — `readonly` objects and the
anonymous switch/dispatch tables — is emitted into **SHRD** by cc2, before LD
ever sees it.

### Two routes into SHRD, and a one-line test for which

The distinction matters and is easy to collapse:

| route | symbols? |
|---|---|
| named data via the `readonly` keyword | **yes** — `0x13` (`S_EXT \| SEG_SHRD`) |
| compiler-emitted switch / jump tables | **no** — anonymous by construction |

**So count the `0x13` symbols.** A SHRD segment with `0x13` symbols came from
`readonly` declarations; one with none is compiler tables. That is a check
rather than an inference, and it costs one pass over the symbol table.

> **A caution against the mistake I made.** A live test under emulation
> confirms the first route exists — `readonly int t[4] = {...}` really does
> emit `.shrd`. It does **not** follow that a given image's SHRD arrived that
> way. Told that a program had 1158 bytes of SHRD, I predicted it would carry
> `0x13` symbols; it carries **zero**, because its SHRD is entirely
> compiler-emitted tables and its source never uses `readonly`. The paragraph
> above already said both routes existed — the prediction contradicted this
> very file. Demonstrating that a mechanism *can* produce something is not
> evidence that it *did*.

### There is a flag, and it moves a segment

`segcode[3]` is **patched at run time** by cc2 at 0x003926:

```
    segcode[3] = (vflags1 & 0x01) ? 3 : 4;
```

and the same variant bit "puts area 3 with area 2 instead of with area 4".
So the compiler's **string** segment goes to SHRD or PRVD depending on one
variant bit — read-only strings versus writable ones.

That is a genuine build-time switch that relocates a whole segment, which is
the shape of thing you were hoping for in your question 4. Two cautions before
you spend the 1.2 KB on it:

* It moves compiler segment **3 (string)**, not segment 2 (pure). The pure
  segment — which is where the dispatch tables are — maps to SHRD
  unconditionally in the static table.
* It moves content between **SHRD and PRVD**, i.e. between two *data*
  segments. It does not put anything into text.

So this flag can change your data-side split but is unlikely on its own to
explain jump tables living inside the shipped program's text. If the original
build really did inline them into text, look for a different mechanism —
plausibly the tables being emitted by hand-written assembler, or a different
compiler variant string altogether. The variant encoding is documented in
`CC2/pass-scheduler.md`.

---

## Confidence

`[V]` throughout for the segment names, the header field positions, `segcode`
and its run-time patch, and the CRYSTAL.S declarations. The ME.TOS boundary
observation is arithmetic on a shipped file and is checkable in one line.

§2's conclusion — that SHRD belongs in DATA — was originally an inference from
ME.TOS's layout. **It has since been confirmed by the vendor's own converter.**

`GEMFIX.PRG` is the official `l.out` → GEMDOS PRG step (the driver runs it as
its last action). Feeding it a real `l.out` under emulation:

```
l.out segments          SHRI 10380  PRVI 0  BSSI 0  SHRD 138
                        PRVD 612    BSSD 332  DEBUG 0
GEMFIX output PRG       TEXT 10380  DATA 750  BSS 332
```

| candidate folding | value | verdict |
|---|---|---|
| TEXT = SHRI + PRVI | 10380 | **matches** |
| TEXT = SHRI + PRVI + SHRD | 10518 | no |
| DATA = SHRD + PRVD | 750 | **matches** |
| DATA = PRVD alone | 612 | no |
| BSS = BSSD | 332 | **matches** |

### Where PRVI lands, from a shipped game

The GEMFIX run above had **PRVI = 0**, so it confirmed the folding rule without
exercising a non-zero private-instruction segment. That case was closed
separately, and statically, using the **shipped artefact as an oracle**:

If PRVI is appended to SHRI at the end of TEXT, then a 32-byte PRVI in a
reconstruction should *be* the last 32 bytes of the original program's text.
Compared against a commercial game built with this toolchain:

* **28 of 32 bytes identical**
* the 4 that differ are the operands of two `move.l 4(sp),<abs>.l`
  instructions, both differing by **the same constant** — exactly the distance
  between the two builds' data — and both sites appear in the reconstruction's
  own relocation table, so they are relocated addresses by construction

Every opcode byte matches. **PRVI is appended at the end of TEXT**, with no
padding, alignment gap or reordering — and no room for any, since
`SHRI + PRVI` lands exactly on the original's text end.

The technique generalises: **a shipped binary from the same toolchain is an
oracle for layout questions**, and relocated pointers are identifiable because
they differ by a single uniform delta while opcodes do not differ at all.

So **TEXT = SHRI + PRVI, DATA = SHRD + PRVD, BSS = BSSD**, decided by the
1986 tool rather than argued from content. Also worth noting: a manual
`cc -c` ×2 → `ld -X -d -r` → `gemfix` reproduces the driver's `cc -f -o`
**byte for byte** (14,373 bytes), and the resulting binary runs correctly,
including its floating-point path.
