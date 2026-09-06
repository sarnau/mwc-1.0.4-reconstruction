/*
 * make.c - reconstruction of MAKE.PRG, the `make' utility shipped with
 *          Mark Williams C 1.0.4 for the Atari ST (1986).
 *
 * Reconstructed by disassembly analysis.  The binary carries no symbol
 * table, so every identifier in this file is ours.
 *
 * ---------------------------------------------------------------------------
 * Binary
 * ---------------------------------------------------------------------------
 *   MAKE.PRG, GEMDOS 0x601A executable, 20,792 bytes on disk
 *   TEXT   0x004556 = 17,750 bytes   0x000000 .. 0x004556
 *   DATA   0x00080E =  2,062 bytes   0x004556 .. 0x004D64
 *   BSS    0x000A36 =  2,614 bytes   0x004D64 .. 0x00579A
 *   5,426 instructions.  funcmap.txt lists 112 entries (111 call targets
 *   plus crt0 at 0); one further function, sprintf at 0x002286, is present
 *   in TEXT but never called, so 113 functions in all.
 *   File offset = 28 + address; TEXT is based at 0 throughout, as in
 *   text2.asm.
 *
 *   Build stamp, DATA 0x0046B4 (obfuscated head/tail stripped):
 *       /u/68k/src/make/make   1986/5/7 18:46
 *   A THIRD source tree: the compiler passes stamp /usr/src/c/m68000/st/...
 *   and the linker/archiver stamp /usr/src/cmd/..., but make comes from
 *   /u/68k/src.  See the codegen notes at the foot of this file for what
 *   that does and does not tell us.
 *
 * ---------------------------------------------------------------------------
 * What is reconstructed
 * ---------------------------------------------------------------------------
 *   make's own code is 0x000110 .. 0x001C68 (7,000 bytes, 35 functions).
 *   ALL 35 have real bodies below and every one was read instruction by
 *   instruction.  crt0 (0x000000 .. 0x000110) is paraphrased, not
 *   transcribed.  The bundled libc is 0x001C68 .. 0x004556 (10,478 bytes,
 *   76 call targets) and is only declared - see "What is not reconstructed"
 *   at the foot of this file, and make-tables.md.
 *
 *   The libc boundary at 0x001C68 is sharp and was established two ways:
 *   no function at or above it references any make-domain string, and the
 *   call graph has no edge from above it into 0x000110..0x001C68.
 *
 * Confidence marking (per the project brief)
 *   [V] read instruction by instruction
 *   [S] layout and control flow verified, code paraphrased
 *   [I] identified from strings/call graph, body NOT transcribed
 *
 *   Every function below with a body is [V].  crt0 is [S].  Everything in
 *   the "not reconstructed" list is [I] unless its entry says otherwise.
 *
 * ---------------------------------------------------------------------------
 * Types
 * ---------------------------------------------------------------------------
 *   Mark Williams C on the ST is a 16-bit-int compiler: `int' is 2 bytes,
 *   `long' and pointers are 4.  Every quantity the original declares `int'
 *   is spelled `short' here so the widths stay visible.
 *
 * ---------------------------------------------------------------------------
 * How make behaves, in one paragraph
 * ---------------------------------------------------------------------------
 *   One shared lexer, getch(), reads the makefile a character at a time
 *   through a 2048-byte pushback stack; it strips comments, folds
 *   backslash-newline to a blank, distinguishes "newline" (0x80) from
 *   "newline that starts an action line" ('\n'), and expands $(NAME) by
 *   pushing the macro's value back onto that same stack.  A flag,
 *   `noexpand', turns that expansion off while a macro VALUE or an ACTION
 *   is being read, so both are stored raw and expanded at use time by a
 *   separate recursive expand().  The parser is a flat loop over one
 *   logical line with two 7-entry sparse dispatch tables (DATA 0x004580
 *   for the token separator, 0x004556 for the one after the dependency
 *   list).  The graph is a single unsorted linked list of `struct name';
 *   make() is depth-first with the visit flag stored in the node, compares
 *   only long timestamps from stat() (or from an archive member header),
 *   and every command line ends up in system(), i.e. in msh.prg.
 * ---------------------------------------------------------------------------
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ===========================================================================
 * Bundled libc.  Declarations only.  Names that collide with the host's
 * are given an mw_ prefix; the address comment is the TEXT address in
 * MAKE.PRG.  Standard-named routines come from the headers above and are
 * cross-referenced in the "not reconstructed" list.
 *
 *   0x001C68 getenv     0x001CB4 index      0x001E84 malloc    0x001E9C free
 *   0x0020D0 realloc    0x0020EC rindex     0x002120 strcmp    0x002158 strlen
 *   0x00217A strncpy    0x0021B2 system     0x002254 printf    0x00226E fprintf
 *   0x00270E getc       0x002754 putc       0x0027AA fopen     0x002BC2 fclose
 *   0x002C28 fflush     0x002FC4 exit
 * ===========================================================================
 */

/* MWC's printf understands a %r conversion whose argument is a POINTER to
 * an argument block whose first word is itself a format string.  Declared
 * without a format attribute so the host compiler does not check it. */
extern int    mwc_fprintf(FILE *fp, const char *fmt, ...);  /* = 0x00226E */

/* An MWC-specific library routine: split `path' on commas, join each
 * element to `name' with '\', return a malloc'd full path for the first
 * one that passes access(mode).  Identified from its three call sites and
 * their arguments; body NOT transcribed.                             [I] */
extern char  *pathfind(char *path, char *name, short mode);  /* 0x001F02 */

/* GEMDOS wrappers, reached through the trap #1 thunk at 0x003B94. */
extern short  mw_open(char *name, short mode);               /* 0x00326E */
extern short  mw_read(short fd, char *buf, short n);         /* 0x0032FA */
extern short  mw_close(short fd);                            /* 0x003090 */
extern long   mw_lseek(short fd, long off, short whence);    /* 0x003242 */
extern long   mw_time(long *tp);                             /* 0x0038C0 */

/* PDP-11 <-> 68000 word-order fixers, used only on archive headers. */
extern long   mw_swapl(long v);                              /* 0x00307A */
extern short  mw_swapw(short v);                             /* 0x003088 */

/* MWC's struct stat, as indexed at 0x000AFC and 0x000C54.  30 bytes;
 * st_mtime is at offset 22.  The global copy lives at BSS 0x00562E and is
 * the only stat buffer in the program.                                    */
struct mwstat {
    short st_dev, st_ino, st_mode, st_nlink, st_uid, st_gid, st_rdev;
    long  st_size;      /* +14 */
    long  st_atime;     /* +18 */
    long  st_mtime;     /* +22 -- the only field make reads */
    long  st_ctime;     /* +26 */
};
extern short  mw_stat(char *name, struct mwstat *sb);        /* 0x003726 */

/* MWC archive member header, 28 bytes.  ar_mode is inferred from the
 * 28-byte total, not from code: make reads only ar_name, ar_date and
 * ar_size.                                                               */
struct ar_hdr {
    char  ar_name[14];  /* +0  */
    long  ar_date;      /* +14, PDP-11 long order */
    short ar_uid;       /* +18 */
    short ar_gid;       /* +20 */
    short ar_mode;      /* +22 */
    long  ar_size;      /* +24, PDP-11 long order */
};
#define ARMAG   0xff5d          /* checked at 0x000BC6 after mw_swapw() */

/* ===========================================================================
 * make's own data structures.  The sizes are the literals passed to
 * alloc()/malloc(); the field offsets are the ones the code indexes.
 * ===========================================================================
 */

