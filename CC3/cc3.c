/*
 * cc3.c - reconstructed source for CC3.PRG
 *
 *      Mark Williams C for the Atari ST, Version 1.0.4
 *      Copyright 1984-1986, Mark Williams Co., Chicago.
 *
 * NOT the original source.  Reconstructed by disassembling CC3.PRG (21900
 * bytes, disk 1 of the 1.0.4 release).  The GEMDOS symbol table is empty,
 * so every identifier and comment here is ours.  Where the binary itself
 * names a routine in a diagnostic (genname, genival, iafield, dbtmake) we
 * use that name.
 *
 * Build stamp surviving at DATA 0x003F3E:
 *      /usr/src/c/m68000/st/n3/cc3   1986/6/25 20:05
 *
 * Segments:  TEXT 0x000000-0x003B6E (15214)   DATA 0x003B6E-0x00507E (5392)
 *            BSS  0x00507E-0x005412 (916)     no symbols, 1266 reloc bytes
 *
 *      0x000000-0x00010F   crt0
 *      0x000110-0x00181F   cc3 proper - 35 functions, ALL transcribed below
 *      0x001820-0x003B6D   bundled libc (malloc, stdio, GEMDOS wrappers)
 *
 * Confidence markers:
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, code paraphrased
 *      [I] identified from strings/call graph, body not transcribed
 *
 * WHAT cc3 IS.  cc3 is the assembly-text emitter.  It reads a stream of
 * tagged binary records and writes Mark Williams `as' source.  Two kinds of
 * record live in that stream:
 *
 *   - machine-level records - tag 12 carries a whole 68000 instruction
 *     (opcode index into a 137-entry table plus operands in 68000 effective-
 *     address encoding), tag 10 a frame size and register mask, tag 23 a
 *     section change, tags 6/20 storage and alignment.  These are what cc3
 *     is *for*: it turns them into ".globl", "move.l", ".comm", ".even".
 *
 *   - front-end records - tags 14,15,16,18,21,22 carry an unlowered
 *     expression tree.  cc3 cannot generate code for one; it prints it as an
 *     indented debug dump between two 64-column rules, and does so
 *     unconditionally, ignoring the emit flag.  That is what makes cc3 a
 *     usable viewer for cc1's output as well as cc2's.
 *
 * A correction to an earlier pass of this reconstruction: tag 12 was called
 * "R_DATA" and tags 26/27 "R_STRING"/"R_EXPR27".  Having read the handlers,
 * 12 is an instruction, 26 is a debug-info flush point and 27 is a debug
 * symbol-table entry.  See intermediate-format.md.
 *
 * Addresses in comments refer to CC3/text2.asm.
 */

#include <stdio.h>

/*
 * Two warnings are deliberate and are part of the result:
 *
 *  -Wformat        "%D" is Mark Williams printf's long conversion (see
 *                  _doprnt at 0x001AF2).  It is not gcc's, so gcc reads
 *                  "%D" as "%d" plus a stray 'D'.  Keeping the literal
 *                  is more useful than rewriting it to "%ld".
 *  -Wuninitialized exprnode() really does sprintf() through an
 *                  uninitialised pointer on its out-of-range branch.
 *                  See the comment at that line.
 */
#if defined(__GNUC__)
#pragma GCC diagnostic ignored "-Wformat"
#pragma GCC diagnostic ignored "-Wuninitialized"
#endif

/* ------------------------------------------------------------------ *
 *  Record tags                                                   [V]
 *
 *  translate() dispatches on the tag through a 31-entry jump table at
 *  the very start of DATA (0x003B6E), indexed by tag+1, so the valid
 *  tags are -1..29; the bound is "cmpi.w #$1e,d0 / bhi" on tag+1 at
 *  0x000276.  A parallel char *[] at 0x003D8E holds the printable name
 *  of each tag and is indexed by the tag itself; tags with no printable
 *  form have a NULL there, tags 26 and 27 point at an empty string.
 * ------------------------------------------------------------------ */

#define R_EOF          (-1)     /* getc() hit end of file            */
#define R_FILENAME       1      /* "file name"                       */
#define R_LABEL          2      /* local label definition            */
#define R_END            3      /* clean end of the stream           */
#define R_GLOBAL         4      /* "global label"                    */
#define R_STATIC         5      /* "static label"                    */
#define R_BLOCK          6      /* "block" - reserve N bytes (.blkb) */
#define R_PROLOG         7      /* "prolog"                          */
#define R_EPILOG         8      /* "epilog"                          */
#define R_AUTOS         10      /* frame size + register mask        */
#define R_JUMP          11      /* unconditional jump to a label     */
#define R_INSTR         12      /* one 68000 instruction             */
#define R_LINENO        13      /* "line number"                     */
#define R_RETEXPR       14      /* "return expression"               */
#define R_EFFEXPR       15      /* "effect expression"               */
#define R_SWEXPR        16      /* "switch expression"               */
#define R_SWBODY        17      /* "switch body"                     */
#define R_INITEXPR      18      /* "initialization expression"       */
#define R_INITABS       19      /* "initialize absolute block"       */
#define R_ALIGN         20      /* -> .even                          */
#define R_JTRUE         21      /* "jump if true"                    */
#define R_JFALSE        22      /* "jump if false"                   */
#define R_SEGMENT       23      /* enter a segment                   */
#define R_MODULE        24      /* "module name"                     */
#define R_COMMON        25      /* -> .comm                          */
#define R_DBLOC         26      /* debug location: flush symbols     */
#define R_DBSYM         27      /* one debug symbol-table entry      */
#define R_SEGGUESS      28      /* "segment guess" - rejected here   */
#define R_UNDEF         29      /* "undefined reference"             */

#define NTAG            30      /* tags 0..29 */

#define SZ_BLK           9      /* sizecode[9] == "Blk": a word follows */

#define NAMEMAX        128      /* getstring() limit everywhere         */

/* ------------------------------------------------------------------ *
 *  Static tables.  Bodies in cc3tab.h; addresses and the code that
 *  indexes each of them are recorded there.                       [V]
 * ------------------------------------------------------------------ */

