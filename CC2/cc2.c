/*
 * cc2.c - reconstructed source for CC2.PRG
 *
 *      Mark Williams C for the Atari ST, Version 1.0.4
 *      Copyright 1984-1986, Mark Williams Co., Chicago.
 *
 * NOT the original source.  Reconstructed by disassembling CC2.PRG (33212
 * bytes, dated 1986-06-01, disk 1 of the 1.0.4 release).  The GEMDOS symbol
 * table is empty, so every identifier and comment here is ours.
 *
 * Build stamp surviving in DATA:
 *      /usr/src/c/m68000/st/n2/cc2   1986/6/5 23:03
 *
 * Segments:  TEXT 0x000000-0x006ECC   DATA 0x006ECC-0x007B3A
 *            BSS  0x007B3A-0x008298   no symbols, 1638 reloc bytes
 *
 * Confidence markers:
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, code paraphrased
 *      [I] identified from strings/call graph, body not transcribed
 *
 * cc2 is the back end.  Unlike cc3 (which only prints), cc2 is a real
 * code generator: it reads an instruction stream, runs a peephole
 * optimiser over it, resolves span-dependent branches, and writes a
 * binary object file.
 *
 * CORRECTION: "150-opcode" was a guess, made before the opcode table
 * was found.  The instruction table at DATA 0x007262 has exactly 122
 * six-byte entries (0x007262..0x00753D, bounded by the 64-byte
 * addressing-mode table that starts at 0x00753E), so the opcode space
 * is 0..121.  See CC2/cc2-tables.md.  Its usage line is
 *      Usage: cc2 variant in out [temp]
 * and the fourth argument is why the driver hands cc2 a third file that
 * no other pass gets (p_aux in the driver's pass table).
 *
 * Addresses in comments refer to CC2/text2.asm.
 */

#include <stdio.h>

/* ------------------------------------------------------------------ *
 *  Variant flags                                                 [V]
 *
 *  setvariant() (0x004714) turns argv[1] into two flag bytes in BSS.
 * ------------------------------------------------------------------ */

#define F_ONEPASS   0x02        /* vflags1: write the object directly  */
#define F_STATS     0x04        /* vflags2: report optimiser counters  */

unsigned char vflags1;          /* 0x00007D46 */
unsigned char vflags2;          /* 0x00007D45 */

FILE   *infp;                   /* 0x00007C3A */
FILE   *outfp;                  /* 0x00007C3E */
char   *progname;               /* 0x00007892, set to "cc2"            */
short   errcount;               /* 0x00007890                          */
short   segnum;                 /* 0x00007D4A, initialised to -1       */
short   codelimit;              /* 0x000081D8, initialised to 20000    */

/* ------------------------------------------------------------------ *
 *  Peephole optimiser counters                                   [V]
 *
 *  Ten counters in BSS, reported by stats() when the variant asks.
 *  The messages read as "<n> label# deleted" and so on -- the '#' is
 *  where the count is printed, via the "%d " format at 0x007704.
 *
 *  TWO OF THE TEN ARE DEAD.  n_simplified (0x00007E80) and
 *  n_insn_deleted (0x00007E82) have exactly ONE reference each in
 *  CC2.PRG -- the read in stats(), at 0x0014B6 and 0x0014CA.  Nothing
 *  increments either, so both report zero on every input.  Vestigial:
 *  the declarations and the report lines survived from Coherent's own
 *  cc2 without the transforms.  Verified by listing every reference to
 *  all ten counter addresses; the other eight each have an increment
 *  site (six addq.w #1, two passed by address to merge).
 *
 *  Also note n_extra_jump has only ONE increment, at 0x000DF4 in arm
 *  4a's tail; arm 4b reaches it by branching into that tail
 *  (0x000EC2 -> 0x000DEC).  So the counter cannot attribute a
 *  relocation to an arm.  See CC2/peephole.md.                     [V]
 * ------------------------------------------------------------------ */

short n_label_deleted;          /* 0x00007E70  label# deleted                */
short n_dead_deleted;           /* 0x00007E72  dead instruction# deleted     */
short n_jump_to_jump;           /* 0x00007E74  jump# to a jump               */
short n_extra_jump;             /* 0x00007E76  extra jump#                   */
short n_cond_over_jump;         /* 0x00007E78  conditional jump# over a jump */
short n_jump_to_next;           /* 0x00007E7A  jump# to next instruction     */
short n_cross_jump;             /* 0x00007E7C  cross jump#                   */
short n_common_seq;             /* 0x00007E7E  common sequence#              */
short n_simplified;             /* 0x00007E80  instruction# simplified       */
short n_insn_deleted;           /* 0x00007E82  instruction# deleted          */

void  usage(void);
void  cannotcreate(char *name);
void  stats(void);
void  report(int n, char *msg);
void  setvariant(char *s);
void  initgen(void);
void  generate(void);
void  endgen(void);
void  assemble(void);
void  fatal2(char *fmt, char *arg);

/* ------------------------------------------------------------------ *
 *  main                                                          [V]
 *  TEXT 0x0011E4, entered from the crt0 at 0x0000F8.
 *
 *  The interesting part is the two-pass structure.  With F_ONEPASS set,
 *  cc2 writes its object straight to argv[3] and never touches a temp
 *  file.  With it clear it needs a fourth argument: pass one writes an
 *  intermediate to argv[4], then both files are closed, the temp is
 *  reopened for reading and argv[3] for writing, and assemble() makes
 *  the second pass.  That is the span-dependent-branch fixup: you
 *  cannot choose short or long branch forms until every label offset is
 *  known, so the instruction stream is buffered and re-read.
 * ------------------------------------------------------------------ */

int
main(int argc, char **argv)
{
    progname = "cc2";

    if (argc < 4)
        usage();                        /* 0x0013B6 */

    setvariant(argv[1]);                /* 0x004714 */

    if ((infp = fopen(argv[2], "rb")) == NULL) {
        fprintf(stderr, "%s: cannot open.", argv[2]);
        exit(1);
    }

    if (vflags1 & F_ONEPASS) {
        if ((outfp = fopen(argv[3], "wb")) == NULL)
            cannotcreate(argv[3]);
    } else {
        if (argc < 5)                   /* the temp file is required */
            usage();
        if ((outfp = fopen(argv[4], "wb")) == NULL)
            cannotcreate(argv[4]);
    }

    codelimit = 20000;
    segnum    = -1;

    initgen();                          /* 0x0038CE */
    generate();                         /* 0x00154C - the record loop */
    endgen();                           /* 0x0038EA */

    if (!(vflags1 & F_ONEPASS)) {
        fclose(infp);                   /* 0x0057BE */
        fclose(outfp);

        if ((infp = fopen(argv[4], "rb")) == NULL)
            fatal2("%s: cannot reopen", argv[4]);       /* 0x004570 */
        if ((outfp = fopen(argv[3], "wb")) == NULL)
            cannotcreate(argv[3]);

        assemble();                     /* 0x00390A - pass two */
    }

    if (vflags2 & F_STATS)
        stats();                        /* 0x00140C */

    if (errcount)
        exit(1);
    exit(0);
}

/* usage - 0x0013B6                                                [V] */
void
usage(void)
{
    fprintf(stderr, "Usage: cc2 variant in out [temp]");
    exit(1);
}

/* cannotcreate - 0x0013DE                                         [V] */
void
cannotcreate(char *name)
{
    fprintf(stderr, "%s: cannot create.", name);
    exit(1);
}

/*
 * stats - report what the peephole optimiser managed.  0x00140C   [V]
 * Called in argument order (count, message); report() at 0x0014DC
 * prints the count with "%d " and then the message.
 */
void
stats(void)
{
    report(n_label_deleted,   "label# deleted");
    report(n_dead_deleted,    "dead instruction# deleted");
    report(n_jump_to_jump,    "jump# to a jump");
    report(n_cond_over_jump,  "conditional jump# over a jump");
    report(n_jump_to_next,    "jump# to next instruction");
    report(n_extra_jump,      "extra jump#");
    report(n_cross_jump,      "cross jump#");
    report(n_common_seq,      "common sequence#");
    report(n_simplified,      "instruction# simplified");
    report(n_insn_deleted,    "instruction# deleted");
}

/* ------------------------------------------------------------------ *
 *  Record opcodes                                                [V]
 *
 *  generate() (0x00154C) reads a one-byte opcode and dispatches through
 *  the 29-entry jump table at DATA 0x006F24, indexed by opcode+1, so the
 *  opcode space is -1..27.  Opcode -1 is the EOF arm ("unexpected EOF",
 *  0x001822) and 14 of the 29 slots share one catch-all that raises
 *  "bad temporary file opcode %d" (0x001830).
 *
 *  assemble() has its own 29-entry table over the same opcode space at
 *  0x006F98 (dispatch at 0x0019A4) -- one table per pass, which is the
 *  clearest confirmation of the two-pass design: both passes walk the
 *  same record vocabulary with different handlers.
 *
 *  Two further 22-entry tables (0x006ECC and 0x00706C, dispatched at
 *  0x00066E and 0x001E4C) are indexed by a node type field at offset 8
 *  of a node structure, minus 2, so node types run 2..23.  Those are the
 *  instruction/expression node dispatches.
 *
 *  All eight of cc2's jump tables are tabulated in CC2/jumptables.txt.
 *
 * ------------------------------------------------------------------ *
 *  Not transcribed.                                              [I]
 *
 *  UPDATED after the second pass.  Closed since this list was written:
 *      initgen     0x0038CE  DONE below
 *      generate    0x00154C  DONE below
 *      endgen      0x0038EA  DONE below
 *      assemble    0x00390A  DONE below - and it does NOT move code
 *
 *  Still not transcribed:
 *      setvariant  0x004714  argv[1] -> the six variant bytes
 *      report      0x0014DC  "%d " + message
 *      fatal2      0x004570  actually varargs fatal(); see CORRECTION 1
 *
 *  Symbol tables, from the diagnostics they raise:
 *      glookup     global symbols; "global symbol \"%s\" redefined"
 *      llookup     local labels;   "local symbol \"L%d\" redefined"
 *      increfc / decrefc          label reference counting; both can say
 *                                 "increfc passed non label"
 *
 *  The assembler proper.  Addresses now located (bodies not all read):
 *      encode      0x001E2E  2692 bytes, the instruction encoder.  It
 *                            raises "cannot assemble %d" (0x00283C),
 *                            "reach, disp=%D" (0x00200A), "undef"
 *                            (0x001F8E) and "x seg" (0x001FB4).  Its
 *                            class dispatch is the 24-entry table at
 *                            0x00700C, read off the site at 0x0021EE.
 *      aerr        0x0028B2  "Address error, op=%d" and the operand
 *                            dump that follows it.
 *      relax       0x001CAE  "sdi"; DONE below
 *      sdibump     0x001D90  "sdibump"; DONE below
 *      "Unrecognized type byte: %d", "large item", "8087 item"
 *      "write error on output object file"
 *      "temporary file write error"
 *      "bad type in tcpy: %d"
 *      "bad temporary file opcode %d", "temp op %d"
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  Tail merging                                                  [V]
 *
 *  The cross-jump and common-sequence passes (callers 0x000FA0 and
 *  0x001082) both delegate to one routine, merge() at 0x001104, which
 *  decides which of two duplicate instruction tails survives.  The rule
 *  is: the tail that is the destination of a pre-existing jump is kept,
 *  and the tail immediately preceding that jump is rewritten as a jump
 *  to it.  Textual order does not enter into it, and there is no size or
 *  cost heuristic.  Merging walks backwards from both points and stops
 *  at a label (type 2) or a type 9 node, and getlabel() (0x000F36)
 *  will allocate and splice in a fresh label if the kept position is not
 *  already one.  Written up in full in CC2/tail-merging.md.
 * ------------------------------------------------------------------ */

/*
 * Note "8087 item".  There is no 8087 on an Atari ST -- that is an Intel
 * x87 coprocessor.  Its presence here says this back end is shared with
 * Mark Williams' MS-DOS and Coherent products, with the 68000 and 8086
 * targets built from one source tree.  The build path in the binary,
 * /usr/src/c/m68000/st/n2/cc2, points the same way: m68000 and st are
 * separate directory levels, so the tree held other machines and other
 * targets beside them.
 */

/* ==================================================================== *
 *                                                                      *
 *  SECOND PASS OF THE RECONSTRUCTION                                   *
 *                                                                      *
 *  Everything below this line was added after the first pass.  It       *
 *  covers assemble() and pass two's object writer, the operand          *
 *  comparator, the predicate used by the second extra-jump arm, the     *
 *  two remaining optimiser passes, the span-dependent-branch relaxer,   *
 *  and the record loop.  Tables are in CC2/cc2-tables.md.               *
 *                                                                      *
 *  Corrections to the block above are recorded inline, marked           *
 *  CORRECTION, rather than by editing what they correct.                *
 *                                                                      *
 * ==================================================================== */

/* ------------------------------------------------------------------ *
 *  CORRECTION 1: 0x004570 is varargs                             [V]
 *
 *  main() above calls it as fatal2(fmt, arg).  It is in fact a
 *  varargs printf-style fatal: 0x001CE6 calls it with the single
 *  argument "sdi", 0x00283C with ("cannot assemble %d", op).  The
 *  non-fatal companion is 0x0046DA, called with ("bad temporary file
 *  opcode %d", op) at 0x001838 and with a bare string by increfc and
 *  decrefc.  New code below uses the names fatal() and error(); they
 *  are the same two entry points.
 * ------------------------------------------------------------------ */

void fatal(char *fmt, ...);             /* 0x004570 == fatal2 above */
void error(char *fmt, ...);             /* 0x0046DA */

/* ------------------------------------------------------------------ *
 *  CORRECTION 2: F_ONEPASS is not "one pass", it is "dump"       [V]
 *
 *  The flag test in main() was read correctly, but its meaning was
 *  guessed.  Reading the fifteen other sites that test 0x7D46 & 0x02
 *  settles it:
 *
 *    - endgen (0x0038EA) writes the terminating 0 byte of the item
 *      stream only when the bit is CLEAR;
 *    - every symbol-defining record handler in generate() (0x0015B6,
 *      0x001624, 0x0016A2, 0x001706, 0x001808) *echoes its record to
 *      the output* only when the bit is SET;
 *    - layout (0x001B14) calls the record writer at 0x000650 instead
 *      of the encoder at 0x001E2E when the bit is SET (0x001BDA).
 *
 *  So with the bit clear cc2 runs its normal two-pass flow: pass one
 *  encodes instructions into a binary item stream in the temp file and
 *  assemble() turns that into an object.  With the bit set cc2 stops
 *  after pass one and writes a *record* stream to argv[3] - the input
 *  vocabulary, with symbol definitions echoed and instructions written
 *  back out by 0x000650 - and produces no object file at all.  It is a
 *  dump/round-trip mode, not a faster path to the same output.
 *
 *  Practical consequence: `-V......02......` style variants are useful
 *  for seeing what cc2 decided, and useless for building.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  Data structures                                               [S]
 *
 *  Offsets are [V]; the field names and the C spelling are ours.  Two
 *  fields are overloaded by node type and are commented as such.
 * ------------------------------------------------------------------ */

#define NT_LABEL     2          /* a label in the instruction list      */
#define NT_LPTR      9          /* the "lptr" pseudo-op, class 0x17     */
#define NT_JUMP     11          /* any branch; n_op says which          */
#define NT_INSN     12          /* an ordinary instruction              */
#define NT_SEG      23          /* segment change; n_attr = new segment */

#define OP_BRA    0x61          /* the only unconditional branch opcode */

struct sym {                    /* symbol / local-label table entry     */
    struct sym    *s_next;      /* +0x00  hash chain                    */
    long           s_value;     /* +0x04  address, or size for a common */
    unsigned char  s_seg;       /* +0x08  segment number 0..5           */
    unsigned char  s_flags;     /* +0x09  see SF_* below                */
    short          s_index;     /* +0x0A  object symbol number, or the
                                          local label number            */
    char           s_fill[2];   /* +0x0C  CORRECTED third pass: TWO bytes,
                                          not four.  It was cleared as a
                                          word by glookup (0x0001F0
                                          `clr.w $c(a5)`); no reader found. */
    char           s_name[1];   /* +0x0E  CORRECTED third pass: VARIABLE
                                          length, NUL terminated, not a
                                          fixed 16.  glookup allocates
                                          strlen(name)+15 (0x00019A
                                          `addi.w #$f,d0`) and strcpy()s
                                          into +0x0E, and llookup allocates
                                          exactly 14 - a local label entry
                                          has NO name field at all.  aerr()
                                          prints `pea.l $e(a4)` (0x002972),
                                          confirming +0x0E independently.
                                          16 is only the width of the
                                          symbol RECORD in the object file,
                                          which symname() pads to.        */
};

#define SF_GLOBAL   0x01        /* [V] emit into the object symbol table */
#define SF_RELOC    0x04        /* [V] defined in a segment of this file */
#define SF_LOCAL    0x02        /* CORRECTED third pass: 0x02, not 0x08.
                                   Guessed at [S] in the first pass; read
                                   out of llookup (0x0002CC sets it,
                                   0x000248 tests it), glookup (0x000140
                                   SKIPS any entry with it set) and aerr
                                   (0x002958).  glookup and llookup share
                                   ONE 64-bucket table at 0x00007D52 and
                                   this bit is what tells the two kinds of
                                   entry apart.  No bit 0x08 is read
                                   anywhere in TEXT.                      */

struct operand {                /* 10 bytes, node+0x1E + 10*i     [V]   */
    unsigned short o_mode;      /* +0x00  bits 0-5 = 68000 ea; see below */
    struct sym    *o_sym;       /* +0x02                                */
    long           o_disp;      /* +0x06                                */
};

#define OM_EA       0x003f      /* mode<<3 | reg, indexes eatab[]       */
#define OM_DISP16   0x1000      /* a 16-bit displacement follows        */
#define OM_DISP32   0x2000      /* a 32-bit displacement follows        */
#define OM_LABEL    0x4000      /* a local label number follows         */
#define OM_SYMBOL   0x8000      /* a global symbol name follows         */

struct node {
    struct node   *n_next;      /* +0x00                                */
    struct node   *n_prev;      /* +0x04                                */
    short          n_type;      /* +0x08  NT_*                          */
    short          n_attr;      /* +0x0A  NT_INSN: the opcode
                                          NT_LABEL/NT_JUMP: label number
                                          NT_SEG: the segment number    */
    struct sym    *n_sym;       /* +0x0C  the label's own symbol, or a
                                          jump's destination symbol     */
    long           n_addr;      /* +0x10  assigned location counter     */
    short          n_refc;      /* +0x14  NT_LABEL: reference count
                                          NT_INSN/NT_JUMP: segment      */
    char           n_nops;      /* +0x16  NT_INSN: operand count
                                          NT_JUMP: branch width 0/1/2   */
    char           n_pad;       /* +0x17                                */
    struct node   *n_target;    /* +0x18  jump destination node         */
    short          n_op;        /* +0x1C  NT_JUMP: the branch opcode    */
    /* struct operand n_ops[];     +0x1E                                */
};

struct optab {                  /* 122 entries at DATA 0x007262   [V]   */
    unsigned short t_flags;     /* +0x00  high byte = operand count,
                                          low byte  = TF_*              */
    unsigned short t_word;      /* +0x02  base 68000 encoding           */
    unsigned short t_class;     /* +0x04  1..24, selects the encoder     */
};

#define TF_LABEL    0x0001      /* [V] the operand is a local label      */

struct area {                   /* 11 entries at BSS 0x007E84     [V]   */
    long           a_len;       /* +0x00  location counter / length     */
    long           a_base;      /* +0x04  virtual base address          */
    long           a_off;       /* +0x08  offset in the object file     */
};

struct objhdr {                 /* 48 bytes at BSS 0x007F98       [V]   */
    unsigned short h_magic;     /* +0x00  0x0107                        */
    unsigned short h_flag;      /* +0x02  0x0010                        */
    unsigned short h_mach;      /* +0x04  0x000A                        */
    unsigned short h_hdrlen;    /* +0x06  0x0030                        */
    long           h_size[10];  /* +0x08  see cc2-tables.md             */
};

extern struct node   nodehead;          /* 0x00007E52, the sentinel     */
extern struct optab  optab[122];        /* DATA 0x007262                */
extern unsigned char eatab[64];         /* DATA 0x00753E                */
extern unsigned short revcctab[10];     /* DATA 0x00757E, index cc-0x57 */
extern unsigned char segcode[6];        /* DATA 0x007806                */
extern struct area   area[11];          /* BSS  0x007E84                */
extern struct sym   *symhash[64];       /* BSS  0x007D52                */
extern struct node  *labhash[64];       /* BSS  0x007B3A                */
extern struct objhdr objhdr;            /* BSS  0x007F98                */

extern long  loc;                       /* 0x00007D4E, location counter */
extern short changed;                   /* 0x00007D4C, the change flag  */
extern long  symoff;                    /* 0x00007FC8, symtab file pos  */
extern long  bufbase;                   /* 0x00007FCC, loc at last flush*/
extern char  codebuf[256];              /* 0x00007FD0 .. 0x000080CF     */
extern char  relbuf[256];               /* 0x000080D0 .. 0x000081CF     */
extern char *codep;                     /* 0x000081D0                   */
extern char *relp;                      /* 0x000081D4                   */

extern long  emitloc;                   /* 0x00007F08                   */
extern short emitseg;                   /* 0x00007F38                   */
extern short nsdi;                      /* 0x00007F3A                   */
extern short emitpass;                  /* 0x00007F3C                   */
extern long  seglen[11];                /* 0x00007F0C                   */

/* ------------------------------------------------------------------ *
 *  The other four variant bytes                                  [V]
 *
 *  setvariant writes six bytes, 0x7D44..0x7D49.  cc2.c above named two
 *  of them; here are the rest, with the bits found by grepping every
 *  read of the six (see cc2-tables.md for the full map).
 * ------------------------------------------------------------------ */

unsigned char vflags0;          /* 0x00007D44  no reader found        */
unsigned char vflags3;          /* 0x00007D47  bit 0x04 skips merging */
unsigned char vflags4;          /* 0x00007D48  bit 0x01 read twice in
                                               the encoder            */
unsigned char vflags5;          /* 0x00007D49  no reader found        */

char namebuf[128];              /* 0x00007CC4, the 128-byte name buffer */
char namebuf2[64];              /* 0x00007C82 */
char filebuf[64];               /* 0x00007C42, set by record opcode 1   */
short flags13;                  /* 0x00007CC2, set by record opcode 13  */

struct sym  *glookup(char *name, int create);   /* 0x000110 */
struct node *mknode(void);                      /* 0x001984 */
void         templong(long v);
void         symname(char *dst, char *src);     /* 0x003EC6 */
int          isafter(struct node *a, struct node *b);
void         delabel(void);
void         deadcode(void);
void         emitpseudo(int v);                 /* 0x0031E2 */
void         setline(int line);                 /* 0x00317C */
void         setsegment(int seg);               /* 0x00184C */
void         align(int n);                      /* 0x002E3A */
void         reserve(int n);                    /* 0x0044EE */
void         emit1(struct node *n);             /* 0x001C16 */
void         prologue(void);                    /* 0x0018EA */
void         setup2(void);                      /* 0x00342A */
void         setup3(void);                      /* 0x000804 */
void         jumps(void);                       /* 0x000BEE */
void         nullpass(void);                    /* 0x000648 */
void         crossjump(void);                   /* 0x000FA0 */
void         commonseq(void);                   /* 0x001082 */
void         finish(void);                      /* 0x002E90 */
void         epilogue(void);                    /* 0x0030C4 */
struct sym  *llookup(int lab, int create);      /* 0x00021C */
struct node *delnode(struct node *n, struct node *heir);
struct node *findlabel(int lab);
void         increfc(struct node *lab);  /* CORRECTED 4th pass: a node */
void         decrefc(struct node *lab);
int          sameinsn(struct node *a, struct node *b);
int          sameoperands(struct node *a, struct node *b);
struct node *getlabel(struct node *n);
void         encode(struct node *n);            /* 0x001E2E */
void         putrecord(struct node *n);         /* 0x000650 */
void         rehome(struct node *from, struct node *to);  /* 0x003510 */
void         readoperand(int op, struct operand *o);
void         writeoperand(struct operand *o);
struct node *readinsn(void);
void         relax(void);
void         sdibump(struct node *sdi, struct node *n, int delta);
int          issdi(struct node *n);
void         layout(void);
int          revcc(int cc);
void         codebyte(int v);
void         codeword(int v);
void         codelong(long v);
void         relbyte(int v);
void         relword(int v);
void         rellong(long v);
void         flushcode(void);
void         flushrel(void);
void         objwrite(void *buf, int n);
long         evenup(long n);
int          getbyte(void);
int          getword(void);
long         getlong(void);
void         tempbyte(int v);
void         tempword(int v);
void         tempname(char *s);
void         getname(char *buf, int max);
unsigned short swabw(unsigned short v);
unsigned long  swabl(unsigned long v);
void        *alloc(int n);
void         release(void *p);
long         ftell(FILE *fp);

/* ------------------------------------------------------------------ *
 *  Byte-order primitives                                        [V]
 *
 *  0x005C3C is `ror.w #8,d0`, a 16-bit byte swap.  0x005C2E is NOT a
 *  32-bit reverse: it is `swap / ror.w #8 / swap / rol.w #8`, which
 *  byte-swaps each 16-bit HALF and leaves the halves in place.
 *
 *      swabl(0xAABBCCDD) == 0xBBAADDCC
 *
 *  SELF-CORRECTION.  I first read 0x005C2E as a full 32-bit reverse
 *  and concluded "the object file is little-endian".  Simulating the
 *  four instructions shows otherwise, and the consequence is a real
 *  format detail rather than a cosmetic one:
 *
 *      16-bit fields  ->  little-endian
 *      32-bit fields  ->  each 16-bit half little-endian, and the
 *                         halves in HIGH-half-first order
 *
 *  So a long 0xAABBCCDD reaches the file as BB AA DD CC - neither
 *  big- nor little-endian, but the layout you get from a 16-bit-word
 *  machine.  That, with the "8087 item" diagnostic, says the format
 *  came from Mark Williams' 16-bit products and the 68000 back end
 *  reproduces it field by field.
 *
 *  The code image is exempt: codeword() and codelong() undo the swap
 *  by writing the swapped bytes back out of order, so 68000
 *  instructions land correctly big-endian.  Verified byte by byte -
 *  codelong writes indices 1,0,3,2 of the swapped long, which for
 *  0xAABBCCDD gives AA BB CC DD.
 * ------------------------------------------------------------------ */

/* swabw - 0x005C3C                                                [V] */
unsigned short
swabw(unsigned short v)
{
    return (unsigned short)((v >> 8) | (v << 8));
}

/*
 * swabl - 0x005C2E.  Byte-swaps each 16-bit half; does NOT exchange
 * the halves.  swap / ror.w #8 / swap / rol.w #8.                 [V]
 */
unsigned long
swabl(unsigned long v)
{
    return ((v & 0x00ff00ffUL) << 8) | ((v >> 8) & 0x00ff00ffUL);
}

/* evenup - 0x00425E.  andi.w #$fffe only clears bit 0.            [V] */
long
evenup(long n)
{
    return (n + 1) & ~1L;
}

/* ------------------------------------------------------------------ *
 *  Reading cc1's record stream                                   [V]
 * ------------------------------------------------------------------ */

/* getbyte - 0x004270, getc(infp) via 0x004FA4                     [V] */
int
getbyte(void)
{
    return getc(infp);
}

/*
 * getword - 0x0042C6.  Reads the two bytes into consecutive memory
 * and then loads a word, so the record stream is BIG-endian even
 * though the object file is not.                                  [V]
 */
int
getword(void)
{
    union { short w; unsigned char c[2]; } u;
    int i;

    for (i = 0; i < 2; i++)
        u.c[i] = getbyte();
    return u.w;
}

/* getlong - 0x00431E, the same shape over four bytes.  STALE [I]:
   the real body is below, in the third pass.                       [V] */

/* tempbyte - 0x004286                                             [V] */
void
tempbyte(int v)
{
    if (putc(v & 0xff, outfp) == EOF)
        fatal("temporary file write error");
}

/*
 * readoperand - 0x000324.  One operand of an ordinary instruction.
 * The mode word's low six bits are the 68000 effective-address field
 * (mode<<3 | reg); the top four bits say what follows it in the
 * stream.  Note the displacement and the symbol are independent, but
 * DISP16/DISP32 and LABEL/SYMBOL are each an either/or.         [V]
 */
void
readoperand(int op, struct operand *o)
{
    unsigned short w;

    w = getword();
    o->o_mode = w;
    o->o_sym  = 0;
    o->o_disp = 0;

    if (w & OM_DISP16)
        o->o_disp = (short)getword();
    else if (w & OM_DISP32)
        o->o_disp = getlong();

    if (w & OM_LABEL)
        o->o_sym = llookup(getword(), 0);
    else if (w & OM_SYMBOL) {
        getname(namebuf, 128);          /* 0x00438A into 0x00007CC4 */
        o->o_sym = glookup(namebuf, 0);
    }
}