/* alloc(8) at 0x0006AC.  Generic string list: target list, dependency
 * name list, and the -f file list. */
struct llist {                  /* 8 bytes  */
    struct llist *l_next;       /* +0 */
    char         *l_str;        /* +4 */
};

/* alloc(14) at 0x000330 */
struct macro {                  /* 14 bytes */
    struct macro *m_next;       /* +0  */
    char         *m_val;        /* +4  */
    char         *m_name;       /* +8  */
    short         m_level;      /* +12  0 = from a makefile (overridable)
                                        1 = from argv, or from the
                                            environment under -e (locked) */
};

/* alloc(22) at 0x000D24 */
struct name {                   /* 22 bytes */
    struct name   *n_next;      /* +0  */
    char          *n_act;       /* +4   action text, unexpanded */
    char          *n_name;      /* +8  */
    struct depend *n_dep;       /* +12 */
    short          n_flag;      /* +16  0 = mentioned only
                                        1 = defined with ':'
                                        2 = defined with '::'
                                        3 = already made / being made      */
    long           n_time;      /* +18  modification time */
};

/* malloc(12) at 0x000DAE.  Note: raw malloc, no out-of-space check --
 * the only allocation in the program that does not go through alloc(). */
struct depend {                 /* 12 bytes */
    struct depend *d_next;      /* +0 */
    char          *d_act;       /* +4  per-dependency action, '::' only */
    struct name   *d_np;        /* +8 */
};

/* ===========================================================================
 * Globals.  Address in the comment; DATA or BSS as marked.
 * ===========================================================================
 */

/* -- option flags, BSS, all `short', all incremented (never assigned) ---- */
short  iflag;           /* 0x004D64  -i  ignore command exit status         */
short  sflag;           /* 0x004D66  -s  silent                             */
short  rflag;           /* 0x004D68  -r  suppress mmacros/mactions          */
short  nflag;           /* 0x004D6A  -n  print commands, do not run them    */
short  tflag;           /* 0x004D6C  -t  touch                              */
short  qflag;           /* 0x004D6E  -q  question: exit(2) if out of date   */
short  pflag;           /* 0x004D70  -p  print the macro and rule database  */
short  dflag;           /* 0x004D72  -d  debug                              */
short  eflag;           /* 0x004D74  -e  environment overrides the makefile.
                                         UNDOCUMENTED: absent from the usage
                                         string, but it has its own arm in
                                         the option jump table and is tested
                                         at 0x00196E.                       */

/* -- these four sit in DATA (0x00476A .. 0x004775), not BSS, although
 *    their initial value is zero.  See the codegen notes at the end. ----- */
short          noexpand;        /* 0x00476A  suppress $ expansion in getch  */
short          pbcnt;           /* 0x00476C  pushback depth                 */
char          *firstname;       /* 0x00476E  the default goal               */
struct name   *namehead;        /* 0x004772  head of the target list        */

/* -- BSS ---------------------------------------------------------------- */
FILE          *infile;          /* 0x004D76  makefile currently being read  */
long           nowtime;         /* 0x004D7A  time() taken on entry to main  */
char           pbbuf[0x800];    /* 0x004D7E  pushback stack, 2048 bytes     */
short          lastc;           /* 0x00557E  last char read from infile     */
short          lineno;          /* 0x005580  current line in infile         */
char           macname[50];     /* 0x005582  $(...) scratch; the store bound
                                              is 0x0055B2, i.e. 48 chars
                                              plus the terminating NUL      */
char          *tokbuf;          /* 0x0055B4  accumulated token, on the heap */
char           tokstage[100];   /* 0x0055B8  staging area, flushed at 100   */
short          toklen;          /* 0x00561C  total length so far            */
char          *tokptr;          /* 0x00561E  write cursor into tokstage     */
struct macro  *macrohead;       /* 0x005622                                 */
struct name   *suffixes;        /* 0x005626  the .SUFFIXES node             */
struct name   *defaultnp;       /* 0x00562A  the .DEFAULT node, or NULL     */
struct mwstat  sbuf;            /* 0x00562E  the one stat buffer, 30 bytes  */
char          *m_at;            /* 0x00564C  $@ */
char          *m_qm;            /* 0x005650  $? */
char          *m_lt;            /* 0x005654  $< */
char          *m_star;          /* 0x005658  $* */
/* 0x00565C .. 0x00579A (318 bytes) is libc BSS: the malloc arena head, the
 * two trap-thunk return-address slots 0x005780 and 0x005784, and the
 * ctime/localtime scratch. */

/* ---------------------------------------------------------------------- */

static void           fatal(char *fmt, ...);                    /* 0x000110 */
static void           error(char *fmt, ...);                    /* 0x00013E */
static char          *alloc(unsigned short n);                  /* 0x000172 */
static short          nextch(void);                             /* 0x0001A0 */
static void           pushback(short c);                        /* 0x0001F4 */
static void           pushstr(char *s);                         /* 0x000236 */
static char          *macval(char *name);                       /* 0x000270 */
static void           setmacro(char *name, char *val, short lv);/* 0x0002AE */
static short          isalnum_(short c);                        /* 0x000362 */
static short          getch(void);                              /* 0x0003A2 */
static char          *addbuf(char *b, short l, char *s, short n);/*0x000522 */
static short          atend(short c, char *stop);               /* 0x000598 */
static void           tokinit(void);                            /* 0x0005D2 */
static void           addch(short c);                           /* 0x0005F0 */
static void           endtok(void);                             /* 0x000652 */
static struct llist  *append(char *s, struct llist *head);      /* 0x0006A4 */
static struct llist  *freelist(struct llist *l);                /* 0x0006E8 */
static void           doread(char *fname);                      /* 0x000714 */
static void           libread(char *name);                      /* 0x000A42 */
static void           pathread(char *n1, char *n2, char *n3);   /* 0x000A98 */
static long           modtime(char *name);                      /* 0x000AFC */
static short          exists(char *name);                       /* 0x000C54 */
static struct name   *find(char *name);                         /* 0x000C78 */
static struct name   *pathdep(char *nm, struct depend *dp);     /* 0x000CB4 */
static struct name   *lookup(char *name);                       /* 0x000D0A */
static struct depend *newdep(char *nm, char *act,
                             struct depend *head);              /* 0x000D60 */
static void           input(struct llist *tl, struct llist *dl,
                            char *act, short dcolon);           /* 0x000E00 */
static void           make(struct name *np);                    /* 0x001028 */
static void           expand(char *s);                          /* 0x001208 */
static void           docmds(struct name *np, char *cmd, char *at,
                             char *qm, char *lt, char *star);   /* 0x00131C */
static void           execute(char *str);                       /* 0x0013DA */
static void           implicit(struct name *np, char *changed,
                               short force);                    /* 0x0014CE */
static void           dodefault(struct name *np, char *changed);/* 0x001770 */
static void           usage(void);                              /* 0x001C38 */

