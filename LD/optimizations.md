# ld performs no optimisation — but it makes four decisions worth knowing

Read out of `LD.PRG`. Part of the optimisation series.

**No dead-code elimination, no section garbage collection, no branch
relaxation, no identical-code folding, no reordering.** `ld` concatenates
areas, resolves references, and writes. All 53 of the linker's own functions
have real bodies in `ld.c` and none rewrites an instruction.

What it *does* decide is worth documenting, because three of the four are
visible in the output and one of them produces bytes that look like a section
and are not.

## 1. It pre-grows the output, and over-estimates

`main()` sums every area's length and grows `l.out` to that size **before
pass 2 runs**:

    size = filesize(area);
    ofp  = mkoutput(size);      /* fextend_() grows l.out to `size' */

At that moment `area[SEG_REL].a_len` counts every external relocation record
at its full **7 bytes**. Pass 2 resolves those references and rewrites each
as a **5-byte** segment-relative record, decrementing the declared size as it
goes (0x001DC0).

So the file is grown for 7-byte records and written with 5-byte ones, and
**nothing overwrites the excess**. The trailing bytes are `fextend_()`'s
uninitialised 512-byte stack buffer — mostly zero with runs of
plausible-looking big-endian longs, which is LD's own stack residue and not
data.

**The excess is exactly 2 bytes per resolved external reference.** The header
is *right* (`a_len` was decremented in step), the file is simply longer than
the header describes, and the slack is a free parity check: it is always
even, and half of it is the number of externals the link resolved. Unlinked
objects do not have it. Full account in `xout-format.md` §10.

## 2. Commons are allocated only under `-d`

A **common** is a symbol of type `T_UNDEF` that carries its size in
`s_value`. `-r -d` emits relocations *and* allocates commons; `-r` alone
leaves them unallocated. Class 7 in a relocation record is **`external`**,
not "bss/common" — a common is an external until the linker allocates it.

## 3. Archive member selection — and why a common never pulls one

A member is pulled only if it defines a symbol that is currently undefined
**with `s_value == 0`**. Since a common has `T_UNDEF` with a *non-zero*
value, **a common never pulls a member.** Treating commons as pull-triggers
is the natural wrong guess and it over-predicts which members a link
contains.

`armember()` stops at the first match (`return 1`), so each member is pulled
at most once per scan, and a symbol already satisfied by an earlier object is
never pulled again. Two paths:

- **ranlib path**, taken when the first member is `ranlib.sym` *and* its date
  is within **150 seconds** of the archive's mtime. Each 20-byte entry is a
  name plus an offset measured from the **end** of the `ranlib.sym` member,
  so the true file offset is `swabl(ran_off) + 2 + 28 + sizeof(ranlib.sym)`.
- **sequential path** otherwise: scan every member, and repeat the whole scan
  as long as a pass pulled something and symbols are still undefined.

If the date test fails, `ld` warns `outdated ranlib` and falls back to the
sequential scan. **That warning means "your file timestamps moved", not
"your archive is corrupt"** — copying a library resets mtimes and produces it
immediately. See `xout-format.md` §11.

## 4. Stripping is a flag, not an analysis

`-s`, `-x` and `-X` (0x002B4C, 0x002BA0, 0x002B96) drop symbols by class.
Nothing is *computed* about what is needed; the flags select what is written.