/* writeoperand - 0x0003BA, the exact inverse, for the dump mode   [V] */
void
writeoperand(struct operand *o)
{
    unsigned short w = o->o_mode;

    tempword(w);
    if (w & OM_DISP16)
        tempword((int)o->o_disp);
    else if (w & OM_DISP32)
        templong(o->o_disp);

    if (w & OM_LABEL)
        tempword(o->o_sym->s_index);
    else if (w & OM_SYMBOL)
        tempname(o->o_sym->s_name);
}

/*
 * readinsn - 0x0004B4.  Reads one instruction record and builds its
 * node.  This is where the node layout is established, and where the
 * two overloaded uses of +0x16 come from.                         [V]
 *
 * The 0x4039 word guarding a label operand is a fixed tag in the
 * stream; a mismatch is fatal with the message "lptr" or "jump".
 */
struct node *
readinsn(void)
{
    int op = getbyte();
    struct optab *t = &optab[op];
    struct node *n;
    int i, nops;

    if (t->t_class == 0x17) {                   /* the lptr pseudo-op */
        if (getword() != 0x4039)
            fatal("lptr");
        n = alloc(0x1E);
        n->n_type = NT_LPTR;
        n->n_next = n->n_prev = 0;
        n->n_attr = getword();
        n->n_sym = 0;
        n->n_target = 0;
        n->n_type = NT_LPTR;                    /* written twice */
        return n;
    }

    if (t->t_flags & TF_LABEL) {                /* a branch */
        if (getword() != 0x4039)
            fatal("jump");
        n = alloc(0x1E);
        n->n_type = NT_JUMP;
        n->n_next = n->n_prev = 0;
        n->n_attr = getword();                  /* the label number */
        n->n_sym = 0;
        n->n_target = 0;
        n->n_nops = 0;                          /* branch width: short */
        n->n_op = op;
        if (op == 0x78 || op == 0x79)           /* DBcc has a register */
            n->n_nops++;
        return n;
    }

    nops = t->t_flags >> 8;
    n = alloc(10 * nops + 0x1E);
    n->n_type = NT_INSN;
    n->n_next = n->n_prev = 0;
    for (i = 0; i < nops; i++)
        readoperand(op, (struct operand *)((char *)n + 0x1E + 10 * i));
    n->n_attr = op;
    n->n_nops = nops;
    return n;
}

/* ------------------------------------------------------------------ *
 *  Optimiser support                                             [V]
 * ------------------------------------------------------------------ */

/*
 * delnode - 0x000904.  The universal deleter.  Its second argument is
 * not the successor: it is the node that INHERITS the deleted node's
 * auxiliary records, handed to rehome() (0x003510).  Callers pass
 * n->next in the ordinary case, but the block-swapping arm at
 * 0x000DE6 passes the label the moved run now sits under.  Returns
 * the deleted node's predecessor.
 */
struct node *
delnode(struct node *n, struct node *heir)
{
    struct node *prev, *next;

    rehome(n, heir);
    if (n->n_type == NT_JUMP || n->n_type == NT_LPTR)
        if (n->n_target)
            decrefc(n->n_target);

    prev = n->n_prev;
    next = n->n_next;
    prev->n_next = next;
    next->n_prev = prev;
    release(n);
    return prev;
}

/* increfc - 0x000F06                                              [V]
 *
 * CORRECTED, fourth pass: the parameter is a `struct node *`, not a
 * `struct sym *`.  All three call sites pass a label NODE - jumps()
 * at 0x000C7A and 0x000EAA, getlabel() at 0x000F4C - and the body
 * immediately re-casts to struct node * to reach n_type and n_refc,
 * which was the tell.  The signature is corrected here rather than
 * cast at the call sites, so that the type error cannot spread.
 */
void
increfc(struct node *lab)
{
    if (lab->n_type != NT_LABEL)
        error("increfc passed non label");
    lab->n_refc++;
}

/* decrefc - 0x000962.  Deletes the label when the count reaches 0. [V] */
void
decrefc(struct node *lab)
{
    if (lab->n_type != NT_LABEL)
        error("decrefc passed non label");
    if (--lab->n_refc == 0)
        delnode(lab, lab->n_next);
}

/*
 * revcc - 0x0007C0.  Reverses a branch condition through the ten-word
 * table at DATA 0x00757E.  The domain is exactly 0x57..0x60, which is
 * why 0x61 (bra) is not reversible and why "bad rev" exists.      [V]
 */
int
revcc(int cc)
{
    if (cc < 0x57 || cc > 0x60)
        fatal("bad rev");
    return revcctab[cc - 0x57];
}

/*
 * sameoperands - 0x000444, the tail call out of sameinsn().        [V]
 *
 * TARGET CLOSED.  This is the answer to "what counts as identical
 * operands": all ten bytes of every operand, compared field by field
 * with no masking and no tolerance.  Two operands are equal only if
 * the mode word, the symbol pointer and the displacement all match
 * exactly - so two references to the same variable through different
 * addressing modes never match, and neither do two references to
 * distinct symbols with equal values.  The operand count comes from
 * the first node only, because sameinsn() has already compared both.
 */
int
sameoperands(struct node *a, struct node *b)
{
    struct operand *p, *q;
    int n = a->n_nops;

    if (n == 0)
        return 1;

    p = (struct operand *)((char *)a + 0x1E);
    q = (struct operand *)((char *)b + 0x1E);
    do {
        if (p->o_mode != q->o_mode)  return 0;
        if (p->o_sym  != q->o_sym)   return 0;
        if (p->o_disp != q->o_disp)  return 0;
        p = (struct operand *)((char *)p + 10);
        q = (struct operand *)((char *)q + 10);
    } while (--n);
    return 1;
}

/*
 * isafter - 0x000ED6, the predicate used by the second extra-jump arm
 * at 0x000E20 and 0x000E4E.                                       [V]
 *
 * TARGET CLOSED.  It is a forward-ordering test, nothing more: walk
 * `from` forward and report whether `to` is reached before the list
 * sentinel.  Both uses are the arm insisting that a jump goes FORWARD,
 * which is what makes the splice below safe to describe as moving a
 * run downwards.
 */
int
isafter(struct node *from, struct node *to)
{
    struct node *p = from;

    do {
        p = p->n_next;
        if (p == &nodehead)
            return 0;
    } while (p != to);
    return 1;
}

/* ------------------------------------------------------------------ *
 *  CORRECTION 3: the extra-jump pass has TWO relocating splices  [V]
 *
 *  pass-scheduler.md describes the arm at 0x000E0C as "a plain
 *  redundant-jump elimination rather than a relocation".  It is not.
 *  Reading it out (0x000E60-0x000E94) shows six writes to n_next and
 *  n_prev that move the whole run [a5 .. a3] to sit immediately before
 *  the label L that terminates it:
 *
 *      before:  X  a5:bra a4   B...  a3:bra L   a4:...  C...  Lp  L
 *      after:   X  a4:...  C...  Lp  a5:bra L   B...  [a3 deleted]  L
 *
 *  The same document's survey counted "14 next/prev writes in
 *  0x000BEE" and attributed all fourteen to the 0x000D1C arm.  Eight
 *  of them are the 0x000D1C splice (0x000DB0-0x000DE2); the other six
 *  are this one.  So the conclusion "within the optimisation loop
 *  there is exactly one mechanism that moves existing instruction
 *  nodes" is WRONG, and so is the expectation that the one-byte patch
 *  at 0x000D22 stops all block movement - it disables only the first
 *  arm and leaves this one running.  That, not just the shared
 *  counter, is why the "extra jump" count stayed at 7 after patching:
 *  the second arm was still both counting AND moving code.
 *
 *  A patch that disables both must also flip the branch at 0x000E12
 *  (or 0x000E1C) to 0x000EC6.
 *
 *  For the record, the first arm (0x000D1C) is also better described
 *  as a SWAP than a hoist.  Reading 0x000DA6-0x000DE2:
 *
 *      before:  X  a5:bra a3   a4:label  B1...Q  a3:label  B2...Pp  P:bra a4
 *      after:   X  a3:label  B2...Pp  a4:label  B1...Q  a5:bra a3  [P deleted]
 *
 *  i.e. the two runs are exchanged, a5 survives at the bottom as the
 *  loop's back edge, and P disappears.  It is loop rotation: the
 *  "jump to the test, test at the bottom" shape becomes "test first,
 *  fall into the body, branch back".
 * ------------------------------------------------------------------ */

/*
 * delabel - 0x0009A0, the "label deleted" pass, scheduler slot 1.  [V]
 *
 * TARGET CLOSED.  It is much more than a deleter: it is the whole
 * label resolution step, and it re-runs every round.
 *
 *   1. clear the 64-bucket label cache at 0x00007B3A;
 *   2. walk the list zeroing every label's reference count, and give a
 *      label a pre-existing reference (so that it can never be
 *      deleted) if either
 *        - the current segment is not segment 0, or
 *        - the next node is an NT_LPTR, or an instruction whose opcode
 *          is one of the five pseudo-ops 0x73..0x77;
 *      then cache it by (label number & 63);
 *   3. for every jump, resolve its label number to a label node,
 *      ADVANCE OVER ANY RUN OF ADJACENT LABELS TO THE LAST ONE, copy
 *      that label's number back into the jump, count the reference and
 *      set the jump's target pointer;
 *   4. delete every label left with a zero count, counting each.
 *
 * Step 3 is the one with consequences: two labels next to each other
 * are aliased to the second, so the first loses all its references and
 * step 4 removes it.  That is how the pass keeps merge()'s invented
 * labels from accumulating, and it means label numbering is not stable
 * across rounds.
 *
 * `seg` starts from the global segment number, so a function whose
 * stream does not begin with a segment change inherits it.
 */
void
delabel(void)
{
    int i, seg;
    struct node *n, *m, *lab;

    for (i = 0; i < 64; i++)
        labhash[i] = 0;

    seg = segnum;
    for (n = nodehead.n_next; n != &nodehead; n = n->n_next) {
        if (n->n_type == NT_SEG) {
            seg = n->n_attr;
            continue;
        }
        if (n->n_type != NT_LABEL)
            continue;

        n->n_refc = 0;
        if (seg != 0)
            n->n_refc++;
        else {
            m = n->n_next;
            if (m != &nodehead
             && (m->n_type == NT_LPTR
              || (m->n_type == NT_INSN
                  && m->n_attr >= 0x73 && m->n_attr <= 0x77)))
                n->n_refc++;
        }
        labhash[n->n_attr & 0x3f] = n;
    }

    for (n = nodehead.n_next; n != &nodehead; n = n->n_next) {
        if (n->n_type != NT_JUMP && n->n_type != NT_LPTR)
            continue;
        lab = findlabel(n->n_attr);
        if (lab) {
            while ((m = lab->n_next) != &nodehead && m->n_type == NT_LABEL)
                lab = m;
            n->n_attr = lab->n_attr;
            lab->n_refc++;
        }
        n->n_target = lab;
    }

    for (n = nodehead.n_next; n != &nodehead; ) {
        if (n->n_type == NT_LABEL && n->n_refc == 0) {
            n = delnode(n, n->n_next);
            n_label_deleted++;
        }
        n = n->n_next;
    }
}

/*
 * findlabel - 0x000ADC.  The 64-bucket cache holds one node per
 * bucket, not a chain, so it is a one-entry-deep hint; a miss falls
 * back to a linear walk of the whole list.                         [V]
 */
struct node *
findlabel(int lab)
{
    struct node *n;

    n = labhash[lab & 0x3f];
    if (n && n->n_attr == lab)
        return n;
    for (n = nodehead.n_next; n != &nodehead; n = n->n_next)
        if (n->n_type == NT_LABEL && n->n_attr == lab)
            return n;
    return 0;
}

/*
 * deadcode - 0x000B38, the "dead instruction deleted" pass,
 * scheduler slot 6.                                               [V]
 *
 * TARGET CLOSED.  Find any node that cannot fall through, then delete
 * everything after it up to the next label.  Two things do not fall
 * through:
 *
 *   - an NT_LPTR node, optionally followed by a run of further
 *     NT_LPTRs and of instructions whose optab class is 0x15 (only
 *     opcode 0x74 has that class), all of which are stepped over
 *     rather than deleted;
 *   - an unconditional branch (NT_JUMP with opcode 0x61).
 *
 * Deletion stops at a label (type 2), at a type 8 node, or at a
 * segment change (type 23).  Because it stops at any label, a live
 * label in the middle of dead code protects everything after it -
 * the same barrier that limits tail merging.
 */
void
deadcode(void)
{
    struct node *n, *m;
    int t;

    n = nodehead.n_next;
    while (n != &nodehead) {
        t = n->n_type;
        if (t == NT_LPTR) {
            for (;;) {
                m = n->n_next;
                if (m == &nodehead)
                    break;
                if (m->n_type == NT_LPTR
                 || (m->n_type == NT_INSN
                     && optab[m->n_attr].t_class == 0x15)) {
                    n = m;
                    continue;
                }
                break;
            }
        } else if (t != NT_JUMP || n->n_op != OP_BRA) {
            n = n->n_next;
            continue;
        }

        for (m = n->n_next; m != &nodehead; ) {
            t = m->n_type;
            if (t == NT_LABEL || t == 8 || t == NT_SEG)
                break;
            m = delnode(m, m->n_next)->n_next;
            n_dead_deleted++;
            changed++;
        }
        n = n->n_next;
    }
}

/* ------------------------------------------------------------------ *
 *  Span-dependent branches - AND WHERE THEY ARE RESOLVED         [V]
 *
 *  This was expected to be assemble()'s job.  It is not: the whole
 *  relaxation runs in PASS ONE, from the scheduler's finish sequence
 *  (0x0017AA/0x0017B0/0x0017B6), before a single byte reaches the temp
 *  file.  "sdi" is raised at 0x001CE0, "sdibump" at 0x001DB4 and
 *  "reach, disp=%D" at 0x00200A inside the encoder at 0x001E2E - all
 *  three inside pass one.
 *
 *  Branch width lives in n_nops (+0x16) for NT_JUMP nodes:
 *      0 = 8-bit displacement   (bra.s)
 *      1 = 16-bit displacement  (bra.w)
 *      2 = long form            (jmp/jsr through an absolute address)
 *  Widths only ever increase, so the fixpoint terminates.
 * ------------------------------------------------------------------ */

/* issdi - 0x001E04.  A branch still on its 8-bit form.            [V] */
int
issdi(struct node *n)
{
    return n->n_type == NT_JUMP && n->n_nops == 0;
}

/*
 * relax - 0x001CAE.  Iterate to a fixpoint, widening branches that
 * cannot reach and bumping everything after each one.              [V]
 *
 * The growth amounts are the load-bearing detail:
 *      width 1 -> +2   an extra displacement word
 *      width 2 and the branch is bra (0x61) -> +4
 *                                          bra.s (2) -> jmp abs.l (6)
 *      width 2 and the branch is conditional -> +6
 *                                          bcc.s (2) -> b!cc.s + jmp (8)
 * The conditional case is why an out-of-range conditional branch in
 * MWC output appears as a reversed short branch over a jmp.
 */
void
relax(void)
{
    struct node *n, *m;
    struct sym *s;
    long d;
    int changedhere, delta;

    do {
        changedhere = 0;
        for (n = nodehead.n_next; n != &nodehead; n = n->n_next) {
            if (!issdi(n))
                continue;
            if ((s = n->n_sym) == 0)
                fatal("sdi");

            if (s->s_seg == n->n_refc) {        /* same segment */
                d = s->s_value - n->n_addr - 2;
                if (d < -128L || d > 127L)
                    n->n_nops = 1;
                if (d < -32768L || d > 32767L)
                    n->n_nops = 2;
            } else
                n->n_nops = 2;                  /* cross segment: long */

            if (n->n_nops == 0)
                continue;

            if (n->n_nops == 1)
                delta = 2;
            else if (n->n_op == OP_BRA)
                delta = 4;
            else
                delta = 6;

            for (m = n->n_next; m != &nodehead; m = m->n_next)
                sdibump(n, m, delta);

            nsdi++;
            changedhere = 1;
        }
    } while (changedhere);
}

/*
 * sdibump - 0x001D90.  Slide one node along by delta, if it is in the
 * same segment as the branch that grew.  Labels are moved through
 * their symbol's value; instructions through their own address.    [V]
 */
void
sdibump(struct node *sdi, struct node *n, int delta)
{
    struct sym *s;

    if (n->n_type == NT_LABEL) {
        if ((s = n->n_sym) == 0)
            fatal("sdibump");
        if (s->s_seg == sdi->n_refc)
            s->s_value += delta;
    } else if (n->n_type == NT_JUMP || n->n_type == NT_INSN) {
        if (n->n_refc == sdi->n_refc)
            n->n_addr += delta;
    }
}

/*
 * layout - 0x001B14, run from the scheduler at 0x0017B0 once the
 * peephole loop has settled.                                      [V]
 *
 * Two sweeps of the encoder with relax() between them: the first sizes
 * every node (emitpass 0), then branch widths are settled, then the
 * second sweep really emits (emitpass 1) and FREES EVERY NODE AS IT
 * GOES (0x001BFE).  That last fact is what answers the question
 * pass-scheduler.md left open about assemble(): by the time
 * assemble() runs there is no instruction list left to move.
 *
 * The eleven-entry loop bound (0x001B38) is where the area table's
 * true size comes from - 11 descriptors at 0x00007E84..0x00007F0B -
 * even though only the first six ever reach the object file.
 */
void
layout(void)
{
    int i;
    struct node *n, *nx;

    emitloc  = loc;
    emitpass = 0;
    emitseg  = segnum;
    for (i = 0; i < 11; i++)
        seglen[i] = area[i].a_len;
    for (n = nodehead.n_next; n != &nodehead; n = n->n_next)
        encode(n);

    relax();

    emitloc  = loc;
    emitpass = 1;
    emitseg  = segnum;
    for (i = 0; i < 11; i++)
        seglen[i] = area[i].a_len;
    for (n = nodehead.n_next; n != &nodehead; n = nx) {
        if (vflags1 & F_ONEPASS)
            putrecord(n);               /* 0x000650, the dump mode */
        else
            encode(n);                  /* 0x001E2E */
        nx = n->n_next;
        release(n);
        n = nx;
    }
}

/* ------------------------------------------------------------------ *
 *  The item stream and the object writer                         [V]
 *
 *  Pass one's encoder turns nodes into a byte stream of "items", each
 *  introduced by a type byte.  Pass two reads it back.  Both output
 *  buffers are 256 bytes and are written by fseek-and-write, because
 *  the segment images and the relocation records grow in different
 *  parts of the file at the same time.
 * ------------------------------------------------------------------ */

/* initgen - 0x0038CE.  Just arms the two buffer pointers.         [V] */
void
initgen(void)
{
    codep = codebuf;                    /* 0x00007FD0 */
    relp  = relbuf;                     /* 0x000080D0 */
}

/* endgen - 0x0038EA.  Terminates the item stream, unless dumping. [V] */
void
endgen(void)
{
    if (!(vflags1 & F_ONEPASS))
        tempbyte(0);
}

/* codebyte - 0x003EFA                                             [V] */
void
codebyte(int v)
{
    if (codep + 1 > codebuf + 256)
        flushcode();
    *codep++ = v;
}

/*
 * codeword - 0x003F34.  Swaps the word and then writes the two bytes
 * in reverse order, which cancels the swap: the code image comes out
 * BIG-endian, correctly, while every other field in the file is
 * byte-swapped.  A shared-source artefact.                         [V]
 */
void
codeword(int v)
{
    union { unsigned short w; unsigned char c[2]; } u;

    if (codep + 2 > codebuf + 256)
        flushcode();
    u.w = swabw(v);
    *codep++ = u.c[1];
    *codep++ = u.c[0];
}

/*
 * codelong - 0x003F9E, the same trick over four bytes.  Writes
 * indices 1,0,3,2 of the swapped long (0x003FE6, 0x003FF6, 0x004004,
 * 0x004014), so the net result is a correct big-endian long.      [V]
 */
void
codelong(long v)
{
    union { unsigned long l; unsigned char c[4]; } u;

    if (codep + 4 > codebuf + 256)
        flushcode();
    u.l = swabl(v);
    *codep++ = u.c[1];
    *codep++ = u.c[0];
    *codep++ = u.c[3];
    *codep++ = u.c[2];
}

/* relbyte - 0x004022                                              [V] */
void
relbyte(int v)
{
    if (relp + 1 > relbuf + 256)
        flushrel();
    *relp++ = v;
}

/* relword - 0x00405C, genuinely little-endian                     [V] */
void
relword(int v)
{
    union { unsigned short w; unsigned char c[2]; } u;

    if (relp + 2 > relbuf + 256)
        flushrel();
    u.w = swabw(v);
    *relp++ = u.c[0];
    *relp++ = u.c[1];
}

/*
 * rellong - 0x0040C6.  Writes the swapped long in memory order, so a
 * long reaches the file as BB AA DD CC: each half little-endian, high
 * half first.  Same layout as the header's ten longs and a symbol
 * record's value, which are written by fwrite of the struct.      [V]
 */
void
rellong(long v)
{
    union { unsigned long l; unsigned char c[4]; } u;
    int i;

    if (relp + 4 > relbuf + 256)
        flushrel();
    u.l = swabl(v);
    for (i = 0; i < 4; i++)
        *relp++ = u.c[i];
}

/*
 * flushcode - 0x00414A.  Seeks to the current segment's file offset
 * plus the location counter as it stood when the buffer began, so the
 * code image is written straight into place.                       [V]
 */
void
flushcode(void)
{
    int n = codep - codebuf;

    if (n) {
        fseek(outfp, area[segnum].a_off + bufbase, 0);
        objwrite(codebuf, n);
    }
    codep = codebuf;
    bufbase = loc;
}

/*
 * flushrel - 0x0041BE.  Appends to the relocation area and grows both
 * the running file offset and the header's relocation size.        [V]
 */
void
flushrel(void)
{
    int n = relp - relbuf;

    if (n) {
        fseek(outfp, symoff, 0);
        objwrite(relbuf, n);
        symoff += n;
        objhdr.h_size[8] += n;
    }
    relp = relbuf;
}

/* objwrite - 0x004226.  fwrite of n items of 1 byte.              [V] */
void
objwrite(void *buf, int n)
{
    if (fwrite(buf, 1, n, outfp) != n)
        fatal("write error on output object file");
}

/*
 * symname - 0x003EC6.  Copies a name into a symbol record, NUL
 * padding to exactly 16 bytes and truncating without complaint.   [V]
 */
void
symname(char *dst, char *src)
{
    int n = 16;

    while (*src && n) {
        *dst++ = *src++;
        n--;
    }
    while (n--)
        *dst++ = 0;
}

/* ==================================================================== *
 *  assemble - 0x00390A, 1468 bytes.  PASS TWO.                    [V]
 *
 *  TARGET CLOSED, and the headline answer is: IT DOES NOT MOVE CODE.
 *  It never touches the instruction list - it cannot, because layout()
 *  freed every node as it emitted (0x001BFE).  All it sees is the flat
 *  byte stream in the temp file and the symbol hash table, which is
 *  still in memory because both passes run in one process.  That is
 *  also why the dump mode has to echo symbol records: without a second
 *  in-process pass they would be lost.
 *
 *  The four next/prev writes that a previous survey attributed to
 *  assemble() are writes to the 12-byte area descriptors at 0x7E84
 *  (+0x00 length, +0x04 base, +0x08 file offset) and to the object
 *  header at 0x7F98.  None of them is a node pointer.
 *
 *  Four phases:
 *
 *    1. LAY OUT THE SEGMENTS (0x003934-0x003A34).  Walk the six object
 *       areas assigning each a virtual base (running from 0) and a
 *       file offset (running from 0x30, just past the header).  Areas
 *       1 and 3 are not laid out in their own right: area 1 is always
 *       appended to area 0, and area 3 is appended to area 2 or to
 *       area 4 depending on variant bit 0x7D46 & 0x01.  Area 5 alone
 *       gets no file offset - it is bss.  Each group's combined length
 *       lands in objhdr.h_size[segcode[i]].
 *
 *    2. WRITE THE SYMBOL TABLE (0x003A38-0x003B64).  Seek to the end
 *       of the last segment image and walk all 64 hash buckets,
 *       numbering and writing a 22-byte record per symbol that is
 *       global or locally defined.  A relocatable symbol has its
 *       segment base folded into its value here, once, which is why
 *       the relocation phase can use symbol values directly.  A
 *       non-relocatable symbol with an odd value is rounded up.
 *
 *    3. TRANSLATE THE ITEM STREAM (0x003BA2-0x003DBE).  Read type
 *       bytes until 0, emitting code bytes and relocation records.
 *
 *    4. FIX UP THE HEADER (0x003DC2-0x003EBA).  Flush both buffers,
 *       fill in magic 0x0107, byte-swap every field, seek to 0 and
 *       write the 48 bytes.
 *
 *  The item type byte:
 *      0x00        end of stream
 *      0x01        segment change; one byte of segment number follows
 *      0x05..0x07  fatal "large item"
 *      & 0xE0      fatal "8087 item"
 *      & 0x07 == 2 one signed byte of data
 *      & 0x07 == 3 one signed word of data
 *      otherwise   one long of data
 *      & 0x08      the value is pc-relative: subtract the address of
 *                  the following item
 *      & 0x10      a four-byte symbol POINTER follows (the pass-one
 *                  address of the symbol node, still valid in this
 *                  process - the clearest evidence that the temp file
 *                  is only ever read back by the process that wrote it)
 *      & 0x18      any of the above two means a relocation is needed
 * ==================================================================== */
void
assemble(void)
{
    struct area *ap;
    struct sym *s;
    long base, off, len, sublen, addr;
    long value;
    int i, seg, symno, type, size, rtype, srec[6];
    char rec[22];

    /* --- phase 1: segment layout ------------------------------------ */

    segcode[3] = (vflags1 & 0x01) ? 3 : 4;

    base  = 0;
    off   = 0x30;
    seg   = 0;
    for (ap = &area[0]; ap <= &area[5]; ap++, seg++) {
        if (ap == &area[1] || ap == &area[3])
            continue;                   /* merged into 0 and 2-or-4 */

        ap->a_base = base;
        len = evenup(ap->a_len);
        base += len;
        if (ap != &area[5]) {           /* bss has no image, and does
                                           not advance the file offset
                                           either - 0x00396E skips both */
            ap->a_off = off;
            off += len;
        }

        if (ap == &area[0]) {           /* fold area 1 in behind it */
            area[1].a_base = base;
            sublen = evenup(area[1].a_len);
            base += sublen;
            area[1].a_off = off;
            off += sublen;
            len += sublen;
        }
        if (((vflags1 & 0x01) && ap == &area[2])
         || (!(vflags1 & 0x01) && ap == &area[4])) {
            area[3].a_base = base;      /* fold area 3 in behind it */
            sublen = evenup(area[3].a_len);
            base += sublen;
            area[3].a_off = off;
            off += sublen;
            len += sublen;
        }
        objhdr.h_size[segcode[seg]] = len;
    }

    /* --- phase 2: the symbol table ---------------------------------- */

    fseek(outfp, off, 0);
    objhdr.h_size[7] = 0;
    symno = 0;
    for (i = 0; i < 64; i++) {
        for (s = symhash[i]; s; s = s->s_next) {
            if (s->s_flags & SF_RELOC)
                s->s_value += area[s->s_seg].a_base;
            if (!(s->s_flags & SF_GLOBAL) && !(s->s_flags & SF_RELOC))
                continue;
            s->s_index = symno++;
            symname(rec, s->s_name);            /* 16 bytes */
            if (s->s_flags & SF_RELOC)
                type = segcode[s->s_seg];
            else {
                type = 0x0A;                    /* absolute / undefined */
                if (s->s_value & 1)
                    s->s_value++;
            }
            type |= 0x10;
            *(short *)(rec + 16) = swabw(type);
            *(long  *)(rec + 18) = swabl(s->s_value);
            objwrite(rec, 22);
            objhdr.h_size[7] += 22;
        }
    }
    symoff = ftell(outfp);
    objhdr.h_size[8] = 0;

    /* --- phase 3: the item stream ----------------------------------- */

    for (ap = &area[0]; ap <= &area[5]; ap++)
        ap->a_len = 0;
    segnum = 0;
    loc    = 0;

    for (;;) {
        type = getbyte();
        if (type == 0)
            break;
        if (type == 5 || type == 6 || type == 7)
            fatal("large item");
        if (type & 0xE0)
            fatal("8087 item");

        if (type == 1) {                        /* segment change */
            flushcode();
            area[segnum].a_len = loc;
            segnum = getbyte();
            loc = area[segnum].a_len;
            bufbase = loc;
            continue;
        }

        switch (type & 7) {
        case 2:  size = 1; value = (char)getbyte();  break;
        case 3:  size = 2; value = (short)getword(); break;
        default: size = 4; value = getlong();        break;
        }

        if (type & 0x08)                        /* pc-relative */
            value -= size + loc;

        s = 0;
        if (type & 0x10) {                      /* symbol reference */
            s = (struct sym *)getlong();
            if (s->s_flags & SF_RELOC)
                value += s->s_value;
        }

        switch (size) {
        case 1:  rtype = 0x00; codebyte((int)value); break;
        case 2:  rtype = 0x20; codeword((int)value); break;
        case 4:  rtype = 0x40; codelong(value);      break;
        }
        loc += size;

        /*
         * The type is emitted as ONE byte (relbyte, 0x004022 -- it does
         * move.b and advances the pointer by 1).  An earlier draft of this
         * file called relword here, making the record 6/8 bytes; that was
         * wrong.  The record is 1 + 4 (+2) = 5 or 7 bytes, which is what
         * LD.PRG reads back.  relword has exactly one caller: the symbol
         * index below.
         */
        if (!(type & 0x18))
            continue;

        addr = loc - size + area[segnum].a_base;
        if (!(type & 0x10)) {
            relbyte(rtype | 0x19);          /* CORRECTED: was relword */
            rellong(addr);
        } else {
            if (type & 0x08)
                rtype |= 0x10;
            if (s->s_flags & SF_RELOC)
                rtype |= segcode[s->s_seg];
            else
                rtype |= 0x07;                  /* external */
            relbyte(rtype);                 /* CORRECTED: was relword */
            rellong(addr);
            if (!(s->s_flags & SF_RELOC))
                relword(s->s_index);            /* which symbol */
        }
    }

    /* --- phase 4: the header ---------------------------------------- */

    flushcode();
    flushrel();

    objhdr.h_magic  = swabw(0x0107);
    objhdr.h_flag   = swabw(0x0010);
    objhdr.h_mach   = swabw(0x000A);
    objhdr.h_hdrlen = swabw(0x0030);
    objhdr.h_size[9] = swabl(0L);
    for (i = 0; i <= 8; i++)
        objhdr.h_size[i] = swabl(objhdr.h_size[i]);

    fseek(outfp, 0L, 0);
    objwrite(&objhdr, 0x30);
    (void)srec;
}