extern char *tagname[];         /* 0x003D8E [29] indexed by tag          */
extern char *typename[];        /* 0x004004 [40] one-based, see cc3tab.h */
extern char *segname[];         /* 0x004C34 [11]                         */
extern char *sectname[];        /* 0x004884 [6]  .shri .link ...         */
extern char *endsect[];         /* 0x00489C [6]  all NULL in 1.0.4       */
extern char *leafname[];        /* 0x004A48 [10] Nil Icon Lcon ...       */
extern char *opname[];          /* 0x004A98 [48] + - * / ... Field       */
extern char *mdlname[];         /* 0x004C9C [10] all NULL                */
extern char *mdoname[];         /* 0x004CC4 [20] all NULL                */
extern char *regname[];         /* 0x004D14 [24] a7..d0 fpac None ...    */
extern char *sizecode[];        /* 0x004DC8 [14] S8 U8 S16 ... Ptb       */

struct instr {                  /* 0x004230, 6 bytes, 137 entries        */
    char *i_name;               /*  +0  mnemonic, NULL in the holes      */
    char  i_nargs;              /*  +4  operand count, read by doinstr   */
    char  i_class;              /*  +5  never read by cc3                */
};
extern struct instr itab[];

/* ------------------------------------------------------------------ *
 *  Statics.  DATA and BSS addresses from the instructions that touch
 *  them.  namebuf is exactly 128 bytes: it starts at 0x50C2 and infp
 *  begins at 0x5142.                                              [V]
 * ------------------------------------------------------------------ */

/* debug symbol node.  Layout fixed by dbtmake (0x000A68), which mallocs
 * strlen(dbtbuf) + 11 bytes: a 10-byte header and the text.        [V] */
struct dbt {
    short       d_seq;          /* +0  set to 255 by dbtmake            */
    struct dbt *d_next;         /* +2  queue link, walked by dbtqueue   */
    struct dbt *d_sub;          /* +6  sub-list link, walked by dbtlink */
    char        d_text[1];      /* +A  NUL-terminated line              */
};

struct dbt *dbthead;            /* 0x00004000  head of the pending queue  */
short   errcount;               /* 0x000049DC  bumped by error()          */
char   *progname;               /* 0x000049DE  = "cc3", used by report()  */

short   lineno;                 /* 0x0000507E  last R_LINENO              */
short   cursect;                /* 0x00005080  section genival last chose */
char    srcfile[64];            /* 0x00005082  report() prefix - never
                                 *             written by cc3, so the
                                 *             "%s: " prefix never prints */
char    namebuf[NAMEMAX];       /* 0x000050C2  string operand scratch     */
FILE   *infp;                   /* 0x00005142                            */
FILE   *outfp;                  /* 0x00005146                            */
unsigned char vflags[6];        /* 0x0000514A  filled by setvariant()    */
short   dbtseq;                 /* 0x00005150  R_DBSYM sequence counter   */
short   dbtflag;                /* 0x00005152  "this record is a fwd ref" */
char    dbtbuf[702];            /* 0x00005154  dbtread() line buffer,
                                 *             runs to the end of BSS     */

/* vflags[] bit assignments actually tested by the code                */
#define F_QUIET     0x40        /* vflags[1] (0x514B): report() says nothing */
#define F_EMIT      0x02        /* vflags[2] (0x514C): emit assembly;
                                 * clear => dump the record stream        */
#define EMITTING    (vflags[2] & F_EMIT)

int   translate(void);
void  usage(void);
int   getbyte(void);
void  getbytes(char *p);
short getword(void);
long  getdword(void);
void  getstring(char *buf, int max);
long  filepos(FILE *fp);
void  genname(int tag, char *s);
void  genival(int tag, int n);
void  expr(int tag);
void  exprnode(int depth);
void  banner(char *s);
void  prdouble(char *p);
void  badmdl(int op);
void  badmdo(int op);
void  doinstr(void);
void  iafield(struct instr *ip);
void  doautos(void);
void  docommon(void);
void  dodbloc(void);
void  dodbsym(int depth);
struct dbt *dbtread(int depth);
struct dbt *dbtmake(void);
struct dbt *dbtlink(struct dbt *head, struct dbt *node);
void  dbtqueue(struct dbt *node);
void  dbtflush(int upto);
void  error(char *fmt, int arg);
void  warning(char *fmt, int arg);
void  strict(char *fmt, int arg);
void  fatal(char *fmt, int arg);
void  report(char *fmt, char *ap, char *kind, int inflag);
void  ierror(char *msg, int arg);
void  nomem(char *who);
void  setvariant(char *s);

/* ------------------------------------------------------------------ *
 *  main                                                          [V]
 *  TEXT 0x000110
 *
 *  Note stderr is 0x00004EE6 and stdout 0x00004ECC; the two startup
 *  complaints go to stderr but every later diagnostic, via report(),
 *  goes to stdout.
 * ------------------------------------------------------------------ */

int
main(int argc, char **argv)
{
    progname = "cc3";                   /* 0x000114 */

    if (argc < 3)
        usage();                        /* 0x0001F4 */

    setvariant(argv[1]);                /* 0x0017BA */

    if ((infp = fopen(argv[2], "rb")) == NULL) {
        fprintf(stderr, "%s: cannot open.", argv[2]);
        exit(1);
    }

    if (argc == 4) {
        if ((outfp = fopen(argv[3], "wb")) == NULL) {
            fprintf(stderr, "%s: cannot create.", argv[3]);
            exit(1);
        }
    } else {
        outfp = stdout;                 /* 0x00004ECC */
    }

    exit(translate());
}

/* usage - 0x0001F4                                                [V] */
void
usage(void)
{
    fprintf(stderr, "Usage: cc3 variant input [output]");
    exit(1);
}

/* ------------------------------------------------------------------ *
 *  translate - the record loop                                   [V]
 *  TEXT 0x00021C
 *
 *  In dump mode every record is prefixed with its own offset in the
 *  input file: that is the "%ld:\t", and filepos() is a wrapper round
 *  lseek(fd, 0, SEEK_CUR).
 * ------------------------------------------------------------------ */