/* ===========================================================================
 * 0x000000  crt0                                                        [S]
 *
 * Not C; paraphrased.  It
 *   1. walks the basepage environment (bp+0x2C) building an argv[] just
 *      past the environment strings;
 *   2. if an "ARGV=" variable is present with a non-empty value it stores a
 *      pointer to that value in the libc global at DATA 0x004C36 (whose
 *      static initialiser is 0x004C3A, a 28-byte "CCAP" + 24 '?' buffer)
 *      and takes argv from the environment -- the Mark Williams
 *      long-command-line convention, which system() reproduces for its own
 *      child at 0x0034BA;
 *   3. otherwise falls back to argv[0] = "make" (DATA 0x0046EC) plus the
 *      128-byte basepage command tail at bp+0x80, split on spaces;
 *   4. sets environ (DATA 0x0046B0) and Mshrink()s (GEMDOS 0x4A);
 *   5. when there was no ARGV= (i.e. started from the desktop) does a pair
 *      of calls at 0x003168 / 0x0031C0 on handle 2;
 *   6. jsr main, then exit(return value).
 *
 * The call at 0x0000F8 pins the ABI:
 *      push basepage(long); push envp(long); push argv(long);
 *      push argc(WORD);  jsr main;  adda.w #10,a7
 * -- ten bytes, so argc is a 16-bit int pushed as a word, not widened.
 * ===========================================================================
 */

/* ===========================================================================
 * 0x000110  fatal                                                       [V]
 *
 * The %r conversion is a Mark Williams printf extension: its argument is a
 * POINTER to an argument block whose first word is itself a format string.
 * &fmt is exactly such a block, so this is how a 1986 MWC program writes a
 * varargs wrapper with no <varargs.h> anywhere in sight.  _doprnt
 * implements it at 0x002582 by recursing on *(char ***)argp.
 * ===========================================================================
 */
static void
fatal(char *fmt, ...)
{
    mwc_fprintf(stderr, "make: %r\n", &fmt);
    exit(1);
}

/* 0x00013E  error - as fatal, but with the makefile line number        [V] */
static void
error(char *fmt, ...)
{
    mwc_fprintf(stderr, "make: %d: %r\n", lineno, &fmt);
    exit(1);
}

/* 0x000172  checked malloc.  Note the size is a 16-bit word.           [V] */
static char *
alloc(unsigned short n)
{
    char *p;

    if ((p = malloc(n)) != 0)
        return p;
    error("Out of space\n");
    return 0;                           /* not reached; error() exits */
}

/* ===========================================================================
 * 0x0001A0  nextch - raw input with a pushback stack                    [V]
 * lineno is bumped when the PREVIOUS character was a newline, so it always
 * names the line the returned character is on.
 * ===========================================================================
 */
static short
nextch(void)
{
    if (pbcnt)
        return pbbuf[--pbcnt];
    if (lastc == '\n')
        lineno++;
    return lastc = getc(infile);
}

/* 0x0001F4  pushback - 2048 deep; EOF is silently dropped              [V] */
static void
pushback(short c)
{
    if (c == -1)
        return;
    if (pbcnt == 0x800)
        error("Macro definition too long\n");
    pbbuf[pbcnt++] = c;
}

/* 0x000236  push a whole string, last character first                  [V] */
static void
pushstr(char *s)
{
    char *p;

    for (p = s + strlen(s); p > s; )
        pushback(*--p);
}

/* 0x000270  macro lookup                                               [V] */
static char *
macval(char *name)
{
    struct macro *m;

    for (m = macrohead; m; m = m->m_next)
        if (strcmp(name, m->m_name) == 0)
            return m->m_val;
    return 0;
}

/* ===========================================================================
 * 0x0002AE  setmacro                                                    [V]
 * Level 1 (argv, or the environment under -e) wins permanently: a later
 * makefile definition of the same name is discarded, noisily under -d.
 * ===========================================================================
 */
static void
setmacro(char *name, char *val, short level)
{
    struct macro *m;

    if (dflag)
        printf("define %s = %s\n", name, val);

    for (m = macrohead; m; m = m->m_next) {
        if (strcmp(name, m->m_name) == 0) {
            if (m->m_level == 0) {
                free(m->m_val);
                m->m_val   = val;
                m->m_level = level;
            } else if (dflag)
                printf("... definition suppressed\n");
            return;
        }
    }
    m = (struct macro *)alloc(14);
    m->m_name  = name;
    m->m_val   = val;
    m->m_level = level;
    m->m_next  = macrohead;
    macrohead  = m;
}

/* 0x000362  private isalnum: there is no ctype table in this binary    [V] */
static short
isalnum_(short c)
{
    if (c >= '0' && c <= '9') return 1;
    if (c >= 'a' && c <= 'z') return 1;
    if (c >= 'A' && c <= 'Z') return 1;
    return 0;
}

/* ===========================================================================
 * 0x0003A2  getch - the lexer's character source                        [V]
 *
 * Return values:
 *   0x80  logical end of line: a newline NOT followed by white space
 *   '\n'  a newline that IS followed by white space, i.e. "an action line
 *         starts here"; the leading white space has been consumed
 *   ' '   a backslash-newline continuation, collapsed to one blank
 *   -1    EOF   (this is the value the parser turns into "Incomplete line
 *               at end of file" when a target list is pending)
 *   else  the character itself
 *
 * $(NAME) and $X are expanded HERE, by pushing the macro's value back onto
 * the same pushback stack, so an expansion is rescanned for free.  When
 * `noexpand' is set -- which the parser does while reading a macro VALUE or
 * an ACTION -- expansion is skipped and the text is stored raw.
 * ===========================================================================
 */
static short
getch(void)
{
    short  c;
    char  *v, *p;

again:
    c = nextch();

    if (c == '#')                               /* comment to end of line */
        do c = nextch(); while (c != '\n' && c != -1);

    if (c == '\n') {
        c = nextch();
        if (c != ' ' && c != '\t') {
            pushback(c);
            return 0x80;
        }
        do c = nextch(); while (c == ' ' || c == '\t');
        pushback(c);
        return '\n';
    }

    if (c == '\\') {
        c = nextch();
        if (c == '\n') {                        /* line continuation */
            do c = nextch(); while (c == ' ' || c == '\t');
            pushback(c);
            return ' ';
        }
        pushback(c);
        return '\\';
    }

    if (!noexpand && c == '$') {
        c = nextch();
        if (c == '(') {
            p = macname;
            while ((c = nextch()) > ' ' && c < 0x7f && c != ')')
                if (p != macname + 48)          /* store bound = 0x0055B2 */
                    *p++ = c;
            if (c != ')')
                error("Bad macro name\n");
            *p++ = 0;
        } else if (isalnum_(c)) {
            macname[0] = c;
            macname[1] = 0;
        } else
            error("Bad macro name\n");

        if ((v = macval(macname)) != 0)
            pushstr(v);
        goto again;
    }
    return c;
}

/* ===========================================================================
 * 0x000522  addbuf - grow `base' by `n' bytes taken from `src'          [V]
 * strncpy, not memcpy: it NUL-pads, which is harmless because the caller
 * always supplies exactly n live bytes.
 * ===========================================================================
 */
static char *
addbuf(char *base, short len, char *src, short n)
{
    char *p;

    if (base == 0)
        p = alloc(n);
    else if ((p = realloc(base, len + n)) == 0)
        error("Out of space\n");
    strncpy(p + len, src, n);
    return p;
}

/* 0x000598  is c a token terminator?                                   [V] */
static short
atend(short c, char *stop)
{
    if (c == 0x80 || c == -1)
        return 1;
    return strchr(stop, c) != 0;                /* index(), 0x001CB4 */
}

/* ---- 0x0005D2 / 0x0005F0 / 0x000652 : the token accumulator ---------- [V]
 * 100 bytes are staged in BSS and flushed into a heap buffer as they fill,
 * so a token of any length costs one realloc per 100 characters.
 */

static void
tokinit(void)                                                /* 0x0005D2 */
{
    tokbuf = 0;
    tokptr = tokstage;
    toklen = 0;
}