/* ------------------------------------------------------------------ *
 *  generate - 0x00154C, the record loop.                         [V]
 *
 *  Reads one type byte and dispatches through the 29-entry table at
 *  0x006F24 (index opcode+1, so the space is -1..27).  Twelve arms are
 *  real; the rest fall into "bad temporary file opcode %d".  Under the
 *  dump variant most arms also echo their record.
 *
 *  Opcode 7 is the one that matters: it is END OF FUNCTION, and it is
 *  the whole back end - setup, the peephole fixpoint, then layout and
 *  the emitters.
 * ------------------------------------------------------------------ */
void
generate(void)
{
    int op, n;
    struct sym *s;
    struct node *ip;

    for (;;) switch (op = getbyte()) {

    case -1:                                    /* 0x001822 */
        fatal("unexpected EOF");
        break;

    case 13:                                    /* 0x001576 */
        flags13 = getword();                    /* 0x00007CC2 */
        break;

    case 27:                                    /* 0x001584 */
        emitpseudo(0);                          /* 0x0031E2 */
        break;

    case 1:                                     /* 0x001590 */
        getname(filebuf, 64);                   /* into 0x00007C42 */
        break;

    case 24:                                    /* 0x0015A4 */
        getname(namebuf2, 64);                  /* into 0x00007C82 */
        if (vflags1 & F_ONEPASS) {
            tempbyte(op);
            tempname(namebuf2);
        }
        break;

    case 4:                                     /* 0x0015E0, both arms */
    case 5:
        getname(namebuf, 128);
        s = glookup(namebuf, 1);
        s->s_seg   = segnum;
        s->s_value = loc;
        if (op == 4)
            s->s_flags |= SF_GLOBAL;
        if (vflags1 & F_ONEPASS) {
            tempbyte(op);
            tempname(namebuf);
        }
        break;

    case 25:                                    /* 0x001646, .comm */
        getname(namebuf, 128);
        n = getword();
        s = glookup(namebuf, 0);
        if (!(s->s_flags & SF_RELOC)) {
            s->s_seg    = 5;                    /* bss */
            s->s_flags |= SF_GLOBAL;
            if (n > s->s_value)
                s->s_value = n;
        }
        if (vflags1 & F_ONEPASS) {
            tempbyte(op);
            tempname(namebuf);
            tempword(n);
        }
        emitpseudo(0);
        break;

    case 2:                                     /* 0x0016D8, define L%d */
        s = llookup(getword(), 1);
        s->s_seg    = segnum;
        s->s_value  = loc;
        s->s_flags |= SF_LOCAL;
        if (vflags1 & F_ONEPASS) {
            tempbyte(op);
            tempword(s->s_index);
        }
        break;

    case 6:                                     /* 0x001726 */
        setline(getword());                     /* 0x00317C - CORRECTION,
                        third pass: 0x00317C is not setline().  It is
                        space(n): reserve n bytes of zero.  See space()
                        below.  The name setline() was inferred from the
                        record number and is wrong; nothing in cc2 sets a
                        line number from record 6.                       */
        break;

    case 23:                                    /* 0x001738 */
        setsegment(getbyte());                  /* 0x00184C */
        break;

    case 20:                                    /* 0x0017C0 */
        align(getbyte());                       /* 0x002E3A */
        break;

    case 12:                                    /* 0x0017D2 */
        reserve(12);                            /* 0x0044EE - CORRECTION,
                        third pass: 0x0044EE is ungetc(c, infp), not a
                        reserve().  The arm pushes the opcode byte BACK so
                        that readnode() (0x001984) can read it again.    */
        ip = mknode();                          /* 0x001984 */
        emit1(ip);                              /* 0x001C16 */
        release(ip);
        break;

    case 7:                                     /* 0x00174A - the back end */
        prologue();                             /* 0x0018EA */
        setup2();                               /* 0x00342A */
        setup3();                               /* 0x000804 */
        do {
            changed = 0;
            delabel();                          /* 0x0009A0 */
            jumps();                            /* 0x000BEE */
            if (vflags2 & 0x10)
                nullpass();                     /* 0x000648 - empty stub */
            if (!(vflags3 & 0x04)) {
                crossjump();                    /* 0x000FA0 */
                commonseq();                    /* 0x001082 */
            }
            deadcode();                         /* 0x000B38 */
        } while (changed);
        finish();                               /* 0x002E90 */
        layout();                               /* 0x001B14 */
        epilogue();                             /* 0x0030C4 */
        break;

    case 3:                                     /* 0x0017FC - end of input */
        setsegment(-1);
        if (vflags1 & F_ONEPASS)
            tempbyte(op);
        return;

    default:                                    /* 0x001830 */
        error("bad temporary file opcode %d", op);
        break;
    }
}

/* ==================================================================== *
 *  What is not reconstructed
 *
 *  *** STALE.  This list is the SECOND pass's, and it has not been
 *  *** maintained.  It already listed glookup() as unread while
 *  *** glookup() had a full body, so do not trust any row in it
 *  *** without checking the file for a definition first.
 *  ***
 *  *** For TEXT 0x000110-0x001200 the true state is: every one of the
 *  *** 27 funcmap rows in that range now has a real body.  The rows
 *  *** below that name an address in that range - 0x000650, 0x000110,
 *  *** 0x000804, 0x00021C, 0x001082, 0x001104, 0x000FF4, 0x000F36,
 *  *** 0x000FA0, 0x000BEE - are ALL closed; see the FOURTH PASS
 *  *** section at the foot of this file.  Rows outside that range
 *  *** were not checked by that pass.
 *
 *  182 call targets; 40 have real bodies in this file.  The rest, by
 *  size, with what is known.  Sizes are from CC2/funcmap.txt.
 *
 *  THE COMPILER PROPER, 0x000000 - about 0x00484E
 *
 *    0x001E2E  2692  STALE - encode() is TRANSCRIBED IN FULL in the
 *                    fifth pass below, all nine node-type arms and all
 *                    24 class arms.                                [V]
 *                    The original note follows, unedited:
 *                    encode() - the instruction encoder, and the
 *                    largest single unread thing left.  Dispatches on
 *                    node type through the 22-entry table at 0x00706C,
 *                    then on optab class through the 24-entry table at
 *                    0x00700C.  Raises "cannot assemble %d",
 *                    "reach, disp=%D", "undef", "x seg".  Reads eatab
 *                    (0x00753E) at 15 sites and the addressing-mode
 *                    bits are decoded (cc2-tables.md), so the shape of
 *                    each class handler is approachable; none is read.
 *                    Runs twice per function: sizing then emitting,
 *                    selected by 0x00007F3C.                      [I]
 *    0x002E90   564  STALE - transcribed in the fifth pass below.  It
 *                    is the function PROLOGUE emitter (link / stack
 *                    probe / movem.l) plus an "lcount" profiling hook;
 *                    "lcount" is a SYMBOL NAME, not an internal error.
 *                    See also CORRECTION 22.                       [V]
 *                    The original note follows, unedited:
 *                    finish() - scheduler slot 0x0017AA, runs before
 *                    layout().  Tests 0x7D46 & 0x02, & 0x80 and
 *                    0x7D48 & 0x01; contains the "lcount" internal
 *                    errors (0x002F70, 0x00300A) and one literal
 *                    instruction word 0x4A6F.  Reads as the function
 *                    prologue/epilogue emitter.                    [I]
 *    0x000650   368  putrecord() - the dump mode's record writer,
 *                    called from layout() at 0x001BEA and 0x001C8A
 *                    when 0x7D46 & 0x02 is set.  Its operand half is
 *                    0x0003BA, transcribed above.                  [I]
 *    0x000110   268  glookup(name, create) - the 64-bucket hash at
 *                    0x00007D52.  "global symbol \"%s\" redefined".
 *                    The struct it returns is decoded above; the hash
 *                    function is not read.                         [I]
 *    0x000804   256  scheduler setup slot 3 (0x001756).  Writes both
 *                    next and prev, so it builds list structure -
 *                    before the round loop, not inside it.         [I]
 *    0x00028B2  254  STALE - aerr() was transcribed in the third pass
 *                    (note the typo: the address is 0x0028B2).  It did
 *                    confirm the operand layout, as hoped.         [V]
 *                    The original note follows, unedited:
 *                    aerr() - "Address error, op=%d" and the operand
 *                    dump: "Operand %d:", " mode=%d", " value=%D",
 *                    " off L%d", " off %s".  A good next read: it
 *                    prints the operand struct field by field and so
 *                    would confirm the layout independently.       [I]
 *    0x001984   290  STALE - it is readnode(), not mknode(), and it is
 *                    the reader for the WHOLE record vocabulary, not
 *                    just opcode 12.  Transcribed in the third pass;
 *                    see CORRECTION 7.                             [V]
 *    0x00021C   222  llookup(lab, create) - local labels.
 *                    "local symbol \"L%d\" redefined".             [I]
 *    0x0037E2   220  STALE - dumprecord(), transcribed in the fourth
 *                    pass below.  Not a reader of the ITEM stream:
 *                    it reads DEBUG records, as tcpy()'s twin.     [V]
 *    0x003510   194  rehome() - moves a deleted node's auxiliary
 *                    records onto its heir.  Already established as
 *                    bookkeeping, not relocation (pass-scheduler.md).
 *    0x0043E6   188  STALE - tcpy() transcribed in the third pass and
 *                    corrected in the fourth (CORRECTION 20).      [V]
 *    0x0030C4   184  STALE - epilogue(), transcribed in the fourth
 *                    pass below; see CORRECTION 22.                [V]
 *    0x00342A   168  STALE - attachlines(), transcribed in the third
 *                    pass below.                                   [V]
 *    0x0018EA   154  STALE - transcribed in the fifth pass below.  It
 *                    is the function-body READER: it builds the whole
 *                    instruction list and stops on a type-8 node.  It
 *                    emits nothing, so "prologue" is a misnomer.    [V]
 *    0x0044EE   130  STALE - it is ungetbyte(), not reserve(); third
 *                    pass, and see the CORRECTED note in generate(). [V]
 *    0x001082   130  commonseq() - documented in tail-merging.md.
 *    0x001104   224  merge()     - documented in tail-merging.md.
 *    0x000FF4   142  sameinsn()  - documented in tail-merging.md.
 *    0x000F36   106  getlabel()  - documented in tail-merging.md.
 *    0x000FA0    84  crossjump() - documented in tail-merging.md.
 *    0x000BEE   744  the four jump transforms - documented in
 *                    pass-scheduler.md, including the correction that
 *                    it holds TWO relocating splices.
 *    0x004714   102  STALE - setvariant() transcribed in the third
 *                    pass below.                                   [V]
 *    0x0045A0   314  STALE - diag() transcribed in the third pass
 *                    below; the "In %s: " argument is progname, see
 *                    CORRECTION 23 in the fourth pass.             [V]
 *
 *  THE BUNDLED LIBC, from about 0x00484E to the end of TEXT (0x006ECC)
 *
 *  The boundary is soft and was placed by following callers, not by
 *  guessing at addresses.  Everything below 0x00484E has at least one
 *  caller in compiler code; everything at or above it is reached only
 *  from library code or from the standard entry points.  Landmarks:
 *
 *    0x0048F4   252  malloc core; 0x0049F0 is the 24-byte wrapper the
 *                    compiler calls (10 sites), 0x004A08 the free
 *                    wrapper (8 sites)
 *    0x004B04    84  fprintf; 0x004B58 (876) is the doprnt engine
 *    0x004FA4    70  getc          0x00518A  putc
 *    0x0051E0    84  fopen         0x005234  fwrite
 *    0x0052CE   218  fseek         0x0053A8  ftell
 *    0x0057BE   102  fclose        0x005824  808 - buffered I/O core
 *    0x005C2E    14  32-bit byte reverse   0x005C3C  16-bit
 *    0x005C44 on     GEMDOS/BIOS wrappers, then ctime/localtime and
 *                    the timezone tables at 0x007A66-0x007B3A
 *
 *  Do not spend effort above the boundary: roughly the upper 40% of
 *  TEXT is library code with no compiler behaviour in it.  The one
 *  exception already taken is the pair of byte reversers, because they
 *  are what proves the object format is little-endian.
 * ==================================================================== */

/* ==================================================================== *
 *                                                                      *
 *  THIRD PASS OF THE RECONSTRUCTION                                    *
 *                                                                      *
 *  Everything below this line was added after the second pass.  It     *
 *  covers the diagnostic family, the record and item stream            *
 *  primitives, the symbol tables, the line-number machinery, the       *
 *  encoder's emit primitives, the record writer and the record         *
 *  reader.                                                             *
 *                                                                      *
 *  Corrections to everything above are recorded here, marked           *
 *  CORRECTION n, rather than by editing what they correct - except     *
 *  for four places where the earlier text would make NEW code wrong    *
 *  if left standing (struct sym's name offset, SF_LOCAL's value, and   *
 *  the names setline/reserve).  Those four are edited in place with a  *
 *  CORRECTED comment carrying the evidence, so nothing is lost.        *
 *                                                                      *
 *  TRUE FUNCTION COUNT.  115 of the 182 call targets lie below the     *
 *  libc boundary at 0x00484E.  Before this pass 38 of those 115 had    *
 *  real bodies (the file's own "40" counts swabw and swabl, which are  *
 *  above the boundary).  This pass adds 58, for 96 of 115.             *
 *                                                                      *
 * ==================================================================== */

#include <stdarg.h>

/* ------------------------------------------------------------------ *
 *  CORRECTION 4: 0x0046DA is NOT a printf-style error()          [V]
 *
 *  CORRECTION 1 above named 0x0046DA "the non-fatal companion" of
 *  fatal() and modelled it as error(fmt, ...).  Reading its twelve
 *  instructions shows it is neither non-fatal nor printf-style:
 *
 *      0046DE  move.l  $8(a6), d0      the one argument
 *      0046E2  subi.l  #$0, d0         RELOCATED: the immediate at
 *                                      text 0x46E4 is in the .PRG
 *                                      relocation list, so at run time
 *                                      this subtracts the program's
 *                                      load base
 *      0046EA  ext.l   d0              keep the low 16 bits, signed
 *      0046EC  fatal("Internal compiler error: %p", d0)
 *
 *  So it takes ONE pointer, converts it to a load-independent offset,
 *  and dies.  It is fatal, and its argument is never printed as text.
 *
 *  The consequence is behavioural and worth stating plainly: every one
 *  of the seven call sites passes a message string that is NEVER
 *  SHOWN.  `cc2` reporting a redefined global symbol does not print
 *  "global symbol \"foo\" redefined"; it prints
 *
 *      cc2: Fatal error: Internal compiler error: 720e
 *
 *  where 0x720e is the DATA address of that string.  Likewise the arm
 *  at 0x001830 pushes the opcode word before the format string and the
 *  word is simply ignored - "bad temporary file opcode %d" never
 *  reaches the terminal and neither does the opcode.  Any claim above
 *  that a particular diagnostic text is what a user sees is wrong for
 *  all seven of these, and the seven are: 0x000178, 0x000276,
 *  0x00097C, 0x000F20, 0x00104A, 0x001838, 0x001A88.
 *
 *  The strings themselves are real and are still the best names for
 *  the conditions; they are just not printed.
 *
 *  What the source spelling of the subtraction was is [I] - some
 *  `(int)(s - <a symbol that links at 0>)`.  That it relocates, and
 *  therefore normalises away the load address, is [V].
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  CORRECTION 5: the whole diagnostic family is present, and     [V]
 *  three quarters of it is dead code.
 *
 *      0x004508  error(fmt, ...)    diag(...,   0,     0); errcount++
 *      0x00452C  warning(fmt, ...)  diag(..., "Warning", 0)
 *      0x00454E  strict(fmt, ...)   diag(..., "Strict",  0)
 *      0x004570  fatal(fmt, ...)    diag(..., "Fatal error", 1); exit(2)
 *
 *  Only fatal() has callers.  error(), warning() and strict() do not
 *  appear in funcmap.txt at all, because nothing in TEXT calls them.
 *  cc2 has exactly two ways to complain - fatal() and ierror(), and
 *  ierror() calls fatal() - so cc2 never continues after a diagnostic
 *  and `errcount` (0x00007890) is never incremented.  main()'s
 *  `if (errcount) exit(1)` is therefore unreachable in the sense that
 *  it can only ever see zero.
 * ------------------------------------------------------------------ */

void   diag(char *fmt, char *ap, char *severity, int infunc); /* 0x0045A0 */
void   ierror(void *p);                          /* 0x0046DA */
void   nospace(char *who);                       /* 0x0046FE */
void   space(int n);                             /* 0x00317C */
void   ungetbyte(int c);                         /* 0x0044EE */
int    newlabel(void);                           /* 0x004376 */
int    hashname(char *s);                        /* 0x0002FA */
void   putseg(int seg);                          /* 0x0035D2 */
void   putbyte(int v);                           /* 0x0035F2 */
void   putword(int v);                           /* 0x003618 */
void   putlong(long v);                          /* 0x00363E */
void   putbyterel(struct sym *s, int v, int pcrel);   /* 0x003664 */
void   putwordrel(struct sym *s, int v, int pcrel);   /* 0x0036B8 */
void   putlongrel(struct sym *s, long v, int pcrel);  /* 0x00370C */
void   putinsn1(int op, int mode, int arg);      /* 0x00477A */
void   putinsn2(int op, int mode, int arg, int mode2, int arg2); /* 0x0047A6 */
char  *wrflatop(char *p);                        /* 0x0047DC */
int    copybyte(void);                           /* 0x0044A2 */
int    copyword(void);                           /* 0x0044C8 */
void   tcpy(int type);                           /* 0x0043E6 */
void   chkbss(void);                             /* 0x0029B0 */
void   emitbyte(int v);                          /* 0x002CC0 */
void   emitword(int v);                          /* 0x002CE8 */
void   emitlong(long v);                         /* 0x002D10, uncalled */
void   emitbyteop(struct operand *o, int pcrel); /* 0x002D38 */
void   emitwordop(struct operand *o, int pcrel); /* 0x002D78 */
void   emitlongop(struct operand *o, int pcrel); /* 0x002DB8 */
void   emitnothing(int v);                       /* 0x002DF8 */
long   opdisp(struct operand *o);                /* 0x002E14 */
void   emitea(int ea, struct operand *o);        /* 0x0029D0 */
void   aerr(struct node *n);                     /* 0x0028B2 */
struct node *newnode(int size);                  /* 0x001AC2 */
struct node *readnode(void);                     /* 0x001984 */
int    plainseg(int t);                          /* 0x001AA6 */
void   readframe(void);                          /* 0x0005FE */
void   lineseen(int n);                          /* 0x0038BE, empty */
void   nolines(int n);                           /* 0x0038C6, empty */
void   addline(int n);                           /* 0x003296 */
void   attachlines(void);                        /* 0x00342A == setup2 */
void   dumprecord(int flag, int type);           /* 0x0037E2 */
int    strcmp(const char *, const char *);
unsigned long strlen(const char *);
char  *strcpy(char *, const char *);
int    ungetc(int, FILE *);

/* ------------------------------------------------------------------ *
 *  BSS the earlier passes did not name                           [V]
 *
 *  (These are separate C objects here; in the binary they are the
 *  addresses given.  vflagbyte[] is the same six bytes that vflags0..
 *  vflags5 above name individually - vflags1 is vflagbyte[2].)
 * ------------------------------------------------------------------ */

unsigned char vflagbyte[6];     /* 0x00007D44 .. 0x00007D49            */

struct dn {                     /* line-number record                   */
    struct dn   *d_next;        /* +0x00                                */
    struct node *d_node;        /* +0x04  the node it is attached to     */
    short        d_n;           /* +0x08  how many entries follow        */
    short        d_line[1];     /* +0x0A  d_n of them, ASCENDING         */
};

struct dn   *dnhash[16];        /* 0x00007F56..0x00007F95, 16 buckets   */
struct node *curnode;           /* 0x00007E56, the node being built     */
short        dnnum;             /* 0x00007F96, the debug-record counter */
short        framesize;         /* 0x00007F3E, from record opcode 10    */
short        framemask;         /* 0x00007F40, ditto                    */

/* ==================================================================== *
 *  The diagnostic family
 * ==================================================================== */

/*
 * diag - 0x0045A0, cc2's private printf.  Four arguments: the format,
 * a pointer to the caller's remaining arguments, a severity word to
 * print, and a flag saying whether to name the current function.  [V]
 *
 * The prefix is assembled from up to four pieces, each printed only if
 * it is available:
 *      "%d: "   the current source line, flags13 (0x00007CC2), if != 0
 *      "%s: "   the current source file, filebuf (0x00007C42), if the
 *               first byte is not NUL
 *      "In %s: " progname (0x00007892), only when `infunc` is set
 *      "%s: "   the severity word, if the pointer is not null
 *
 * Then it walks the format itself.  It understands exactly three
 * conversions, from the four-entry table at DATA 0x007124 (six bytes
 * per entry: a key word and a handler long, searched with
 * cmp.w (a0)+ / dbeq at 0x004672):
 *
 *      %d   one WORD  from the argument list, printed with "%d"
 *      %p   one LONG,                         printed with "%lx"
 *      %s   one LONG,                         printed with "%s"
 *
 * The fourth entry's key is a duplicate 'd' that can never match, so
 * its handler (0x004642) is the DEFAULT: any other character after a
 * '%' is printed literally and NO argument is consumed.  That matters,
 * because the encoder's "reach, disp=%D" (0x00786x) uses an uppercase
 * D, which is not a conversion - cc2 prints the letter D and never
 * prints the displacement.  A newline is printed at the end.
 *
 * Variant bit 0x7D45 & 0x40 suppresses the whole function (0x0045B0).
 */
void
diag(char *fmt, char *ap, char *severity, int infunc)
{
    int c;

    if (vflags2 & 0x40)
        return;

    if (flags13)                                /* the source line     */
        fprintf(stderr, "%d: ", flags13);
    if (filebuf[0])                             /* the source file     */
        fprintf(stderr, "%s: ", filebuf);
    if (infunc && progname)
        fprintf(stderr, "In %s: ", progname);
    if (severity)
        fprintf(stderr, "%s: ", severity);

    while ((c = *fmt++) != 0) {
        if (c != '%') {
            putc(c, stderr);
            continue;
        }
        switch (c = *fmt++) {
        case 'd':
            fprintf(stderr, "%d", *(short *)ap);
            ap += 2;
            break;
        case 's':
            fprintf(stderr, "%s", *(char **)ap);
            ap += 4;
            break;
        case 'p':
            fprintf(stderr, "%lx", *(long *)ap);
            ap += 4;
            break;
        default:                                /* 0x004642 */
            putc(c, stderr);
            break;
        }
    }
    putc('\n', stderr);
}

/* fatal - 0x004570.  diag with "Fatal error", then exit(2).       [V] */
void
fatal(char *fmt, ...)
{
    diag(fmt, (char *)(&fmt + 1), "Fatal error", 1);
    exit(2);
}

/*
 * ierror - 0x0046DA.  See CORRECTION 4: it prints the ARGUMENT'S
 * ADDRESS, not the argument, and it is fatal.                     [V]
 */
void
ierror(void *p)
{
    fatal("Internal compiler error: %p", (long)(short)((char *)p - (char *)0));
}

/* nospace - 0x0046FE.  Every allocation failure lands here.       [V] */
void
nospace(char *who)
{
    (void)who;                                  /* the argument is
                                                   pushed and ignored,
                                                   exactly as in
                                                   CORRECTION 4        */
    fatal("Out of space");
}

/*
 * report - 0x0014DC, called ten times by stats().                 [V]
 *
 * TARGET CLOSED, and the earlier guess was wrong.  The comment above
 * stats() says the '#' in "label# deleted" is "where the count is
 * printed".  It is not: the count is printed FIRST, by an ordinary
 * fprintf of "%d " (0x0014F2), and '#' is the PLURALISER.  When the
 * count is 1 the '#' vanishes; otherwise it becomes an 's'.  So the
 * two possible lines are
 *
 *      1 label deleted
 *      7 labels deleted
 *
 * and a zero count prints nothing at all (0x0014EE).  Every character
 * except '#' is copied through unchanged, and a newline ends the line.
 */
void
report(int n, char *msg)
{
    int c;

    if (n == 0)
        return;
    fprintf(stderr, "%d ", n);
    while ((c = *msg++) != 0) {
        if (c == '#') {
            if (n == 1)
                continue;
            c = 's';
        }
        putc(c, stderr);
    }
    putc('\n', stderr);
}

/*
 * setvariant - 0x004714.  argv[1] -> the six bytes at 0x00007D44.  [V]
 *
 * TARGET CLOSED.  Two hex digits per byte, high nibble first, six
 * bytes, stopping early at end of string.  The digit conversion is
 * `c - '0'`, and if that is 10 or more a further 7 is subtracted, so
 * 'A'..'F' work and 'a'..'f' do NOT - a lower-case letter lands at 42
 * and fails the second range check, which ABORTS the whole parse
 * silently.  Anything below '0' does the same.  The nibbles are ORed
 * in, never assigned, but the bytes start at zero because they are BSS.
 *
 * Practical consequence: variant strings must be upper case, and a bad
 * character truncates the variant rather than being reported.
 */
void
setvariant(char *s)
{
    int i, sh, c;

    for (i = 0; i < 6; i++)
        for (sh = 4; sh >= 0; sh -= 4) {
            if ((c = *s++) == 0)
                return;
            c -= '0';
            if ((unsigned)c >= 10) {
                c -= 7;
                if ((unsigned)c >= 16)
                    return;
            }
            vflagbyte[i] |= c << sh;
        }
}

/* ==================================================================== *
 *  Stream primitives
 * ==================================================================== */

/* getlong - 0x00431E.  Four bytes, big-endian, like getword().    [V] */
long
getlong(void)
{
    union { long l; unsigned char c[4]; } u;
    int i;

    for (i = 0; i < 4; i++)
        u.c[i] = getbyte();
    return u.l;
}

/* tempword - 0x0042EE.  Two bytes, big-endian.                    [V] */
void
tempword(int v)
{
    union { short w; unsigned char c[2]; } u;
    int i;

    u.w = v;
    for (i = 0; i < 2; i++)
        tempbyte(u.c[i]);
}

/* templong - 0x004346.  Four bytes, big-endian.                   [V] */
void
templong(long v)
{
    union { long l; unsigned char c[4]; } u;
    int i;

    u.l = v;
    for (i = 0; i < 4; i++)
        tempbyte(u.c[i]);
}

/*
 * getname - 0x00438A.  Reads up to and including the terminating NUL,
 * but stores at most max-1 bytes: the tail of an over-long name is
 * consumed and discarded, so the stream stays in sync.  Always NUL
 * terminates.                                                     [V]
 */
void
getname(char *buf, int max)
{
    int c;

    while ((c = getbyte()) != 0) {
        if (max <= 1)
            continue;
        *buf++ = c;
        max--;
    }
    *buf = 0;
}

/* tempname - 0x0043BC.  Writes the string INCLUDING its NUL.      [V] */
void
tempname(char *s)
{
    int c;

    do {
        c = *s++;
        tempbyte(c);
    } while (c);
}

/* ungetbyte - 0x0044EE.  ungetc(c, infp), via libc at 0x004FEA.   [V] */
void
ungetbyte(int c)
{
    ungetc(c, infp);
}

/* copybyte - 0x0044A2.  Read one byte, echo it, return it.        [V] */
int
copybyte(void)
{
    int c = getbyte();

    tempbyte(c);
    return c;
}

