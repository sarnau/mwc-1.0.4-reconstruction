# make optimises nothing — but its rebuild rule is a timestamp contract

Read out of `MAKE.PRG`. The eleventh and last binary in the series.

`make` transforms no code. It decides *whether to run a command*, and that
decision is a strict timestamp comparison with two edges worth knowing —
this is the second timestamp contract in the toolchain, alongside `ld`'s
150-second `ranlib` window (`AR/optimizations.md`).

## The rebuild decision — `make()`, 0x001028, strictly greater

    if (dp->d_np->n_time > np->n_time) { didsomething++; ... }

**Strictly greater.** Equal timestamps mean *up to date*. With
second-granularity `st_mtime`, a prerequisite and target written inside the
same second do **not** trigger a rebuild — which is exactly what a fast
compile, a file copy, or an unpacked distribution produces. The same class of
failure as `ld`'s `outdated ranlib`, from the opposite direction: there,
moved timestamps cause needless work; here, identical timestamps cause
*skipped* work.

Two more edges:

- **Non-existence counts as out of date** even when no prerequisite is
  newer, via `exists()` after the loop.
- **`$?`** is the space-separated list of prerequisites that were newer,
  accumulated into `changed` as the loop runs.

`::` targets take a separate path: `implicit()` first, then each dependency
line whose prerequisite is newer runs its own action.

## `modtime` — 0x000AFC — and a second sighting of middle-endian

    if (stat succeeds)                 return sbuf.st_mtime;
    else if (name is "lib.a(member)")  return mw_swapl(ah.ar_date);

`st_mtime` is at offset 22 and is **the only field of `stat` make reads**.
For the archive-member syntax it opens the archive and returns the member
header's `ar_date` — stored in **PDP-11 long order** and byte-swapped on the
way in.

So the middle-endian convention (GUIDE section 2a) surfaces in `make` too,
which is a useful confirmation that it belongs to the *file formats* and not
to any one program.

## A dependency cycle terminates silently

`make()` sets the visit flag **before** recursing:

    if (np->n_flag == 3) return;
    oldflag = np->n_flag;  np->n_flag = 3;
    for (dp = np->n_dep; dp; dp = dp->d_next) make(dp->d_np);

so a cycle re-enters, sees flag 3, and returns. **There is no circularity
diagnostic anywhere in the binary** — a circular dependency is not an error,
it is silently pruned. Worth knowing before you trust a makefile this `make`
accepted.

The graph itself is a single **unsorted linked list** of `struct name`, and
the walk is plain depth-first with no ordering or memoisation beyond that
flag.

## The built-in rules are EXTERNAL FILES

This is the most reconstruction-relevant fact about `make`: its default
macros and suffix rules are **not compiled in**. They live in
`C:\lib\mmacros` and `C:\lib\mactions`, read at startup, and `-r`
(`rflag`) suppresses them.

So a makefile that works depends on two files outside itself, and reading
`MAKE.PRG` will never tell you what the default rules *are* — only that it
loads them. If you are reproducing a 1986 build, those two files are part of
the input.

## The makefile search is on `$PATH`, not `$LIBPATH`

`pathread("makefile", "Makefile", NULL)` (0x000A98) walks a NULL-terminated
varargs list and searches **`$PATH`** — whose default `",\bin,\usr\bin"`
begins with an *empty* element, i.e. the current directory. If nothing is
found it calls `doread` on the **first** candidate anyway, which is why the
diagnostic always reads `can't open makefile` even when you meant `Makefile`.

Searching `$PATH` for a makefile is unusual enough to be worth stating: a
`makefile` sitting in `\bin` will be picked up from any directory.

## Everything runs through `msh`

Every command line ends up in `system()`, i.e. in `msh.prg`. `make` does no
command parsing of its own — no built-ins, no shell emulation. The flags are
`-i -s -r -n -t -q -p -d -e` (BSS 0x004D64..0x004D74); `-q` exits 2 if the
target is out of date, `-n` prints without running, `-e` lets the
environment override the makefile.

## Provenance: a third source tree

    /u/68k/src/make/make   1986/5/7 18:46

The compiler passes stamp `/usr/src/c/m68000/st/...`, `ld` and `ar` stamp
`/usr/src/cmd/...`, and `make` stamps `/u/68k/src/`. Three trees across
eleven binaries — see the codegen notes at the foot of `make.c` for what
that does and does not license you to conclude.