static void
addch(short c)                                               /* 0x0005F0 */
{
    if (tokptr == tokstage + 100) {
        tokbuf = addbuf(tokbuf, toklen - 100, tokstage, 100);
        tokptr = tokstage;
    }
    *tokptr++ = c;
    toklen++;
}

static void
endtok(void)                                                 /* 0x000652 */
{
    addch(0);
    tokbuf = addbuf(tokbuf, toklen - (short)(tokptr - tokstage),
                    tokstage, (short)(tokptr - tokstage));
}

/* 0x0006A4  append to the tail of a string list                        [V] */
static struct llist *
append(char *s, struct llist *head)
{
    struct llist *n, *p;

    n = (struct llist *)alloc(8);
    n->l_str  = s;
    n->l_next = 0;
    if (head == 0)
        return n;
    for (p = head; p->l_next; p = p->l_next)
        ;
    p->l_next = n;
    return head;
}

/* 0x0006E8  free a list's cells (not its strings); always returns NULL [V] */
static struct llist *
freelist(struct llist *l)
{
    struct llist *nx;

    while (l) {
        nx = l->l_next;
        free((char *)l);
        l = nx;
    }
    return l;
}

/* ===========================================================================
 * 0x000714  doread - THE MAKEFILE PARSER                                [V]
 *
 * fname == NULL means "infile is already open"; main uses that for
 * `make -f -', having set infile = stdin.
 *
 * The grammar, with the two dispatch tables spelled out in make-tables.md:
 *
 *     line : tokenlist '='  value                     macro definition
 *          | tokenlist ':'  deplist [ ';' action ]    rule
 *          | tokenlist '::' deplist [ ';' action ]    double-colon rule
 *          | tokenlist NEWLINE                        empty; an error if
 *                                                     tokens were seen
 *
 * Note that a token is terminated by "=:;" and by the two synthetic
 * characters getch() manufactures, so `:' and `=' need no white space
 * around them, and an action line is recognised purely by getch() having
 * returned '\n' rather than 0x80.
 * ===========================================================================
 */
static void
doread(char *fname)
{
    struct llist *targets = 0;          /* -4(a6)  */
    struct llist *deps    = 0;          /* -8(a6)  */
    char         *action;               /* -12(a6) */
    short         dcolon;               /* -14(a6) */
    short         c;                    /* d7      */

    if (fname) {
        if ((infile = fopen(fname, "r")) == 0)
            fatal("can't open %s\n", fname);
    }
    lineno = 1;
    lastc  = -1;                        /* moveq #$ff,d0 -> word 0xFFFF */

nextline:
    c = getch();
    for (;;) {
        while (c == ' ' || c == '\t')
            c = getch();
        if (atend(c, "=:;\n"))
            break;
        tokinit();
        while (!atend(c, " \t\n=:;")) {
            addch(c);
            c = getch();
        }
        endtok();
        targets = append(tokbuf, targets);
    }

    /* ---- sparse dispatch table at DATA 0x004580, 7 entries ---------- */
    switch (c) {

    case -1:                                                /* 0x0007F8 */
        if (targets)
            error("Incomplete line at end of file\n");
        fclose(infile);
        return;

    case 0x80:                                              /* 0x00081E */
        if (targets == 0)
            goto cleanup;
        error("Newline after target or macroname\n");
        break;

    case '\n':                                              /* 0x000826 */
        error("Newline after target or macroname\n");
        break;

    case ';':                                               /* 0x000834 */
        error("; after target or macroname\n");
        break;

    case '=':                                               /* 0x000842 */
        if (targets == 0 || targets->l_next != 0)
            error("= without macro name or in token list\n");
        noexpand++;
        do c = getch(); while (c == ' ' || c == '\t');
        tokinit();
        while (c != 0x80 && c != -1) {
            addch(c);
            c = getch();
        }
        endtok();
        setmacro(targets->l_str, tokbuf, 0);
        noexpand = 0;
        goto cleanup;

    case ':':                                               /* 0x0008C8 */
        break;

    default:                                                /* 0x000A10 */
        goto cleanup;
    }

    /* ---- ':' -- collect the dependency list ------------------------- */
    if (targets == 0)
        error(": without preceding target\n");
    c = getch();
    if (c == ':') {
        dcolon = 1;
        c = getch();
    } else
        dcolon = 0;

    for (;;) {
        while (c == ' ' || c == '\t')
            c = getch();
        if (atend(c, "=:;\n"))
            break;
        tokinit();
        while (!atend(c, " \t\n=:;")) {
            addch(c);
            c = getch();
        }
        endtok();
        deps = append(tokbuf, deps);
    }

    /* ---- sparse dispatch table at DATA 0x004556, 7 entries ---------- */
    action = 0;
    switch (c) {

    case -1:                                                /* 0x0009A2 */
        error("Incomplete line at end of file\n");
        break;
    case ':':                                               /* 0x000986 */
        error("::: or : in or after dependency list\n");
        break;
    case '=':                                               /* 0x000994 */
        error("= in or after dependency\n");
        break;

    case '\n':                                              /* 0x0009B0 */
    case ';':                                               /* same arm  */
        noexpand++;
        tokinit();
        c = getch();
        while (c != 0x80 && c != -1) {
            addch(c);
            c = getch();
        }
        endtok();
        noexpand = 0;
        action = tokbuf;
        break;

    case 0x80:                                              /* 0x0009F2 */
        action = 0;
        break;

    default:                                                /* 0x0009F6 */
        /* The original leaves `action' holding whatever the previous
         * iteration left in that slot; unreachable in practice because
         * atend() only breaks the loop on a member of "=:;\n", 0x80 or
         * EOF, all of which have their own arm.                        */
        break;
    }

    input(targets, deps, action, dcolon);

cleanup:
    targets = freelist(targets);
    deps    = freelist(deps);
    deps    = 0;
    goto nextline;
}

/* ===========================================================================
 * 0x000A42  read a built-in rule file from $LIBPATH                     [V]
 * Called for "mmacros" and "mactions".
 * ===========================================================================
 */
static void
libread(char *name)
{
    char *path, *full;

    if ((path = getenv("LIBPATH")) == 0)
        path = "\\lib,,\\usr\\lib";
    full = pathfind(path, name, 4);
    doread(full ? full : name);
}

/* ===========================================================================
 * 0x000A98  find the first of several candidate makefiles               [V]
 * Called as pathread("makefile", "Makefile", (char *)0) -- a NULL-terminated
 * varargs list walked as &name1[i].  It searches $PATH, not $LIBPATH, and
 * the default ",\\bin,\\usr\\bin" begins with an empty element, i.e. the
 * current directory.  If nothing is found it calls doread on the FIRST
 * candidate, so the diagnostic reads "can't open makefile".
 * ===========================================================================
 */
static void
pathread(char *name1, char *name2, char *name3)
{
    char  *path, *full;
    char **ap;

    (void)name2; (void)name3;
    if ((path = getenv("PATH")) == 0)
        path = ",\\bin,\\usr\\bin";
    full = 0;
    for (ap = &name1; *ap; ap++)
        if ((full = pathfind(path, *ap, 4)) != 0)
            break;
    doread(full ? full : name1);
}