/* copyword - 0x0044C8.  The same over a word.                     [V] */
int
copyword(void)
{
    int w = getword();

    tempword(w);
    return w;
}

/*
 * newlabel - 0x004376.  The label-number generator.               [V]
 *
 *      short codelimit = 20000;         (0x000081D8, set by main)
 *      int newlabel(void) { return ++codelimit; }
 *
 * TARGET CLOSED, and it explains an observation in tail-merging.md
 * that had no mechanism attached to it: labels invented by the
 * optimiser are numbered from 20001 upwards, which is why they show up
 * as L2xxxx while cc1's own labels are small.  main()'s "codelimit"
 * is not a limit at all - it is the counter's seed.
 */
int
newlabel(void)
{
    return ++codelimit;
}

/* ==================================================================== *
 *  The symbol table - ONE table, two kinds of entry
 *
 *  glookup and llookup share the 64-bucket hash at 0x00007D52.  A
 *  local-label entry is marked by SF_LOCAL (0x02) and is skipped by
 *  glookup; a global entry has the bit clear and is skipped by
 *  llookup.  The two hash functions differ: a global hashes the sum of
 *  its name's bytes, a local hashes its number.                   [V]
 * ==================================================================== */

/* hashname - 0x0002FA.  Sum of the bytes, masked to 6 bits.       [V] */
int
hashname(char *s)
{
    int h = 0;
    int c;

    while ((c = *s++) != 0)
        h += c;
    return h & 0x3f;
}

/*
 * glookup - 0x000110.                                             [V]
 *
 * TARGET CLOSED.  `create` means "this reference DEFINES the symbol",
 * not "make an entry if missing" - an entry is always made if missing.
 * Defining a symbol twice is the "redefined" diagnostic (which, per
 * CORRECTION 4, prints as an address).  A newly made entry gets
 * segment 6, which is one past the five real segments and therefore
 * means UNDEFINED; that is how assemble() later tells an external
 * reference from a definition.
 *
 * The allocation size is the load-bearing detail: strlen(name) + 15,
 * i.e. a 14-byte header plus the name plus its NUL.  See the CORRECTED
 * comment on struct sym.
 */
struct sym *
glookup(char *name, int create)
{
    struct sym *s;
    int h = hashname(name);

    for (s = symhash[h]; s; s = s->s_next) {
        if (s->s_flags & SF_LOCAL)
            continue;                           /* a local-label entry */
        if (strcmp(name, s->s_name) != 0)
            continue;
        if (!create)
            return s;
        if (s->s_flags & SF_RELOC)
            ierror("global symbol \"%s\" redefined");
        s->s_flags |= SF_RELOC;
        return s;
    }

    s = alloc(strlen(name) + 15);
    if (s == 0)
        nospace("glookup");
    s->s_next   = symhash[h];
    symhash[h]  = s;
    s->s_flags  = 0;
    s->s_seg    = 6;                            /* undefined */
    s->s_value  = 0;
    s->s_index  = 0;
    *(short *)s->s_fill = 0;
    if (create)
        s->s_flags = SF_RELOC;
    strcpy(s->s_name, name);
    return s;
}

/*
 * llookup - 0x00021C.  The local-label half of the same table.    [V]
 *
 * TARGET CLOSED.  A local entry is 14 bytes with NO NAME: the label
 * number lives in s_index (+0x0A) and doubles as the hash key.  The
 * flags are ASSIGNED, not ORed: 0x02 when the entry is only
 * referenced, 0x06 when it is defined.
 */
struct sym *
llookup(int lab, int create)
{
    struct sym *s;
    int h = lab & 0x3f;

    for (s = symhash[h]; s; s = s->s_next) {
        if (!(s->s_flags & SF_LOCAL))
            continue;
        if (s->s_index != lab)
            continue;
        if (!create)
            return s;
        if (s->s_flags & SF_RELOC)
            ierror("local symbol \"L%d\" redefined");
        s->s_flags |= SF_RELOC;
        return s;
    }

    s = alloc(14);
    if (s == 0)
        nospace("llookup");
    s->s_next  = symhash[h];
    symhash[h] = s;
    s->s_flags = SF_LOCAL;
    s->s_seg   = 6;
    s->s_value = 0;
    if (create)
        s->s_flags = SF_LOCAL | SF_RELOC;
    s->s_index = lab;
    return s;
}

/* ------------------------------------------------------------------ *
 *  CORRECTION 6: assemble()'s symbol filter is inverted above    [V]
 *
 *  The transcription of assemble() phase 2 has
 *
 *      if (!(s->s_flags & SF_GLOBAL) && !(s->s_flags & SF_RELOC))
 *          continue;
 *
 *  The code at 0x003AA2..0x003AB8 is
 *
 *      if (flags & 0x01) goto emit;            0x003AAC bne
 *      if (flags & 0x04) goto next;            0x003AB8 bne -> 0x003B58
 *      goto emit;
 *
 *  i.e. `if (!(flags & SF_GLOBAL) && (flags & SF_RELOC)) continue;` -
 *  the second test is the other way round.  What is skipped is a
 *  symbol that is DEFINED HERE and NOT GLOBAL, which is exactly a
 *  local L%d label and a static.  What is emitted is every global, and
 *  every undefined name (which must be emitted so the linker can
 *  resolve it).
 *
 *  This matters twice over.  It is what makes MWC object files carry
 *  no local labels at all - so a linked MWC 1.0.4 program has nothing
 *  in its symbol table between the globals - and it is what keeps
 *  symname() safe: a local entry has no name field (llookup allocates
 *  14 bytes), and copying 16 bytes out of one would read past the
 *  allocation.  The corrected filter never reaches a local entry.
 *
 *  The value fold-in just above it (0x003A80) is unaffected and was
 *  right: every SF_RELOC symbol, local ones included, gets its
 *  segment base added.
 * ------------------------------------------------------------------ */

/* ==================================================================== *
 *  The item stream, from the writing end
 *
 *  cc2-tables.md decoded the item type byte by reading assemble(),
 *  which consumes it.  These are the eight functions that produce it,
 *  and they agree with that decoding exactly.  Every one of them
 *  advances the location counter itself.                          [V]
 * ==================================================================== */

/* putseg - 0x0035D2.  Item type 1; does NOT advance loc.          [V] */
void
putseg(int seg)
{
    tempbyte(1);
    tempbyte(seg);
}

/* putbyte - 0x0035F2.  Item type 2.                               [V] */
void
putbyte(int v)
{
    tempbyte(2);
    tempbyte(v);
    loc += 1;
}

/* putword - 0x003618.  Item type 3.                               [V] */
void
putword(int v)
{
    tempbyte(3);
    tempword(v);
    loc += 2;
}

/* putlong - 0x00363E.  Item type 4.                               [V] */
void
putlong(long v)
{
    tempbyte(4);
    templong(v);
    loc += 4;
}

/*
 * putbyterel / putwordrel / putlongrel - 0x003664, 0x0036B8,
 * 0x00370C.  The relocatable forms.  The type byte is the size (2, 3
 * or 4) ORed with 0x10 when a symbol is present and 0x08 when the
 * reference is pc-relative, and the symbol POINTER is appended after
 * the value.  This is the producing half of the 0x10/0x08 rules that
 * cc2-tables.md read out of assemble().                           [V]
 */
void
putbyterel(struct sym *s, int v, int pcrel)
{
    int type = 2;

    if (s)     type |= 0x10;
    if (pcrel) type |= 0x08;
    tempbyte(type);
    tempbyte(v);
    if (s)
        templong((long)s);
    loc += 1;
}

void
putwordrel(struct sym *s, int v, int pcrel)
{
    int type = 3;

    if (s)     type |= 0x10;
    if (pcrel) type |= 0x08;
    tempbyte(type);
    tempword(v);
    if (s)
        templong((long)s);
    loc += 2;
}

void
putlongrel(struct sym *s, long v, int pcrel)
{
    int type = 4;

    if (s)     type |= 0x10;
    if (pcrel) type |= 0x08;
    tempbyte(type);
    templong(v);
    if (s)
        templong((long)s);
    loc += 4;
}

/* ------------------------------------------------------------------ *
 *  FINDING: the "large item" emitters exist and nothing calls them
 *
 *  Between putlongrel and the next call target there are five small
 *  functions that funcmap.txt does not list, because no bsr or jsr in
 *  TEXT reaches them.  They are, at 0x003760, 0x003774, 0x003788,
 *  0x0037A2 and 0x0037BC:                                         [V]
 *
 *      void f3760(int v)  { putbyte(v); }
 *      void f3774(int v)  { putword(v); }
 *      void f3788(void)   { tempbyte(5); loc += 2; }
 *      void f37A2(void)   { tempbyte(6); loc += 2; }
 *      void f37BC(long v) { tempbyte(7); templong(v); loc += 2; }
 *
 *  Item types 5, 6 and 7 are precisely the three that assemble()
 *  rejects with fatal("large item") (0x003BCx).  So the producers of
 *  the item types this build refuses to consume are compiled into it
 *  and unreachable, and they advance the location counter by 2 no
 *  matter how much data they write - a 16-bit machine's idea of an
 *  item.  Together with the "8087 item" diagnostic and the object
 *  file's half-swapped longs, this is direct evidence, not inference,
 *  that the 68000 back end is one target of a source tree whose other
 *  target is 8086: the 8086 emitters survived the port as dead code.
 *
 *  Four more uncalled functions were found the same way and are noted
 *  where they belong: emitlong (0x002D10), emitlines (0x003564),
 *  newinsn (0x001AF6), and error/warning/strict (CORRECTION 5).
 * ------------------------------------------------------------------ */

/*
 * space - 0x00317C.  Record opcode 6: reserve n bytes.            [V]
 *
 * See the CORRECTED note at generate()'s case 6.  This is NOT
 * setline().  In bss it only moves the location counter; anywhere else
 * it emits n zero bytes one at a time, which is why a large
 * uninitialised static in .data costs one item per byte.
 */
void
space(int n)
{
    if (vflags1 & F_ONEPASS) {                  /* the dump mode */
        tempbyte(6);
        tempword(n);
        return;
    }
    if (segnum == 5) {                          /* bss */
        loc += n;
        return;
    }
    while (n-- > 0)
        putbyte(0);
}

/*
 * align - 0x002E3A.  Record opcode 20.  Its argument is READ from the
 * stream by the caller and then IGNORED: cc2 only ever aligns to an
 * even address.  Hence putrecord() writing a literal 0 as the
 * alignment byte (0x0006B0).                                      [V]
 */
void
align(int n)
{
    (void)n;
    if (loc & 1) {
        if (vflags1 & F_ONEPASS) {
            tempbyte(20);
            tempbyte(0);
        } else if (segnum == 5)
            loc++;
        else
            putbyte(0);
    }
}

/*
 * setsegment - 0x00184C.  Record opcode 23, and the only writer of
 * the per-area location counters.                                 [V]
 *
 * Each area keeps its own location counter in area[i].a_len while it
 * is not current; switching segments parks the current one there and
 * picks the new one up.  A switch to -1 (record opcode 3, end of
 * input) parks the counter and emits nothing, which is how the last
 * segment's length survives into assemble().
 */
void
setsegment(int seg)
{
    if (segnum >= 0)
        area[segnum].a_len = loc;
    if (segnum == seg)
        return;
    segnum = seg;
    if (segnum < 0)
        return;
    loc = area[segnum].a_len;
    if (vflags1 & F_ONEPASS) {
        tempbyte(23);
        tempbyte(segnum);
    } else
        putseg(segnum);
}

/* ==================================================================== *
 *  Line numbers - a hash of variable-length sorted lists
 *
 *  This machinery was completely unmapped before.  It is a small hash
 *  table of "dn" records keyed by instruction node, each holding an
 *  ascending list of source line numbers.  The name is ours but the
 *  allocator's failure message is the binary's: "newdn".          [V]
 * ==================================================================== */

/* newdn - 0x0033E0.  A record with room for n line numbers.       [V] */
struct dn *
newdn(int n)
{
    struct dn *d = alloc(2 * n + 10);

    if (d == 0)
        nospace("newdn");
    d->d_next = 0;
    d->d_node = 0;
    d->d_n    = n;
    return d;
}

/*
 * mergedn - 0x003302.  Merge two ascending lists into a new record and
 * FREE BOTH INPUTS.  The result inherits d_next and d_node from the
 * SECOND argument, so the caller must pass the record that is already
 * in the chain second.  Ties take from the first.                 [V]
 */
struct dn *
mergedn(struct dn *a, struct dn *b)
{
    struct dn *r;
    short *p, *q, *o;
    int na = a->d_n, nb = b->d_n, n = na + nb;

    r = newdn(n);
    r->d_next = b->d_next;
    r->d_node = b->d_node;

    o = r->d_line;
    p = a->d_line;
    q = b->d_line;
    while (--n >= 0) {
        if (na == 0)            { *o++ = *q++; nb--; }
        else if (nb == 0)       { *o++ = *p++; na--; }
        else if (*q >= *p)      { *o++ = *p++; na--; }
        else                    { *o++ = *q++; nb--; }
    }
    release(a);
    release(b);
    return r;
}

/*
 * dnfind - 0x0034D2.  Returns the LINK that holds the record for this
 * node, or the link that terminates its chain - so the caller can
 * splice without a second walk.  The bucket index is bits 4..7 of the
 * node pointer (`asr.w #4 / andi.w #$f`), which works because nodes
 * come from a 16-byte-granular allocator.                         [V]
 */
struct dn **
dnfind(struct node *n)
{
    struct dn **link = &dnhash[((int)(long)n >> 4) & 0xf];
    struct dn *d;

    while ((d = *link) != 0) {
        if (d->d_node == n)
            break;
        link = &d->d_next;
    }
    return link;
}

/*
 * addline - 0x003296.  Attach one line number to the node currently
 * being built (0x00007E56).  Before attachlines() runs, all records
 * live in bucket 0 as a plain LIFO list, and consecutive lines for the
 * same node are merged on the spot.                               [V]
 */
void
addline(int n)
{
    struct dn *d = newdn(1);

    d->d_node    = curnode;
    d->d_line[0] = n;

    if (dnhash[0] != 0 && dnhash[0]->d_node == curnode)
        dnhash[0] = mergedn(d, dnhash[0]);
    else {
        d->d_next = dnhash[0];
        dnhash[0] = d;
    }
}

/*
 * attachlines - 0x00342A, the scheduler's setup slot 2 (called at
 * 0x001750, named setup2() above).                                [V]
 *
 * TARGET CLOSED.  It takes the whole pending list out of bucket 0 and
 * re-files each record under a real instruction.  For each record it
 * walks FORWARD from the node it was provisionally attached to until
 * it reaches a node of type 7, 8, 11 or 12 that is in segment 0;
 * a type 23 (segment change) node en route sets the running segment,
 * and while that segment is non-zero nothing can be chosen.  Then the
 * record is filed by dnfind() and merged if the target already has
 * one.
 *
 * So line numbers only ever attach to code in segment 0, and a line
 * whose statement produced no instruction is carried forward onto the
 * next one rather than dropped.
 */
void
attachlines(void)
{
    struct dn *d, *nx;
    struct dn **link;
    struct node *p;
    int seg = 0, t;

    d = dnhash[0];
    dnhash[0] = 0;

    while (d) {
        for (;;) {
            p = d->d_node->n_next;
            d->d_node = p;
            t = p->n_type;
            if (t == NT_SEG)
                seg = p->n_attr;
            if (seg)
                continue;
            if (t == 7 || t == 8 || t == NT_INSN || t == NT_JUMP)
                break;
        }
        nx = d->d_next;
        d->d_next = 0;
        link = dnfind(p);
        if (*link)
            *link = mergedn(d, *link);
        else
            *link = d;
        d = nx;
    }
}

/*
 * rehome - 0x003510.  Move a deleted node's line-number record onto
 * its heir, merging if the heir already has one.                  [V]
 *
 * TARGET CLOSED.  pass-scheduler.md called this "bookkeeping, not
 * relocation" from its call graph alone; that is now read out.  It
 * touches nothing but the dn hash.  Note that in the merge case
 * d_node is not rewritten - it does not need to be, because mergedn()
 * takes d_node from its second argument, which is the heir's own
 * record.
 */
void
rehome(struct node *from, struct node *to)
{
    struct dn **link = dnfind(from);
    struct dn *d = *link;
    struct dn **dst;

    if (d == 0)
        return;
    *link = d->d_next;

    dst = dnfind(to);
    if (*dst == 0) {
        d->d_next = 0;
        d->d_node = to;
        *dst = d;
    } else
        *dst = mergedn(d, *dst);
}

/* ------------------------------------------------------------------ *
 *  FINDING: line numbers are DISCARDED unless the dump variant is
 *  selected.                                                      [V]
 *
 *  0x0038BE and 0x0038C6 are both `link a6,#0 / unlk a6 / rts` - empty
 *  functions.  0x0038BE is the non-dump arm of both emitpseudo()
 *  (0x003270) and the uncalled emitlines() (0x0035B0); 0x0038C6 is the
 *  non-dump arm of emitnothing() (0x002E08).  So on the path that
 *  actually produces an object file, every line number that this whole
 *  hash table collects is handed to a routine that does nothing.
 *
 *  MWC 1.0.4 object files therefore carry no line-number information,
 *  and the machinery that would have produced it is intact but wired
 *  to a stub.  The only way to see the numbers is the dump variant,
 *  which writes them back as record opcode 26 (0x003250).
 *
 *  Note that record opcode 26 is NOT one of the twelve that
 *  generate() handles - it falls into "bad temporary file opcode".
 *  The dump output is therefore not re-readable by cc2 itself.
 * ------------------------------------------------------------------ */

void
lineseen(int n)                         /* 0x0038BE - empty */
{
    (void)n;
}

void
nolines(int n)                          /* 0x0038C6 - empty */
{
    (void)n;
}

/*
 * emitpseudo - 0x0031E2.  Record opcode 27, the debug/pseudo record.
 * `leave` distinguishes its two callers: generate() passes 0
 * (0x001584), readnode() passes 1 (0x001A08).                     [V]
 *
 * The record's own type byte is read here.  Types 0x1D and 0x1E are
 * the ones that mark a source position; every type bumps the counter
 * at 0x00007F96, which is what gets recorded as the "line number".
 * So what cc2 calls a line number is really the ordinal of the debug
 * record, not the source line - the actual source line arrives
 * separately, in the first word of the 0x1D/0x1E record, and tcpy()
 * stores it in 0x00007CC2 for the diagnostic printer.
 */
void
emitpseudo(int leave)
{
    int t = getbyte();

    if (vflags1 & F_ONEPASS) {
        tempbyte(27);
        tcpy(t);
    } else
        dumprecord(0, t);               /* 0x0037E2 */

    if (t == 0x1D || t == 0x1E) {
        if (leave)
            addline(dnnum);
        else if (vflags1 & F_ONEPASS) {
            tempbyte(26);
            tempword(dnnum);
        } else
            lineseen(dnnum);            /* the empty stub */
    }
    dnnum++;
}

/*
 * tcpy - 0x0043E6.  Copy one debug record from input to output,
 * recursively.  Used only by the dump variant.                    [V]
 *
 * TARGET CLOSED as far as its control flow goes; what the record
 * TYPES mean is not established and is not guessed at here.  The
 * shape is: a type byte, a word, optionally three more fields, a
 * NUL-terminated name, then (sub-type, count) pairs dispatched
 * through the 20-entry table at DATA 0x0070D4.
 *
 *      sub 0..11   stop
 *      sub 12..17  read another (sub, count) pair
 *      sub 18      `count`+1 nested records, each read recursively
 *      sub 19      a NUL-terminated string
 *      sub >= 20   fatal "bad type in tcpy: %d"
 *
 * Note the fatal prints `count`, not `sub` - the value that is out of
 * range is not the one reported (0x004488 pushes d7).
 *
 * The one thing here with a use outside the dump mode is line 0x004412:
 * a record whose type is 0x1D or 0x1E carries the CURRENT SOURCE LINE
 * in its first word, and it is stored in 0x00007CC2 - the variable
 * this file calls flags13 and diag() prints as "%d: ".
 */
void
tcpy(int type)
{
    int n, sub, count;

    tempbyte(type);
    n = copyword();

    if (type >= 0x1D && type < 0x1F)
        flags13 = n;                    /* the source line number */
    else if (type >= 0x26) {
        copybyte();
        copybyte();
        copyword();
    }

    while (copybyte() != 0)             /* the name */
        ;

    for (;;) {
        sub   = copybyte();
        count = copyword();
        if (sub < 12)
            return;
        if (sub < 18)
            continue;
        if (sub == 18) {
            while (--count >= 0)
                tcpy(getbyte());
            return;
        }
        if (sub == 19) {
            while (copybyte() != 0)
                ;
            return;
        }
        fatal("bad type in tcpy: %d", count);
        return;
    }
}

/* ==================================================================== *
 *  The encoder's emit primitives
 *
 *  UPDATE, fifth pass: encode() IS now transcribed, below.  The
 *  paragraph that follows was written before that and is left as it
 *  stood; its conclusion about the two sweeps is confirmed.
 *
 *  encode() itself (0x001E2E, 2692 bytes) is still not transcribed,
 *  but the seven routines it emits THROUGH are, and they settle how
 *  the two sizing/emitting sweeps work: on sweep 0 (emitpass == 0)
 *  nothing is written at all and only the location counter moves.  [V]
 * ==================================================================== */

/* chkbss - 0x0029B0.  You cannot put bytes in bss.                [V] */
void
chkbss(void)
{
    if (emitseg == 5)
        fatal("bss");
}

/* emitbyte - 0x002CC0                                             [V] */
void
emitbyte(int v)
{
    if (emitpass) {
        chkbss();
        putbyte(v);
    }
    emitloc += 1;
}

/* emitword - 0x002CE8, the busiest of the family (11 callers)     [V] */
void
emitword(int v)
{
    if (emitpass) {
        chkbss();
        putword(v);
    }
    emitloc += 2;
}

/* emitlong - 0x002D10.  Present; nothing calls it.                [V] */
void
emitlong(long v)
{
    if (emitpass) {
        chkbss();
        putlong(v);
    }
    emitloc += 4;
}

/*
 * emitbyteop / emitwordop / emitlongop - 0x002D38, 0x002D78,
 * 0x002DB8.  Emit an operand's displacement, carrying its symbol and
 * the pc-relative flag into the item stream.  The byte and word forms
 * take only the LOW WORD of the displacement (o+0x08); the long form
 * takes all four bytes (o+0x06).  This is a third independent
 * confirmation of the operand layout, after readoperand() and aerr().
 * [V]
 */
void
emitbyteop(struct operand *o, int pcrel)
{
    if (emitpass) {
        chkbss();
        putbyterel(o->o_sym, (int)(short)o->o_disp, pcrel);
    }
    emitloc += 1;
}

void
emitwordop(struct operand *o, int pcrel)
{
    if (emitpass) {
        chkbss();
        putwordrel(o->o_sym, (int)(short)o->o_disp, pcrel);
    }
    emitloc += 2;
}

void
emitlongop(struct operand *o, int pcrel)
{
    if (emitpass) {
        chkbss();
        putlongrel(o->o_sym, o->o_disp, pcrel);
    }
    emitloc += 4;
}

/* emitnothing - 0x002DF8.  Calls the empty stub at 0x0038C6.      [V] */
void
emitnothing(int v)
{
    if (emitpass)
        nolines(v);
}

/*
 * opdisp - 0x002E14.  An operand's displacement, or 0 if it has
 * none.  Read at five sites in the encoder.                       [V]
 */
long
opdisp(struct operand *o)
{
    if (o->o_mode & (OM_DISP16 | OM_DISP32))
        return o->o_disp;
    return 0;
}

/*
 * emitea - 0x0029D0.  Emit whatever extension words an effective
 * address needs, after the instruction word itself.               [V]
 *
 * TARGET PARTLY CLOSED - this is the piece of encode() that every
 * class handler shares.  The ea is the raw 68000 mode<<3|reg, the
 * same index eatab[] uses.
 *
 *      0x28..0x2F  d16(An)        one word, from the operand
 *      0x38        abs.w          one word
 *      0x3A        d16(PC)        one word, PC-RELATIVE
 *      0x39        abs.l          one long
 *      0x30..0x37  d8(An,Xn)      one word, and it is emitted as a
 *                                 PLAIN word, not as a relocatable
 *                                 one - so cc1 must have built the
 *                                 whole brief extension word already
 *                                 and an indexed reference can never
 *                                 carry a symbol
 *      anything else              nothing
 *
 * 0x3B (d8(PC,Xn)) and 0x3C (immediate) fall through with nothing
 * emitted; the immediate's data is the class handler's business.
 */
void
emitea(int ea, struct operand *o)
{
    int pcrel = (ea == 0x3A);

    if (pcrel || (ea >= 0x28 && ea < 0x30) || ea == 0x38)
        emitwordop(o, pcrel);
    else if (ea == 0x39)
        emitlongop(o, 0);
    else if (ea >= 0x30 && ea < 0x38)
        emitword((int)(short)o->o_disp);
}

/*
 * aerr - 0x0028B2.  The encoder's "this operand cannot be encoded"
 * dump, then fatal.                                               [V]
 *
 * TARGET CLOSED, and it does what the earlier note hoped: it prints
 * the operand struct field by field, and so confirms the layout
 * independently of readoperand().  It also confirms the symbol
 * layout - it reaches +0x09 for the flags, +0x0A for a local label's
 * number and +0x0E for a global's name.
 *
 * Unlike everything else in cc2 it prints through the real fprintf
 * (0x004AEA) rather than diag(), so this diagnostic IS readable.
 */
void
aerr(struct node *n)
{
    static char f_value[] = " value=%D";
    struct operand *o;
    struct sym *s;
    int i, mode;

    fprintf(stderr, "Address error, op=%d", n->n_attr);
    for (i = 0; i < n->n_nops; i++) {
        fprintf(stderr, "Operand %d:", i);
        o = (struct operand *)((char *)n + 0x1E + 10 * i);
        mode = o->o_mode;
        fprintf(stderr, " mode=%d", mode);
        if (mode & (OM_DISP16 | OM_DISP32))
            fprintf(stderr, f_value, o->o_disp);  /* " value=%D" - %D is
                                        MWC's own long conversion, which
                                        this host's fprintf does not have;
                                        held in a variable so the compiler
                                        does not rewrite the diagnostic  */
        if (mode & (OM_SYMBOL | OM_LABEL)) {
            s = o->o_sym;
            if (s->s_flags & SF_LOCAL)
                fprintf(stderr, " off L%d", s->s_index);
            else
                fprintf(stderr, " off %s", s->s_name);
        }
        fprintf(stderr, "\n");
    }
    fatal("aerr");
}

/* ==================================================================== *
 *  Building the instruction list
 * ==================================================================== */

/* newnode - 0x001AC2.  alloc or die; failure message "newi".      [V] */
struct node *
newnode(int size)
{
    struct node *n = alloc(size);

    if (n == 0)
        nospace("newi");
    return n;
}

/*
 * 0x001AF6 is `newnode(10 * nops + 0x1E)` and nothing calls it - a
 * fifth uncalled function.  readinsn() open-codes the same
 * expression.                                                     [V]
 */

/*
 * readnode - 0x001984.  Read one record and build its node.       [V]
 *
 * CORRECTION 7.  This address was called mknode() above, "record
 * opcode 12's node builder".  It is the record reader for the WHOLE
 * vocabulary, dispatching through the 29-entry table at 0x006F98 that
 * jumptables.txt labels "pass two / temp reader".  It is not in pass
 * two at all: its two callers are generate()'s record-opcode-12 arm
 * (0x0017DE) and the function prologue emitter (0x001906), both in
 * pass one.  assemble() reads the ITEM stream and never uses this
 * table.  So cc2 has two record dispatch tables because it reads
 * records in two different CONTEXTS - once at top level, where a
 * record can be a whole-program directive, and once inside a
 * function, where it must become a node - not once per pass.
 *
 * The headline result is that A NODE'S TYPE IS ITS RECORD OPCODE.
 * Everything the earlier passes established about node types drops
 * straight out of the record vocabulary:
 *
 *      2  a label            (record 2)
 *      6  reserve n bytes    (record 6)
 *      8  no payload         (record 8)
 *      9  the lptr pseudo-op (built by readinsn)
 *     11  a branch           (built by readinsn)
 *     12  an instruction     (built by readinsn)
 *     13  the 0x7CC2 record  (record 13)
 *     20  align              (record 20)
 *     23  a segment change   (record 23)
 *
 * Records 1 (file name), 27 (debug) and 10 (frame) are consumed
 * without producing a node, and the loop simply reads another.
 */