int
translate(void)
{
    long  pos;
    int   tag;
    short a, b, deflab, count;
    int   i, first;

    for (;;) {
        pos = filepos(infp);            /* 0x002060 */
        tag = getbyte();                /* 0x0014F2 */

        if (tag == R_EOF || tag == R_END)
            break;

        if (!EMITTING)
            fprintf(outfp, "%ld:\t", pos);

        if ((unsigned)(tag + 1) > NTAG)
            goto badtag;

        switch (tag) {

        /* ---- records carrying a name string ---- 0x00028E ---- */
        case R_FILENAME:
        case R_GLOBAL:
        case R_STATIC:
        case R_MODULE:
        case R_UNDEF:
            getstring(namebuf, NAMEMAX);
            if (EMITTING) {
                genname(tag, namebuf);              /* 0x00131C */
                break;
            }
            fprintf(outfp, "\t%s\t%s\n", tagname[tag], namebuf);
            if (tag == R_GLOBAL || tag == R_STATIC)
                fprintf(outfp, "\t%s:\n", namebuf);
            break;

        /* ---- local label ---- 0x00031C ---- */
        case R_LABEL:
            if (EMITTING) {
                genival(tag, getword());            /* 0x0013C8 */
                break;
            }
            fprintf(outfp, "L%d:\n", getword());
            break;

        /* ---- line number ---- 0x000362 ---- */
        case R_LINENO:
            lineno = getword();
            if (EMITTING) {
                genival(tag, lineno);
                break;
            }
            fprintf(outfp, "\t%s\t%d\n", tagname[tag], lineno);
            break;

        /* ---- reserve storage ---- 0x0003B4 ---- */
        case R_BLOCK:
            if (EMITTING) {
                genival(tag, getword());
                break;
            }
            fprintf(outfp, "%s\t%d\n", tagname[tag], getword());
            break;

        /* ---- prolog / epilog ---- 0x0003FE ----
         * No emit-mode branch: both are printed as "\tprolog" /
         * "\tepilog" even in assembly mode, where they are not valid
         * assembler.  cc2 evidently never emits them.
         */
        case R_PROLOG:
        case R_EPILOG:
            fprintf(outfp, "\t%s\n", tagname[tag]);
            break;

        /* ---- jump ---- 0x000422 ---- also unconditional ---- */
        case R_JUMP:
            fprintf(outfp, "\tjump\tL%d\n", getword());
            break;

        /* ---- enter a segment ---- 0x00043E ---- */
        case R_SEGMENT:
            if (EMITTING) {
                genival(tag, getbyte());
                break;
            }
            fprintf(outfp, "\tenter %s\n", segname[getbyte()]);
            break;

        /* ---- alignment ---- 0x000474 ---- */
        case R_ALIGN:
            if (EMITTING) {
                genival(tag, getbyte());
                break;
            }
            fprintf(outfp, "\talign %d\n", getbyte());
            break;

        /* ---- switch body ---- 0x000494 ----
         * default label, then a count, then that many
         * (value, label) pairs.  No emit-mode branch either.
         */
        case R_SWBODY:
            deflab = getword();
            count  = getword();
            fprintf(outfp, "%s\n", tagname[tag]);
            while (count-- > 0) {
                a = getword();
                b = getword();
                fprintf(outfp, "\t\t%d\tL%d\n", a, b);
            }
            fprintf(outfp, "\t\tdef\tL%d\n", deflab);
            break;

        /* ---- initialize an absolute block ---- 0x0004FE ----
         * a byte count followed by that many bytes.
         */
        case R_INITABS:
            fprintf(outfp, "byte block\t");
            count = getbyte();
            for (first = 1, i = 0; i < count; i++, first = 0) {
                if (!first)
                    fprintf(outfp, " ");
                fprintf(outfp, "%d", getbyte());
            }
            fprintf(outfp, "\n");
            break;

        /* ---- everything expression shaped ---- 0x000578 ---- */
        case R_RETEXPR:
        case R_EFFEXPR:
        case R_SWEXPR:
        case R_INITEXPR:
        case R_JTRUE:
        case R_JFALSE:
            expr(tag);                              /* 0x000B0A */
            break;

        case R_AUTOS:   doautos();   break;         /* 0x0011BA */
        case R_COMMON:  docommon();  break;         /* 0x0012B4 */
        case R_INSTR:   doinstr();   break;         /* 0x000F4A */
        case R_DBLOC:   dodbloc();   break;         /* 0x000638 */
        case R_DBSYM:   dodbsym(1);  break;         /* 0x0005CE */

        /*
         * Tags 0, 3, 9 and 28 all land on the same arm.  Note that
         * "segment guess" (28) has a name in the table but no handler:
         * cc2 evidently stopped emitting it, and cc3 rejects it.
         */
        default:
badtag:
            ierror("bad op %d", tag);               /* 0x001780 */
            break;
        }
    }

    if (tag != R_END)
        fatal("unexpected EOF", 0);                 /* 0x001616 */

    return 0;
}

/* ------------------------------------------------------------------ *
 *  expr - print one expression record                            [V]
 *  TEXT 0x000B0A
 *
 *  Reached for tags 14,15,16,18,21,22.  The emit flag is NEVER tested
 *  here: an expression record always produces this debug dump, even in
 *  assembly mode.  The record is bracketed by two 64-column rules.
 *
 *      return expression ----------------------------------------
 *              <tree>
 *              ---------------------------------------------------
 *
 *  For the two conditional-jump tags the target label is part of the
 *  banner and is read BEFORE the tree.
 * ------------------------------------------------------------------ */

void
expr(int tag)
{
    strcpy(namebuf, tagname[tag]);              /* 0x001A40 */

    if (tag == R_JTRUE || tag == R_JFALSE)
        sprintf(namebuf, "%s to L%d", tagname[tag], getword());

    banner(namebuf);                            /* 0x000EDE */
    exprnode(0);                                /* 0x000BA6 */
    putc('\t', outfp);
    banner((char *)0);
}

/*
 * banner - "<text> " padded to column 64 with '-', then newline.
 * A NULL argument gives 64 dashes.  0x000EDE                    [V]
 */