/* ===========================================================================
 * 0x000AFC  modtime - timestamp of a file, or of an archive member      [V]
 *
 * If stat() succeeds, return sbuf.st_mtime.  Otherwise, if the name has the
 * shape "lib(member)", open the library, verify the 0xFF5D magic (after a
 * word swap) and walk the 28-byte member headers looking for `member',
 * returning its byte-swapped ar_date.
 *
 * Two faithful oddities of the original, preserved below:
 *  - the descriptor is NOT closed on the success/EOF path at 0x000C44;
 *    only the early-error paths call close().  A genuine fd leak.
 *  - '(' and ')' are temporarily overwritten in the caller's string and
 *    then restored, so a target name must live in writable storage.
 * ===========================================================================
 */
static long
modtime(char *name)
{
    char         *op;           /* -4  : the '(' */
    char         *cp;           /* -8  : the ')' */
    short         fd;           /* -10 */
    short         magic;        /* -12 */
    long          t;            /* -16 */
    struct ar_hdr ah;           /* -44 */

    if (mw_stat(name, &sbuf) == 0)
        return sbuf.st_mtime;

    if ((op = strchr(name, '(')) == 0)          /* index(), 0x001CB4 */
        return 0;
    cp = name + strlen(name) - 1;
    if (*cp != ')')
        return 0;

    *op   = 0;
    fd    = mw_open(name, 0);
    *op++ = '(';
    if (fd == -1)
        return 0;

    if (mw_read(fd, (char *)&magic, 2) != 2) { mw_close(fd); return 0; }
    magic = mw_swapw(magic);
    if (magic != (short)ARMAG)               { mw_close(fd); return 0; }

    *cp = 0;
    t   = 0;
    while (mw_read(fd, (char *)&ah, 28) == 28) {
        if (strcmp(ah.ar_name, op) == 0) {
            ah.ar_date = mw_swapl(ah.ar_date);
            t = ah.ar_date;
            break;
        }
        ah.ar_size = mw_swapl(ah.ar_size);
        mw_lseek(fd, ah.ar_size, 1);
    }
    *cp = ')';
    return t;                                   /* fd deliberately leaked */
}

/* 0x000C54  does the file exist?                                       [V] */
static short
exists(char *name)
{
    return mw_stat(name, &sbuf) >= 0;
}

/* 0x000C78  find a target by name, without creating it                 [V] */
static struct name *
find(char *name)
{
    struct name *np;

    for (np = namehead; np; np = np->n_next)
        if (strcmp(name, np->n_name) == 0)
            return np;
    return 0;
}

/* ===========================================================================
 * 0x000CB4  pathdep                                                     [V]
 * Search a dependency list for an entry whose BASENAME (the part after the
 * last '\') equals `name'.  Entries containing no '\' never match.  This is
 * how an implicit rule can be satisfied by a prerequisite that was spelled
 * with an explicit directory:
 *      foo.o : \src\foo.c
 * ===========================================================================
 */
static struct name *
pathdep(char *name, struct depend *dp)
{
    char *base;

    for ( ; dp; dp = dp->d_next) {
        base = strrchr(dp->d_np->n_name, '\\');  /* rindex(), 0x0020EC */
        if (base && strcmp(name, base + 1) == 0)
            return dp->d_np;
    }
    return 0;
}

/* 0x000D0A  find, creating the node if it is absent                    [V] */
static struct name *
lookup(char *name)
{
    struct name *np;

    if ((np = find(name)) != 0)
        return np;
    np = (struct name *)alloc(22);
    np->n_name = name;
    np->n_act  = 0;
    np->n_dep  = 0;
    np->n_flag = 0;
    np->n_time = 0;
    np->n_next = namehead;
    namehead   = np;
    return np;
}

/* ===========================================================================
 * 0x000D60  newdep - add one prerequisite to a dependency list          [V]
 * Uses raw malloc(12) with no out-of-space check, unlike every other
 * allocation in the program.
 * ===========================================================================
 */
static struct depend *
newdep(char *name, char *act, struct depend *head)
{
    struct name   *np;
    struct depend *dp, *p;

    np = lookup(name);
    for (dp = head; dp; dp = dp->d_next) {
        if (dp->d_np == np) {
            if (act) {
                if (dp->d_act)
                    error("Multiple detailed actions for %s\n", np->n_name);
                dp->d_act = act;
            }
            return head;
        }
    }
    dp = (struct depend *)malloc(12);
    dp->d_np   = np;
    dp->d_act  = act;
    dp->d_next = 0;
    if (head == 0)
        return dp;
    for (p = head; p->d_next; p = p->d_next)
        ;
    p->d_next = dp;
    return head;
}

/* ===========================================================================
 * 0x000E00  input - install one parsed line into the graph              [V]
 * "Ante"/"Cons" in the -d output are antecedents (the prerequisites) and
 * consequents (the targets).
 * ===========================================================================
 */
static void
input(struct llist *tlist, struct llist *dlist, char *act, short dcolon)
{
    struct name  *np;
    struct llist *p;

    if (firstname == 0 && tlist->l_str[0] != '.')
        firstname = tlist->l_str;

    if (dflag) {
        printf("Ante:");
        for (p = dlist; p; p = p->l_next) printf(" %s", p->l_str);
        printf("\nCons:");
        for (p = tlist; p; p = p->l_next) printf(" %s", p->l_str);
        printf("\n");
        if (act)    printf("Action: '%s'\n", act);
        if (dcolon) printf("two colons\n");
    }

    for ( ; tlist; tlist = tlist->l_next) {
        np = lookup(tlist->l_str);

        if (np == suffixes && dlist == 0) {     /* ".SUFFIXES:" clears it */
            np->n_dep = 0;
            continue;
        }
        if (dcolon) {
            if (np->n_flag == 0)
                np->n_flag = 2;
            else if (np->n_flag != 2)
                error("'::' not allowed for %s\n", np->n_name);
        } else {
            if (np->n_flag == 0)
                np->n_flag = 1;
            else if (np->n_flag != 1)
                error("Must use '::' for %s\n", np->n_name);
            if (act) {
                if (np->n_act)
                    error("Multiple actions for %s\n", np->n_name);
                np->n_act = act;
            }
        }
        /* For a '::' rule the action rides on each dependency, not on the
         * name; that is what lets several '::' lines name one target. */
        for (p = dlist; p; p = p->l_next)
            np->n_dep = newdep(p->l_str, dcolon ? act : (char *)0,
                               np->n_dep);
    }
}

/* ===========================================================================
 * 0x001028  make - the out-of-date decision and the recursion           [V]
 *
 * n_flag == 3 is both "already made" and the recursion guard, and it is set
 * BEFORE the dependencies are visited, so a dependency cycle terminates
 * silently rather than looping.
 *
 * For a '::' target each prerequisite carries its own action and is tested
 * independently.  For a ':' target the out-of-date prerequisites are
 * concatenated, space separated, into `changed', which becomes $?.
 * Non-existence of the target counts as out of date even when no
 * prerequisite is newer.
 * ===========================================================================
 */