struct node *
readnode(void)
{
    struct node *n;
    int op;

    for (;;) {
        op = getbyte();
        switch (op) {

        case 20:                                /* 0x0019B2 */
        case 23:
            n = newnode(0x1E);
            n->n_attr = getbyte();
            break;

        case 1:                                 /* 0x0019CE */
            getname(filebuf, 64);
            continue;

        case 13:                                /* 0x0019E2 */
            flags13 = getword();
            n = newnode(0x1E);
            n->n_attr = flags13;
            break;

        case 27:                                /* 0x001A08 */
            emitpseudo(1);
            continue;

        case 10:                                /* 0x001A18 */
            readframe();
            continue;

        case 6:                                 /* 0x001A22 */
            n = newnode(0x1E);
            n->n_attr = getword();
            break;

        case 2:                                 /* 0x001A38 */
            n = newnode(0x1E);
            n->n_attr = getword();
            n->n_sym  = 0;
            n->n_refc = 0;
            break;

        case 8:                                 /* 0x001A5A */
            n = newnode(0x1E);
            break;

        case 12:                                /* 0x001A6A */
            return readinsn();                  /* returns directly */

        case -1:                                /* 0x001A72 */
            fatal("unexpected EOF");
            continue;

        default:                                /* 0x001A80 */
            ierror("temp op %d");
            continue;
        }
        break;
    }

    n->n_type = op;                             /* 0x001A90 */
    n->n_prev = 0;
    n->n_next = 0;
    return n;
}

/*
 * plainseg - 0x001AA6.  `return t == 0 || t == 2;`  Called twice from
 * the function prologue emitter (0x00191C, 0x001934).  Its argument's
 * meaning is not established - segments 0 and 2 are the two that get
 * their own object-file size entries and their own base, which makes
 * "is this a segment with an image of its own" the obvious reading,
 * but the calling code is not transcribed, so this stays [S] as an
 * interpretation and [V] as a body.
 */
int
plainseg(int t)
{
    return t == 0 || t == 2;
}

/*
 * readframe - 0x0005FE.  Record opcode 10: the stack frame.       [V]
 *
 * TARGET CLOSED, and it is a small piece of ABI documentation.  The
 * record carries a frame size word and a register-mask word.  The mask
 * is ANDed with 0x3CFC - which is d2..d7 and a2..a5, i.e. exactly the
 * callee-saved register set of the MWC 1.0.4 68000 calling convention
 * - and four bytes are added to the frame size for each register
 * still set.  So the frame size cc2 works with already includes the
 * register save area, and a3 (bit 11) IS callee-saved while a6 and a7
 * are not, as expected for a link/unlk frame.
 */
void
readframe(void)
{
    int m;

    framesize = getword();
    m = getword() & 0x3CFC;
    framemask = m;
    while (m) {
        if (m & 1)
            framesize += 4;
        m >>= 1;
    }
}

/*
 * emit1 - 0x001C16.  Run the two sizing/emitting sweeps over a single
 * node.  Used for an instruction that is not part of a function
 * (generate()'s record opcode 12) and by the prologue emitter.    [V]
 *
 * It is layout() in miniature, minus relax(): there is no branch to
 * relax when there is only one node.  Note that the dump mode's
 * record writer runs on the SECOND sweep only, so a standalone
 * instruction is sized once and written once.
 */
void
emit1(struct node *n)
{
    int i;

    emitpass = 0;
    while (emitpass != 2) {
        emitloc = loc;
        emitseg = segnum;
        for (i = 0; i < 11; i++)
            seglen[i] = area[i].a_len;
        if ((vflags1 & F_ONEPASS) && emitpass)
            putrecord(n);
        else
            encode(n);
        emitpass++;
    }
}

/* ==================================================================== *
 *  putrecord - 0x000650, the dump mode's record writer.
 *
 *  TARGET CLOSED.  It is the exact inverse of readnode()/readinsn(),
 *  with one deliberate difference: a branch is written back in the
 *  WIDTH THE RELAXER CHOSE, and a long-form branch is expanded here
 *  into the two-instruction sequence the 68000 needs.  That is what
 *  makes the dump variant useful - it shows the stream after branch
 *  relaxation, which the input never contains.               [V]
 * ==================================================================== */
void
putrecord(struct node *n)
{
    struct operand *o;
    int op, lab, invented, i;

    switch (n->n_type) {

    case NT_LPTR:                               /* 0x00067C */
        putinsn1(0x76, 0x4039, n->n_attr);
        break;

    case NT_SEG:                                /* 0x000694 */
        setsegment(n->n_attr);
        break;

    case 20:                                    /* 0x0006A4 - align */
        tempbyte(n->n_type);
        tempbyte(0);                            /* the ignored operand */
        break;

    case NT_LABEL:                              /* 0x0006BA - and */
    case 6:                                     /* types 2, 6 and 13 */
    case 13:                                    /* share one arm      */
        tempbyte(n->n_type);
        tempword(n->n_attr);
        break;

    case NT_JUMP:                               /* 0x0006D2 */
        op = n->n_op;
        invented = 0;
        if (n->n_nops == 2) {                   /* the long form */
            struct node *nx = n->n_next;

            if (nx && nx != &nodehead && nx->n_type == NT_LABEL)
                lab = nx->n_attr;               /* reuse what follows */
            else {
                lab = newlabel();
                invented = 1;
            }
            if (op != OP_BRA)
                putinsn1(op + 0x23, 0x4039, lab);
            putinsn1(0x62, 0x4039, n->n_attr);  /* 0x62 = jmp */
            if (invented) {
                tempbyte(2);                    /* define the label */
                tempword(lab);
            }
        } else if (n->n_nops)                   /* width 1: 16-bit */
            putinsn1(op, 0x4039, n->n_attr);
        else                                    /* width 0: 8-bit  */
            putinsn1(op + 0x23, 0x4039, n->n_attr);
        break;

    case NT_INSN:                               /* 0x00076E */
        tempbyte(12);
        tempbyte(n->n_attr);
        for (i = 0; i < n->n_nops; i++) {
            o = (struct operand *)((char *)n + 0x1E + 10 * i);
            writeoperand(o);                    /* 0x0003BA */
        }
        break;

    default:                                    /* 0x0007B6 */
        break;
    }
}

/* ------------------------------------------------------------------ *
 *  OPEN QUESTION raised by putrecord, stated rather than guessed
 *
 *  CLOSED in the fourth pass - see FINDING L1 at the foot of this
 *  file.  Reading (a) is right and (b) is a bug: the extended
 *  opcodes are the plainly-ordered .s forms (cc3's indices 122..132),
 *  so the width-0 arm is correct and the long-form arm emits the
 *  wrong branch sense.  encode() reverses arithmetically, exactly as
 *  predicted below (`word ^= 0x0100` at 0x002072).
 *
 *
 *  `op + 0x23` is [V] - it is `addi.w #$23,d0` at 0x000712 and
 *  0x000766.  What it MEANS is not established, and there are two
 *  facts pulling against each other:
 *
 *  (a) n_op is in 0x57..0x64 (the branch block of optab, confirmed by
 *      revcc()'s bound and by optab itself), so op+0x23 is 0x7A..0x87
 *      - past the end of optab, whose last entry is 0x79.  The dump
 *      stream therefore uses a LARGER opcode space than cc2's own
 *      table, and 0x7A..0x84 sitting immediately above the 122 entries
 *      is exactly the right size for the eleven branches 0x57..0x61.
 *      The natural reading is "the 8-bit form of the same branch", and
 *      it fits the width-0 arm perfectly.
 *
 *  (b) The long-form arm then emits `op + 0x23` branching to the label
 *      AFTER the jmp, with no call to revcc().  For that to be
 *      correct the emitted branch would have to be the REVERSED
 *      condition, and 0x23 is not the reversal (revcc is 0xB7 - cc).
 *
 *  Either the extended opcodes are ordered as reversed conditions and
 *  the width-0 arm is wrong, or they are ordered plainly and the
 *  long-form arm is a bug in the dump mode.  Nothing read so far
 *  decides it.  What is certain is that encode() cannot settle it by
 *  analogy, because encode() never calls revcc() either - revcc()'s
 *  ONLY caller in the whole binary is the conditional-jump-over-a-jump
 *  fold at 0x000CD0, so encode() must reverse a condition by
 *  arithmetic on the instruction word (68000 condition codes differ by
 *  bit 8 of the word for every true/false pair).  Reading encode()'s
 *  type-11 arm at 0x001F3E would decide it.
 * ------------------------------------------------------------------ */

/*
 * putinsn1 / putinsn2 - 0x00477A, 0x0047A6.  Write an instruction
 * record: opcode 12, the optab index, then one or two operands in the
 * FLAT form (see wrflatop).  Both are really variadic - they pass the
 * address of their second argument straight to wrflatop - and every
 * call site in putrecord passes (mode, label).  The four calls from
 * the prologue and epilogue emitters (0x002EBE, 0x002F02, 0x002F68,
 * 0x0030FA, 0x002EE0, 0x002F7E, 0x00310C) are not transcribed, so
 * whether they pass longer operands is not known.                 [V]
 */
void
putinsn1(int op, int mode, int arg)
{
    tempbyte(12);
    tempbyte(op);
    wrflatop((char *)&mode);
    (void)arg;
}

void
putinsn2(int op, int mode, int arg, int mode2, int arg2)
{
    char *p;

    tempbyte(12);
    tempbyte(op);
    p = wrflatop((char *)&mode);
    wrflatop(p);
    (void)arg; (void)mode2; (void)arg2;
}

/*
 * wrflatop - 0x0047DC.  Write one operand from a FLAT, packed image
 * and return a pointer past it.                                   [V]
 *
 * This is a THIRD operand serialiser, distinct from readoperand()
 * (0x000324) and writeoperand() (0x0003BA).  Those two work on the
 * 10-byte struct in a node; this one walks a variable-length image on
 * the caller's stack, in which every field is present only if its bit
 * is set, and in which a global symbol is a char* to be written by
 * name rather than a struct sym *.  It is the form an emitter uses
 * when it is synthesising an instruction from constants rather than
 * copying one.
 *
 *      word  mode
 *      word  if mode & 0x1000      16-bit displacement
 *      long  if mode & 0x2000      32-bit displacement
 *      word  if mode & 0x4000      local label number
 *      long  if mode & 0x8000      char *, written with tempname()
 */
char *
wrflatop(char *p)
{
    unsigned short mode;

    mode = *(unsigned short *)p;
    p += 2;
    tempword(mode);

    if (mode & OM_DISP16) {
        tempword(*(short *)p);
        p += 2;
    } else if (mode & OM_DISP32) {
        templong(*(long *)p);
        p += 4;
    }

    if (mode & OM_LABEL) {
        tempword(*(short *)p);
        p += 2;
    } else if (mode & OM_SYMBOL) {
        tempname(*(char **)p);
        p += 4;
    }
    return p;
}

/* nullpass - 0x000648.  link/unlk/rts.  Confirmed empty.          [V] */
void
nullpass(void)
{
}

/* ==================================================================== *
 *  What is STILL not reconstructed, after the third pass
 *
 *  115 call targets lie below the libc boundary at 0x00484E.  96 now
 *  have real bodies.  These 19 do not; addresses and sizes are from
 *  CC2/funcmap.txt, and the size is the distance to the next call
 *  target, so it overstates any function followed by uncalled code.
 *
 *    0x001E2E  2692  STALE - CLOSED in the fifth pass below, in full.
 *                    The type-11 arm did settle the open question:
 *                    see FINDING E1.  The original note follows:
 *                    encode() - still the largest unread thing, and
 *                    now the only one that would change how cc2's
 *                    output is understood.  Its emit primitives are
 *                    all transcribed above, its two dispatch tables
 *                    are decoded, and its addressing-mode helper
 *                    emitea() is read, so a class handler should now
 *                    read easily.  Start at the type-11 arm
 *                    (0x001F3E), which decides the open question
 *                    above.                                        [I]
 *    0x000BEE   744  jumps() - CLOSED in the fourth pass; written as
 *                    C at the foot of this file, and the two-splice
 *                    claim is confirmed.
 *    0x002E90   564  STALE - CLOSED in the fifth pass below.  It is
 *                    the function PROLOGUE emitter, not the epilogue;
 *                    see CORRECTION 22 and the body below.
 *    0x000804   256  setup3() - CLOSED in the fourth pass.  It is the
 *                    segment hoister, not a list builder.
 *    0x0037E2   220  STALE - dumprecord(), the non-dump debug-record
 *                    reader, is transcribed in the fourth pass
 *                    below.                                        [V]
 *    0x001104   224  merge()      CLOSED in the fourth pass
 *    0x0030C4   184  STALE - epilogue(), fourth pass below      [V]
 *    0x002BB8   178  STALE - emitop_move(), fifth pass below.
 *    0x0018EA   154  STALE - the function-body reader, fifth pass
 *                    below.  It does call readnode() and plainseg().
 *    0x000FF4   142  sameinsn()   CLOSED, and tail-merging.md's rule
 *                                 for it is wrong - CORRECTION 8
 *    0x001082   130  commonseq()  CLOSED in the fourth pass
 *    0x002A82   108  STALE - emitop_a(), fifth pass below.
 *    0x000F36   106  getlabel()   CLOSED in the fourth pass
 *    0x002AEE   102  STALE - emitop_d(), fifth pass below.
 *    0x002B54   100  STALE - emitop_imm(), fifth pass below.
 *    0x002C6A    86  STALE - emitop_bit(), fifth pass below.
 *    0x000FA0    84  crossjump()  CLOSED in the fourth pass
 *    0x002A48    58  STALE - emitop1(), fifth pass below.
 *    0x000000   272  the crt0.  Not cc2's code.
 *
 *  The five 0x002A48..0x002C6A entries are inside the encoder's class
 *  handler region and are reached by ordinary calls from it; naming
 *  them needs encode() read first.
 *
 *  UPDATE, fifth pass: there are SIX of them, not five (0x002BB8 is
 *  listed separately above), and they are not class handlers.  Each is
 *  a shared instruction-word emitter used by several classes; they are
 *  named and transcribed below.
 * ==================================================================== */

/* ==================================================================== *
 *                                                                      *
 *  FOURTH PASS - TEXT 0x000110 through 0x001200                        *
 *                                                                      *
 *  This section closes the seven functions that were still [I] in the  *
 *  low range: the scheduler's third setup slot, the four jump          *
 *  transforms, and the whole tail-merging family.  Everything else in  *
 *  0x000110-0x001200 already had a body; the ones that mattered to     *
 *  the new code (llookup 0x00021C, readoperand 0x000324, readinsn      *
 *  0x0004B4, putrecord 0x000650) were re-read instruction by           *
 *  instruction and are confirmed correct, with the two exceptions      *
 *  recorded as CORRECTION 8 and FINDING L3 below.                      *
 *                                                                      *
 *  Sections here are numbered LOW-n in CC2/cc2-tables.md so they       *
 *  cannot collide with the concurrent work above 0x001200.             *
 *                                                                      *
 *  Coverage of the range, from CC2/funcmap.txt, which tiles it with    *
 *  no gaps (0x110+268 = 0x21C, ... 0x1104+224 = 0x11E4): 27 call       *
 *  targets, all 27 now with real bodies.  A scan of DATA for longs     *
 *  landing in 0x000110-0x001200 finds only the 22-entry putrecord      *
 *  dispatch table at 0x006ECC, so there are no pointer-reached         *
 *  routines hiding inside a funcmap row here.  The one piece of        *
 *  unreferenced code found is four bytes: 0x000678 `bra.w $7B6`, an    *
 *  orphan default arm that the table at 0x006ECC never names and the   *
 *  range check at 0x000666 jumps past.                                 *
 *                                                                      *
 * ==================================================================== */

int merge(struct node *keep, struct node *victim, short *counter); /* 0x001104 */

/* ------------------------------------------------------------------ *
 *  CORRECTION 8: sameinsn()'s jump rule in tail-merging.md is wrong,
 *  and the conclusion drawn from it is wrong too.                 [V]
 *
 *  tail-merging.md states the comparator as
 *
 *      type 11 (any jump):
 *          compare +0x0A
 *          if opcode == 0x61 (unconditional) also compare +0x1C
 *
 *  and concludes "The comparator ignores jump targets ... two `bne`s
 *  to different labels therefore compare equal and can be merged."
 *
 *  Both halves are wrong, and they are wrong in opposite directions.
 *
 *  (a) The test at 0x00102A is `cmpi.w #$b,d7` where d7 is the NODE
 *      TYPE loaded at 0x001004, not the opcode.  0x0B is 11, the jump
 *      type; it is not 0x61.  So the rule is "if the type is 11 -
 *      i.e. always, for a jump - also compare +0x1C".  The opcode is
 *      compared for EVERY branch, conditional or not.  The document
 *      appears to have read 0x0B as if it were the bra opcode.
 *
 *  (b) +0x0A on a jump IS its label number (delabel() writes the
 *      resolved label back into it at 0x000A8A), so the comparator
 *      does not ignore the target at all - it compares the target
 *      first and the condition second.  Two `bne`s to different labels
 *      differ at +0x0A and do NOT merge.
 *
 *  What survives from the document is the conclusion it drew about
 *  type 9: an NT_LPTR compares on +0x0A only, with no opcode test.
 *
 *  The worked example later in that file ("Why a merged tail can start
 *  with a conditional branch") is unaffected, because both copies
 *  there branch to the SAME label; it is only the general claim that
 *  needs withdrawing.
 * ------------------------------------------------------------------ */

/*
 * sameinsn - 0x000FF4.  The instruction comparator.               [V]
 *
 * Nothing here is loose.  Note the last arm falls THROUGH ierror()
 * because ierror() is fatal (CORRECTION 4); the compiled code has no
 * branch around 0x001052.
 */
int
sameinsn(struct node *a, struct node *b)
{
    int t = a->n_type;

    if (t != b->n_type)                         /* 0x00100A */
        return 0;

    if (t == NT_JUMP || t == NT_LPTR) {         /* 0x001014, 0x00101A */
        if (a->n_attr != b->n_attr)             /* 0x001020 - the label */
            return 0;
        if (t == NT_JUMP && a->n_op != b->n_op) /* 0x00102A, 0x001030 */
            return 0;
        return 1;
    }

    if (t != NT_INSN)                           /* 0x00103E */
        ierror("xeq");

    if (a->n_attr != b->n_attr)                 /* 0x001052 - the opcode */
        return 0;
    if (a->n_nops != b->n_nops)                 /* 0x00105C, signed bytes */
        return 0;
    return sameoperands(a, b);                  /* 0x001070, a tail call */
}

/*
 * getlabel - 0x000F36.  Make sure there is a label AT n, and return
 * it.                                                             [V]
 *
 * If n is already a label its reference count is bumped and it is
 * returned; otherwise a fresh 0x1E-byte label node is allocated, given
 * a number from newlabel() (so 20001 upwards - see newlabel()), given
 * a reference count of ONE, and spliced in immediately before n.
 *
 * Two details that matter and are not in tail-merging.md:
 *
 *   - allocation failure is NOT reported.  It returns 0 (0x000F68 ->
 *     0x000F94), and merge() turns that into a silent abandonment of
 *     the whole pass.  This is the one place in cc2 where running out
 *     of memory does not reach nospace().
 *   - the new node's n_addr (+0x10), n_nops (+0x16), n_target (+0x18)
 *     and n_op (+0x1C) are left uninitialised.  Only n_sym (+0x0C) is
 *     cleared.  That is safe only because delabel() re-runs before
 *     anything reads them.
 */
struct node *
getlabel(struct node *n)
{
    struct node *lab, *prev;

    if (n->n_type == NT_LABEL) {                /* 0x000F42 */
        increfc(n);
        return n;
    }

    lab = alloc(0x1E);                          /* 0x000F58 */
    if (lab == 0)
        return 0;                               /* silent failure */

    lab->n_type = NT_LABEL;
    lab->n_attr = newlabel();                   /* 0x000F70 */
    lab->n_sym  = 0;
    lab->n_refc = 1;

    prev = n->n_prev;                           /* 0x000F84 splice */
    prev->n_next = lab;
    lab->n_next  = n;
    n->n_prev    = lab;
    lab->n_prev  = prev;
    return lab;
}

/*
 * merge - 0x001104.  The shared tail-merging engine.              [V]
 *
 * TARGET CLOSED.  Walk backwards from both positions while the two
 * streams agree, and each time they do, put a label at the kept
 * position and rewrite the victim's node IN PLACE as `bra` to it.
 *
 * The barrier set is the sentinel, a label (type 2) and an lptr
 * (type 9) - checked on BOTH sides, keep first.  Because keep is
 * tested before victim is even stepped, a barrier on the kept side
 * ends the merge without disturbing the victim at all.
 *
 * Return value: 1 means "stopped normally, there is nothing more to
 * merge here"; 0 means getlabel() could not allocate, and both callers
 * treat that by abandoning the entire pass.
 *
 * Note the heir passed to rehome() is keep->n_next, i.e. the surviving
 * instruction itself, not the label that was just spliced in front of
 * it - so line-number records land on code, not on a label.
 */
int
merge(struct node *keep, struct node *victim, short *counter)
{
    for (;;) {
        keep = keep->n_prev;                            /* 0x001114 */
        if (keep == &nodehead
         || keep->n_type == NT_LABEL
         || keep->n_type == NT_LPTR)
            return 1;

        victim = victim->n_prev;                        /* 0x001136 */
        if (victim == &nodehead
         || victim->n_type == NT_LABEL
         || victim->n_type == NT_LPTR)
            return 1;

        if (!sameinsn(keep, victim))                    /* 0x00115C */
            return 1;

        keep = getlabel(keep);                          /* 0x00116A */
        if (keep == 0)
            return 0;                                   /* out of space */

        rehome(victim, keep->n_next);                   /* 0x001180 */

        if ((victim->n_type == NT_JUMP || victim->n_type == NT_LPTR)
         && victim->n_target)
            decrefc(victim->n_target);                  /* 0x0011A2 */

        victim->n_type   = NT_JUMP;                     /* 0x0011AA */
        victim->n_attr   = keep->n_attr;
        victim->n_sym    = 0;
        victim->n_target = keep;
        victim->n_op     = OP_BRA;
        victim->n_nops   = 0;                           /* 8-bit form  */

        (*counter)++;                                   /* 0x0011CC */
        changed++;
    }
}

/*
 * crossjump - 0x000FA0, scheduler slot 0x001790.                  [V]
 *
 * For every unconditional branch with a resolved target, try to merge
 * the code before the target into the code before the branch.  So the
 * SURVIVOR is whatever sits immediately before the branch's
 * destination, wherever that is in the function.
 *
 * A merge() returning 0 (allocation failure) abandons the pass
 * silently: 0x000FE8 branches on non-zero to the loop advance, and
 * falls out of the function otherwise.
 */
void
crossjump(void)
{
    struct node *n, *tgt;

    for (n = nodehead.n_next; n != &nodehead; n = n->n_next) {
        if (n->n_type != NT_JUMP)                       /* 0x000FB6 */
            continue;
        if (n->n_op != OP_BRA)                          /* 0x000FBE */
            continue;
        if ((tgt = n->n_target) == 0)                   /* 0x000FC6 */
            continue;
        if (merge(tgt, n, &n_cross_jump) == 0)          /* 0x000FDC */
            return;
    }
}

/*
 * commonseq - 0x001082, scheduler slot 0x001796.                  [V]
 *
 * Two branches that reach the same label are two paths that converge;
 * merge the code before the later one into the code before the
 * earlier.  So the SURVIVOR is the earliest branch's predecessor -
 * "first occurrence wins", as tail-merging.md says.
 *
 * The requirement at 0x0010B4 that the target actually be a label node
 * is what stops this pass pairing two branches whose targets have been
 * deleted out from under them.
 */
void
commonseq(void)
{
    struct node *first, *lab, *later;

    for (first = nodehead.n_next; first != &nodehead; first = first->n_next) {
        if (first->n_type != NT_JUMP || first->n_op != OP_BRA)
            continue;                                   /* 0x001098 */
        lab = first->n_target;                          /* 0x0010AC */
        if (lab == 0 || lab->n_type != NT_LABEL)
            continue;

        for (later = first->n_next; later != &nodehead; later = later->n_next) {
            if (later->n_type == NT_JUMP                /* 0x0010C6 */
             && later->n_op == OP_BRA                   /* 0x0010CE */
             && later->n_target == lab) {               /* 0x0010D6 */
                if (merge(first, later, &n_common_seq) == 0)
                    return;                             /* 0x0010F4 */
            }
        }
    }
}

/* ==================================================================== *
 *  jumps - 0x000BEE, scheduler slot 0x001768.  744 bytes.
 *
 *  TARGET CLOSED.  Four transforms in one list walk, arranged as a
 *  FALL-THROUGH CHAIN over a single node `n` (a5), exactly as
 *  pass-scheduler.md describes: an earlier link can change `n` and so
 *  disqualify a later one in the same visit.
 *
 *  The node's type is cached once per visit at 0x000C06 and every
 *  later arm tests the CACHE, not the node - which is why transform 1
 *  retargeting `n` cannot make a later arm see a different type.
 *
 *  Three of the four restart the whole walk from the head of the list
 *  (`bra.w $BF6`); transform 1 does not, it falls through.
 *
 *  CONFIRMED: the TWO-SPLICE claim in pass-scheduler.md's "THE BIG
 *  CORRECTION" holds.  Transform 4a (0x000D1C) has eight next/prev
 *  writes at 0x000DB0..0x000DE2 and transform 4b (0x000E0C) has six at
 *  0x000E6A..0x000E90; 8 + 6 = 14, matching the survey's count.  Both
 *  are relocations, both bump n_extra_jump through the shared tail at
 *  0x000DEC, and the before/after pictures given in that document are
 *  reproduced exactly by simulating the writes.  The earlier claim
 *  that 0x000E0C is "a plain redundant-jump elimination" is refuted.
 * ==================================================================== */
void
jumps(void)
{
    struct node *n, *p, *q, *r, *lab;
    int t;

    n = nodehead.n_next;                                /* 0x000BF6 */
    while (n != &nodehead) {
        t = n->n_type;                                  /* 0x000C06 cached */

        /* --- 1. jump to a jump -------------------------------------
         * Resolve the target through runs of labels and through
         * unconditional branches, then step BACK one node so the
         * answer is the LAST label of the run rather than the code
         * after it.  Two cycle guards stop `L: bra L` and a two-step
         * loop from hanging the walk.
         */
        if (t == NT_JUMP || t == NT_LPTR) {             /* 0x000C0C/0x000C14 */
            q = n->n_target;                            /* 0x000C1C */
            if (q) {
                p = q;
                for (;;) {
                    if (p->n_type == NT_LABEL) {        /* 0x000C26 */
                        p = p->n_next;
                        continue;
                    }
                    if (p->n_type == NT_JUMP && p->n_op == OP_BRA) {
                        r = p->n_target;                /* 0x000C42 */
                        if (r != 0 && r != q            /* 0x000C4C/0x000C52 */
                         && r != p->n_prev) {           /* 0x000C5A */
                            p = r;
                            continue;
                        }
                    }
                    break;
                }
                p = p->n_prev;                          /* 0x000C66 */
                if (p != q) {
                    decrefc(q);                         /* 0x000C70 */
                    increfc(p);                         /* 0x000C7A */
                    n->n_attr   = p->n_attr;
                    n->n_target = p;                    /* 0x000C88 */
                    n_jump_to_jump++;
                    changed++;
                }
            }
        }

        /* --- 2. conditional jump over a jump -----------------------
         *      bcc L ; bra M ; L:      ->      b!cc M ; L:
         * Adjacency is strict: `bra` must be the immediate successor
         * and the label the one after it.
         */
        if (t == NT_JUMP && n->n_op != OP_BRA) {        /* 0x000C98/0x000CA0 */
            q = n->n_next;                              /* 0x000CA8 */
            if (q->n_type == NT_JUMP && q->n_op == OP_BRA) {
                p = q->n_next;                          /* 0x000CBA */
                if (p->n_type == NT_LABEL && n->n_target == p) {
                    q->n_op = revcc(n->n_op);           /* 0x000CD0 */
                    delnode(n, q);                      /* 0x000CE0 */
                    n_cond_over_jump++;
                    changed++;
                    n = nodehead.n_next;                /* restart */
                    continue;
                }
            }
        }

        /* --- 3. jump to the next instruction -----------------------
         * No opcode test, so a redundant CONDITIONAL branch is removed
         * here too.
         */
        if (t == NT_JUMP && n->n_target == n->n_next) { /* 0x000CF8-0x000D06 */
            delnode(n, n->n_next);                      /* 0x000D0C */
            n_jump_to_next++;
            changed++;
            n = nodehead.n_next;                        /* restart */
            continue;
        }

        /* --- 4a. extra jump, first splice: LOOP ROTATION -----------
         *
         *   before:  X  n:bra q   lab:...  B1...  qp  q:...  B2...  p:bra lab
         *   after:   X  q:...  B2...  qp  lab:...  B1...  n:bra q   [p gone]
         *
         * i.e. "jump to the test, test at the bottom, jump back to the
         * body" becomes "test first, fall into the body, branch back".
         * `n` survives at the bottom as the loop's back edge; `p`
         * becomes a jump to the next instruction and is deleted.
         */
        if (t == NT_JUMP && n->n_op == OP_BRA) {        /* 0x000D1C/0x000D26 */
            lab = n->n_next;                            /* 0x000D30 */
            if (lab != &nodehead && lab->n_type == NT_LABEL) {
                q = 0;                                  /* 0x000D46 */
                for (p = lab->n_next; p != &nodehead; p = p->n_next) {
                    if (p->n_type == NT_LABEL && n->n_target == p) {
                        q = p;                          /* 0x000D70 block start */
                        continue;
                    }
                    if (q == 0)                         /* 0x000D78 */
                        continue;
                    if (p->n_type != NT_JUMP || p->n_op != OP_BRA)
                        continue;                       /* 0x000D86/0x000D94 */
                    if (p->n_target != lab)             /* 0x000D9A */
                        continue;

                    {   struct node *qp = q->n_prev;    /* 0x000DA6 */

                        n->n_prev->n_next = q;          /* 0x000DB0 */
                        p->n_prev->n_next = lab;        /* 0x000DBA */
                        qp->n_next        = n;          /* 0x000DC0 */
                        n->n_next         = p;          /* 0x000DC2 */
                        q->n_prev         = n->n_prev;  /* 0x000DC6 */
                        lab->n_prev       = p->n_prev;  /* 0x000DD4 */
                        n->n_prev         = qp;         /* 0x000DD8 */
                        p->n_prev         = n;          /* 0x000DE2 */
                    }
                    delnode(p, lab);                    /* 0x000DE6 */
                    n_extra_jump++;                     /* 0x000DF4 */
                    changed++;
                    goto restart;                       /* 0x000DFA */
                }
            }
        }

        /* --- 4b. extra jump, second splice ------------------------
         *
         *   before:  X  n:bra q   B...  p:bra L   q:...  C...  Lp  L
         *   after:   X  q:...  C...  Lp  n:bra L  B...   [p gone]  L
         *
         * Both branches must go FORWARD (isafter), which is what makes
         * the move safe.  X used to fall into `n`; now it falls into q
         * directly.  Lp used to fall into L; now it falls into `n`,
         * retargeted at L.
         *
         * This is the arm pass-scheduler.md previously called "a plain
         * redundant-jump elimination".  It is a relocation.
         */
        if (t == NT_JUMP && n->n_op == OP_BRA) {        /* 0x000E0C/0x000E16 */
            if (isafter(n, n->n_target)) {              /* 0x000E26 */
                q = n->n_target;                        /* 0x000E34 */
                p = q->n_prev;                          /* 0x000E38 */
                if (p->n_type == NT_JUMP && p->n_op == OP_BRA
                 && isafter(q, p->n_target)) {          /* 0x000E54 */
                    lab = p->n_target;                  /* 0x000E60 */

                    n->n_prev->n_next   = q;            /* 0x000E6A */
                    lab->n_prev->n_next = n;            /* 0x000E74 */
                    p->n_next           = lab;          /* 0x000E76 */
                    q->n_prev           = n->n_prev;    /* 0x000E7A */
                    n->n_prev           = lab->n_prev;  /* 0x000E88 */
                    lab->n_prev         = p;            /* 0x000E90 */

                    n->n_target = lab;                  /* 0x000E94 */
                    n->n_attr   = lab->n_attr;          /* 0x000E9E */
                    increfc(lab);                       /* 0x000EAA */
                    decrefc(q);                         /* 0x000EB4 */
                    delnode(p, lab);                    /* 0x000EC2 -> 0x000DEC */
                    n_extra_jump++;
                    changed++;
                    goto restart;
                }
            }
        }

        n = n->n_next;                                  /* 0x000EC6 */
        continue;

    restart:
        n = nodehead.n_next;
    }
}