void
banner(char *s)
{
    int n = 64;

    if (s != (char *)0) {
        fprintf(outfp, "%s ", s);
        n -= strlen(s) + 1;
    }
    while (--n >= 0)
        putc('-', outfp);
    putc('\n', outfp);
}

/* ------------------------------------------------------------------ *
 *  exprnode - one node of the expression tree                     [V]
 *  TEXT 0x000BA6, 824 bytes, recursive (calls itself from 0x000E7C,
 *  0x000EBC and 0x000ECC).  `depth' is the indent, in spaces, and grows
 *  by 2 per level.
 *
 *  Wire format of a node:
 *
 *      word  op        0 = Nil, ends this operand slot
 *      byte  size      index into sizecode[]
 *     [word  nbytes]   only when size == Blk (9)
 *      ... op-specific payload, see the switch ...
 *
 *  Every operator node has EXACTLY TWO operand slots; a unary operator
 *  fills the second with a Nil node (op == 0), which is why op 0 has a
 *  name ("Nil") that is never printed - the function returns before the
 *  name lookup.  Field (67) has one.  Leaves have none.
 *
 *  The op is looked up in four adjacent ranges; only two of the four
 *  tables have any names in them.  Nothing bounds-checks `size'.
 * ------------------------------------------------------------------ */

void
exprnode(int depth)
{
    int   op, size, i;
    short off;
    int   seg, base, width;
    char *cp;
    char  dbuf[8];

    if ((op = getword()) == 0)          /* 0x000BAE: Nil ends the slot */
        return;

    putc('\t', outfp);                  /* 0x000BBA */
    for (i = 0; i < depth; i++)         /* 0x000BD0 */
        putc(' ', outfp);

    if (op < 10)                        /* 0x000BEC */
        cp = leafname[op];
    else if (op < 20)                   /* 0x000C08 */
        cp = mdlname[op - 10];          /* every entry NULL */
    else if (op < 80)                   /* 0x000C22 */
        cp = opname[op - 20];           /* only 48 valid: op 20..67 */
    else if (op < 100)                  /* 0x000C3C */
        cp = mdoname[op - 80];          /* every entry NULL */
    else
        /*
         * 0x000C56.  Verified: cp is written into without ever having
         * been set, and nothing stores a buffer address into it on any
         * path.  A genuine bug on a should-never-happen branch.
         */
        sprintf(cp, "Bad == %d", op);

    size = getbyte();                                   /* 0x000C6C */
    fprintf(outfp, "%s %s ", cp, sizecode[size]);       /* 0x000C88 */

    if (size == SZ_BLK)                                 /* 0x000C9E */
        fprintf(outfp, "(%d bytes) ", getword());

    /* 0x000CC2: 9-case linear search table at DATA 0x003BEA,
     * six bytes per entry (case word + target long), default 0x000E88. */
    switch (op) {

    case 1:                                     /* Icon  0x000CFE */
        fprintf(outfp, "%d", getword());
        break;

    case 2:                                     /* Lcon  0x000D1E */
        fprintf(outfp, "%ld", getdword());
        break;

    case 3:                                     /* Dcon  0x000D3E */
        getbytes(dbuf);                         /* 8 raw bytes */
        prdouble(dbuf);                         /* prints nothing - stub */
        break;

    case 7:                                     /* Reg   0x000D58 */
        fprintf(outfp, "%s", regname[getword()]);
        break;

    case 8:                                     /* Aid   0x000D74 */
    case 9:                                     /* Pid            */
        fprintf(outfp, "at %d", getword());
        break;

    case 5:                                     /* Lid   0x000D84 */
    case 6:                                     /* Gid            */
        off = getword();
        seg = getbyte();
        fprintf(outfp, "%s.", segname[seg]);
        if (op == 5)
            fprintf(outfp, "L%d", getword());
        else {
            getstring(namebuf, NAMEMAX);
            fprintf(outfp, "%s", namebuf);
        }
        if (off != 0) {
            if (off > 0)
                putc('+', outfp);
            fprintf(outfp, "%d", off);
        }
        break;

    case 67:                                    /* Field 0x000E42 */
        base  = getbyte();
        width = getbyte();
        fprintf(outfp, "base=%d width=%d", base, width);
        exprnode(depth + 2);
        break;

    default:                                    /* 0x000E88 */
        if (op < 20) {
            badmdl(op);                         /* fatal, never returns */
            break;
        }
        if (op >= 80) {
            badmdo(op);                         /* fatal, never returns */
            return;
        }
        fprintf(outfp, "\n");                   /* 0x000EA0 */
        exprnode(depth + 2);                    /* left  */
        exprnode(depth + 2);                    /* right */
        return;                                 /* children print their own \n */
    }
    putc('\n', outfp);                          /* 0x000CDC */
}

/*
 * prdouble - 0x00126A.  Takes the address of the eight bytes read for a
 * Dcon and does nothing at all: it links, loads the argument into a5,
 * restores and returns.  22 bytes, no calls.  So cc3 reads a double
 * constant correctly but never prints its value.                  [V]
 */
void
prdouble(char *p)
{
}

/* badmdl - 0x001280.  op < 20 with no handler.                    [V] */
void
badmdl(int op)
{
    fatal("Bad mdl: %d", op);
}

/* badmdo - 0x00129A.  op >= 80 with no handler.                   [V] */
void
badmdo(int op)
{
    fatal("Bad mdo: %d", op);
}

/* ------------------------------------------------------------------ *
 *  doinstr - tag 12, one 68000 instruction                        [V]
 *  TEXT 0x000F4A
 *
 *      byte  opcode      index into itab[137]  (0x004230, stride 6)
 *      n x   EA operand  n = itab[opcode].i_nargs
 *
 *  There is no emit-mode branch: a tag-12 record prints as assembler in
 *  both modes.  Neither the opcode nor the operand count is checked.
 * ------------------------------------------------------------------ */

void
doinstr(void)
{
    struct instr *ip;
    int i, n;

    putc('\t', outfp);
    ip = &itab[getbyte()];              /* 0x000F6E: muls #6 */
    fprintf(outfp, "%s", ip->i_name);
    n = ip->i_nargs;
    for (i = 0; i < n; i++) {
        if (i == 0)
            putc('\t', outfp);
        else
            fprintf(outfp, ", ");
        iafield(ip);
    }
    putc('\n', outfp);
}