static void
make(struct name *np)
{
    struct depend *dp;
    short  oldflag;             /* -4 */
    short  didsomething;        /* -2 */
    char  *changed;             /* a3 */
    char  *s;

    if (np->n_flag == 3)
        return;
    if (dflag)
        printf("Making %s\n", np->n_name);

    oldflag    = np->n_flag;
    np->n_flag = 3;
    np->n_time = modtime(np->n_name);

    for (dp = np->n_dep; dp; dp = dp->d_next)
        make(dp->d_np);

    if (oldflag == 2) {                                 /* '::' target */
        implicit(np, "", 0);
        for (dp = np->n_dep; dp; dp = dp->d_next)
            if (dp->d_np->n_time > np->n_time)
                docmds(np, dp->d_act, np->n_name,
                       dp->d_np->n_name, "", "");
        return;
    }

    didsomething = 0;
    tokinit();
    for (dp = np->n_dep; dp; dp = dp->d_next) {
        if (dflag)
            printf("%s time=%ld %s time=%ld\n",
                   dp->d_np->n_name, dp->d_np->n_time,
                   np->n_name, np->n_time);
        if (dp->d_np->n_time > np->n_time) {
            didsomething++;
            addch(' ');
            for (s = dp->d_np->n_name; *s; s++)
                addch(*s);
        }
    }
    endtok();
    changed = tokbuf;

    if (!didsomething && !exists(np->n_name)) {
        didsomething = 1;
        if (dflag)
            printf("'%s' made due to non-existence\n", np->n_name);
    }

    if (np->n_act == 0)
        implicit(np, changed, didsomething);
    else if (didsomething)
        docmds(np, np->n_act, np->n_name, changed, "", "");

    free(changed);
}

/* ===========================================================================
 * 0x001208  expand - macro substitution into the token buffer           [V]
 * Recursive: a macro's value is expanded in turn.
 * Sparse dispatch table at DATA 0x0045AA, 9 entries; see make-tables.md.
 *
 * Two things worth knowing:
 *  - "${" is passed through UNEXPANDED, as the two characters '$' and '{'.
 *    Brace form is not macro syntax in this make; it survives into the
 *    shell.
 *  - both the "$(NAME)" and the bare "$X" arms temporarily NUL-terminate
 *    the SOURCE string in place and then restore it, so macro values and
 *    action strings must be writable.
 * ===========================================================================
 */
static void
expand(char *s)
{
    short  c, sv;
    char  *v, *p;

    while ((c = *s++) != 0) {
        if (c != '$') {
            addch(c);
            continue;
        }
        c = *s++;
        v = 0;
        switch (c) {
        case 0:                                         /* 0x001248 */
            error("Bad macro name\n");
            break;
        case '$':                                       /* 0x001256 */
            addch(c);
            continue;
        case '{':                                       /* 0x001262 */
            addch('$');
            addch(c);
            continue;
        case '@': v = m_at;   break;                    /* 0x001270 */
        case '?': v = m_qm;   break;                    /* 0x00127A */
        case '<': v = m_lt;   break;                    /* 0x001282 */
        case '*': v = m_star; break;                    /* 0x00128A */
        case '(':                                       /* 0x001292 */
            p = s;
            while ((c = *s++) != 0 && c != ')')
                ;
            if (c == 0)
                error("Bad macro name\n");
            *--s = 0;
            v    = macval(p);
            *s++ = ')';
            break;
        default:                                        /* 0x0012CA */
            if (!isalnum_(c))
                error("Bad macro name\n");
            sv = *s;
            *s = 0;
            v  = macval(s - 1);
            *s = sv;
            break;
        }
        if (v)
            expand(v);
    }
}

/* ===========================================================================
 * 0x00131C  docmds - expand one action and run it                       [V]
 *  -q exits(2) right here, before anything is expanded: that is exactly
 *     what makes -q a pure "is it up to date?" query.
 *  -t replaces the action wholesale with "touch $@".
 *  The target's timestamp is optimistically set to `now' BEFORE the command
 *  runs, so a chain of targets built in one run compares correctly without
 *  a second stat().
 * ===========================================================================
 */
static void
docmds(struct name *np, char *cmd, char *at, char *qm, char *lt, char *star)
{
    if (dflag)
        printf("ex '%s'\n\t$@='%s'\n\t$?='%s'\n\t$<='%s'\n\t$*='%s'\n",
               cmd, at, qm, lt, star);
    if (qflag)
        exit(2);

    np->n_time = nowtime;
    if (tflag)
        cmd = "touch $@";
    if (cmd == 0)
        return;

    m_at = at;  m_qm = qm;  m_lt = lt;  m_star = star;
    tokinit();
    expand(cmd);
    endtok();
    execute(tokbuf);
    free(tokbuf);
}

/* ===========================================================================
 * 0x0013DA  execute - run the already-expanded action text              [V]
 * The action is a single string with embedded newlines; each line is a
 * separate command.  '-' and '@' prefixes are per-line and default to the
 * -i and -s flags.  Everything goes through system(), i.e. through a shell
 * (see the note on 0x0021B2 below).  A non-zero status is fatal unless
 * ignored, so make stops at the first failing command.
 * ===========================================================================
 */
static void
execute(char *str)
{
    char *p;
    short ign, sil, ret;

    if (nflag) {
        printf("%s\n", str);
        return;
    }
    for (;;) {
        if ((p = strchr(str, '\n')) != 0)       /* index(), 0x001CB4 */
            *p = 0;

        if (*str == '-') { str++; ign = 1; } else ign = iflag;
        if (*str == '@') { str++; sil = 1; } else sil = sflag;

        if (!sil)
            printf("%s\n", str);
        fflush(stdout);

        ret = system(str);
        if (ret != 0 && !ign) {
            if (sil)
                fatal("%s\texited with status %d\n", str, ret);
            else
                fatal("\texited with status %d\n", ret);
        }
        str = p + 1;                            /* computed before the
                                                   NULL test, as written */
        if (p == 0)
            break;
        if (*str == 0)
            break;
    }
}

/* ===========================================================================
 * 0x0014CE  implicit - suffix rules                                     [V]
 *
 * For a target "base.sfx":
 *   1. locate ".sfx" in the .SUFFIXES dependency list;
 *   2. for each LATER suffix ".s2" in that list, form "base.s2";
 *   3. accept it if it exists, or if some explicit prerequisite of the
 *      target has that basename (pathdep);
 *   4. look up the rule named ".s2.sfx"; if it exists, make the
 *      prerequisite and, if it is newer than the target (or if `force'),
 *      run the rule with $@ = target, $? = changed, $< = prerequisite,
 *      $* = base.
 * If no suffix rule applies, fall back to .DEFAULT -- but only when
 * `force' is set.
 * ===========================================================================
 */
static void
implicit(struct name *np, char *changed, short force)
{
    char          *suff;        /* -16 : the last '.' in np->n_name  */
    char          *base;        /* -4  : the stem, which becomes $*  */
    char          *depname;     /* -8  */
    char          *rulename;    /* -12 */
    struct name   *dnp;         /* -24 */
    struct name   *rp;          /* -20 */
    struct depend *sp;          /* a4  */
    char          *q;

    if (dflag)
        printf("Implicit %s (%s)\n", np->n_name, changed);

    suff = strrchr(np->n_name, '.');            /* rindex(), 0x0020EC */
    if (suff == 0 || suff == np->n_name)
        goto dflt;

    tokinit();
    for (q = np->n_name; q < suff; q++)
        addch(*q);
    endtok();
    base = tokbuf;

    for (sp = suffixes->n_dep; sp; sp = sp->d_next)
        if (strcmp(suff, sp->d_np->n_name) == 0)
            break;
    if (sp == 0) {
        free(base);
        goto dflt;
    }

    for (sp = sp->d_next; sp; sp = sp->d_next) {

        tokinit();                              /* depname = base + ".s2" */
        for (q = np->n_name; q != suff; q++) addch(*q);
        for (q = sp->d_np->n_name; *q; q++)  addch(*q);
        endtok();
        depname = tokbuf;

        dnp = 0;
        if (!exists(depname)) {
            dnp = pathdep(depname, np->n_dep);
            if (dnp == 0) {
                free(depname);
                continue;
            }
        }

        tokinit();                              /* rulename = ".s2" ".sfx" */
        for (q = sp->d_np->n_name; *q; q++) addch(*q);
        for (q = suff; *q; q++)             addch(*q);
        endtok();
        rulename = tokbuf;

        rp = find(rulename);
        if (rp == 0) {
            free(rulename);
            free(depname);
            continue;
        }

        if (dnp == 0 && (dnp = find(depname)) == 0)
            dnp = lookup(depname);              /* the node keeps depname */
        else {
            free(depname);
            depname = dnp->n_name;
        }

        make(dnp);
        if (force || dnp->n_time > np->n_time)
            docmds(np, rp->n_act, np->n_name, changed, depname, base);

        free(base);
        free(rulename);
        return;
    }
    free(base);

dflt:
    if (force)
        dodefault(np, changed);
}