/* ==================================================================== *
 *  setup3 - 0x000804, the scheduler's third setup slot (0x001756).
 *
 *  TARGET CLOSED, and it is not a list builder in the way the
 *  next/prev survey suggested - it is the SEGMENT HOISTER, plus a
 *  segment-change peephole.  Two phases.
 *
 *  PHASE 1 (0x00080C-0x000894) - hoist out-of-line data.
 *
 *  cc1 emits a literal or a static initialiser inline, as
 *      ... text ... [seg D] ... data ... [seg T] ... text ...
 *  Phase 1 finds each such pair of NT_SEG nodes and moves the whole
 *  run from the first to the second INCLUSIVE to the front of the
 *  list, keeping an insertion point (a3) so successive blocks land in
 *  order behind each other.  The result is that every segment excursion
 *  is collected at the head of the function's node list and the
 *  remaining text stream is one contiguous run - which is what lets
 *  every peephole pass below work without stepping over segment
 *  changes.
 *
 *  Correctness comes from setsegment(): each area keeps its own
 *  location counter in area[i].a_len, so emitting a data block earlier
 *  changes nothing about where its bytes land.
 *
 *  PHASE 2 (0x000896-0x0008F8) - remove segment changes that do
 *  nothing.  Of a run of adjacent NT_SEG nodes only the LAST survives
 *  (the earlier ones are deleted, 0x0008CE), and a surviving one is
 *  deleted as well if it names the segment already in force
 *  (0x0008E8).  The running segment starts from the global `segnum`,
 *  so a function whose stream does not begin with a segment change
 *  inherits it - the same rule delabel() uses.
 *
 *  Phase 2 exists because phase 1 creates its own work: hoisting
 *  block N's closing "back to text" in front of block N+1's opening
 *  "to data" makes the two adjacent, and the closing one is then dead.
 *
 *  NOTE, [V] and worth knowing: the inner scan at 0x000830 has NO
 *  sentinel test.  It relies on finding a second NT_SEG node.  The
 *  sentinel at 0x00007E52 has type 0 (BSS, and nothing in TEXT writes
 *  0x00007E5A), so a segment excursion that is never closed makes the
 *  scan wrap around the circular list and stop on the opening node
 *  itself, degenerating to a one-node move.  It terminates, but it is
 *  clearly not what was intended, and it says the code assumes cc1
 *  always closes an excursion.
 * ==================================================================== */
void
setup3(void)
{
    struct node *at, *first, *last, *n, *nx;
    int seg;

    /* --- phase 1: hoist each [seg .. seg] run to the front ---------- */

    at = &nodehead;                             /* 0x00080C insertion point */
    n  = nodehead.n_next;
    while (n != &nodehead) {
        if (n->n_type != NT_SEG) {              /* 0x000820 */
            n = n->n_next;
            continue;
        }
        first = n;                              /* 0x00082C */
        do                                      /* 0x000830 - no sentinel test */
            n = n->n_next;
        while (n->n_type != NT_SEG);
        last = n;

        if (first == nodehead.n_next) {         /* 0x00083A already at front */
            n = n->n_next;
            continue;
        }

        n = first->n_prev;                      /* 0x00084A resume point */

        first->n_prev->n_next = last->n_next;   /* 0x000862 unlink the run */
        last->n_next->n_prev  = first->n_prev;  /* 0x000872 */

        at->n_next->n_prev = last;              /* 0x000878 splice after `at` */
        first->n_prev      = at;                /* 0x000882 */
        last->n_next       = at->n_next;        /* 0x00088A */
        at->n_next         = first;             /* 0x00088C */
        at = last;                              /* 0x000890 */

        n = n->n_next;                          /* == last->n_next, as it was */
    }

    /* --- phase 2: drop segment changes that change nothing ---------- */

    seg = segnum;                               /* 0x000896 */
    n   = nodehead.n_next;
    while (n != &nodehead) {
        if (n->n_type != NT_SEG) {              /* 0x0008AA */
            n = n->n_next;
            continue;
        }
        for (;;) {                              /* 0x0008B6 */
            nx = n->n_next;
            if (nx == &nodehead || nx->n_type != NT_SEG)
                break;
            n = delnode(n, n->n_next)->n_next;  /* 0x0008CE, keep the later */
        }
        if (seg == n->n_attr)                   /* 0x0008DE redundant */
            n = delnode(n, n->n_next);          /* 0x0008E8 */
        else
            seg = n->n_attr;                    /* 0x0008F4 */
        n = n->n_next;
    }
}

/* ------------------------------------------------------------------ *
 *  FINDING L1: the OPEN QUESTION about `op + 0x23` is CLOSED, and
 *  the dump mode's long-branch expansion is a BUG.               [V]
 *
 *  The question left open under putrecord() was whether the extended
 *  opcodes 0x7A..0x84 are the plain short-branch forms of 0x57..0x61
 *  or their reversals.  ../opcode-space.md settles the first half from
 *  outside cc2: cc3's itab is the same numbering and 15 entries longer,
 *  and its indices 122..132 are exactly
 *
 *      beq.s bge.s bgt.s bhi.s bhs.s ble.s blo.s bls.s blt.s bne.s bra.s
 *
 *  while its 87..97 are beq bge bgt bhi bhs ble blo bls blt bne bra.
 *  87 + 0x23 == 122 and 97 + 0x23 == 132, in the same order, condition
 *  for condition.  So `op + 0x23` is the SHORT FORM OF THE SAME
 *  BRANCH, plainly ordered, with no reversal.  Independently
 *  confirmed inside cc2 by revcctab (DATA 0x00757E), which pairs
 *  0x57<->0x60, 0x58<->0x5F, 0x59<->0x5C, 0x5A<->0x5E, 0x5B<->0x5D -
 *  i.e. eq/ne, ge/lt, gt/le, hi/ls, hs/lo - exactly the involution
 *  those mnemonics require.  Two binaries agree on the naming.
 *
 *  That resolves the width-0 arm of putrecord() as correct, and
 *  convicts the width-2 arm.  It emits
 *
 *      putinsn1(op + 0x23, 0x4039, Lnext);     b<cc>.s Lnext
 *      putinsn1(0x62,      0x4039, target);    jmp     target
 *      Lnext:
 *
 *  which branches around the jmp when the condition is TRUE - the
 *  opposite of what is wanted.  encode() gets it right at
 *  0x00206E-0x00207C, by arithmetic on the instruction word rather
 *  than through revcc():
 *
 *      w  = optab[n->n_op].t_word;     /_ e.g. 0x6700 for beq _/
 *      w ^= 0x0100;                    /_ 68000 cc pairs differ in _/
 *                                      /_ bit 8: beq 0x67 <-> bne 0x66 _/
 *      w |= 0x06;                      /_ 8-bit displacement, skip 6 _/
 *      emitword(w);                    /_ b!cc.s *+8 _/
 *      emitword(0x4EF9);               /_ jmp abs.l  _/
 *      emitlongop(target);
 *
 *  (Read at 0x002066-0x0020A8; transcribing encode() is not this
 *  range's work, so only the four instructions that decide the
 *  question are claimed here.)  This also confirms cc2.c's earlier
 *  prediction that encode() must reverse a condition arithmetically
 *  because revcc()'s only caller is the fold in jumps().
 *
 *  Since the dump mode produces no object file, the bug costs nothing
 *  at run time; it costs anyone READING a dump, who would see the
 *  wrong branch sense on every relaxed conditional.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  FINDING L2: putrecord()'s "I invented a label" flag is never
 *  initialised.                                                   [V]
 *
 *  In the NT_JUMP arm the flag lives in d7's neighbour d4.  It is
 *  incremented at 0x000702 when newlabel() had to be called, and
 *  tested at 0x000734 to decide whether to emit the record that
 *  DEFINES that label.  There is no `clr` of d4 anywhere in the
 *  function: the prologue is exactly
 *
 *      000650  link.w   a6,#$ffe8          4e56 ffe8
 *      000654  movem.l  d4-d7/a4-a5,(a7)   48d7 30f0
 *      000658  movea.l  $8(a6),a5          2a6e 0008
 *      00065C  move.w   $8(a5),d0          302d 0008
 *
 *  and the switch dispatches straight out of 0x000676.  Checked
 *  against the file's own bytes, not only the listing.
 *
 *  So on entry d4 holds whatever the caller (layout() 0x001BEA or
 *  emit1() 0x001C8A) left in it, and the dump mode can emit a label
 *  definition it did not allocate, or omit one it did.  The `addq.w
 *  #$1,d4` spelling says the source wrote `something++`, so the
 *  missing initialiser is a source-level omission, not a code
 *  generation fault.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  FINDING L3: no disagreement with the tag-12 record format.    [V]
 *
 *  The format established from cc1's writing side is
 *      byte 12; byte opcode; operand[]
 *  where an operand is `word flags` then, by flags, 0x1000 -> word
 *  literal, 0x2000 -> long literal, 0x4000 -> word label number,
 *  0x8000 -> NUL-terminated name, and `flags & 0x3F` is the 68000
 *  mode/register field.
 *
 *  cc2's reader agrees exactly.  Re-read for this pass:
 *
 *    readoperand (0x000324) tests 0x1000 then 0x2000 (else-if), and
 *    0x4000 then 0x8000 (else-if), in that order, and stores the mode
 *    word whole - so the low six bits survive into o_mode and are used
 *    by emitea() as the raw ea.  A label goes through llookup(num, 0)
 *    and a name through getname() into the 128-byte buffer and then
 *    glookup(name, 0); neither is a definition.
 *
 *    readinsn (0x0004B4) reads the opcode byte, indexes optab, and
 *    reads optab[op] byte +0 many operands.  It never reads the
 *    operand count from the stream, so the stream is only decodable
 *    with the table - which is why cc2 and cc3 must share a numbering.
 *
 *  One refinement to ../opcode-space.md, which is a table question
 *  rather than a format one: that file's "cc2 flags" column is the
 *  byte at optab+0, which is the OPERAND COUNT (its values 0x01/0x02
 *  are 1 and 2 operands), and the byte it calls a pad, at optab+1, is
 *  the real flags byte.  Decoded in CC2/cc2-tables.md section LOW-2.
 * ------------------------------------------------------------------ */

/* ==================================================================== *
 *  What is not reconstructed in 0x000110-0x001200: nothing.
 *
 *  All 27 funcmap rows in the range have real bodies.  The only code
 *  in the range with no reader is the four-byte orphan at 0x000678.
 *
 *  Corrections owed to the STALE list under generate() ("Not
 *  transcribed", near the top of this file) for this range, recorded
 *  here as well because that list is edited in place only where it
 *  would mislead:
 *      glookup   0x000110  had a body before this pass; the list was
 *                          already wrong to call it [I]
 *      llookup   0x00021C  body added in the third pass; re-verified
 *      putrecord 0x000650  body added in the third pass; re-verified,
 *                          plus FINDING L1 and L2
 *      setup3    0x000804  DONE above
 *      jumps     0x000BEE  DONE above
 *      getlabel  0x000F36  DONE above
 *      crossjump 0x000FA0  DONE above
 *      sameinsn  0x000FF4  DONE above, and CORRECTION 8
 *      commonseq 0x001082  DONE above
 *      merge     0x001104  DONE above
 * ==================================================================== */

/* ==================================================================== *
 *                                                                      *
 *  FOURTH PASS - TEXT 0x003000 through 0x00484E (the libc boundary)     *
 *                                                                      *
 *  Scope: the object writer, the stream primitives, the diagnostic      *
 *  family, the debug-record readers, the function epilogue emitter.     *
 *                                                                      *
 *  WORKLIST, derived from CC2/funcmap.txt rather than from the lists    *
 *  above (which are stale in both directions).  Every funcmap row in    *
 *  0x003000..0x00484E is contiguous with its successor - the addresses  *
 *  tile with no gaps - so the only routines the map can be hiding are   *
 *  ones sitting INSIDE another row's span.  Four such were found and    *
 *  all four are uncalled: 0x003564 inside the 0x003510 row, and         *
 *  0x004508 / 0x00452C / 0x00454E inside the 0x0044EE row (CORRECTION   *
 *  5 named those three; their bodies are below).  The five "large       *
 *  item" producers at 0x003760..0x0037BC inside the 0x00370C row were   *
 *  already found in pass three.                                         *
 *                                                                      *
 *  0x00484E is confirmed as the boundary: it is the first funcmap row   *
 *  at or above 0x00484E, its only caller is 0x0049C8 (inside the malloc *
 *  region), and 0x0047DC + 114 = 0x00484E exactly.                      *
 *                                                                      *
 *  There are 54 funcmap rows in range (0x0030C4 .. 0x0047DC) and 52 of  *
 *  them already had bodies from pass three.  This pass adds the two     *
 *  that did not (0x0030C4, 0x0037E2) plus the four uncalled routines,   *
 *  and re-reads assemble() and the whole emit/relocation primitive      *
 *  family instruction by instruction to confirm the object-file format  *
 *  against a shipped object file.  Every routine in range now has a     *
 *  body: 58 of 58.                                                      *
 *                                                                      *
 * ==================================================================== */

/* ------------------------------------------------------------------ *
 *  CORRECTION 20: tcpy() drops a word for record types 0x1F..0x25 [V]
 *
 *  The pass-three transcription of tcpy() (0x0043E6) has
 *
 *      if (type >= 0x1D && type < 0x1F)
 *          flags13 = n;
 *      else if (type >= 0x26) {
 *          copybyte(); copybyte(); copyword();
 *      }
 *
 *  Reading 0x004402..0x004434 the three-way test is
 *
 *      004402  cmpi.w #$1d,$8(a6)   blt $4434    -> straight to the name
 *      00440A  cmpi.w #$1f,$8(a6)   bge $441a
 *      004412  move.w d6,$7cc2                   -> 0x1D, 0x1E
 *      00441A  cmpi.w #$26,$8(a6)   blt $442e
 *      004422  copybyte(); copybyte()            -> 0x26 and up ONLY
 *      00442E  copyword()                        -> EVERY type >= 0x1F
 *
 *  so the trailing copyword() is shared by both arms of the >= 0x1F
 *  case, and the corrected shape is
 *
 *      if (type >= 0x1D && type < 0x1F)
 *          flags13 = n;
 *      else if (type >= 0x1F) {
 *          if (type >= 0x26) { copybyte(); copybyte(); }
 *          copyword();
 *      }
 *
 *  The difference is one word for record types 0x1F..0x25, which the
 *  old version would have left in the stream and then mis-parsed as a
 *  name.  The correction is confirmed independently by dumprecord()
 *  (0x0037E2, transcribed below), the non-dump reader of the same
 *  records, whose header code has exactly the corrected shape at
 *  0x0037F4..0x00380C.  Two readers of one record agreeing is what
 *  makes this [V] rather than a plausible re-reading.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  CORRECTION 21: the `op + 0x23` OPEN QUESTION is SETTLED, and the
 *  dump mode's long-branch expansion is a BUG.                    [V]
 *
 *  The note after putrecord() offers two readings of `op + 0x23` and
 *  says nothing read so far decides between them.  ../opcode-space.md
 *  decides it, from CC3.PRG's itab[137] - an independent binary over
 *  the same opcode numbering:
 *
 *      87..97  = beq bge bgt bhi bhs ble blo bls blt bne bra
 *     122..132 = beq.s bge.s bgt.s bhi.s bhs.s ble.s blo.s bls.s
 *                blt.s bne.s bra.s
 *
 *  122 - 87 = 35 = 0x23, and the two runs are in the SAME order, name
 *  for name, all eleven.  So `op + 0x23` is reading (a): the 8-bit
 *  form of the same branch, with the condition unchanged.  Reading (b)
 *  is dead - the extended opcodes are not ordered as reversals.
 *
 *  Two consequences.
 *
 *  1. putrecord()'s width-0 arm (0x00075C) is correct: a relaxer-chosen
 *     short branch is written back as its `.s` opcode.
 *
 *  2. putrecord()'s width-2 arm IS A BUG.  Read out at 0x000704:
 *
 *          if (op != 0x61)                     -- 0x61 = bra
 *              putinsn1(op + 0x23, 0x4039, lab);   -- SAME condition!
 *          putinsn1(0x62, 0x4039, target);         -- 0x62 = 98 = jmp
 *        lab:
 *
 *     which branches over the jmp when the condition is TRUE.  The
 *     correct expansion, and the one relax() sizes for (2 bytes ->
 *     8 bytes, i.e. b!cc.s + jmp), needs the REVERSED condition:
 *     `revcc(op) + 0x23`.  revcc() (0x0007C0) exists and its only
 *     caller in the whole binary is the conditional-jump-over-a-jump
 *     fold at 0x000CD0, so putrecord() does not call it.
 *
 *     The bug is invisible on the path that builds objects: dump mode
 *     (variant bit 0x7D46 & 0x02) is the only caller of putrecord(),
 *     and dump mode writes no object file at all (CORRECTION 2).  It
 *     bites only someone re-assembling a dumped record stream, and
 *     only for a conditional branch that the relaxer had to widen to
 *     the long form.
 *
 *  This also names three more of the extended opcodes, confirmed by
 *  reading two emitters below and in the other agent's range:
 *
 *      0x85 = 133 = link       0x002EB4  putinsn2(0x85, ...)
 *      0x86 = 134 = movem.l    0x002EFE and 0x0030F2
 *      0x87 = 135 = rts        0x003120  tempbyte(12); tempbyte(0x87)
 *      0x88 = 136 = unlk       0x003108  putinsn1(0x88, 0x0E)
 *
 *  and each one is emitted beside the literal 68000 word for the same
 *  instruction on the non-dump path, which is what makes the pairing
 *  [V] rather than a lookup: 0x85/0x4E56 (link a6), 0x86/0x48D7 and
 *  0x86/0x4CEE (movem.l both directions), 0x87/0x4E75 (rts),
 *  0x88/0x4E5E (unlk a6).
 *
 *  So the record stream's opcode space is 0..136, exactly cc3's, and
 *  optab's 122 entries cover only the part cc2 has to encode from a
 *  table.  The remaining fifteen are the eleven `.s` branches (cc2
 *  chooses widths itself) and link/movem.l/rts/unlk (cc2 synthesises
 *  those from the frame record).
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  CORRECTION 22: 0x002E90 is the PROLOGUE emitter, not the
 *  epilogue; 0x0030C4 is the epilogue.                           [V]
 *
 *  Both "not reconstructed" lists above call 0x002E90 "finish() - the
 *  function epilogue emitter".  0x002E90 is in another agent's range
 *  and its body is not transcribed here, but the question is settled
 *  by what the two routines emit, which is unambiguous:
 *
 *    0x002E90 (scheduler slot 0x0017AA, runs BEFORE layout)
 *        putinsn2(0x85 link, 0x0E a6, 0x103C imm, -framesize)
 *        if (vflags4 & 1) putinsn1(0x54 tst, 0x102F d16(a7), 0x80)
 *        if (framemask)   putinsn2(0x86 movem.l, 0x103C imm,
 *                                  framemask, 0x17 (a7))
 *      non-dump path, 0x002F8A onwards, the same three as raw words:
 *        putword(0x4E56); putword(-framesize)      link a6,#-frame
 *        putword(0x4A6F); putword(0x0080)          tst.w $80(a7)
 *        putword(0x48D7); putword(framemask)       movem.l list,(a7)
 *
 *    0x0030C4 (scheduler slot 0x0017B6, runs AFTER layout)
 *        if (framemask) putinsn2(0x86 movem.l, 0x102E d16(a6),
 *                                -framesize, 0x103C imm, framemask)
 *        putinsn1(0x88 unlk, 0x0E a6);  tempbyte(12); tempbyte(0x87)
 *      non-dump path:
 *        putword(0x4CEE); putword(framemask); putword(-framesize)
 *        putword(0x4E5E)                           unlk a6
 *        putword(0x4E75)                           rts
 *
 *  link/save first, restore/unlk/rts last, and the scheduler runs them
 *  in that order around layout().  0x002E90 is the prologue.
 *
 *  THREE THINGS FALL OUT OF THIS, all [V]:
 *
 *  1. NEITHER PROLOGUE NOR EPILOGUE IS EVER PART OF THE INSTRUCTION
 *     LIST.  Both emit through putword()/putinsn*(), i.e. straight
 *     into the item stream, never through encode() or a node.  So the
 *     peephole optimiser never sees them, the relaxer never sizes
 *     them, and no branch can target anything inside them.  This is
 *     why record opcode 10 (the frame record, readframe() at
 *     0x0005FE) produces no node.
 *
 *  2. THE REGISTER SAVE AREA IS AT THE BOTTOM OF THE FRAME.  The save
 *     is `movem.l <mask>,(a7)` immediately after `link a6,#-framesize`
 *     and the restore is `movem.l -framesize(a6),<mask>`.  Those two
 *     address the same bytes, which independently confirms
 *     readframe()'s arithmetic: framesize as cc2 uses it already
 *     includes 4 bytes per saved register.
 *
 *  3. VARIANT BIT 0x7D48 & 0x01 IS A STACK PROBE.  It adds
 *     `tst.w $80(a7)` to every prologue - a read 128 bytes below the
 *     new stack pointer.  0x54 is optab index 84 = `tst`, and 0x4A6F
 *     is `tst.w d16(a7)`; the two paths agree.  The pass-three note
 *     that called 0x4A6F "one literal instruction word" now has a
 *     meaning: it is MWC's stack-overflow check, off by default.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  CORRECTION 23: diag()'s "In %s: " prints "cc2", not a function
 *  name; and the function name cc2 is given is never used.       [V]
 *
 *  CORRECTION 4 gives a sample diagnostic as
 *      cc2: Fatal error: Internal compiler error: 720e
 *  The "cc2: " there is wrong.  0x7892 is read at exactly one place
 *  outside main(), 0x0045F6/0x0045FE, and it is the argument of the
 *  "In %s: " format, so the real line is
 *      In cc2: Fatal error: Internal compiler error: 720e
 *  and there is no bare program-name prefix at all.  0x7892 is
 *  written once, at 0x0011E8, with the constant "cc2" (DATA 0x75D0).
 *
 *  What makes this worth recording is what it implies about the
 *  shared source.  "In %s: " is plainly meant to name the function
 *  being compiled, and cc2 IS TOLD the function name: record opcode
 *  24 reads it into namebuf2 (0x7C82) at 0x0015A4.  0x7C82 has
 *  exactly two references in the whole of TEXT, 0x0015A8 and
 *  0x0015CE, and both are inside that one record arm - the getname()
 *  that fills it and the tempname() that echoes it in dump mode.
 *  NOTHING EVER READS IT.  So cc2 receives the function name, stores
 *  it, and prints its own name instead.
 * ------------------------------------------------------------------ */

/* ==================================================================== *
 *  The function epilogue emitter
 * ==================================================================== */

/*
 * epilogue - 0x0030C4, the scheduler's slot at 0x0017B6, run once
 * layout() has emitted the body.                                  [V]
 *
 * TARGET CLOSED.  Three instructions, restore / unlk / rts, emitted
 * straight into the item stream.  The register restore is skipped
 * when the frame record carried no mask.  See CORRECTION 22 for why
 * this is the epilogue and 0x002E90 the prologue.
 *
 * Note that the dump arm writes the mask as an IMMEDIATE operand
 * (mode 0x103C) and the frame slot as d16(a6) (mode 0x102E), in that
 * order, while the prologue's movem.l has them the other way round.
 * Opcode 0x86 therefore carries movem.l in both directions and the
 * operand order is what says which.
 */
void
epilogue(void)
{
    if (vflags1 & F_ONEPASS) {                  /* dump mode */
        if (framemask)
            putinsn2(0x86, 0x102E, -framesize,  /* movem.l -n(a6), */
                           0x103C, framemask);  /*         <mask>  */
        putinsn1(0x88, 0x000E, 0);              /* unlk a6 */
        tempbyte(12);                           /* rts, no operands */
        tempbyte(0x87);
        return;
    }

    if (framemask) {
        putword(0x4CEE);                        /* movem.l d16(a6),list */
        putword(framemask);
        putword(-framesize);
    }
    putword(0x4E5E);                            /* unlk a6 */
    putword(0x4E75);                            /* rts     */
}

/* ==================================================================== *
 *  The second reader of the debug records
 * ==================================================================== */

/*
 * dumprecord - 0x0037E2.  Read and DISCARD one debug record, and
 * everything nested inside it.  It is tcpy()'s twin on the non-dump
 * path: emitpseudo() calls tcpy() when the dump variant is set and
 * this when it is not (0x003216 vs 0x003226).                     [V]
 *
 * TARGET CLOSED.  The first argument is a nesting depth: it is
 * incremented before recursing into a type-18 group and decremented
 * after, and NOTHING ELSE EVER READS IT.  emitpseudo() passes 0.  It
 * is the residue of a printer - the name kept here - that this build
 * does not contain; on the object-producing path a debug record is
 * read purely to step over it.
 *
 * Two places where it and tcpy() genuinely disagree about the same
 * bytes, both [V], neither guessed:
 *
 *   - sub-type 20.  tcpy() reads its count word and then falls into
 *     fatal("bad type in tcpy: %d") because its table only runs to
 *     19; dumprecord() treats 20 as a no-payload continue and does
 *     NOT read a count word.  So a record containing sub-type 20 is
 *     read correctly here and is fatal in dump mode.
 *   - the fatal threshold.  tcpy() dies at sub >= 20, this at
 *     sub >= 21, and this one does not die: fatal() is called and the
 *     compiled code returns to the top of the loop (0x0038A8 branches
 *     back to 0x003822).  fatal() never returns, so the difference is
 *     invisible, but it says the source had no `return` there.
 *
 * The record header is the corrected shape of CORRECTION 20, and this
 * is where that correction was found.
 */