/* ------------------------------------------------------------------ *
 *  iafield - one effective address                                [V]
 *  TEXT 0x000FF6.  Named by its own diagnostic, "iafield: bad mode".
 *
 *      word  ea      bits 0-2  register number
 *                    bits 3-5  68000 mode field
 *                    bits 0-5  full 68000 EA byte, for the 0x38 group
 *                    0x1000    a signed word displacement follows
 *                    0x2000    a long displacement follows
 *                    0x4000    a word label number follows -> "Lnnn"
 *                    0x8000    a NUL-terminated symbol name follows
 *     [word | long   displacement]
 *     [word | string relocation target]
 *
 *  Only one of 0x1000/0x2000 and one of 0x4000/0x8000 is honoured, in
 *  that order.  Registers print in OCTAL ("d%o", "a%o") - harmless,
 *  since the field is three bits.  "%D" is Mark Williams printf for a
 *  long.
 * ------------------------------------------------------------------ */

void
iafield(struct instr *ip)
{
    int  ea, mode, reg;
    long disp;

    ea = getword();                                     /* 0x001002 */

    if (ea & 0x1000)                                    /* 0x00100C */
        disp = (long)getword();
    else if (ea & 0x2000)                               /* 0x001020 */
        disp = getdword();
    else
        disp = 0L;

    if (ea & 0x4000)                                    /* 0x001032 */
        sprintf(namebuf, "L%d", getword());
    else if (ea & 0x8000)                               /* 0x00105A */
        getstring(namebuf, NAMEMAX);
    else
        namebuf[0] = '\0';

    mode = ea & 0x3F;                                   /* 0x00107A */
    reg  = ea & 0x07;

    switch (ea & 0x38) {        /* table 0x003C26, 8 cases + default */

    case 0x00: fprintf(outfp, "d%o", reg);      return; /* Dn        */
    case 0x08: fprintf(outfp, "a%o", reg);      return; /* An        */
    case 0x10: fprintf(outfp, "(a%o)", reg);    return; /* (An)      */
    case 0x18: fprintf(outfp, "(a%o)+", reg);   return; /* (An)+     */
    case 0x20: fprintf(outfp, "-(a%o)", reg);   return; /* -(An)     */
    case 0x28: fprintf(outfp, "%D(a%o)", disp, reg); return; /* d(An) */

    case 0x30:                                          /* 0x001116 */
    case 0x38:
        if (mode != 0x3C && mode != 0x38 && mode != 0x39)
            fatal("iafield: bad mode: %x", ea);
        if (mode == 0x3C)                       /* immediate */
            putc('#', outfp);
        if (namebuf[0] != '\0') {
            fprintf(outfp, "%s", namebuf);
            if (disp > 0)
                putc('+', outfp);
            if (disp != 0)
                fprintf(outfp, "%D", disp);
        } else
            fprintf(outfp, "%D", disp);
        return;

    default:                                            /* 0x0011B0 */
        return;                                 /* prints nothing */
    }
}

/* ------------------------------------------------------------------ *
 *  doautos - tag 10                                               [V]
 *  TEXT 0x0011BA
 *
 *      word  size    bytes of automatic storage in the frame
 *      word  mask    registers used; bit k is 68000 register k, i.e.
 *                    bits 0-7 d0..d7, bits 8-15 a0..a7.  (The loop runs
 *                    i from 15 down to 0 testing bit 0 and shifting
 *                    right, printing regname[i]; regname is a7..a0,
 *                    d7..d0, so bit 0 selects regname[15] == "d0".)
 *
 *  In assembly mode the whole line is prefixed with "/", the Mark
 *  Williams assembler comment character, so it is informational only.
 *  Registers are separated by '|'.
 * ------------------------------------------------------------------ */

void
doautos(void)
{
    int size, mask, i, sep;

    size = getword();
    mask = getword();

    if (EMITTING)
        fprintf(outfp, "/");
    fprintf(outfp, "\tautos\t%d", size);

    sep = '\t';
    for (i = 15; i >= 0; i--) {
        if (mask & 1) {
            fprintf(outfp, "%c%s", sep, regname[i]);
            sep = '|';
        }
        mask >>= 1;
    }
    fprintf(outfp, "\n");
}

/* ------------------------------------------------------------------ *
 *  docommon - tag 25                                              [V]
 *  TEXT 0x0012B4
 *
 *      string name
 *      word   size
 * ------------------------------------------------------------------ */

void
docommon(void)
{
    getstring(namebuf, NAMEMAX);
    if (EMITTING)
        fprintf(outfp, "\t.comm\t");
    else
        fprintf(outfp, "common\t");
    fprintf(outfp, "%s, %d\n", namebuf, getword());
}

/* ------------------------------------------------------------------ *
 *  Debug information: tags 26 and 27                              [V]
 *
 *  A tag-27 record describes one symbol.  cc3 formats it into a text
 *  line, wraps it in a struct dbt, stamps it with a running sequence
 *  number and QUEUES it.  A tag-26 record names a sequence number and
 *  releases every queued symbol up to it, printing the lines at that
 *  point in the output (commented out with "/" in assembly mode).  That
 *  two-step exists so cc1/cc2 can describe a symbol as soon as it is
 *  parsed but have the text appear at the right place in the code.
 * ------------------------------------------------------------------ */

/* dodbsym - tag 27.  0x0005CE                                     [V] */
void
dodbsym(int depth)
{
    struct dbt *p;

    dbtflag = 0;
    p = dbtread(depth);                 /* 0x000684 */
    p->d_seq = dbtseq;
    dbtqueue(p);                        /* 0x000988 */

    /*
     * Flush at once when dumping.  When emitting, only if this was not
     * a forward struct/union reference (dbtflag) and the queue had been
     * empty (p is now the head).
     */
    if (!EMITTING || (dbtflag == 0 && p == dbthead))
        dbtflush(dbtseq);               /* 0x0009BA */
    dbtseq++;
}

