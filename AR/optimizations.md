# ar performs no optimisation

Read out of `AR.PRG`. Last of the series.

`ar` is an archiver: it copies members in and out of a file. It does not
inspect, rewrite or reorder code, and it does not optimise anything. All 34
of its own functions have real bodies in `ar.c`.

It is in this series for one reason: **it maintains the symbol directory that
decides how fast `ld` can link, and the contract between the two has a
timestamp in it that bites in practice.**

## The one thing it computes: the `ranlib.sym` directory

    struct ranlib {
        char ran_name[8];   /* the symbol */
        long ran_off;       /* offset, RELATIVE to the END of ranlib.sym */
    };

The directory is the archive's **first member**, with `ar_name` =
`"ranlib.sym"`. `ar` builds it into a scratch file of that name in the
current directory while copying members, then writes the final archive as
`ARMAG`, the `ranlib.sym` member, then the copied members.

`ran_off` being relative to the *end* of `ranlib.sym` is the detail worth
having: the base a reader must add is

    2 (ARMAG) + 28 (ranlib.sym's own header) + ranlib.sym's ar_size

established from both ends in `ar-tables.md`.

## The timestamp contract with ld

`ld` uses the directory **only** if `ranlib.sym` is the first member *and*
its date is within **150 seconds** of the archive's mtime — the test is in
`ldfile`, LD 0x000A8A; see `LD/optimizations.md` §3. Otherwise it warns `outdated ranlib`
and scans every member sequentially instead — correct, just slower.

**So `ar`'s output can be perfectly valid and still be rejected as an index.**
Any operation that moves the archive's mtime without rebuilding the directory
— copying the file, restoring it from an archive, unpacking a distribution —
produces that warning. It is a staleness heuristic, not an integrity check.

This is exactly what the emulation harness saw on its first live compile:

    Ld: file \lib\libc.a: outdated ranlib

caused by nothing worse than a host file copy resetting mtimes.

## Provenance note

`ar`'s build stamp is `/usr/src/cmd/ar 1986/5/8 0:13` and `ld`'s is
`/usr/src/cmd/nld/` — the **Coherent command tree**, not
`/usr/src/c/m68000/st/...` where every compiler pass lives. The archiver and
the linker came from Coherent; the compiler passes were built for the ST.
That is why the archive format is Coherent's (magic 0177535, 14-character
member names) rather than anything Atari.