void
dumprecord(int depth, int type)
{
    int sub, count, t;

    getword();                                  /* the record's word  */

    if (type >= 0x1F) {
        if (type >= 0x26) {                     /* 0x004800 */
            getbyte();
            getbyte();
        }
        getword();
    }

    getname(namebuf, 128);                      /* 0x003812 */

    for (;;) {
        sub = getbyte();

        if (sub >= 0x15) {                      /* 0x00389A */
            fatal("Unrecognized type byte: %d", sub);
            continue;                           /* as compiled */
        }
        if (sub < 0x12)
            getword();                          /* the count word */

        if (sub == 0x12) {                      /* a nested group */
            depth++;
            count = getword();
            while (count > 0) {
                t = getbyte();
                dumprecord(depth, t);
                count--;
            }
            depth--;
            return;
        }
        if (sub == 0x13) {                      /* a string */
            getword();
            getname(namebuf, 128);
            return;
        }
        if (sub >= 0x0C)                        /* 12..17 and 20 */
            continue;
        return;                                 /* 0..11 */
    }
}

/* ==================================================================== *
 *  Uncalled code in range
 * ==================================================================== */

/*
 * emitlines - 0x003564.  Hand every line number attached to a node to
 * lineseen() (or, in dump mode, write it back as record opcode 26),
 * then unlink and free the record.                                [V]
 *
 * NOTHING CALLS IT - it is not in funcmap.txt.  (Pass three named it
 * "emitlines() (0x0035B0)"; 0x0035B0 is only the call site inside it
 * that made 0x0038BE look like it had two callers.  The function
 * starts at 0x003564.)
 *
 * It is the missing half of the line-number machinery: addline() and
 * attachlines() build the table, rehome() maintains it across
 * deletions, and the routine that would have emitted it is compiled
 * in and unreachable.  That is a fifth uncalled 8086-era or
 * debug-era survivor, alongside the three "large item" producers, the
 * two small item wrappers, emitlong(), newinsn(), and error/warning/
 * strict.
 *
 * Note the loop consumes d_n in place (`subq.w #$1,$8(a5)` at
 * 0x003584), so the record is destroyed as it is read - correct only
 * because the record is freed immediately afterwards.
 */
void
emitlines(struct node *n)
{
    struct dn **link = dnfind(n);
    struct dn *d = *link;
    short *p;

    if (d == 0)
        return;

    p = d->d_line;
    while (--d->d_n >= 0) {
        if (vflags1 & F_ONEPASS) {
            tempbyte(26);
            tempword(*p);
        } else
            lineseen(*p);
        p++;
    }
    *link = d->d_next;
    release(d);
}

/*
 * error / warning / strict - 0x004508, 0x00452C, 0x00454E.  The three
 * non-fatal severities.  CORRECTION 5 established that nothing calls
 * them; these are their bodies, read out.                         [V]
 *
 * error() is the only one that touches errcount (0x007890, incremented
 * at 0x004522), and since it has no callers, errcount is always zero
 * and main()'s `if (errcount) exit(1)` can never fire.  Note that the
 * calls spelled `error(...)` earlier in this file are really ierror()
 * (0x0046DA) - see CORRECTION 4; the name collision is historical and
 * is left alone so that the earlier text still matches its addresses.
 */
void
error(char *fmt, ...)
{
    diag(fmt, (char *)(&fmt + 1), (char *)0, 0);
    errcount++;                                 /* 0x004522 */
}

void
warning(char *fmt, ...)
{
    diag(fmt, (char *)(&fmt + 1), "Warning", 0);
}

void
strict(char *fmt, ...)
{
    diag(fmt, (char *)(&fmt + 1), "Strict", 0);
}

/* ==================================================================== *
 *  THE OBJECT FILE, RE-READ AND CROSS-CHECKED
 *
 *  assemble() (0x00390A) and the whole emit/relocation primitive
 *  family were re-read instruction by instruction for this pass.  The
 *  transcription above is correct as it stands; the confirmations and
 *  the one thing it could not say are recorded here.              [V]
 *
 *  CONFIRMED, at the writing end:
 *
 *    - the relocation record is 1 + 4 (+2).  0x004022 is
 *      `move.b d0,(a0)` with `addq.l #1`; both emit sites (0x003D3C,
 *      0x003D90) call it; relword() (0x00405C) is called from exactly
 *      one place, 0x003DB6, the symbol index, and only when the
 *      symbol is NOT SF_RELOC, i.e. only for class 7.
 *    - the header is 4 words then 10 longs = 48 = the 0x30 it declares
 *      in its own hdrlen field.  h_size[9] (the entry point) is
 *      explicitly cleared at 0x003E3E and swapped, and cc2 never puts
 *      anything in it; the swap loop at 0x003E5C runs i = 0..8.
 *    - indices 1, 2 and 6 are never written.  The only writes to the
 *      size array are 0x003A28 (index segcode[seg], so 0, 3, 4, 5),
 *      0x003A4C and 0x003B4E (index 7), 0x003B7A and 0x00420C
 *      (index 8), 0x003E3E (index 9).
 *
 *  CONFIRMED, at the reading end, against a shipped object file.
 *  disk1/CRTS0.O is 614 bytes, assembled by AS.PRG from disk2/CRTS0.S:
 *
 *      magic 0x0107  flag 0x0010  mach 0x000A  hdrlen 0x0030
 *      size[] = 0x110, 0, 0, 0, 6, 0, 0, 0xDC, 0x44   entry 0
 *      0x30 + 0x110 + 0 + 6 = 0x146 = the symbol table's offset
 *      0xDC / 22 = 10 symbols exactly
 *      0x146 + 0xDC + 0x44 = 614 = the file length exactly
 *      relocations: nine 7-byte records and one 5-byte = 68 = 0x44
 *
 *  The 22-byte symbol record reads out as
 *      main_ 0x1A 0, errno_ 0x14 0x110, _stksize_ 0x1A 0,
 *      _cmdname_ 0x1A 0, exit_ 0x1A 0, dup2_ 0x1A 0,
 *      environ_ 0x14 0x112, dup_ 0x1A 0, _iovector_ 0x1A 0,
 *      _start_ 0x10 0
 *  i.e. 0x10 | 0x0A for undefined and 0x10 | segcode[seg] for defined,
 *  which is exactly what cc2 writes at 0x003AD8..0x003B12.  CRTS0.S
 *  declares errno_ and environ_ under `.prvd`, and their type nibble
 *  is 4, so HEADER INDEX 4 IS PRVD.  Their values 0x110 and 0x112 are
 *  the text size and text size + 2: the segment base is folded into
 *  the value, as cc2 does at 0x003A9E.
 *
 *  The relocation type bytes are 0x47 nine times and 0x44 once:
 *  0x40 = a long item, 0x07 = external (symbol index follows),
 *  0x04 = "into segment 4".  Nothing pc-relative appears, and no
 *  class 9, so 0x19 was not exercised by this file.
 *
 *  WHAT CC2 CANNOT SAY.  cc2 never writes index 6, so nothing in cc2
 *  settles what it is.  LD.PRG does: it holds a NULL-terminated
 *  char *[] at DATA 0x005F84 with exactly nine names, one per size
 *  long, and the pool they point at starts at 0x005FAC, so
 *  (0x5FAC - 0x5F84) / 4 = 10 slots = 9 names + the terminator:
 *
 *      0 SHRI   1 PRVI   2 BSSI   3 SHRD   4 PRVD   5 BSSD
 *      6 DEBUG  7 SYM    8 REL
 *
 *  AS.PRG's directive strings sit consecutively in its DATA at
 *  0x0065CD as `.shri .prvi .bssi .shrd .prvd .bssd .strn .symt` -
 *  eight names for segments 0..7, so AS calls index 6 `.strn` and
 *  index 7 `.symt`.  The two agree that 7 is the symbol table, and
 *  cc2 agrees with both by putting 22 x nsyms there.  Index 6 is
 *  therefore NOT the symbol table under any of the three, and the
 *  reading recorded in cc2-tables.md as "AS reads index 6 as .symt"
 *  is an off-by-one in that earlier survey.  What index 6 holds is
 *  DEBUG to LD and .strn to AS - the same slot, differently named,
 *  and empty in everything cc2 produces.
 * ==================================================================== */

/* ==================================================================== *
 *  What is not reconstructed in 0x003000 - 0x00484E
 *
 *  NOTHING.  Every funcmap row in the range has a real body, and so do
 *  the four routines in range that funcmap cannot see (0x003564, and
 *  0x004508 / 0x00452C / 0x00454E).  The nine bodies in range that
 *  were still [I] at the head of this file are all closed:
 *
 *      0x0030C4  epilogue      DONE this pass
 *      0x0037E2  dumprecord    DONE this pass
 *      0x003564  emitlines     DONE this pass (uncalled)
 *      0x00452C  warning       DONE this pass (uncalled)
 *      0x00454E  strict        DONE this pass (uncalled)
 *      0x00342A  attachlines   DONE pass three - the "setup slot 2"
 *                              entry in both lists above is stale
 *      0x003510  rehome        DONE pass three
 *      0x00431E  getlong       DONE pass three - the "[I]" marker on
 *                              its stub at the head of this file is
 *                              stale; the real body is below it
 *      0x0043E6  tcpy          DONE pass three, corrected here (20)
 *      0x0044EE  ungetbyte     DONE pass three - it is NOT reserve()
 *      0x0045A0  diag          DONE pass three
 *      0x004714  setvariant    DONE pass three
 *
 *  0x002E90 (the prologue emitter, 564 bytes) starts below 0x003000
 *  and ends at 0x0030C4, so it belongs to the 0x001200-0x003000 range;
 *  it is still untranscribed, and CORRECTION 22 above says what it
 *  emits.
 *
 *  Above 0x00484E is statically linked libc and is deliberately not
 *  touched.  The boundary is exact, not soft: 0x0047DC + 114 = 0x484E,
 *  every funcmap row below it has a caller in compiler code, and
 *  0x00484E's only caller is 0x0049C8 inside the malloc region.
 * ==================================================================== */

/* ==================================================================== *
 *                                                                      *
 *  FIFTH PASS - THE ENCODER, TEXT 0x001200 through 0x003000            *
 *                                                                      *
 *  This section closes encode() (0x001E2E, 2692 bytes), its six        *
 *  instruction-word helpers (0x002A48 .. 0x002C6A), the list builder   *
 *  at 0x0018EA and the function-prologue emitter at 0x002E90 - the     *
 *  last [I] bodies in the range.                                       *
 *                                                                      *
 *  Sections here are numbered ENC-n in CC2/cc2-tables.md so they       *
 *  cannot collide with the concurrent LOW-n work below 0x001200 or     *
 *  with anything above 0x003000.                                       *
 *                                                                      *
 *  COVERAGE OF THE RANGE.  funcmap.txt lists 34 call targets whose     *
 *  address is in [0x001200, 0x003000).  Their sizes tile the range     *
 *  with no gaps at all (0x13B6+40 = 0x13DE, ... 0x2E90+564 = 0x30C4),  *
 *  so nothing is hidden inside an over-long row EXCEPT where a         *
 *  function is reached by a pointer or not at all.  Two independent    *
 *  checks for that:                                                    *
 *                                                                      *
 *    - every `link a6` in the range was counted; there are 36, and 34  *
 *      of them are funcmap rows.  The two extras are 0x001AF6          *
 *      (`newinsn`) and 0x002D10 (`emitlong`), both already recorded    *
 *      as uncalled in the third pass.  So there are no unlisted        *
 *      MWC-compiled functions here.                                    *
 *    - DATA was scanned at two-byte steps for longs landing in the    *
 *      range.  107 hit.  104 of them are one run, 0x006F24-0x0070C0,   *
 *      which is four of the five known jump tables (generate's 29,     *
 *      readnode's 29, the encoder's class 24 at 0x00700C and its node  *
 *      22 at 0x00706C); every target lies inside the function that     *
 *      dispatches it.  The other three - 0x0071CA, 0x007AA4, 0x007B1E  *
 *      - are misaligned reads inside a string pool, a timezone string  *
 *      and libc's days-per-month table, exactly the false positive     *
 *      BRIEF.md warns about.  So there is no pointer-reached routine   *
 *      in the range and encode() has no hidden helpers.                *
 *                                                                      *
 *  Result: 34 of 34 call targets in the range now have real bodies,    *
 *  plus the two uncalled routines above, which had bodies already.     *
 *                                                                      *
 *  THE HEADLINE.  cc2's opcode numbering is not a list, it is an       *
 *  ADDRESSING-MODE REWRITE MACHINE.  encode() does not fail when an    *
 *  operand does not fit the instruction it was given: it ADDS 3 OR 6   *
 *  TO THE OPCODE AND STARTS OVER.  +3 is "this operand is immediate,   *
 *  use the -I form" (add -> addi, and -> andi, cmp -> cmpi) and +6 is  *
 *  "this destination is an address register, use the -A form"          *
 *  (add -> adda, move -> movea) or, for the -I forms, "this constant   *
 *  is 1..8, use the quick form" (addi -> addq).  cc1 therefore never   *
 *  has to choose between add/addi/adda/addq - it always writes `add`   *
 *  and cc2 walks the opcode space to the right one.                    *
 *                                                                      *
 *  AND THAT EXPLAINS THE SEVEN HOLES.  opcode-space.md records that    *
 *  cc2's optab and cc3's itab have holes at exactly 7, 19, 31, 36, 37, *
 *  38 and 40, and calls the coincidence proof that the numbering is    *
 *  shared.  Every one of the seven is the landing site of a rewrite    *
 *  that must not exist:                                                *
 *                                                                      *
 *      7  = add.b(1)  + 6      adda.b   - no byte form of ADDA         *
 *      19 = sub.b(13) + 6      suba.b                                  *
 *      31 = cmp.b(25) + 6      cmpa.b                                  *
 *      36 = move(33)  + 3      "movei"  - MOVE needs no -I form        *
 *      37 = move.b(34)+ 3                                              *
 *      38 = move.l(35)+ 3                                              *
 *      40 = move.b(34)+ 6      movea.b  - no byte form of MOVEA        *
 *                                                                      *
 *  The holes are not gaps left by deletion; they are padding that      *
 *  keeps the +3/+6 arithmetic aligned, and landing on one produces a   *
 *  zero optab entry whose class 0 fails the dispatch bound and raises  *
 *  "cannot assemble %d".  That is the encoder's illegal-operand path.  *
 *  [V] for the arithmetic and the table contents; [S] for "the holes   *
 *  exist for this reason", which is an interpretation.                 *
 *                                                                      *
 * ==================================================================== */

/* the six instruction-word helpers, all inside the encoder's region */
void emitop1   (int w, struct operand *o);                  /* 0x002A48 */
void emitop_a  (int w, struct operand *o);                  /* 0x002A82 */
void emitop_d  (int w, struct operand *o);                  /* 0x002AEE */
void emitop_imm(int w, struct operand *oi, struct operand *oe); /* 0x002B54 */
void emitop_move(int w, struct operand *os, struct operand *od);/* 0x002BB8 */
void emitop_bit(int w, struct operand *oi, struct operand *oe); /* 0x002C6A */

struct sym     *lcountsym;      /* DATA 0x0077EA, a static, initially 0 */
struct operand  lcountop;       /* BSS  0x00007F42                      */

/* ------------------------------------------------------------------ *
 *  CORRECTION 9: 0x00007E56 is nodehead.n_prev, not a variable   [V]
 *
 *  REACHED INDEPENDENTLY, and recorded in cc2-tables.md as LOW-4 by
 *  the concurrent work on 0x000110-0x001200.  Both readings come from
 *  the same two instructions and agree; this one is kept because it is
 *  where the code that does it is transcribed.
 *
 *  cc2-tables.md section 12 lists 0x00007E56 as "the node currently
 *  being built; addline() reads it".  It is really the second word of
 *  the list sentinel: nodehead is at 0x00007E52 and 0x00007E56 is its
 *  +0x04, i.e. n_prev - THE TAIL OF THE INSTRUCTION LIST.  0x0018EA
 *  initialises both halves in one breath
 *
 *      0018F2  move.l #$7e52, $7e52.l      nodehead.n_next = &nodehead
 *      0018FC  move.l #$7e52, $7e56.l      nodehead.n_prev = &nodehead
 *
 *  and then appends through 0x7E56 exactly as a tail pointer.  The
 *  observation in cc2-tables.md is still true - addline() does attach
 *  a line number to the node most recently appended - but it is true
 *  because the tail IS the node being built, not because there is a
 *  separate variable.  `curnode` in this file should be read as an
 *  alias for `nodehead.n_prev`.
 * ------------------------------------------------------------------ */

/*
 * prologue - 0x0018EA.  MISNAMED: it emits no prologue.  It is the
 * function-body READER, the scheduler's first slot (0x00174A).    [V]
 *
 * TARGET CLOSED.  The name is kept because generate() already calls it
 * that; readbody() is what it does.  It builds the doubly linked
 * instruction list that every optimiser pass then walks, and it stops
 * on the first node of type 8 - so record opcode 8 is END OF FUNCTION
 * BODY, which nothing had established before.
 *
 * The filter is the interesting part.  A node is APPENDED to the list
 * only while the current segment is 0 or 2 (plainseg(), 0x001AA6) and
 * the node is not a segment change to some other segment; anything
 * else is handed straight to emit1() and freed.  So the peephole
 * optimiser only ever sees code in segments 0 and 2, and data planted
 * in the middle of a function - a switch table, a string - flows
 * through to the encoder untouched and unreorderable.  That is the
 * mechanism behind delabel()'s rule that a label in a non-zero segment
 * can never be deleted: such labels are never in the list to begin
 * with, and the ones that are get their protection from that test.
 */
void
prologue(void)
{
    struct node *n;

    nodehead.n_next = &nodehead;
    nodehead.n_prev = &nodehead;                /* 0x00007E56 */

    for (;;) {
        n = readnode();                         /* 0x001984 */

        if (segnum >= 0 && plainseg(segnum)
         && (n->n_type != NT_SEG || plainseg(n->n_attr))) {
            n->n_next = &nodehead;              /* append at the tail */
            n->n_prev = nodehead.n_prev;
            nodehead.n_prev->n_next = n;
            nodehead.n_prev = n;
            if (n->n_type == 8)                 /* end of the body */
                return;
        } else {
            emit1(n);                           /* 0x001C16 */
            release(n);
        }
    }
}

/* ==================================================================== *
 *  encode - 0x001E2E, 2692 bytes.  THE INSTRUCTION ENCODER.       [V]
 *
 *  TARGET CLOSED.  Every arm is transcribed below and every one was
 *  read instruction by instruction.  Confidence per part:
 *
 *    [V] the node-type dispatch and all nine live type arms;
 *    [V] all 24 class arms, including the two (8 and 19) that are
 *        deliberately wired to the error;
 *    [V] the six helpers at 0x002A48..0x002C6A;
 *    [S] the mnemonics named in the comments, which come from
 *        opcode-space.md, not from cc2.
 *
 *  It runs twice per function, from layout() (0x001B14): sweep 0 sizes
 *  (emitpass == 0, 0x00007F3C) and sweep 1 emits.  On sweep 0 every
 *  emit primitive only advances emitloc, and encode() SKIPS the whole
 *  reachability check in the branch arm - so a branch's displacement
 *  local is stale garbage during sizing.  Harmless, because nothing is
 *  written; but it means the "reach", "undef" and "x seg" diagnostics
 *  can only ever fire on the second sweep, after relax() has settled
 *  the widths.  Confirmed at 0x001F74.
 *
 *  Two structural facts worth stating before the code:
 *
 *  1. eatab[] IS THE OPERAND TYPE CHECKER.  Every legality test in
 *     every class arm is `eatab[ea] & bit` with the bits decoded in
 *     cc2-tables.md section 2: 0x01 Dn, 0x02 An, 0x10 data, 0x20
 *     alterable, 0x40 control, 0x80 data-alterable.  cc2 is doing
 *     exactly what the 68000 manual's addressing-mode category table
 *     says, one bit test per category, and nothing else.  There is no
 *     per-opcode legality table.
 *
 *  2. THE REWRITE LOOP.  `n->n_attr += 3` / `+= 6` followed by a jump
 *     back to the top (0x002176) re-reads the opcode, the optab entry
 *     and the class, and re-dispatches.  It MUTATES THE NODE, so the
 *     rewrite survives into the second sweep and the node that
 *     putrecord() would dump is the rewritten one.  It also means
 *     sweep 0 and sweep 1 always agree on size, because sweep 0
 *     already did the rewrite.
 * ==================================================================== */
void
encode(struct node *n)
{
    struct optab   *tp;
    struct operand *o1, *o2;
    struct operand  op;                 /* -0x2C(a6), a synthesised one */
    struct sym     *s;
    long  disp, v;
    int   opc, w, ea1, ea2, cls, cnt;

    disp = 0;
    ea1 = ea2 = 0;
    o1 = o2 = 0;

    switch (n->n_type) {

    /* ---- 23: segment change - 0x001E5A ---------------------------- */
    case NT_SEG:
        seglen[emitseg] = emitloc;      /* park the old counter        */
        emitseg = n->n_attr;
        emitloc = seglen[emitseg];      /* pick the new one up         */
        if (emitpass)
            setsegment(emitseg);
        return;

    /* ---- 6: reserve n bytes - 0x001EB0 ---------------------------- */
    case 6:
        cnt = n->n_attr;
        if (cnt == 0)
            return;
        if (emitseg == 5) {             /* bss: move the counters only */
            emitloc += cnt;
            if (emitpass)
                loc += cnt;
            return;
        }
        do
            emitbyte(0);
        while (--cnt);
        return;

    /* ---- 20: align - 0x001EFE ------------------------------------- */
    case 20:
        if (!(emitloc & 1))
            return;
        if (emitseg == 5) {
            emitloc++;
            if (emitpass)
                loc++;
        } else
            emitbyte(0);
        return;

    /* ---- 13: the debug-ordinal node - 0x00214E -------------------- */
    case 13:
        if (emitpass)
            emitnothing(n->n_attr);     /* 0x002DF8, the empty stub    */
        return;

    /* ---- 2: a label - 0x0020AE ------------------------------------ *
     * The only place a local label's address is ever assigned.  Note
     * llookup(lab, 1): the label node DEFINES the symbol here, on both
     * sweeps, so sweep 1 overwrites sweep 0's value with the relaxed
     * one.  That is what makes relax() correct - it edits s_value
     * directly through sdibump(), and sweep 1 then rewrites it.
     */
    case NT_LABEL:
        if ((s = n->n_sym) == 0) {
            s = llookup(n->n_attr, 1);
            n->n_sym = s;
        }
        s->s_seg   = emitseg;
        s->s_value = emitloc;
        return;

    /* ---- 9: lptr - 0x0020EE --------------------------------------- *
     * A four-byte relocatable pointer to a local label, i.e. one entry
     * of a switch jump table.  The mode word 0x4039 is OM_LABEL|abs.l,
     * exactly the shape readoperand() would have produced.
     */
    case NT_LPTR:
        if ((s = n->n_sym) == 0) {
            s = llookup(n->n_attr, 0);
            n->n_sym = s;
        }
        if (emitpass && (s == 0 || !(s->s_flags & SF_RELOC)))
            fatal("undef");             /* 0x001F8E's twin at 0x00212C */
        op.o_mode = 0x4039;
        op.o_sym  = s;
        op.o_disp = 0;                  /* 0x002146 - see FINDING E2   */
        emitlongop(&op, 0);
        return;

    /* ---- 11: a branch - 0x001F3E ---------------------------------- *
     * This arm settles the standing n_op+0x23 question; see FINDING E1
     * below.  encode() reverses a condition by flipping BIT 8 OF THE
     * INSTRUCTION WORD (0x002072 `eori.w #$100`), never by opcode
     * arithmetic and never through revcc().
     */
    case NT_JUMP:
        n->n_addr = emitloc;
        n->n_refc = emitseg;
        if ((s = n->n_sym) == 0) {
            s = llookup(n->n_attr, 0);
            n->n_sym = s;
        }
        if (emitpass) {
            if (s == 0 || !(s->s_flags & SF_RELOC))
                fatal("undef");                 /* 0x001F8E */
            if (n->n_nops < 2) {
                if (s->s_seg != n->n_refc)
                    fatal("x seg");             /* 0x001FB4 */
                disp = s->s_value - emitloc - 2;
                if (n->n_nops < 1                       /* 0x001FDE */
                 && (disp < -128L || disp > 127L))
                    fatal("reach, disp=%D");
                if (disp < -32768L || disp > 32767L)    /* 0x001FF2 */
                    fatal("reach, disp=%D");    /* 0x00200A - and %D is
                                        not a conversion diag() knows,
                                        so the number never prints; see
                                        cc2-tables.md section 9        */
            }
        }

        w = optab[n->n_op].t_word;              /* 0x002018 */

        if (n->n_nops == 0) {                   /* 8-bit displacement  */
            emitword(w | ((int)disp & 0xff));
            return;
        }
        if (n->n_nops == 1) {                   /* 16-bit             */
            emitword(w);
            emitword((int)disp);
            return;
        }
        /* width 2: the long form, six or eight bytes */
        if (n->n_op != OP_BRA)
            emitword((w ^ 0x100) | 0x06);       /* b!cc.s *+8         */
        op.o_mode = 0x4039;
        op.o_sym  = s;
        /* NOTE: op.o_disp is NOT set on this path - see FINDING E2 */
        emitword(0x4EF9);                       /* jmp abs.l          */
        emitlongop(&op, 0);
        return;

    /* ---- 12: an ordinary instruction - 0x002166 ------------------- */
    case NT_INSN:
        n->n_addr = emitloc;
        n->n_refc = emitseg;
        break;

    default:                                    /* 0x0028A8 */
        return;
    }

    /* ================================================================ *
     *  The instruction path, 0x002176.  `retry` is the rewrite loop.
     * ================================================================ */
retry:
    opc = n->n_attr;
    tp  = &optab[opc];
    w   = tp->t_word;

    if (n->n_nops > 0) {
        o1  = (struct operand *)((char *)n + 0x1E);
        ea1 = o1->o_mode & OM_EA;
        if (n->n_nops > 1) {
            o2  = (struct operand *)((char *)n + 0x28);
            ea2 = o2->o_mode & OM_EA;
        }
    }

    cls = tp->t_class;
    if ((unsigned)(cls - 1) > 23)       /* unsigned compare, 0x0021E2  */
        goto cannot;                    /* class 0 = an optab hole     */

    switch (cls) {

    /* ---- class 1: add / sub, the register forms - 0x002222 -------- */
    case 1:
        if (ea1 == 0x3C)                        /* #imm,ea  -> addi    */
            goto plus3;
        if (opc < 0x2A && (eatab[ea2] & 0x02))  /* ea,An    -> adda    */
            goto plus6;
        if ((w & 0xC0) == 0 && (eatab[ea1] & 0x02))
            goto bad;                           /* .b with An source   */
        if (eatab[ea2] & 0x01)
            goto ea_to_dn;                      /* ea,Dn               */
    dn_to_ea:                                   /* 0x00228A            */
        if (!(eatab[ea1] & 0x01))
            goto bad;
        if (ea2 <= 0x0F || ea2 >= 0x3A)         /* memory alterable    */
            goto bad;
        w |= (ea1 << 9) | 0x100;                /* direction = Dn->ea  */
        goto emit_ea2;
    ea_to_dn:                                   /* 0x0022D6            */
        w |= ea2 << 9;
        emitop_d(w, o1);
        return;

    /* ---- class 2: addi / subi / cmpi - 0x00232C ------------------- */
    case 2:
        if (ea1 != 0x3C)
            goto bad;
        if (opc < 0x18                          /* not cmpi            */
         && !(o1->o_mode & OM_LABEL) && !(o1->o_mode & OM_SYMBOL)) {
            v = opdisp(o1);
            if (v >= 1 && v <= 8)               /* addi -> addq        */
                goto plus6;
        }
        if (opc < 0x2A && (eatab[ea2] & 0x02))  /* addi -> adda        */
            goto plus3;
        if (!(eatab[ea2] & 0x80))
            goto bad;
    imm_ea:                                     /* 0x0023B0            */
        emitop_imm(w, o1, o2);
        return;

    /* ---- class 3: adda / suba / cmpa / movea - 0x0022F4 ----------- */
    case 3:
        if (!(eatab[ea2] & 0x02))               /* destination must be An */
            goto bad;
        w |= (ea2 & 7) << 9;
        emitop_a(w, o1);
        return;

    /* ---- class 4: addq / subq - 0x0023CA -------------------------- */
    case 4:
        if ((w & 0xC0) == 0 && (eatab[ea2] & 0x02))
            goto bad;                           /* .b with An dest     */
        if (ea1 != 0x3C)
            goto bad;
        if (!(eatab[ea2] & 0x20))               /* alterable           */
            goto bad;
        if ((o1->o_mode & OM_LABEL) || (o1->o_mode & OM_SYMBOL))
            goto bad;
        v = opdisp(o1);
        if (v < 1 || v > 8)
            goto bad;
        w |= ((int)v & 7) << 9;                 /* 8 encodes as 0      */
        goto emit_ea2;

    /* ---- class 5: and / or - 0x00245E ----------------------------- */
    case 5:
        if (ea1 == 0x3C)                        /* -> andi / ori       */
            goto plus3;
        if (!(eatab[ea2] & 0x01))
            goto dn_to_ea;
        if (eatab[ea1] & 0x10)                  /* data source, ea,Dn  */
            goto ea_to_dn;
        goto bad;

    /* ---- class 6: andi / ori / eori - 0x002498 -------------------- */
    case 6:
        if (ea1 != 0x3C)
            goto bad;
        if (!(eatab[ea2] & 0x80))
            goto bad;
        goto imm_ea;

    /* ---- class 7: the shifts - 0x0024BC --------------------------- *
     * Three forms out of one template word.  The memory form is
     * synthesised arithmetically at 0x002566 and it is the neatest
     * piece of encoding in the whole function:
     *      new = (w & 0xF900) | ((w & 0x18) << 6) | 0xC0
     * which moves the register-form's type field (bits 4-3) into the
     * memory form's (bits 10-9), keeps the direction bit 0x100, and
     * sets the size field to 11.  Checked on all five templates:
     * lsl 0xE148 -> 0xE3C0, asr 0xE040 -> 0xE0C0, lsr 0xE048 ->
     * 0xE2C0, roxl 0xE150 -> 0xE5C0, roxr 0xE050 -> 0xE4C0, all
     * correct 68000 memory-shift encodings.                       [V]
     */
    case 7:
        if ((o1->o_mode & OM_LABEL) || (o1->o_mode & OM_SYMBOL))
            goto bad;
        if (eatab[ea2] & 0x01) {                /* shift a register    */
            w |= ea2;
            if (!(eatab[ea1] & 0x01)) {         /* 0x00284C: #count    */
                if (ea1 != 0x3C)
                    goto bad;
                v = opdisp(o1);
                if (v < 1 || v > 8)
                    goto bad;
                w |= ((int)v & 7) << 9;
                emitword(w);
                return;
            }
            w |= (ea1 << 9) | 0x20;             /* count in a register */
            emitword(w);
            return;
        }
        /* shift memory by one - 0x002522 */
        if (ea1 != 0x3C)
            goto bad;
        if (opdisp(o1) != 1)
            goto bad;
        if (ea2 <= 0x0F || ea2 >= 0x3A)
            goto bad;
        if ((w & 0xC0) != 0x40)                 /* only the .w template */
            goto bad;
        w = (w & 0xF900) | ((w & 0x18) << 6) | 0xC0;
        goto emit_ea2;

    /* ---- classes 8 and 19: branches and DBcc - 0x002838 ----------- *
     * DELIBERATELY unimplemented.  A branch never reaches here: it is
     * an NT_JUMP node, built by readinsn() because optab's TF_LABEL
     * bit is set, and handled by the type-11 arm above.  The two
     * classes share the "cannot assemble" arm, which is also the
     * out-of-range default.  So an instruction record carrying a
     * branch opcode with ordinary operands is a hard error, and that
     * is the only way class 8 or 19 can be reached.               [V]
     */
    case 8:
    case 19:
        goto cannot;

    /* ---- class 9: bchg / bclr / bset / btst - 0x002586 ------------ */
    case 9:
        if (!(eatab[ea2] & 0x80))
            goto bad;
        if ((o1->o_mode & OM_LABEL) || (o1->o_mode & OM_SYMBOL))
            goto bad;
        if (ea1 != 0x3C) {                      /* 0x002888: Dn form   */
            if (!(eatab[ea1] & 0x01))
                goto bad;
            w |= (ea1 & 7) << 9;
            goto emit_ea2;
        }
        w ^= 0x900;                             /* 0x0140 -> 0x0840    */
        emitop_bit(w, o1, o2);
        return;

    /* ---- class 10: neg / not / clr / tst - 0x00263A --------------- */
    case 10:
        if (!(eatab[ea1] & 0x80))
            goto bad;
        emitop1(w, o1);
        return;

    /* ---- class 11: cmp - 0x002658 --------------------------------- */
    case 11:
        if (eatab[ea2] & 0x02)                  /* cmp ea,An -> cmpa   */
            goto plus6;
        if (ea1 == 0x3C)                        /* cmp #imm -> cmpi    */
            goto plus3;
        if (!(eatab[ea2] & 0x01))
            goto bad;
        w |= ea2 << 9;
        if (!(w & 0xC0) && (eatab[ea1] & 0x02))
            goto bad;                           /* .b with An source   */
        emitop_d(w, o1);
        return;

    /* ---- class 12: eor - 0x0026C0 --------------------------------- */
    case 12:
        if (ea1 == 0x3C)                        /* -> eori             */
            goto plus3;
        if (!(eatab[ea1] & 0x01))
            goto bad;
        w |= ea1 << 9;
        if (!(eatab[ea2] & 0x80))
            goto bad;
        goto emit_ea2;

    /* ---- class 13: ext / swap - 0x002706 -------------------------- *
     * Confirms opcode-space.md's correction: 0x72 is class 13, and
     * class 13 puts the register in the LOW three bits with no ea
     * extension, which is SWAP (0x4840|reg) and EXT (0x4880|reg).
     * The pea reading of 0x72 would have needed class 14.         [V]
     */
    case 13:
        if (!(eatab[ea1] & 0x01))
            goto bad;
        w |= ea1;
        emitword(w);
        return;

    /* ---- class 14: jmp / jsr / pea - 0x002724 --------------------- */
    case 14:
        if (!(eatab[ea1] & 0x40))               /* control addressing  */
            goto bad;
        emitop1(w, o1);
        return;

    /* ---- class 15: lea - 0x00273A --------------------------------- */
    case 15:
        if (!(eatab[ea2] & 0x02))
            goto bad;
        w |= (ea2 & 7) << 9;
        if (!(eatab[ea1] & 0x40))
            goto bad;
        emitop1(w, o1);
        return;

    /* ---- class 16: move - 0x002762 -------------------------------- */
    case 16:
        if (eatab[ea2] & 0x02)                  /* move ea,An -> movea */
            goto plus6;
        if (!(eatab[ea2] & 0x80))
            goto bad;
        if ((eatab[ea1] & 0x02) && w == 0x1000)
            goto bad;                           /* move.b An,ea        */
        emitop_move(w, o1, o2);
        return;

    /* ---- class 17: moveq - 0x0027C2 ------------------------------- */
    case 17:
        if (!(eatab[ea2] & 0x01))
            goto bad;
        w |= ea2 << 9;
        if (ea1 != 0x3C)
            goto bad;
        if ((o1->o_mode & OM_LABEL) || (o1->o_mode & OM_SYMBOL))
            goto bad;
        v = opdisp(o1);
        if (v < -128L || v > 127L)
            goto bad;
        w |= (int)v & 0xFF;
        emitword(w);
        return;

    /* ---- class 18: divs / divu / muls / mulu - 0x0025E6 ----------- */
    case 18:
        if (!(eatab[ea2] & 0x01))
            goto bad;
        w |= ea2 << 9;
        if (!(eatab[ea1] & 0x10))               /* data source only    */
            goto bad;
        if (ea1 != 0x3C) {
            emitop_d(w, o1);
            return;
        }
        emitop_bit(w | 0x3C, o1, (struct operand *)0);
        return;

    /* ---- classes 20..24: the five data pseudo-ops ----------------- *
     * 20 = .byte (0x002212), 21 = .word (0x002202), 22/23/24 = .long
     * (0x0021F8, one shared arm).  Named from opcode-space.md; cc2
     * only knows the width.  These are the ONLY class arms that write
     * an operand with no instruction word in front of it, which is
     * why their optab entries have insn word 0x0000.
     */
    case 20:
        emitbyteop(o1, 0);
        return;
    case 21:
        emitwordop(o1, 0);
        return;
    case 22:
    case 23:
    case 24:
        emitlongop(o1, 0);
        return;
    }

emit_ea2:                                       /* 0x0022C4 */
    emitop1(w, o2);
    return;

plus3:                                          /* 0x00222A */
    n->n_attr += 3;
    goto retry;

plus6:                                          /* 0x00224E */
    n->n_attr += 6;
    goto retry;

cannot:                                         /* 0x002838 */
    fatal("cannot assemble %d", opc);
    return;

bad:                                            /* 0x00289E */
    aerr(n);
}