/* dodbloc - tag 26.  0x000638                                     [V] */
void
dodbloc(void)
{
    int seq;

    seq = getword();
    if (EMITTING)
        dbtflush(seq);
    else
        fprintf(outfp, " debug location #%d\n", seq);
}

/* ------------------------------------------------------------------ *
 *  dbtread - parse one debug symbol into dbtbuf                   [V]
 *  TEXT 0x000684, 772 bytes, recursive for struct/union members.
 *
 *      byte   class    index into typename[] (0x004004, ONE-based)
 *      word   line     source line
 *     [word   value]        class 0x1F..0x25: offset / register / value
 *     [byte width, byte shift, word offset]
 *                           class >= 0x26: bit field
 *      string name
 *      then a chain of type bytes, each an index into the same
 *      typename[] table:
 *          < 0x0C   base type, followed by a word size, printed as
 *                   ":<n>" except for classes 0 and 0x10; chain ends
 *          0x0C..0x11  derived (struct/union/enum/ptr/func/array),
 *                   followed by a word size, chain continues
 *          0x12     struct/union body: word member count, then that
 *                   many nested symbols; chain ends with "\t}"
 *          0x13     named reference: word, then a string; chain ends
 *          >= 0x15  ierror("unrecognized type byte") - fatal
 *
 *  Class 0x1D or 0x1E sets dbtflag, which suppresses the immediate
 *  flush in dodbsym.
 * ------------------------------------------------------------------ */

struct dbt *
dbtread(int depth)
{
    struct dbt *head = (struct dbt *)0;
    char *cp = dbtbuf;
    int i, n, cls, ty, width, shift, cnt;

    *cp = '\0';
    if (EMITTING || depth > 1)                          /* 0x000698 */
        for (i = 0; i < depth; i++)
            *cp++ = '\t';

    cls = getbyte();                                    /* 0x0006BE */
    n   = getword();
    sprintf(cp, "line %d:", n);         cp += strlen(cp);
    if (typename[cls]) {
        sprintf(cp, " %s", typename[cls]);
        cp += strlen(cp);
    }
    if (cls == 0x1D || cls == 0x1E)                     /* 0x000732 */
        dbtflag = 1;

    if (cls >= 0x1F) {                                  /* 0x000746 */
        if (cls < 0x26) {
            sprintf(cp, " %d", getword());
            cp += strlen(cp);
        } else {
            width = getbyte();
            shift = getbyte();
            if (width != 0) {
                sprintf(cp, " (width:%d, shift:%d)", width, shift);
                cp += strlen(cp);
            }
            sprintf(cp, ":%d", getword());
            cp += strlen(cp);
        }
    }

    getstring(namebuf, NAMEMAX);                        /* 0x0007C8 */
    sprintf(cp, " '%s'", namebuf);      cp += strlen(cp);

    for (;;) {                                          /* 0x0007FE */
        ty = getbyte();
        if (ty >= 0x15) {
            ierror("unrecognized type byte: %d", ty);
            continue;                                   /* fatal anyway */
        }
        if (typename[ty]) {
            sprintf(cp, " %s", typename[ty]);
            cp += strlen(cp);
        }
        if (ty < 0x12) {                                /* 0x00084E */
            n = getword();
            if (ty != 0 && ty != 0x10) {
                sprintf(cp, ":%d", n);
                cp += strlen(cp);
            }
        }
        if (ty == 0x12) {                               /* 0x00088A */
            depth++;
            cnt = getword();
            sprintf(cp, " %d {\n", cnt);        /* cp deliberately not
                                                * advanced: this ends
                                                * the opening line */
            head = dbtmake();
            while (cnt > 0) {
                dbtlink(head, dbtread(depth));
                cnt--;
            }
            depth--;
            cp = dbtbuf;
            strcpy(cp, "\t}");
            cp += strlen(cp);
            break;
        }
        if (ty == 0x13) {                               /* 0x000904 */
            getword();
            getstring(namebuf, NAMEMAX);
            sprintf(cp, " '%s'", namebuf);
            cp += strlen(cp);
            break;
        }
        if (ty >= 0x0C)                                 /* 0x00093C */
            continue;
        break;
    }

    sprintf(cp, "\n");                                  /* 0x00095A */
    return dbtlink(head, dbtmake());
}

/*
 * dbtmake - wrap dbtbuf in a fresh node.  0x000A68            [V]
 * malloc(strlen(dbtbuf) + 11); on failure nomem("dbtmake"), which is
 * where that name comes from.
 */
struct dbt *
dbtmake(void)
{
    struct dbt *p;

    p = (struct dbt *)malloc(strlen(dbtbuf) + 11);
    if (p == (struct dbt *)0)
        nomem("dbtmake");
    p->d_seq  = 255;                    /* moveq #$ff / move.w */
    p->d_sub  = (struct dbt *)0;
    p->d_next = (struct dbt *)0;
    strcpy(p->d_text, dbtbuf);
    return p;
}

/*
 * dbtlink - append `node' to the end of `head's sub-chain.  0x000ACA
 * With a NULL head it simply returns node, which is how a non-struct
 * symbol comes back as a single node.                            [V]
 */
struct dbt *
dbtlink(struct dbt *head, struct dbt *node)
{
    struct dbt *p;

    if (head == (struct dbt *)0)
        return node;
    for (p = head; p->d_sub != (struct dbt *)0; p = p->d_sub)
        ;
    p->d_sub = node;
    return head;
}

/* dbtqueue - append to the tail of the pending queue.  0x000988   [V] */
void
dbtqueue(struct dbt *node)
{
    struct dbt **pp;

    for (pp = &dbthead; *pp != (struct dbt *)0; pp = &(*pp)->d_next)
        ;
    *pp = node;
}

/*
 * dbtflush - print and free every queued node whose sequence number is
 * <= upto, together with its whole sub-chain.  0x0009BA           [V]
 * In assembly mode each line is prefixed with the assembler comment
 * character "/".  Note the sub-nodes are never freed - only the head of
 * each queue entry is.
 */