/* 0x001770  the .DEFAULT rule                                          [V] */
static void
dodefault(struct name *np, char *changed)
{
    if (defaultnp == 0)
        fatal("Don't know how to make %s\n", np->n_name);
    docmds(np, defaultnp->n_act, np->n_name, changed, "", "");
}

/* ===========================================================================
 * 0x0017C6  main                                                        [V]
 *
 * Order of business, exactly as executed:
 *   1. nowtime = time(0)
 *   2. parse '-' options -- dense jump table at DATA 0x0045E0, 17 arms
 *      covering 'd'..'t'; -f accumulates makefile names in a list
 *   3. parse leading "name=value" arguments as level-1 macros
 *   4. import the environment as macros: level 1 under -e, level 0
 *      otherwise; skip variables with no '=' or whose value contains '$'
 *   5. suffixes = lookup(".SUFFIXES")
 *   6. unless -r, read "mmacros" from $LIBPATH
 *   7. firstname = NULL  <-- so the default goal comes from the user's
 *      makefile and never from the built-in macro file
 *   8. read the -f files, or makefile/Makefile located through $PATH
 *   9. unless -r, read "mactions" from $LIBPATH -- AFTER the makefile, so
 *      the built-in suffix rules are added last
 *  10. .IGNORE / .SILENT turn on -i / -s; .DEFAULT is remembered
 *  11. under -p, dump macros and rules
 *  12. make() each command-line target, or firstname
 * ===========================================================================
 */
int
main(int argc, char **argv, char **envp)
{
    struct llist  *mfiles = 0;  /* -4  */
    struct name   *np;          /* -8  */
    struct depend *dp;          /* -12 */
    struct macro  *mp;          /* -16 */
    char          *eq;          /* a4  */
    char          *p;           /* a5  */
    char          *q;
    short          sv;          /* d7  */

    mw_time(&nowtime);

    argv++; argc--;
    while (argc > 0 && **argv == '-') {
        argc--;
        p = *argv++;
        while (*++p) {
            /* dense jump table at DATA 0x0045E0; index = *p - 'd',
             * bound 16 (cmpi.w #$10 / bhi -> 17 entries) */
            switch (*p) {
            case 'i': iflag++; break;                   /* 0x001836 */
            case 's': sflag++; break;                   /* 0x00183E */
            case 'r': rflag++; break;                   /* 0x001846 */
            case 'n': nflag++; break;                   /* 0x00184E */
            case 't': tflag++; break;                   /* 0x001856 */
            case 'q': qflag++; break;                   /* 0x00185E */
            case 'p': pflag++; break;                   /* 0x001866 */
            case 'd': dflag++; break;                   /* 0x00186E */
            case 'e': eflag++; break;                   /* 0x001876 */
            case 'f':                                   /* 0x00187E */
                if (--argc < 0)
                    usage();
                mfiles = append(*argv++, mfiles);
                break;
            default:                                    /* 0x0018A8 */
                usage();
                break;
            }
        }
    }

    /* ---- leading "macro=value" arguments ---------------------------- */
    while (argc > 0) {
        if ((eq = strchr(*argv, '=')) == 0)
            break;
        for (p = *argv; *p != ' ' && *p != '\t' && *p != '='; p++)
            ;
        *p = 0;                                 /* never restored */
        setmacro(*argv++, eq + 1, 1);
        argc--;
    }

    /* ---- the environment -------------------------------------------- */
    for ( ; *envp; envp++) {
        if ((eq = strchr(*envp, '=')) == 0)
            continue;
        if (strchr(eq, '$'))                    /* never import $-values */
            continue;
        for (p = *envp; ; p++) {
            sv = *p;
            if (sv == ' ' || sv == '\t' || sv == '=')
                break;
        }
        *p = 0;
        if (eflag)
            setmacro(*envp, eq + 1, 1);
        else {
            /* copy the value into fresh storage, so that a later
             * makefile definition may free() it safely */
            tokinit();
            for (q = eq + 1; *q; q++)
                addch(*q);
            endtok();
            setmacro(*envp, tokbuf, 0);
        }
        *p = sv;
    }

    suffixes = lookup(".SUFFIXES");
    if (!rflag)
        libread("mmacros");
    firstname = 0;

    if (mfiles == 0)
        pathread("makefile", "Makefile", (char *)0);
    else {
        infile = stdin;
        do {
            doread(strcmp(mfiles->l_str, "-") == 0 ? (char *)0
                                                   : mfiles->l_str);
            mfiles = mfiles->l_next;
        } while (mfiles);
    }

    if (!rflag)
        libread("mactions");

    if (find(".IGNORE"))  iflag++;
    if (find(".SILENT"))  sflag++;
    defaultnp = find(".DEFAULT");

    /* ---- -p : dump the database ------------------------------------- */
    if (pflag) {
        if (macrohead) {
            printf("Macros:\n");
            for (mp = macrohead; mp; mp = mp->m_next)
                printf("%s=%s\n", mp->m_name, mp->m_val);
        }
        printf("Rules:\n");
        for (np = namehead; np; np = np->n_next) {
            if (np->n_flag == 0)                /* mentioned, never defined */
                continue;
            printf("%s:", np->n_name);
            if (np->n_flag == 2)
                putc(':', stdout);
            for (dp = np->n_dep; dp; dp = dp->d_next)
                printf(" %s", dp->d_np->n_name);
            printf("\n");
            if (np->n_act)
                printf("\t%s\n", np->n_act);
        }
    }

    if (argc > 0) {
        do {
            make(lookup(*argv++));
        } while (--argc > 0);
    } else
        make(lookup(firstname));    /* NULL-derefs if the makefile defined
                                       no non-dot target: firstname is then
                                       NULL and find()'s strcmp() reads it.
                                       Original behaviour, not a slip. */
    exit(0);
    return 0;
}

/* 0x001C38  usage                                                      [V] */
static void
usage(void)
{
    fprintf(stderr, "%s\n",
        "Usage: make [-isrntqpd] [-f file] [macro=value] [target]");
    exit(1);
}