/* ==================================================================== *
 *  The six instruction-word helpers.
 *
 *  All six take the partly built instruction word by value, OR in an
 *  effective address, emit the word and then emit whatever extension
 *  words the operands need.  None of them touches the node.  They
 *  differ only in WHERE the immediate's size comes from, and that is
 *  the whole reason there are six of them.                        [V]
 * ==================================================================== */

/* emitop1 - 0x002A48.  word | ea, then the ea's extension.        [V] */
void
emitop1(int w, struct operand *o)
{
    int ea = o->o_mode & OM_EA;

    emitword(w | ea);
    emitea(ea, o);
}

/*
 * emitop_a - 0x002A82.  For class 3, the -A forms, whose operation
 * size lives in TWO different bits depending on the family.       [V]
 *
 *      long  when  !(w & 0x1000)      movea.l is 0x2040
 *            or     (w & 0x100)       adda.l 0xD1C0, suba.l, cmpa.l
 *      word  otherwise                movea.w 0x3040, adda.w 0xD0C0
 *
 * Checked against all eight class-3 templates.  The 0x1000 test is
 * the MOVE size field's low bit and the 0x100 test is the ADDA/SUBA/
 * CMPA opmode bit; one expression covers both families because no
 * class-3 template sets both.
 */
void
emitop_a(int w, struct operand *o)
{
    int ea = o->o_mode & OM_EA;

    emitword(w | ea);
    if (ea != 0x3C) {
        emitea(ea, o);
        return;
    }
    if ((w & 0x1000) && !(w & 0x100))
        emitwordop(o, 0);
    else
        emitlongop(o, 0);
}

/*
 * emitop_d - 0x002AEE.  The ordinary 68000 size field, bits 7-6.  [V]
 * A BYTE immediate still occupies a whole word, which is why the test
 * is `== 0x80` rather than a three-way.
 */
void
emitop_d(int w, struct operand *o)
{
    int ea = o->o_mode & OM_EA;

    emitword(w | ea);
    if (ea != 0x3C) {
        emitea(ea, o);
        return;
    }
    if ((w & 0xC0) == 0x80)
        emitlongop(o, 0);
    else
        emitwordop(o, 0);
}

/*
 * emitop_imm - 0x002B54.  The ADDI/ANDI shape: opcode word carrying
 * the DESTINATION's ea, then the immediate, then the destination's
 * extension words.  Note the order - immediate first, ea extension
 * second - which is the 68000's rule and is easy to get backwards.
 * [V]
 */
void
emitop_imm(int w, struct operand *oi, struct operand *oe)
{
    int ea = oe->o_mode & OM_EA;

    emitword(w | ea);
    if ((w & 0xC0) == 0x80)
        emitlongop(oi, 0);
    else
        emitwordop(oi, 0);
    emitea(ea, oe);
}

/*
 * emitop_move - 0x002BB8.  MOVE is the only instruction with two
 * encoded effective addresses, and the destination's fields are
 * SPLIT: register into bits 11-9, mode into bits 8-6.  cc2 gets there
 * with two shifts of the same 6-bit ea, `(d & 7) << 9` and
 * `(d & 0x38) << 3`, which is exactly mode<<6.                    [V]
 *
 * The one special case is `move.l #imm,ea`: w == 0x2000 and the source
 * is immediate, and only then is the immediate a long.  Everything
 * else immediate is a word - correct, because move.w and move.b both
 * carry a single extension word.
 */
void
emitop_move(int w, struct operand *os, struct operand *od)
{
    int islong = (w == 0x2000 && (os->o_mode & OM_EA) == 0x3C);
    int seas = os->o_mode & OM_EA;
    int deas = od->o_mode & OM_EA;

    w |= seas;
    w |= (deas & 7) << 9;
    w |= (deas & 0x38) << 3;
    emitword(w);

    if (islong)
        emitlongop(os, 0);
    else if (seas == 0x3C)
        emitwordop(os, 0);
    else
        emitea(seas, os);

    emitea(deas, od);
}

/*
 * emitop_bit - 0x002C6A.  Opcode word, then ONE WORD of immediate,
 * then the ea's extension.  Used by the static bit instructions
 * (bchg #n,ea) and, with a null second operand, by class 18 for
 * `divs #imm,Dn`.  The null test appears twice, once before the word
 * and once after, so passing 0 really does mean "the word is already
 * complete and there is no ea to extend".                         [V]
 */
void
emitop_bit(int w, struct operand *oi, struct operand *oe)
{
    if (oe)
        w |= oe->o_mode & OM_EA;
    emitword(w);
    emitwordop(oi, 0);
    if (oe)
        emitea(oe->o_mode & OM_EA, oe);
}

/* ------------------------------------------------------------------ *
 *  FINDING E1: the n_op + 0x23 question is RESOLVED.             [V]
 *
 *  THREE INDEPENDENT DERIVATIONS AGREE.  The concurrent work on the
 *  other two ranges reached the same answer and wrote it up as
 *  cc2-tables.md LOW-3 (from putrecord and revcc) and section 32 (from
 *  the epilogue emitter's 0x87/0x88 pair).  This one comes from the
 *  encoder and from finish()'s 0x85/0x86 pair.  Nothing below is a
 *  restatement of theirs; the overlap is stated so a reader knows the
 *  three are not one claim copied twice.
 *
 *  cc2-tables.md's last open item and the OPEN QUESTION note beside
 *  putrecord() ask what `n_op + 0x23` means, given that it lands past
 *  optab's last entry.  Both halves of the answer are now in hand, and
 *  the second half is a surprise.
 *
 *  (a) THE OFFSET IS EXACT AND THE TABLE THAT DEFINES IT IS cc3's.
 *      opcode-space.md lists cc3's itab indices 122..132 as
 *          beq.s bge.s bgt.s bhi.s bhs.s ble.s blo.s bls.s blt.s
 *          bne.s bra.s
 *      and cc2's branch block is 0x57..0x61 = beq bge bgt bhi bcc ble
 *      bcs bls blt bne bra - the same eleven, in the same order
 *      (bcc == bhs, bcs == blo).  0x7A - 0x57 = 0x23 and
 *      0x84 - 0x61 = 0x23.  So op+0x23 IS the .s form of the same
 *      condition, in cc3's numbering.  The "natural reading" the
 *      earlier note offered is right.
 *
 *  (b) THE DUMP STREAM IS cc3's INPUT VOCABULARY, and that is not an
 *      inference from the branch offset alone - the function prologue
 *      emitter proves it independently.  finish() (0x002E90) writes,
 *      in dump mode:
 *
 *          putinsn2(0x85, a6,      #-framesize)     0x002EBE
 *          putinsn1(0x54, 0x80(a7))                 0x002EE0
 *          putinsn2(0x86, #mask,   (a7))            0x002F02
 *
 *      0x85 = 133, 0x86 = 134, and cc3's itab names 133 `link` and
 *      134 `movem.l`.  In the NON-dump path the same routine emits
 *      the literal words 0x4E56 (link a6,#d), 0x4A6F (tst.w d(a7))
 *      and 0x48D7 (movem.l list,(a7)) with the same operands.  Two
 *      opcodes above 0x79 that only cc3's table names, carrying
 *      exactly the operands their cc3 mnemonic wants.  There is no
 *      other reading.
 *
 *      So `cc2 -V<dump> | cc3` is a real pipeline: the dump variant
 *      re-serialises the OPTIMISED, RELAXED instruction list in the
 *      vocabulary cc3 consumes, and cc3 prints it as assembly.  That
 *      is what the dump mode is FOR, and it explains why cc3 needs
 *      the fifteen opcodes cc2 does not have: eleven .s branches that
 *      only exist after cc2 has relaxed, and link/movem.l/rts/unlk
 *      that only exist after cc2 has expanded the frame record.
 *      opcode-space.md guessed at "cc2 does not need a name for
 *      something it decides itself"; the direction of the pipe is now
 *      read out of the code.
 *
 *  (c) AND THE LONG-BRANCH ARM OF putrecord() IS A BUG.  With (a)
 *      settled, putrecord's width-2 arm
 *
 *          if (op != OP_BRA) putinsn1(op + 0x23, 0x4039, lab);
 *          putinsn1(0x62, 0x4039, n->n_attr);      /_ jmp _/
 *
 *      writes `bcc.s lab ; jmp target` with the SAME condition, where
 *      the reversed one is required.  encode() (0x002072) reverses it
 *      by `insword ^ 0x100` - flipping bit 8 of the 68000 word, the
 *      arithmetic the earlier note predicted encode() would have to
 *      use - and putrecord does nothing equivalent.  Re-read at
 *      0x000704..0x000718 for this pass: there is no revcc() call, no
 *      eori and no second table lookup on that path.  The dump
 *      listing of an out-of-range conditional branch is therefore
 *      wrong, inverted.  It is a LISTING bug only: the dump mode
 *      produces no object file, and the real encoder is correct.
 *
 *  (d) ONE MORE COLLISION, worth recording because it is the same
 *      mistake in a different place.  bsr is opcode 0x63 and has
 *      TF_LABEL set, so readinsn() makes it an NT_JUMP and putrecord
 *      would write 0x63 + 0x23 = 0x86 for a short one - which is
 *      `movem.l`, not `bsr.s`.  cc3's extension has no bsr.s at all.
 *      [V] for the arithmetic and for cc3's table; [S] for the
 *      consequence, since nothing here shows that cc1 ever emits a
 *      bsr that the relaxer leaves at width 0.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  FINDING E2: the long-branch arm emits an uninitialised
 *  displacement.                                                  [V]
 *
 *  The synthesised operand at -0x2C(a6) is a 10-byte struct operand
 *  shared by the type-9 and type-11 arms.  The type-9 arm sets all
 *  three fields (0x00213A mode, 0x002140 sym, 0x002146 `clr.l
 *  -$26(a6)` = disp).  The type-11 arm sets only two (0x002084,
 *  0x00208A) and falls into the shared tail at 0x00209C without
 *  clearing the displacement.  emitlongop() (0x002DB8) reads o+0x06
 *  unconditionally and hands it to putlongrel(), and assemble() adds
 *  the symbol's value to it - so the `jmp` of an out-of-range branch
 *  is patched to (garbage + label).
 *
 *  What the garbage IS is [S], not [V]: encode() is always called at
 *  the same stack depth from layout(), and nothing below its frame
 *  reaches a6-0x26, so the slot holds whatever the PREVIOUS encode()
 *  call left - which is 0 if any lptr node has been encoded since the
 *  frame was last disturbed, and undefined otherwise.
 *
 *  Stated rather than resolved: this looks like a real bug in cc2's
 *  span-dependent-branch expansion, it can only fire on a branch that
 *  relax() widened all the way to width 2 (out of range by more than
 *  32K, or cross-segment), and nothing in this tree can test it.  The
 *  four missing bytes are `clr.l -$26(a6)` and they are present eight
 *  instructions earlier on the neighbouring path, which is what makes
 *  a compiler-scheduling explanation implausible.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------ *
 *  FINDING E3: no disagreement with the tag-12 operand format, and
 *  one thing the encoder ADDS to it.                              [V]
 *
 *  cc1's writer side has `flags & 0x3F` as the 68000 mode/register
 *  field, edited by addrmode() with |0x10, |0x28, +8 and +0x10.
 *  encode() reads it the same way at fifteen sites, always as
 *  `mode & 0x3F` indexing eatab[] or being ORed straight into the
 *  instruction word.  No masking, no remapping, no special cases.
 *  The two readers agree completely.
 *
 *  The one thing to add is that cc2 EDITS the opcode, never the mode.
 *  cc1 chooses the addressing mode and cc2 chooses the instruction:
 *  cc1 may write `add #4,a5` with mode 0x3C and 0x0D and cc2 turns it
 *  into `addq.w #4,a5` by walking 0 -> 3 -> 9.  Neither pass ever
 *  revises the other's half.  That is a clean division and it is why
 *  the record format needs no size or form field.
 * ------------------------------------------------------------------ */

/*
 * putlongrel2 is NOT a function in the binary.  It is the two-argument
 * call that finish() makes to 0x00370C, which is the three-argument
 * putlongrel() defined above.  Declared separately so that this file
 * still compiles while recording the mismatch exactly; see FINDING E4.
 */
void putlongrel2(struct operand *o, int pcrel);         /* 0x00370C */

/* ------------------------------------------------------------------ *
 *  CORRECTION 10: putinsn1 and putinsn2 are genuinely variadic   [V]
 *
 *  The third pass declared them putinsn1(op, mode, arg) and
 *  putinsn2(op, mode, arg, mode2, arg2) and noted in a comment that
 *  they are "really variadic".  finish()'s four calls settle it: they
 *  push a FLAT OPERAND IMAGE whose length depends on the mode word, so
 *  the argument count varies with the operand.  putinsn2 at 0x002EBE
 *  pushes four words (op, 0x000E, 0x103C, -framesize) - an operand with
 *  no payload followed by one with a 16-bit payload - and at 0x002F02
 *  four words in the other arrangement.  Declared here under -v names
 *  so the existing three- and five-argument declarations above are not
 *  disturbed; the addresses are the same functions.
 * ------------------------------------------------------------------ */
void putinsn1v(int op, ...);                            /* 0x00477A */
void putinsn2v(int op, ...);                            /* 0x0047A6 */

/* ==================================================================== *
 *  finish - 0x002E90, 564 bytes.  MISNAMED: it is the FUNCTION
 *  PROLOGUE emitter, and it runs BEFORE layout().                  [V]
 *
 *  TARGET CLOSED.  The name is kept because generate() already calls
 *  it that; prolog() is what it does.  The scheduler order is
 *  readbody, setup, the peephole fixpoint, THIS, layout, epilogue -
 *  so the prologue's bytes go into the item stream ahead of the body's
 *  and the location counter is right when layout() starts.
 *
 *  It emits three things, each in two flavours - raw instruction words
 *  through putword() for a real object, or records through
 *  putinsn1/putinsn2 for the dump.  The two flavours agree word for
 *  word, which is what proves the dump vocabulary is cc3's (FINDING
 *  E1b):
 *
 *      link  a6,#-framesize        0x4E56 / opcode 133
 *      tst.w 128(a7)               0x4A6F / opcode 0x54 = tst
 *                                  only when vflags4 & 0x01
 *      movem.l mask,(a7)           0x48D7 / opcode 134
 *                                  only when framemask != 0
 *
 *  The stack probe is the interesting one: `tst.w 128(a7)` touches a
 *  word 128 bytes below the new frame, which on a machine with a
 *  guard page is a stack-overflow check and on an ST is a no-op that
 *  costs four bytes.  It is off unless variant digit 8-9 has bit 1.
 *
 *  MOVEM.L to (A7), not -(A7): readframe() (0x0005FE) already added 4
 *  to the frame size for every bit of the 0x3CFC mask, so the link
 *  reserved the save area and the registers are stored into it.  The
 *  two halves of that arrangement are in different functions and this
 *  is where they meet.
 *
 *  The last third of the function, gated by vflags1 & 0x80, is a
 *  PROFILING HOOK that nothing else in the binary mentions:
 *
 *      switch to segment 5 (bss)
 *      L = a fresh local label, defined here
 *      reserve 12 bytes                  space(12), 0x00317C
 *      switch back to segment 0
 *      movea.l #L,a0                     0x207C + a relocated long
 *      jsr     lcount                    0x4EB9 + a relocated long
 *
 *  So every function compiled with that variant bit gets a 12-byte
 *  counter block in bss and a call to an external `lcount` with the
 *  block's address in a0.  "lcount" appears TWICE in DATA (0x0077F2
 *  and 0x0077F9) because the dump path passes it by name to
 *  wrflatop() and the real path passes it to glookup(); the glookup
 *  result is cached in the static at DATA 0x0077EA.  No such symbol
 *  exists in the shipped libraries examined in this tree, so this is
 *  most likely Mark Williams' own profiling build - the same kind of
 *  survival as the 8086 item emitters.                            [S]
 * ==================================================================== */
void
finish(void)
{
    struct operand op;
    int lab;

    if (vflags1 & F_ONEPASS) {                  /* the dump flavour    */
        putinsn2v(133, 0x000E, 0x103C, -framesize);  /* link a6,#-n */
        if (vflags4 & 0x01)
            putinsn1v(0x54, 0x102F, 0x80);          /* tst.w 128(a7) */
        if (framemask)
            putinsn2v(134, 0x103C, framemask, 0x0017);
                                                /* movem.l mask,(a7) */

        if (vflags1 & 0x80) {                   /* the profiling hook  */
            setsegment(5);
            tempbyte(2);                        /* define a label      */
            lab = newlabel();
            tempword(lab);
            space(12);
            setsegment(0);
            putinsn2v(0x29, 0x403C, lab, 0x0008);   /* movea.l #L,a0 */
            putinsn1v(100, 0x8039, "lcount");       /* jsr lcount     */
        }
        return;
    }

    putword(0x4E56);                            /* link a6,#d16        */
    putword(-framesize);
    if (vflags4 & 0x01) {
        putword(0x4A6F);                        /* tst.w d16(a7)       */
        putword(0x80);
    }
    if (framemask) {
        putword(0x48D7);                        /* movem.l list,(a7)   */
        putword(framemask);
    }

    if (vflags1 & 0x80) {                       /* the profiling hook  */
        struct sym *s;

        if (lcountsym == 0) {
            lcountsym = glookup("lcount", 0);
            lcountop.o_mode = 0x8039;           /* OM_SYMBOL | abs.l   */
            lcountop.o_sym  = lcountsym;
        }
        setsegment(5);                          /* bss                 */
        s = llookup(newlabel(), 1);
        s->s_seg   = segnum;
        s->s_value = loc;
        space(12);                              /* the counter block   */
        setsegment(0);

        putword(0x207C);                        /* movea.l #L,a0       */
        op.o_mode = 0x4039;                     /* OM_LABEL | abs.l    */
        op.o_sym  = s;
        putlongrel2(&op, 0);                    /* see FINDING E4      */

        putword(0x4EB9);                        /* jsr abs.l           */
        putlongrel2(&lcountop, 0);              /* see FINDING E4      */
    }
}

/* ------------------------------------------------------------------ *
 *  FINDING E4: finish()'s two profiling calls pass the wrong
 *  arguments.                                                     [V]
 *
 *  0x00370C is putlongrel(struct sym *s, long v, int pcrel) - ten
 *  bytes of arguments, read at $8(a6), $c(a6) and $10(a6), and every
 *  other caller (emitlongop, 0x002DDE) pushes exactly ten.  The two
 *  calls in the profiling arm push SIX:
 *
 *      003090  clr.w   -(a7)            the pcrel word
 *      003092  pea.l   -$a(a6)          the address of a struct operand
 *      003096  jsr     $370c.l
 *      00309C  addq.l  #$6, a7
 *
 *      0030AA  clr.w   -(a7)
 *      0030AC  move.l  #$7f42, -(a7)    the static operand at BSS 0x7F42
 *      0030B2  jsr     $370c.l
 *      0030B8  addq.l  #$6, a7
 *
 *  That is emitlongop()'s signature (struct operand *, int), not
 *  putlongrel()'s.  Under K&R C with no prototypes it compiles
 *  silently.  The consequences, in order of severity:
 *
 *    - the symbol pointer written into the item stream is the ADDRESS
 *      OF A STACK FRAME (or of the BSS operand), not a struct sym *,
 *      so assemble() dereferences it as one;
 *    - the value long is read from four bytes that are the pcrel word
 *      followed by two bytes of finish()'s own saved d7;
 *    - the pcrel flag is read from two more bytes of saved d7.
 *
 *  Both calls are inside the `vflags1 & 0x80` arm, an undocumented
 *  variant bit with no other reader, so this code has almost certainly
 *  never run in a shipped build.  The dump flavour of the same three
 *  instructions (0x002F32..0x002F84) is correct.
 *
 *  This is [V] for the byte counts and the callee's argument reads,
 *  and [S] for "it is a bug" - the alternative, that some other
 *  0x00370C existed when this was written, cannot be tested from here
 *  but would have to explain why emitlongop() calls the same address
 *  with ten bytes in the same binary.
 * ------------------------------------------------------------------ */

/* ==================================================================== *
 *  What is left in 0x001200-0x003000 after this pass
 *
 *  Nothing.  All 34 funcmap call targets in the range have real
 *  bodies, and the two uncalled functions (0x001AF6 newinsn, 0x002D10
 *  emitlong) were already recorded and already have bodies.  The stale entries in the third pass's closing
 *  list are corrected here rather than deleted:
 *
 *    0x001E2E  2692  encode()          DONE above
 *    0x002E90   564  finish()          DONE above - it is the function
 *                                      PROLOGUE emitter, not epilogue
 *    0x0018EA   154  prologue()        DONE above - it is the body
 *                                      READER, and emits nothing
 *    0x002BB8   178  emitop_move()     DONE above
 *    0x002A82   108  emitop_a()        DONE above
 *    0x002AEE   102  emitop_d()        DONE above
 *    0x002B54   100  emitop_imm()      DONE above
 *    0x002C6A    86  emitop_bit()      DONE above
 *    0x002A48    58  emitop1()         DONE above
 *
 *  Out of range and still open, listed only so the next reader is not
 *  misled: 0x0030C4 (184, the epilogue emitter), 0x0037E2 (220, the
 *  non-dump debug-record reader), 0x000804 (256, scheduler setup 3).
 * ==================================================================== */