void
dbtflush(int upto)
{
    struct dbt *p, *q;

    while ((p = dbthead) != (struct dbt *)0 && p->d_seq <= upto) {
        dbthead = p->d_next;
        if (EMITTING)
            fputs("/", outfp);
        fputs(p->d_text, outfp);
        for (;;) {
            q = p->d_sub;
            free((char *)p);
            if (q == (struct dbt *)0)
                break;
            if (EMITTING)
                fputs("/", outfp);
            fputs(q->d_text, outfp);
            p = q;
        }
    }
}

/* ------------------------------------------------------------------ *
 *  genname - assembly for a record carrying a name                [V]
 *  TEXT 0x00131C.  Named by its own diagnostic.  5-case linear search
 *  table at DATA 0x003C5C.  "/" is the assembler's comment character.
 * ------------------------------------------------------------------ */

void
genname(int tag, char *s)
{
    switch (tag) {
    case R_FILENAME:
        fprintf(outfp, "%s\tfile name %s\n", "/", s);
        break;
    case R_GLOBAL:
        fprintf(outfp, "\t.globl %s\n%s:\n", s, s);
        break;
    case R_STATIC:
        fprintf(outfp, "%s:\n", s);
        break;
    case R_MODULE:
        fprintf(outfp, "%s\tmodule name %s\n", "/", s);
        break;
    case R_UNDEF:
        fprintf(outfp, "%s\tundefined reference %s\n", "/", s);
        break;
    default:
        fatal("genname: bad op: %d", tag);
    }
}

/* ------------------------------------------------------------------ *
 *  genival - assembly for a record carrying a number              [V]
 *  TEXT 0x0013C8.  5-case linear search table at DATA 0x003C80.
 *
 *  The R_SEGMENT arm is the interesting one: it closes the current
 *  section by printing endsect[cursect] and opens the new one with
 *  sectname[cursect].  endsect[] is six NULL pointers in 1.0.4, so
 *  only the opening directive is ever printed.  Both tables have SIX
 *  entries while segname[] has eleven, and they line up one for one
 *  with segments 0..5:
 *
 *      0 code   .shri     3 string .strn
 *      1 link   .link     4 data   .prvd
 *      2 pure   .shrd     5 bss    .bssd
 *
 *  Segments 6..10 (any, stack, alien, debug, symbol) have no directive
 *  and would index past the table.
 * ------------------------------------------------------------------ */

void
genival(int tag, int n)
{
    char *p;

    switch (tag) {
    case R_LABEL:
        fprintf(outfp, "L%d:\n", n);
        break;
    case R_BLOCK:
        fprintf(outfp, "\t.blkb\t0x%x\n", n);
        break;
    case R_LINENO:
        fprintf(outfp, "%s\tline number %d\n", "/", n);
        break;
    case R_ALIGN:
        /* the alignment value is read but not used: always .even */
        fprintf(outfp, "\t.even\n");
        break;
    case R_SEGMENT:
        if (cursect >= 0 && (p = endsect[cursect]) != (char *)0)
            fprintf(outfp, "\n\t%s\n\n", p);
        cursect = n;
        if (cursect >= 0 && (p = sectname[cursect]) != (char *)0)
            fprintf(outfp, "\n\t%s\n\n", p);
        break;
    default:
        fatal("genival: bad op: %d", tag);
    }
}

/* ------------------------------------------------------------------ *
 *  Reading the intermediate file                                 [V]
 *
 *  Everything is big endian and unaligned - each multi-byte quantity is
 *  read a byte at a time straight into the object, which is why the
 *  format is byte-order dependent but not alignment dependent.
 * ------------------------------------------------------------------ */

/* getbyte - 0x0014F2 */
int
getbyte(void)
{
    return getc(infp);
}

/* getbytes - 8 raw bytes, used for a double.  0x001508 */
void
getbytes(char *p)
{
    int n;

    for (n = 8; n != 0; n--)
        *p++ = getbyte();
}

/* getword - 0x00152C */
short
getword(void)
{
    short v;
    char *p = (char *)&v;
    int   n;

    for (n = 2; n != 0; n--)
        *p++ = getbyte();
    return v;
}

/* getdword - 0x001554 */
long
getdword(void)
{
    long  v;
    char *p = (char *)&v;
    int   n;

    for (n = 4; n != 0; n--)
        *p++ = getbyte();
    return v;
}

/*
 * getstring - read a NUL-terminated name.  0x00157C              [V]
 * The whole string is always consumed; only the first max-1 bytes are
 * stored.  Every caller passes 128, the size of namebuf.
 */
void
getstring(char *buf, int max)
{
    int c;

    while ((c = getbyte()) != 0) {
        if (max > 1) {
            *buf++ = c;
            max--;
        }
    }
    *buf = '\0';
}

/*
 * filepos - the offset of the record about to be read.  0x002060
 * Reaches into the FILE for the descriptor at offset 0x17 and calls
 * lseek(fd, 0L, SEEK_CUR); -1 comes back as 0xFF.
 */
long
filepos(FILE *fp)
{
    long pos;

    pos = lseek(fp->_file, 0L, 1);              /* 0x002A98 */
    if (pos == -1L)
        return 0xFF;
    return pos;
}

/* ------------------------------------------------------------------ *
 *  Diagnostics.  This is Mark Williams' shared compiler error module,
 *  linked into every pass; error(), warning() and strict() are present
 *  but never called from cc3.                                     [V]
 *
 *  Everything here writes to STDOUT, not stderr.
 * ------------------------------------------------------------------ */

/* error - 0x0015AE (uncalled in cc3) */
void
error(char *fmt, int arg)
{
    report(fmt, (char *)&arg, (char *)0, 0);
    errcount++;
}

/* warning - 0x0015D2 (uncalled in cc3) */
void
warning(char *fmt, int arg)
{
    report(fmt, (char *)&arg, "Warning", 0);
}

/* strict - 0x0015F4 (uncalled in cc3) */
void
strict(char *fmt, int arg)
{
    report(fmt, (char *)&arg, "Strict", 0);
}

/* fatal - 0x001616 */
void
fatal(char *fmt, int arg)
{
    report(fmt, (char *)&arg, "Fatal error", 1);
    exit(2);
}