/* ===========================================================================
 * ## What is not reconstructed
 * ===========================================================================
 *
 * (1) crt0, 0x000000 .. 0x000110, 272 bytes.  Paraphrased above [S], not
 *     transcribed.  It is hand-written assembler, not compiler output.
 *
 * (2) The bundled libc, 0x001C68 .. 0x004556, 10,478 bytes, 76 of the 112
 *     funcmap entries (plus the uncalled sprintf).  Identified, not transcribed.  Sizes are from
 *     funcmap.txt.  Entries marked [V] below WERE read in full because
 *     make's semantics depend on them.
 *
 *   0x001C68   76  getenv()                                          [V]
 *                  walks environ (DATA 0x0046B0), compares up to '='
 *   0x001CB4   46  index()                                           [V]
 *   0x001CE2  166  malloc arena walker (called only by 0x001D88)
 *   0x001D88  252  _alloc(long) - the real first-fit allocator
 *   0x001E84   24  malloc(unsigned) - 16-bit size, widened, -> 0x001D88 [V]
 *   0x001E9C  102  free()  - prints "Bad pointer in free." (DATA 0x004ADE)
 *   0x001F02  164  pathfind(path, name, mode) - MWC-specific.  Semantics
 *                  inferred from its three call sites, body NOT read.
 *   0x001FA6   40  helper for realloc
 *   0x001FCE  258  _realloc(char *, long)
 *   0x0020D0   28  realloc(char *, unsigned) - word size wrapper        [V]
 *   0x0020EC   52  rindex()                                          [V]
 *   0x002120   56  strcmp() - returns a 16-bit int                    [V]
 *   0x002158   34  strlen() - returns a 16-bit int                    [V]
 *   0x00217A   56  strncpy()                                         [V]
 *   0x0021B2  162  system()                                          [V]
 *                  Builds the static argv at DATA 0x004AFA:
 *                      { getenv("SHELL") ? : "msh.prg", "-c", cmd, NULL }
 *                  locates the shell with
 *                      pathfind(getenv("PATH") ? : ",\\bin,\\usr\\bin",
 *                               argv[0], 4)
 *                  and calls 0x0034BA.  On failure it writes "No shell\n"
 *                  to fd 2 and returns -1.  So yes: EVERY make action goes
 *                  through a shell, and that shell is the Mark Williams
 *                  msh.prg unless $SHELL overrides it.  There is no
 *                  "simple command" fast path.
 *   0x002254   26  printf()  -> _doprnt(stdout, &fmt)
 *   0x00226E   84  fprintf() -> _doprnt(fp, &fmt)
 *   0x002286   84  sprintf() - PRESENT BUT NEVER CALLED.  Linked in
 *                  because it shares an object file with printf/fprintf;
 *                  it does not appear in funcmap.txt, which lists call
 *                  targets only.
 *   0x00299A  150  the "fake FILE on the stack" helper used by sprintf
 *   0x0022C2  876  _doprnt(FILE *, char **argp) - the whole conversion
 *                  engine; its 15-arm conversion table is decoded in
 *                  make-tables.md
 *   0x00262E  110  unsigned long -> decimal
 *   0x00269C  114  unsigned long -> octal/hex
 *   0x00270E   70  getc()
 *   0x002754   86  putc() (recursive: it calls itself for the flush case)
 *   0x0027AA   84  fopen()  -> 0x0027FE _openf (412 bytes)
 *   0x002A30  198  \
 *   0x002AF6  154   > exit-time buffer flushing
 *   0x002B90   50  /
 *   0x002BC2  102  fclose()
 *   0x002C28  808  fflush() / _flsbuf
 *   0x002F50  116  buffer allocation helper
 *   0x002FC4   26  exit()
 *   0x002FDE   60  the floating-point printf stub: prints
 *                  "You must compile with the -f flag to include printf()
 *                   floating point." and exits.  %e, %f and %g all land
 *                  here, so THIS BINARY CONTAINS NO FLOATING POINT AT ALL
 *                  -- see the codegen notes.
 *   0x003032 ..
 *   0x0032FA       the GEMDOS wrappers: open, creat, close, read, write,
 *                  lseek, unlink, isatty; all reached through 0x003B94
 *   0x00341A  110  \
 *   0x003488   50   > execve/Pexec, including the "ARGV=" long-command-line
 *   0x0034BA  476  /  encoding (DATA 0x004C28)
 *   0x003696    8  \
 *   0x00369E  136   > stat(), via Fsetdta/Fsfirst; the "?:\\*.*" pattern at
 *   0x003726  410  /  DATA 0x004C2E has its first byte patched with a drive
 *                     letter at 0x0037C0
 *   0x0038C0   38  time()                                            [V]
 *   0x0038E6   48  write()
 *   0x003916   90  \
 *   0x003970   54   \  the fd table, driven by the libc global at DATA
 *   0x0039A6  108   /  0x004C36 (initial value 0x004C3A, a 28-byte "CCAP"
 *   0x003A12   34  /   + 24 '?' buffer that crt0 repoints at the "ARGV="
 *                      environment value when one exists)
 *   0x003A34  352  \
 *   0x00439E   84   > Tgettime/Tgetdate, ctime/localtime, the month-offset
 *   0x0043F2   70  /  table at DATA 0x004C58 (11 longs) and the TIMEZONE
 *   0x004438   52     parser (DATA 0x004CD0)
 *   0x00446C  120
 *   0x0044E4  114
 *   0x003B94   16  gemdos() thunk: pops the return address into BSS
 *                  0x005780, trap #1, jumps back                      [V]
 *   0x003BA4   22  bios() thunk, same shape, trap #13, BSS 0x005784   [V]
 *   0x003BBA   38  \
 *   0x003BE0   34   > 32-bit divide/modulo runtime helpers, all jumping
 *   0x003C02   32  /  to 0x00449C.  Hand-written: they save d2-d3 with
 *                     movem to -(a7), which compiled code never does.
 *   0x003C22  218  \
 *   0x003CFC  278   > the rest of the time/date conversion group
 *   0x003E12  114  /
 *   0x003E84  462
 *   0x004052  378
 *   0x0041CC  138
 *   0x004256  212
 *   0x00432A  116
 *
 * (3) BSS 0x00565C .. 0x00579A, 318 bytes: libc state.  Only the two
 *     trap-thunk return-address slots (0x005780, 0x005784) are identified.
 *
 * (4) DATA 0x004C58 .. 0x004D64: the ctime/localtime tables (month
 *     offsets, day and month name strings, days-per-month, TIMEZONE).
 *     Sized and located, contents not decoded beyond what make-tables.md
 *     records, because make never calls into that group.
 *
 * Nothing in 0x000110 .. 0x001C68 -- make proper -- is left unread.
 *
 * ===========================================================================
 * ## What MWC-compiled application code looks like
 * ===========================================================================
 * See make-tables.md for the same list with the supporting addresses.  In
 * short, confirmed from this NON-compiler binary:
 *
 *  - int is 16 bits; it is pushed as a word and NOT widened at a call.
 *    A call site's stack adjustment is therefore a reliable argument
 *    signature: `addq.w #6,a7' after a call means (long, int).
 *  - Arguments are pushed right to left; the caller pops.
 *  - Callee-saved: d3-d7 and a3-a5.  Scratch: d0-d2, a0-a2.  CONFIRMED --
 *    no compiled function in this binary saves a0-a2 or d0-d2, and the
 *    allocation order is a5, a4, a3 then d7, d6, d5, d3.
 *  - Return value in d0 (d0.w for int, d0.l for long/pointer).
 *  - Frame: `link a6,#-N' then `movem.l regs,(a7)' -- the register save
 *    area is at the BOTTOM of the frame, locals count down from -4(a6),
 *    arguments up from 8(a6).  Restore is `movem.l -N(a6),regs; unlk; rts'.
 *  - The software float accumulator in d0:d1 could NOT be confirmed here:
 *    (Settled later from LIBC.A instead - see ../FLOAT-ABI.md.  d0:d1 is the
 *    return pair; the note below remains true of MAKE itself.)
 *    this binary contains no floating point at all (0x002FDE proves it),
 *    so that part of the ABI remains untested by MAKE.
 * ===========================================================================
 */