/*
 * report - 0x001646                                               [V]
 * `ap' walks the caller's argument list.  Only three conversions exist,
 * dispatched through a 3-case table at DATA 0x003CA4; anything else is
 * copied through literally.
 *
 *      %d  short, 2 bytes of the argument list
 *      %s  char *, 4 bytes
 *      %p  long,  4 bytes, printed as %lx
 *
 *  vflags[1] & 0x40 silences the whole function.
 */
void
report(char *fmt, char *ap, char *kind, int inflag)
{
    int c;

    if (vflags[1] & F_QUIET)
        return;
    if (lineno)
        printf("%d: ", lineno);
    if (srcfile[0])
        printf("%s: ", srcfile);
    if (inflag && progname)
        printf("In %s: ", progname);
    if (kind)
        printf("%s: ", kind);

    while ((c = *fmt++) != '\0') {
        if (c != '%') {
            putc(c, stdout);
            continue;
        }
        switch (c = *fmt++) {
        case 'd':
            printf("%d", *(short *)ap);
            ap += 2;
            break;
        case 's':
            printf("%s", *(char **)ap);
            ap += 4;
            break;
        case 'p':
            printf("%lx", *(long *)ap);
            ap += 4;
            break;
        default:
            putc(c, stdout);
            break;
        }
    }
    putc('\n', stdout);
}

/*
 * ierror - 0x001780                                               [V]
 * Verified instruction by instruction, because the result is strange:
 * the caller's message and argument are DISCARDED.  The body is
 *      move.l 8(a6),d0 / subi.l #0,d0 / ext.l d0
 *      -> fatal("Internal compiler error: %p", d0)
 * that is, it passes the low 16 bits of its own first argument - the
 * address of the caller's format string - sign extended, and prints
 * that in hex.  Both call sites, translate()'s bad-tag arm and
 * dbtread()'s bad-type-byte arm, pass a format plus a value that never
 * reach the output.  So cc3 CANNOT tell you which tag it choked on; it
 * prints something like
 *      cc3: Fatal error: Internal compiler error: 3fe7
 * where 3fe7 is the address of the string "bad op %d" in its own DATA.
 * Corrects an earlier pass, which read this as error("bad op %d", tag).
 */
void
ierror(char *msg, int arg)
{
    fatal("Internal compiler error: %p", (int)(msg - (char *)0));
}

/*
 * nomem - 0x0017A4.  The caller's name is accepted and ignored.   [V]
 */
void
nomem(char *who)
{
    fatal("Out of space", 0);
}

/* ------------------------------------------------------------------ *
 *  setvariant - decode argv[1]                                    [V]
 *  TEXT 0x0017BA
 *
 *  argv[1] is a hex string.  Digit pairs fill six bytes starting at
 *  BSS 0x0000514A, high nibble first, OR-ed in.  Decoding stops at the
 *  first NUL or at any character that is not an uppercase hex digit -
 *  the test is (c - '0') < 10 unsigned, else (c - '0' - 7) < 16
 *  unsigned, so lower case is rejected.
 *
 *  Only two bits are ever tested: vflags[1] & 0x40 silences report(),
 *  vflags[2] & 0x02 selects assembly emission.  The compiler driver
 *  passes D23402000000, which is exactly vflags[2] == 0x02.
 * ------------------------------------------------------------------ */

void
setvariant(char *s)
{
    int i, sh, c;

    for (i = 0; i < 6; i++) {
        for (sh = 4; sh >= 0; sh -= 4) {
            if ((c = *s++) == '\0')
                return;
            c -= '0';
            if ((unsigned)c >= 10) {
                c -= 7;
                if ((unsigned)c >= 16)
                    return;
            }
            vflags[i] |= c << sh;
        }
    }
}

/* ------------------------------------------------------------------ *
 *  What is not reconstructed                                      [I]
 *
 *  Nothing in cc3 proper.  All 35 functions between 0x000110 and
 *  0x00181F have bodies above; the three uncalled ones (error, warning,
 *  strict) come from the shared error module and are marked as such.
 *
 *  Not reconstructed, and not worth reconstructing:
 *
 *      0x000000-0x00010F   crt0: GEMDOS basepage fixup, argv build,
 *                          calls main at 0x000110, exit at 0x002878
 *
 *      0x001820-0x003B6D   the bundled library (8782 bytes).  Landmarks:
 *          0x001820  malloc arena growth (calls sbrk at 0x002C70)
 *          0x0018C6  malloc/free block splitter
 *          0x0019C2  malloc(word)          0x0019DA  free
 *          0x001A40  strcpy                0x001A62  strlen
 *          0x001A84  printf                0x001A9E  fprintf
 *          0x001AB6  sprintf (builds a fake FILE on the stack via
 *                    0x00224E, then _doprnt, then putc(0))
 *          0x001AF2  _doprnt (876 bytes)
 *          0x001F3E  getc                  0x001F84  fputs
 *          0x001FB6  fputc - note it maps '\n' to CR LF when the FILE
 *                    flag byte at +0x16 has bit 3 set
 *          0x00200C  fopen                 0x002060  filepos (above)
 *          0x002878  exit                  0x002A98  lseek
 *          0x0031AE  GEMDOS trap trampoline
 *          0x00323C onward: GEMDOS file primitives
 *
 *  Two things read but deliberately not modelled here:
 *      - the FILE layout (fd at +0x17, flags at +0x16, count at +0xC,
 *        buffer pointer at +0, overflow function pointer at +0x12)
 *      - the exact stdio buffering, which does not affect the format.
 * ------------------------------------------------------------------ */

/*
 * Diagnostics, verbatim from DATA:
 *      %s: cannot open.                    %s: cannot create.
 *      Usage: cc3 variant input [output]
 *      unexpected EOF          (twice: 0x003FD8 and 0x003FF1)
 *      bad op %d                           unrecognized type byte: %d
 *      Bad == %d                           Bad mdl: %d
 *      Bad mdo: %d                         iafield: bad mode: %x
 *      genname: bad op: %d                 genival: bad op: %d
 *      dbtmake                             Out of space
 *      Internal compiler error: %p
 *      Warning     Strict      Fatal error     In %s:
 */
