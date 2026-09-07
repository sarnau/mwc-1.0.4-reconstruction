/*
 * cc1.c - reconstructed source for CC1.PRG
 *
 *      Mark Williams C for the Atari ST, Version 1.0.4
 *      Copyright 1984-1986, Mark Williams Co., Chicago.
 *
 * NOT the original source.  Reconstructed by disassembling CC1.PRG (57052
 * bytes, disk 1 of the 1.0.4 release).  The GEMDOS symbol table is empty
 * (symlen 0), so every identifier and comment here is ours.
 *
 * Build stamp surviving in DATA at 0x00A68A:
 *      /usr/src/c/m68000/st/n1/cc1   1986/6/19 22:55
 * (stored as "#:-);-)8-)" + path + "/1986/6/19/22/55" + "#(-8(-;(-:")
 *
 * Segments:  TEXT 0x000000-0x00A074   41,076 bytes   12,476 instructions
 *            DATA 0x00A074-0x00D554   13,536 bytes
 *            BSS  0x00D554-0x00D8B0      860 bytes
 *            2412 relocation bytes, no symbols.
 *            206 call targets in funcmap.txt (+ the crt0 at 0x000000).
 *
 * Confidence markers, per claim:
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, code paraphrased
 *      [I] identified from strings/call graph, body NOT transcribed
 *
 * ------------------------------------------------------------------
 * WHAT cc1 IS
 * ------------------------------------------------------------------
 *
 * cc1 is not "the optimiser".  It is the **instruction selector**.
 *
 * It reads cc0's record stream (tags -1..27), and for the six
 * expression-bearing tags it walks the expression tree, normalises it,
 * folds constants, allocates registers out of a 17-entry register table,
 * matches subtrees against a table of patterns, and runs a byte-code
 * "macro" program per matched pattern that *writes 68000 instructions*
 * into its output as tag-12 records:
 *
 *      putbyte(12); putbyte(opcode); <operand> [<operand>]
 *
 * cc2 then peephole-optimises and assembles those; cc3 prints them.
 * That is why cc2's diagnostics are about jumps and spans and cc1's are
 * about trees ("expression too complex", "no match, op=%d", "bad macro
 * %d", "node will not fix", "unpoolable tree").
 *
 * Everything structural (framing, the record loop, all 29 tag handlers,
 * the I/O layer, node layout, the type/register/comparison tables, the
 * diagnostic path, the variant decode) is [V] here.  The three big
 * engines - the tree normaliser's arms, the pattern matcher and the
 * macro interpreter - are [I]: declarations with addresses.  See
 * cc1-tables.md, section "What is not reconstructed".
 *
 * Addresses in comments refer to CC1/text2.asm (TEXT based at 0).
 */

#include <stdio.h>

/* ================================================================== *
 *  1.  VARIANT FLAGS                                             [V]
 *
 *  setvariant() (0x0079F0) decodes argv[1] exactly as cc2 and cc3 do:
 *  argv[1] is a HEX STRING; each character is one hex digit, each PAIR
 *  fills one byte, high nibble first, OR-ed in (never cleared), six
 *  bytes maximum.  Parsing stops at the first NUL or non-hex-digit,
 *  leaving the remaining bytes zero.  Only UPPER-case A-F are accepted
 *  ('a' fails the `- '0' - 7 < 16` test at 0x007A2E).
 *
 *  The flag base for cc1 is BSS 0x0000D65E:
 *
 *      argv[1] chars  0-1  -> 0xD65E
 *      argv[1] chars  2-3  -> 0xD65F
 *      argv[1] chars  4-5  -> 0xD660
 *      argv[1] chars  6-7  -> 0xD661
 *      argv[1] chars  8-9  -> 0xD662
 *      argv[1] chars 10-11 -> 0xD663
 *
 *  cc1 tests these bytes at exactly THREE places in the whole binary
 *  (a full grep of text2.asm for $d65e..$d663 finds one write site and
 *  three read sites), so the map below is complete, not a sample:
 *
 *   byte    bit   chars  effect                                site
 *   ------  ----  -----  ------------------------------------  --------
 *   0xD65F  0x40   2-3   SUPPRESS EVERY DIAGNOSTIC.  The one   0x007884
 *                        message printer returns immediately,
 *                        so warnings, errors and fatals all
 *                        print nothing (fatal still exit(2)s).
 *   0xD661  0x01   6-7   "ALIEN" CALLING CONVENTION.  A call   0x0064DE
 *                        whose callee leaf is op 6 with        0x007010
 *                        segment 8 ("alien" in cc3's
 *                        segname[]) is emitted with machine
 *                        opcode 0x74 instead of the normal
 *                        call, and the argument area is
 *                        removed with opcode 0x1F/0x21/0x23
 *                        instead of by the caller.  This is
 *                        the driver's -VALIEN switch.
 *
 *  0xD65E, 0xD660, 0xD662, 0xD663 are written by setvariant and never
 *  read - cc1 has no other variant-controlled behaviour.  In
 *  particular cc1 has NO switch that disables an optimisation, and no
 *  dump mode: unlike cc2 (0x04 -> stats, 0x04 -> skip tail merging) and
 *  cc3 (0x02 -> dump the record stream), cc1's behaviour is fixed.
 *  If the driver's default variant is the same string cc3 gets
 *  ("D23402000000"), then for cc1 that is 0xD65F = 0x34 (0x40 clear,
 *  diagnostics on) and 0xD661 = 0x00 (alien off).                  [V]
 * ================================================================== */

#define VF_QUIET   0x40         /* vflags[1] - suppress all diagnostics */
#define VF_ALIEN   0x01         /* vflags[3] - alien calling convention */

unsigned char vflags[6];        /* 0x0000D65E */

/* ================================================================== *
 *  2.  GLOBAL STATE                                              [V]
 * ================================================================== */

FILE  *infp;                    /* 0x0000D554  cc0's output, "rb"       */
FILE  *outfp;                   /* 0x0000D558  cc2/cc3's input, "wb"    */
char   srcfile[64];             /* 0x0000D55C  tag 1, for diagnostics   */
char   modname[64];             /* 0x0000D59C  tag 24, forwarded        */
short  lineno;                  /* 0x0000D5DC  tag 13, NOT forwarded    */
char   symname[128];            /* 0x0000D5DE  tags 4/5/25 name buffer  */

short  curseg = -1;             /* 0x0000D292  set to -1 in main        */
short  errcount;                /* 0x0000D2AA                           */
char  *progname;                /* 0x0000D2AC  = "cc1"                  */
short  labelcount = 10000;      /* 0x0000D7F0  set to 10000 in main     */

short  swdepth;                 /* 0x0000D764  switch nesting, max 10   */
short  swstack[10];             /* 0x0000D766                           */
struct swcase { short value; short label; };
struct swcase *cases;           /* 0x0000D77A  malloc'd per switch body */

/* frame / register bookkeeping, all words */
short  framesize;               /* 0x0000D7DE  from the tag 10 record   */
short  maxframe;                /* 0x0000D7E0  running max, emitted     */
short  usedregs;               /* 0x0000D7E4  mask from the tag 10 rec  */
short  savedregs;               /* 0x0000D782  accumulated save mask    */
short  stackdepth;              /* 0x0000D7E2  argument-push depth      */
short  busymask;                /* 0x0000D77E  registers in use         */
short  busymask2;               /* 0x0000D780                           */

/* the expression-node arena, see newnode() */
char  *nodebase;                /* 0x0000D7DA  malloc(9100) once        */
char  *nodeptr;                 /* 0x0000D7D6  bump pointer             */

/* the "hoisted subtree" list used by trymatch(), 20 entries [V] */
short  nstores;                 /* 0x0000D784, bound 20 at 0x0038CC     */
struct node *stores[20];        /* 0x0000D786 .. 0x0000D7D6 = 80 bytes  */

/* gidpool()'s intern table, 64 buckets [V] */
struct gid { struct gid *next; char name[1]; };
struct gid *gidhash[64];        /* 0x0000D664 .. 0x0000D764 = 256 bytes */

/* ================================================================== *
 *  3.  THE EXPRESSION NODE                                       [V]
 *
 *  26 bytes (0x1A), from newnode() at 0x001DE6 which bumps nodeptr by
 *  0x1A and zeroes 0x1A bytes.  Field offsets are as used across
 *  0x000978, 0x001D46, 0x006CD8, 0x006F68, 0x007002.
 * ================================================================== */

struct node {
    short         n_op;         /* +0x00  0..0x13 leaf, 0x14..0x4B oper */
    unsigned char n_type;       /* +0x02  sizecode 0..13, see typeinfo  */
    unsigned char n_cost;       /* +0x03  complexity; commute() compares */
    struct pat   *n_patp;       /* +0x04  matched pattern, 0 until match */
    short         n_val;        /* +0x08  width / field / constant       */
    long          n_mode;       /* +0x0A  addressing-mode flag set       */
    unsigned char n_reg1;       /* +0x0E  register, init 17 ("None")     */
    unsigned char n_reg2;       /* +0x0F  register, init 17 ("None")     */
    short         n_flags;      /* +0x10  OR-ed into savedregs           */
    struct node  *n_left;       /* +0x12  also the constant slot         */
    struct node  *n_right;      /* +0x16  n_seg overlays +0x14           */
};
/* leaf op 6 uses the word at +0x14 as a SEGMENT code (8 == "alien"). */

/*
 * Node op numbering - the single most useful cross-pass fact here.  [V]
 *
 *      n_op < 0x14           leaf kinds (0..0x13)
 *      n_op >= 0x14          operators, and  n_op - 0x14  is exactly
 *                            the index into cc3's opname[48].
 *
 * Proved three ways: the 56-entry dispatch at 0x000A72 indexes
 * (n_op - 0x14) with bound 55; the arms group precisely as the operator
 * semantics require (+,-,&,|,^,<<,>> share one arm; / and % share
 * another; all ten comparisons share a third); and the commute table at
 * 0x00A4CE marks exactly {+, *, &, |, ^, and the ten comparisons} as
 * commutable.  So:
 */
#define O_ADD    0x14   /* opname  0  "+"    */
#define O_SUB    0x15   /* opname  1  "-"    */
#define O_MUL    0x16   /* opname  2  "*"    */
#define O_DIV    0x17   /* opname  3  "/"    */
#define O_REM    0x18   /* opname  4  "%"    */
#define O_AND    0x19   /* opname  5  "&"    */
#define O_OR     0x1A   /* opname  6  "|"    */
#define O_XOR    0x1B   /* opname  7  "^"    */
#define O_LSH    0x1C   /* opname  8  "<<"   */
#define O_RSH    0x1D   /* opname  9  ">>"   */
#define O_ADDA   0x1E   /* opname 10  "+="   */
#define O_SUBA   0x1F   /* opname 11  "-="   */
#define O_EQ     0x28   /* opname 20  "=="   */
#define O_NE     0x29   /* opname 21  "!="   */
#define O_GT     0x2A   /* opname 22  ">"    */
#define O_GE     0x2B   /* opname 23  ">="   */
#define O_LE     0x2C   /* opname 24  "<="   */
#define O_LT     0x2D   /* opname 25  "<"    */
#define O_UGT    0x2E   /* opname 26  "+>"   */
#define O_UGE    0x2F   /* opname 27  "+>="  */
#define O_ULE    0x30   /* opname 28  "+<="  */
#define O_ULT    0x31   /* opname 29  "+<"   */
#define O_IND    0x32   /* opname 30  "*@"   unary indirection */
#define O_ADDR   0x33   /* opname 31  "&@"   address-of        */
#define O_NEG    0x34   /* opname 32  "-@"                     */
#define O_COMPL  0x35   /* opname 33  "~@"                     */
#define O_NOT    0x36   /* opname 34  "!@"                     */
#define O_QUEST  0x37   /* opname 35  "?"                      */
#define O_COLON  0x38   /* opname 36  ":"                      */
#define O_PREINC 0x39   /* opname 37  "++@"                    */
#define O_PREDEC 0x3A   /* opname 38  "--@"                    */
#define O_POSTINC 0x3B  /* opname 39  "@++"                    */
#define O_POSTDEC 0x3C  /* opname 40  "@--"                    */
#define O_COMMA  0x3D   /* opname 41  ","                      */
#define O_CALL   0x3E   /* opname 42  "Call"                   */
#define O_ANDAND 0x3F   /* opname 43  "&&"                     */
#define O_OROR   0x40   /* opname 44  "||"                     */
#define O_CAST   0x41   /* opname 45  "Cast"       explicit    */
#define O_CONV   0x42   /* opname 46  "Conversion" implicit    */
#define O_FIELD  0x43   /* opname 47  "Field"      unary       */
/* 0x44..0x4B exist in the dispatch table but have no opname entry;
 * only 0x45 (index 49) and 0x4B (index 55) have distinct handlers.  */

/* leaf ops actually built by cc1 itself: */
#define L_ICON   1      /* short constant, value in the word at +0x12 */
#define L_LCON   2      /* long  constant, value in the long at +0x12 */
/* leaf op 6 = a named external/static symbol; +0x14 is its segment.  */

/* "goal" codes - the second argument to simpl()/gen().  Read off from
 * translate()'s call sites and from typeinfo[].t_goal:
 *      0  void / for effect only
 *      2  rvalue in any register
 *      4  lvalue (address of)
 *      5  operand, addressable
 *      6  return value             (translate tag 14)
 *      7  switch selector          (translate tag 16)
 *      8  double / fpac
 *      9  condition for a branch   (translate tags 21, 22)
 * "reg" codes are cc3's regname[] indices: 15 = d0, 16 = fpac,
 *      17 = "None", 18 = "Anyr".                                  [S] */

/* ================================================================== *
 *  4.  FORWARD DECLARATIONS
 *
 *  The static tables are declared here and decoded in cc1-tables.md;
 *  their C initialisers are not repeated in this file.
 * ================================================================== */

struct typeinfo {               /* DATA 0x00D1C8, 10 bytes x 14   [V] */
    unsigned char t_reg;        /* +0 return register (regname[])     */
    unsigned char t_goal;       /* +1 return goal                     */
    unsigned char t_pushsize;   /* +2 size when pushed as an argument */
    unsigned char t_size;       /* +3 natural size in bytes           */
    short         t_bit;        /* +4 1 << typecode                   */
    short         t_rclass;     /* +6 register-class mask             */
    short         t_pad;        /* +8 always zero                     */
};
struct reg {                    /* DATA 0x00D000, 12 bytes x 17   [V] */
    short         r_hold1;      /* +0 types this register may hold, A */
    short         r_hold2;      /* +2 types this register may hold, B */
    short         r_class;      /* +4 1 = address, 2 = data/fpac      */
    short         r_mask;       /* +6 0xFFFF, except fpac's 0xFF0F    */
    unsigned char r_hw;         /* +8 hardware register number        */
    unsigned char r_pad;        /* +9                                 */
    short         r_conflict;   /* +A allocation bit(s)               */
};
/*
 * struct pat - the matcher's pattern record, 14 bytes.
 *
 * CORRECTION, recorded rather than overwritten: this was a placeholder
 * (`char pat_pad[14]`) and pattern-table.md gave a partial and partly
 * wrong field list.  All fourteen bytes are now read instruction by
 * instruction out of matchtree() at 0x003D68-0x0046AE; see the
 * INSTRUCTION SELECTOR section (0x002AD8-0x004E14)
 * and cc1-tables.md.                                              [V]
 */
struct pat {
    unsigned char p_goal;       /* +0 goalmask class, 1..36 -> goalclass[]  */
    unsigned char p_type;       /* +1 type class of the NODE,  0 or 1..36   */
    unsigned char p_reg;        /* +2 result register code -> n_reg1        */
    unsigned char p_lreg;       /* +3 register the LEFT operand must be in  */
    unsigned char p_rreg;       /* +4 register the RIGHT operand must be in */
    unsigned char p_reg2;       /* +5 second result register -> n_reg2      */
    unsigned char p_lmode;      /* +6 mode class of the LEFT child          */
    unsigned char p_ltype;      /* +7 type class of the LEFT child          */
    unsigned char p_rmode;      /* +8 mode class of the RIGHT child         */
    unsigned char p_rtype;      /* +9 type class of the RIGHT child         */
    unsigned char *p_macro;     /* +A the macro byte-code program           */
};

extern struct typeinfo  typeinfo[14];   /* DATA 0x00D1C8 */
extern struct reg       regtab[17];     /* DATA 0x00D000 */
extern unsigned char    typeflags[14];  /* DATA 0x00D268 */
extern unsigned char    swapcmp[10];    /* DATA 0x00D254 */
extern unsigned char    negcmp[10];     /* DATA 0x00D25E */
extern unsigned char    opcodetab[56][3];/* DATA 0x00D120: node op ->
                                         * machine opcode, col 0 signed,
                                         * col 1 unsigned, col 2 unused */
extern char            *opsuffix[5];    /* DATA 0x00B128: add sub mul
                                         * div rem                    */
extern unsigned char    typeletter[14]; /* DATA 0x00B11A "iuiulvfdbiippp" */
extern char            *rtname[6];      /* DATA 0x00CF42: lrmul vrmul
                                         * lrdiv vrdiv lrrem vrrem    */
short  lastsym;                         /* BSS  0x0000D7EE            */

int   casecmp(short *a, short *b);             /* 0x0005F4  [V] */
void  prepass(struct node *p);                 /* 0x004A8E  [I] */
void  pass1(struct node *p);                   /* 0x006CD8 = commute */
void  pass2(struct node *p);                   /* 0x00118A  [I] */
struct node *pass0(struct node *p);            /* 0x001298  [I] */
struct node *rescan(struct node *p, short goal,
                    struct node *parent);      /* 0x00198E  [I] */
void  miniprintf(char *fmt, void *args);       /* 0x0078F0  [S] */
void  getn(char *p, int n);
void  putn(char *p, int n);

void  usage(void);                            /* 0x000204  [V] */
void  translate(void);                         /* 0x00022C  [V] */
void  outlabel(short lab);                     /* 0x000608  [V] */
struct gid *gidpool(char *name);               /* 0x000628  [V] */
void  gen(struct node *p, short goal,
          short sense, short lab);             /* 0x0006DE  [V] */
void  nomatch(struct node *p);                 /* 0x0007BA  [V] */
int   trymatch(struct node **pp, short goal,
               short reg);                     /* 0x0007D6  [V] */
struct node *simplify(struct node *p, short goal);/* 0x000918  [V] */
struct node *simpl(struct node *p, short goal,
                   struct node *parent);       /* 0x000978  [I] */
struct node *foldconst(short op, struct node *l,
                       struct node *r);        /* 0x00165E  [S] */
struct node *iconst(short v);                  /* 0x001C84  [V] */
struct node *lconst(long v);                   /* 0x001CB0  [V] */
struct node *mkconst(short type, long lv,
                     short iv);                /* 0x001CDC  [V] */
struct node *copynode(struct node *p);         /* 0x001D14  [V] */
struct node *mknode1(short op, short type,
                     short val);               /* 0x001D46  [V] */
struct node *mknode(short op, struct node *l,
                    short type, short val);    /* 0x001D88  [V] */
struct node *skipconv(struct node *p);         /* 0x001DB8  [V] */
struct node *newnode(void);                    /* 0x001DE6  [V] */
void  initnodes(void);                         /* 0x001E4C  [S] */
void  emit(struct node *p, short goal,
           short reg, short lab);              /* 0x001F92  [I] */
void  macro(struct node *p, short goal, short lab);
                                        /* 0x0022E8  [V] CORRECTION:
                                         * this was declared as
                                         * macro(struct pat *tp).  The
                                         * argument is the NODE, not the
                                         * pattern - macro() reads the
                                         * pattern out of p->n_patp
                                         * itself at 0x0022F4 - and its
                                         * only call site (0x0022D6, in
                                         * emit) passes three arguments,
                                         * eight bytes.  See section 22. */
int   match(struct node *p, short goal,
            short reg);                        /* 0x002F40  [I] */
int   pickreg(struct node *p, short want,
              short kind);                     /* 0x002E72  [V] */
void  addstore(struct node *p, short f);       /* 0x0038C4  [S] */
struct node *readtree(void);                   /* 0x00470C  [S] */
void  walk(struct node *p, void (*f)());       /* 0x004840  [I] */
void  doprolog(void);                          /* 0x004EB8  [V] */
void  doepilog(void);                          /* 0x004EDE  [V] */
void  doframe(void);                           /* 0x004F16  [V] */
void  emitcond(short op, short sense);         /* 0x004F5A  [V] */
void  emitjump(short lab);                     /* 0x004FE4  [V] */
void  emitbranch(short op, short lab);         /* 0x004FFC  [V] */
void  doswitch(short deflab, short ncase);     /* 0x00502A  [I] */
void  genadr(struct node *p, short c,
             short n, char *ops);              /* 0x0053BA  [V] transcribed
                                                * in section 22.  CORRECTION:
                                                * this was declared
                                                * (p, short, short, long);
                                                * the 4th argument is a
                                                * pointer to the macro
                                                * interpreter's pending
                                                * operand-modifier bytes and
                                                * the 3rd is their count -
                                                * read at 0x005406/0x005490. */
void  badadr(short op);                        /* 0x0059F8  [V] */
void  emit_lab(short op, short lab);           /* 0x005A12  [V] */
void  emit_ww(short op, short w1, short w2);   /* 0x005A4A  [V] */
void  emit_imm(short op, short imm, short w);  /* 0x005A82  [V] */
void  initgen(void);                           /* 0x005AC6  [V] */
void  doabsinit(short count);                  /* 0x005ACE  [I] */
void  doinit(struct node *p, short type);      /* 0x005B06  [I] */
struct node *docall(struct node *p, short goal);/* 0x0064D0 [S] */
void  commute(struct node *p);                 /* 0x006CD8  [V] */
void  swapkids(struct node *p);                /* 0x006DAE  [V] */
int   narrowblk(struct node *p);               /* 0x006DF4  [V] */
struct node *copytree(struct node *p);         /* 0x006E46  [V] */
int   getldown(struct node *p);                /* 0x006EA2  [V] */
int   getrdown(struct node *p);                /* 0x006EE6  [V] */
void  mergetype(struct node *p);               /* 0x006F68  [V] */
void  settypeptr(struct node *p);              /* 0x006FF0  [V] */
void  outcall(struct node *p);                 /* 0x007002  [S] */
void  adjstack(short n);                       /* 0x0071AA  [I] */
int   pushargs(struct node *p, short alien);   /* 0x007232  [I] */
int   getbyte(void);                           /* 0x0074DA  [V] */
void  putbyte(short c);                        /* 0x0074F0  [V] */
void  getbytes(char *p);                       /* 0x007530  [V] */
void  putbytes(char *p);                       /* 0x007554  [V] */
short getword(void);                           /* 0x00757E  [V] */
void  putword(short w);                        /* 0x0075A6  [V] */
long  getdword(void);                          /* 0x0075D6  [V] */
void  putdword(long l);                        /* 0x0075FE  [V] */
short newlabel(void);                          /* 0x00762E  [V] */
short setseg(short seg);                       /* 0x007642  [V] */
void  getstring(char *buf, short max);         /* 0x007680  [V] */
void  putstring(char *s);                      /* 0x0076B2  [V] */
void  tcpy(short kind);                        /* 0x0076DC  [V] */
short copybyte(void);                          /* 0x007798  [V] */
short copyword(void);                          /* 0x0077BE  [V] */
void  error(char *fmt, ...);                   /* 0x0077E4  [V] */
void  warning(char *fmt, ...);                 /* 0x007808  [V] */
void  strict(char *fmt, ...);                  /* 0x00782A  [V] */
void  fatal(char *fmt, ...);                   /* 0x00784C  [V] */
void  report(char *fmt, void *args,
             char *sev, int inmod);             /* 0x00787C  [V] */
void  interr(char *msg);                       /* 0x0079B6  [V] */
void  nospace(void);                           /* 0x0079DA  [V] */
void  setvariant(char *s);                     /* 0x0079F0  [V] */
short *putoperand(short *p);                   /* 0x007AB8  [V] */
void  out1(short op, ...);                     /* 0x007A56  [V] */
void  out2(short op, ...);                     /* 0x007A82  [V] */
/* CORRECTION [V]: out1/out2 do NOT take operand pointers.  0x007A72 is
 * `pea $a(a6)` - they take the operand WORDS INLINE, immediately after
 * the opcode, and hand putoperand() the address of that argument area.
 * Every call site in the binary pushes a variable number of raw words.
 * See section 22. */
char *galloc(short n);                         /* 0x007CCC  [V] libc */

/* ================================================================== *
 *  5.  main - 0x000110, entered from the crt0 at 0x0000F8        [V]
 *
 *  Straight-line: argc check, variant, open, two globals, translate,
 *  exit.  No temp file (that is cc2's trick), no dump mode (that is
 *  cc3's).  Note codelimit/labelcount = 10000: cc1's own labels start
 *  at 10001 and so can never collide with cc0's.
 * ================================================================== */

int
main(int argc, char **argv)
{
    progname = "cc1";                           /* 0x000114 */

    if (argc < 4)
        usage();                                /* 0x000126 -> 0x000204 */

    setvariant(argv[1]);                        /* 0x000134 */

    if ((infp = fopen(argv[2], "rb")) == NULL) {
        fprintf(stderr, "%s: cannot open.", argv[2]);
        exit(1);
    }
    if ((outfp = fopen(argv[3], "wb")) == NULL) {
        fprintf(stderr, "%s: cannot create.", argv[3]);
        exit(1);
        /* NOTE [V]: the binary does NOT branch away here - the exit(1)
         * at 0x0001C4 falls through into the body.  Both open failures
         * exit, so it does not matter, but it is what the code does. */
    }

    labelcount = 10000;                         /* 0x0001CC */
    curseg     = -1;                            /* 0x0001D4 */

    translate();                                /* 0x0001DC */

    if (errcount)                               /* 0x0001E2 */
        exit(1);
    exit(0);
    return 0;
}

/* usage - 0x000204                                               [V] */
void
usage(void)
{
    fprintf(stderr, "Usage: cc1 variant in out");
    exit(1);
}

/* ================================================================== *
 *  6.  THE RECORD LOOP - translate(), 0x00022C                   [V]
 *
 *  One byte tag, dispatched through the 29-entry jump table at DATA
 *  0x00A074 indexed by tag+1 (bound 0x1C at 0x000246), so the tag space
 *  cc1 READS is -1..27 - the same space cc2 reads and a subset of the
 *  -1..29 cc3 reads.  Four slots (tags 0, 9, 12, 26) share the
 *  "bad temporary file opcode %d" arm at 0x0005D8.
 *
 *  Read this table against CC3/intermediate-format.md: the tag names
 *  there and the handlers here agree throughout, and cc1's side settles
 *  two of that file's guesses (see tag 10 and tag 12 below).
 * ================================================================== */

void
translate(void)
{
    short   op, lab, deflab, ncase, i;
    struct node *p;

    initgen();                                  /* 0x000234 -> 0x005AC6,
                                                 * an empty function     */
    for (;;) {
        op = getbyte();                         /* 0x00023A */
        switch (op) {

        case -1:                                /* 0x0005CA */
            fatal("unexpected EOF");
            break;

        case 1:                                 /* 0x0002B6  file name */
            /* absorbed, NOT forwarded: kept only so that report()
             * can print "<file>: " in front of a diagnostic.        */
            getstring(srcfile, 0x40);
            break;

        case 2:                                 /* 0x00032C  local label */
            putbyte(op);
            putword(getword());
            break;

        case 3:                                 /* 0x0005BE  end */
            putbyte(op);
            return;                             /* the only clean exit */

        case 4:                                 /* 0x0002CC  global label */
        case 5:                                 /* 0x0002CC  static label */
            getstring(symname, 0x80);
            putbyte(op);
            putstring(symname);
            break;

        case 6:                                 /* 0x00032C  block */
            putbyte(op);
            putword(getword());
            break;

        case 7:                                 /* 0x000366  prolog */
            putbyte(7);
            doprolog();
            break;

        case 8:                                 /* 0x00039A  epilog */
            doepilog();                         /* emits the tag 10 rec */
            putbyte(8);
            break;

        case 10:                                /* 0x00035C  frame decl */
            /* Not forwarded here.  doframe() reads {word framesize,
             * word regmask} and folds them into maxframe/savedregs;
             * doepilog() emits the final tag 10 at the end of the
             * function.  So a tag 10 in cc1's OUTPUT is
             * {word maxframesize, word saved-register mask} - which
             * pins down CC3/intermediate-format.md's guess "(symbol)"
             * for tag 10.                                          [V] */
            doframe();
            break;

        case 11:                                /* 0x000338  jump */
            emitjump(getword());
            break;

        case 13:                                /* 0x00025E  line number */
            /* absorbed, NOT forwarded - only used by report().      */
            lineno = getword();
            break;

        case 14:                                /* 0x00044A  return expr */
            p = simplify(readtree(), 6);
            gen(p, 6, 0, 0);
            break;

        case 15:                                /* 0x0003A4  effect expr */
            p = simplify(readtree(), 0);
            gen(p, 0, 0, 0);
            break;

        case 16:                                /* 0x000468  switch expr */
            if (swdepth >= 10)
                fatal("switch overflow");
            lab = newlabel();
            swstack[swdepth++] = lab;
            p = simplify(readtree(), 7);
            gen(p, 7, 0, 0);
            emitjump(lab);                      /* jump to the dispatch */
            break;

        case 17:                                /* 0x0004D2  switch body */
            if (swdepth <= 0)
                interr("switch underflow");
            outlabel(swstack[--swdepth]);
            deflab = getword();
            ncase  = getword();
            if (ncase) {
                if ((cases = (struct swcase *)galloc(ncase * 4)) == NULL)
                    fatal("too many cases");
                for (i = 0; i < ncase; i++) {
                    cases[i].value = getword();
                    cases[i].label = getword();
                }
                /* cc1 SORTS the case table by value before handing it
                 * on - qsort at 0x000592, comparison function at
                 * 0x0005F4 which is
                 *      *(short *)a - *(short *)b
                 * i.e. the first word of the 4-byte entry.  So a
                 * switch's cases reach cc2 in ascending value order
                 * regardless of source order, which is what lets
                 * doswitch() choose between a jump table and a
                 * compare chain.                                   [V] */
                qsort(cases, ncase, 4, casecmp);
            }
            doswitch(deflab, ncase);            /* 0x00502A */
            if (ncase)
                free(cases);
            break;

        case 18:                                /* 0x0003E0  init expr */
            p = readtree();
            i = p->n_type;
            p = simplify(p->n_left, 8);
            doinit(p, i);
            break;

        case 19:                                /* 0x0003CE  absolute init */
            doabsinit(getbyte());
            break;

        case 20:                                /* 0x00037C  align */
            putbyte(20);
            putbyte(getbyte());
            break;

        case 21:                                /* 0x000410  jump if true */
        case 22:                                /* 0x000410  jump if false */
            lab = getword();
            p = simplify(readtree(), 9);
            gen(p, 9, (op == 21), lab);
            break;

        case 23:                                /* 0x00034A  enter segment */
            setseg(getbyte());
            break;

        case 24:                                /* 0x00028A  module name */
            getstring(modname, 0x40);
            putbyte(op);
            putstring(modname);
            break;

        case 25:                                /* 0x0002F0  common */
            putbyte(op);
            getstring(symname, 0x80);
            putstring(symname);
            putword(getword());
            break;

        case 27:                                /* 0x00026C  type/debug */
            putbyte(27);
            tcpy(getbyte());
            break;

        default:                                /* 0x0005D8: 0, 9, 12, 26 */
            interr("bad temporary file opcode %d");
            break;
        }
    }
}

/* the qsort predicate for the case table - 0x0005F4               [V] */
int
casecmp(short *a, short *b)
{
    return *a - *b;
}

/* outlabel - 0x000608, 10 callers                                 [V] */
void
outlabel(short lab)
{
    putbyte(2);
    putword(lab);
}

/* ================================================================== *
 *  7.  THE STRING INTERN POOL - gidpool(), 0x000628              [V]
 *
 *  A 64-bucket chained hash keyed on the *sum of the bytes* of the
 *  name, masked with 0x3F.  Nodes are {struct gid *next; char name[]}
 *  and are galloc(strlen+5).  New entries are pushed on the front of
 *  their bucket.  malloc failure -> interr("gidpool").
 * ================================================================== */

struct gid *
gidpool(char *name)
{
    unsigned char *s;
    int h;
    struct gid *g;

    h = 0;
    for (s = (unsigned char *)name; *s; s++)
        h += *s;
    h &= 0x3F;

    for (g = gidhash[h]; g; g = g->next)
        if (strcmp(name, g->name) == 0)
            return g;

    if ((g = (struct gid *)galloc(strlen(name) + 5)) == NULL)
        interr("gidpool");
    g->next    = gidhash[h];
    gidhash[h] = g;
    strcpy(g->name, name);
    return g;
}

/* ================================================================== *
 *  8.  gen() - the per-expression driver, 0x0006DE                [V]
 *
 *  Called once per expression-bearing record.  It turns the record's
 *  "goal" into a (goal, register) pair, then matches and emits.
 * ================================================================== */

void
gen(struct node *p, short goal, short sense, short lab)
{
    short reg;

    walk(p, prepass);                   /* 0x0006F6, function at 0x004A8E */

    reg = sense;                        /* reused as the reg-class slot */
    if (goal != 9) {
        reg = 18;                       /* regname[18] = "Anyr"        */
        if (goal == 7) {                /* switch selector must be d0  */
            reg  = 15;                  /* regname[15] = "d0"          */
            goal = 2;
        }
        if (goal == 6) {                /* return value: by type       */
            reg  = typeinfo[p->n_type].t_reg;   /* DATA 0xD1C8 col 0 */
            goal = typeinfo[p->n_type].t_goal;  /* DATA 0xD1C8 col 1 */
        }
    }

    stackdepth = framesize;             /* 0x000752 */
    busymask   = usedregs;
    busymask2  = 0;
    nstores    = 0;

    if (trymatch(&p, goal, reg))        /* 0x00077C */
        emit(p, goal, reg, lab);        /* 0x000798 */
    else
        nomatch(p);                     /* 0x0007A4 */
}

/* nomatch - 0x0007BA                                              [V] */
void
nomatch(struct node *p)
{
    interr("no match, op=%d");          /* p->n_op is the intended arg */
}

/* ================================================================== *
 *  9.  trymatch() - 0x0007D6                                      [V]
 *
 *  Runs the pattern matcher over the tree, then drains the "stores"
 *  list: any subtree the matcher had to hoist out (a store or a
 *  side-effect it could not place) is matched on its own for effect and
 *  then chained in FRONT of the tree with COMMA nodes.  That is how
 *  cc1 serialises an expression it cannot cover with one pattern, and
 *  it is why the diagnostics talk about "more than %d stores"
 *  (0x0038C4, bound 20) and "expression too complex".
 * ================================================================== */

int
trymatch(struct node **pp, short goal, short reg)
{
    struct node *p, *q;
    int  ok;
    short savebusy, savebusy2, savestores, i;
    short mode, flags, type, val;

    p  = *pp;
    ok = 1;
    savebusy   = busymask;
    savebusy2  = busymask2;
    savestores = nstores;

    if (!match(p, goal, reg))                   /* 0x00080E */
        ok = 0;

    for (i = savestores; i < nstores; i++) {
        mode  = p->n_flags;                     /* 0x00082C */
        flags = p->n_reg2;
        type  = p->n_type;
        val   = p->n_val;

        busymask  = savebusy;
        busymask2 = 0;
        q = stores[i];
        if (!match(q, 0, 18))                   /* 0x00087C, "Anyr" */
            ok = 0;
        mode |= q->n_flags;

        q = mknode(O_COMMA, q, type, val);      /* 0x0008A2 */
        q->n_flags = mode;
        q->n_reg2  = flags;
        q->n_right = *pp;
        *pp = q;
    }

    if (stackdepth > maxframe)                  /* 0x0008D0 */
        maxframe = stackdepth;
    savedregs |= p->n_flags;

    busymask  = savebusy;
    busymask2 = savebusy2;
    nstores   = savestores;
    return ok;
}

/* simplify - 0x000918: normalise, then re-scan.                   [V] */
struct node *
simplify(struct node *p, short goal)
{
    p = simpl(p, goal, (struct node *)0);       /* 0x00092C */
    walk(p, pass1);                             /* 0x000940, fn 0x006CD8 */
    walk(p, pass2);                             /* 0x000950, fn 0x00118A */
    return rescan(p, goal, (struct node *)0);   /* 0x000960, fn 0x00198E */
}

/* ================================================================== *
 * 10.  THE THINGS simpl() DOES - read out of its 56 arms
 *
 *  simpl() itself (0x000978, 1816 bytes) is [I]: only the arms listed
 *  here were transcribed.  Its shape is a tail-recursive loop:
 *
 *      for (;;) {
 *          if (goal == 6 || goal == 7 || goal == 8) goal = 2;
 *          p = pass0(p);                       // 0x001298
 *          if (p->n_op < 0x14) goto leaf;      // 0x001058
 *          l = p->n_left;  r = (op==0x43) ? 0 : p->n_right;
 *          if (hascomma(op, l)) { hoist l; continue; }   // 0x0011EA
 *          if (hascomma(op, r)) { hoist r; continue; }
 *          switch (p->n_op - 0x14) { ... 56 arms, table 0x00A0E8 }
 *      }
 *
 *  The comma hoist (0x0009DA and 0x000A24) rebuilds the node as a
 *  COMMA (0x3D) so that `(a,b) OP c` becomes `a, (b OP c)`.  Both
 *  operands are tried, left first.                                  [V]
 * ================================================================== */

/*
 * ---- Cast (0x41) and Conversion (0x42): THE ANSWER ----          [V]
 *
 * Table 0x00A0E8 slot 45 (op 0x41 "Cast") and slot 46 (op 0x42
 * "Conversion") hold the SAME address, 0x000BC4.  There is no
 * discrimination anywhere inside that arm - it never looks at n_op
 * except to copy it - so from cc1's first normalisation pass onwards an
 * explicit cast and an implicit conversion are literally the same node.
 *
 * Two further sites treat them as one, independently:
 *      skipconv()   0x001DB8:  while (op==0x42 || op==0x41) p = p->left;
 *      commute()'s  0x006D0C:  the same pair test when reading n_mode
 *      key table    0x00A486:  keys 0x41 and 0x42 -> the same 0x006376
 *
 * The arm, transcribed:
 */
struct node *
docast(struct node *p)                          /* 0x000BC4 */
{
    struct node *l, *q;

    l = p->n_left;

    if (l->n_op == O_COMMA) {                   /* 0x000BC4 */
        /* push the cast down the right spine of a comma chain:
         *      (a, b)CAST  ->  a, (b)CAST                          */
        q = l;
        q->n_type = p->n_type;
        while (q->n_right->n_op == O_COMMA) {
            q->n_type = p->n_type;
            q = q->n_right;
        }
        p->n_left  = q->n_right;
        q->n_right = p;
        return l;                               /* restart on l      */
    }

    if (l->n_op == O_QUEST) {                   /* 0x000BF8 */
        /* distribute the cast into both arms of ?: :
         *      (c ? a : b)CAST  ->  c ? (a)CAST : (b)CAST           */
        q = l;
        q->n_type = p->n_type;
        q = q->n_right;                         /* the ':' node      */
        q->n_type = p->n_type;
        p->n_left = q->n_left;
        q->n_left = p;
        q->n_right = mknode(p->n_op, q->n_right, p->n_type, 0);
        return l;
    }

    l = simpl(l, 2, p);                         /* 0x000C40 */

    /* *** the normalisation the brief asked about ***
     * If the operand already has the node's own type code AND the same
     * width word, the cast/conversion node is DELETED and simpl()
     * restarts on the operand (0x000A10 sets p = l and re-enters the
     * loop top).  Nothing distinguishes 0x41 from 0x42 in that test,
     * so two source spellings that differ only in an explicit cast
     * produce byte-identical output.                                */
    if (l->n_type == p->n_type && l->n_val == p->n_val)
        return l;                               /* 0x000C6A -> 0x000A10 */

    p->n_left = l;
    return p;                                   /* 0x000BBC -> 0x00104C */
}

/*
 * ---- double negation / double complement ----                    [V]
 * Arm 0x000B84, shared by -@ (0x34) and ~@ (0x35):
 *      l = simpl(l, (outer goal == 8) ? 8 : 2);
 *      if (l->n_op == p->n_op) {               // - - x  /  ~ ~ x
 *          l = l->n_left;
 *          l->n_type = p->n_type;              // keep the outer type
 *          l->n_val  = p->n_val;
 *          return l;                           // both nodes deleted
 *      }
 * The same collapse-if-same-op shape is used at 0x000D3C for &@ over
 * *@ (address-of a dereference) and at 0x000D64 for *@ over &@.
 */

/*
 * ---- postfix ++/-- ----                                          [V]
 * Arm 0x000C94 (@++ 0x3B, @-- 0x3C) and 0x000C9A (++@ 0x39, --@ 0x3A):
 *
 *   if (goal == 0)               p->n_op -= 2;   // 0x000C98: a postfix
 *                                                // in void context
 *                                                // becomes prefix
 *   l = simpl(l, 4);                             // 4 = lvalue
 *   if (typeflags[p->n_type] & 0x08) {           // 0x08 == F32 or F64
 *       p->n_op = (op==0x39 || op==0x3B) ? O_ADDA : O_SUBA;
 *       if (op == 0x3B || op == 0x3C) {          // postfix, value used
 *           p->n_left  = copynode(p);            // (x += 1)
 *           p->n_right = mknode(O_CONV, iconst(1), 7, 0);
 *           p->n_op    = (op==0x3B) ? O_SUB : O_ADD;
 *       }                                        // -> (x += 1) - 1
 *       continue;                                // re-simplify
 *   }
 *   ... otherwise keep the native inc/dec node ...
 *
 * So for float and double only, ++x becomes x += 1 and x++ becomes
 * (x += 1) - 1.  Integer and pointer ++/-- survive as their own node
 * kinds all the way to the matcher.  The gate is bit 0x08 of the
 * 14-byte typeflags[] array at DATA 0x00D268, which is set for exactly
 * type codes 6 (F32) and 7 (F64).
 */

/*
 * ---- misplaced ':' ----                                          [V]
 * Arm 0x000B22 (op 0x38 ':') is reached only when a ':' node is not the
 * right child of a '?'.  cc1 issues the non-fatal warning
 * "misplaced ':' operator" (via error(), 0x0077E4, so errcount++) and
 * then REWRITES the node's op to 0x3D (comma) and falls into the comma
 * arm - i.e. it recovers by evaluating both halves for effect.
 * The matching check is in the '?' arm at 0x000ADE: if the right child
 * is not op 0x38, interr("no ':'").
 */

/* ================================================================== *
 * 11.  commute() - 0x006CD8                                       [V]
 *
 *  30-entry table at DATA 0x00A4CE indexed by n_op - 0x14, so ops
 *  0x14..0x31.  FIFTEEN slots go to the "try to swap" arm at 0x006D04:
 *  indices 0, 2, 5, 6, 7 (+, *, &, |, ^) and 20..29 (all ten
 *  comparisons).  The other fifteen go to 0x006DA4, which returns.
 *
 *  CORRECTED: this said "exactly ten slots" and then listed fifteen
 *  indices.  The index list was right, the count wrong - 5 + 10 = 15,
 *  and the table splits 15/15.  Dumped and counted from data.bin.
 *  That is precisely the set of commutative operators, and it is the
 *  clearest single confirmation that n_op - 0x14 is cc3's opname index.
 * ================================================================== */

void
commute(struct node *p)
{
    long lmode, rmode;
    struct node *l, *r;

    switch (p->n_op - 0x14) {
    case  0: case  2: case  5: case  6: case  7:
    case 20: case 21: case 22: case 23: case 24:
    case 25: case 26: case 27: case 28: case 29:
        break;
    default:
        return;
    }

    l = p->n_left;
    r = p->n_right;
    /* look through a cast/conversion for the addressing-mode set */
    lmode = (l->n_op == O_CONV || l->n_op == O_CAST)
                ? l->n_left->n_mode : l->n_mode;
    rmode = (r->n_op == O_CONV || r->n_op == O_CAST)
                ? r->n_left->n_mode : r->n_mode;

    if (lmode == 0 && rmode == 0) {
        /* neither side is addressable: swap on complexity only */
        if (l->n_cost > r->n_cost)              /* 0x006D8A */
            swapkids(p);
        return;
    }
    if (lmode & 0x0800)      swapkids(p);       /* 0x006D5C */
    else if (rmode & 0x4000) swapkids(p);       /* 0x006D68 */
    else if (rmode & 0x20000)swapkids(p);       /* 0x006D74 */
    else if (lmode && !rmode)swapkids(p);       /* 0x006D7C */
}

/*
 * swapkids - 0x006DAE.  Swaps the children AND, if the op is one of the
 * ten comparisons (0x28..0x31), replaces it with its operand-swapped
 * form out of swapcmp[] at DATA 0x00D254.  See cc1-tables.md.     [V]
 */
void
swapkids(struct node *p)
{
    struct node *t;

    t = p->n_left;
    p->n_left  = p->n_right;
    p->n_right = t;
    if (p->n_op >= O_EQ && p->n_op <= O_ULT)
        p->n_op = swapcmp[p->n_op - O_EQ];
}

/* ================================================================== *
 * 12.  TYPE ARITHMETIC
 * ================================================================== */

/*
 * narrowblk - 0x006DF4                                             [V]
 * A "Blk" (type 9) value of 1..4 bytes is re-typed as a word (2) or a
 * long (4) so it can live in a register.  Used by docall() for the
 * small-struct return case.
 */
int
narrowblk(struct node *p)
{
    if (p->n_type != 9)          return 0;
    if (p->n_val > 4)            return 0;
    if (p->n_val <= 0)           return 0;
    p->n_type = (p->n_val > 2) ? 4 : 2;
    return 1;
}

/*
 * mergetype - 0x006F68                                             [V]
 * The usual-arithmetic-conversion rule, expressed entirely through
 * typeflags[] (DATA 0x00D268):
 *      pointer-ish (bit 0x80) wins over anything;
 *      otherwise long (bit 0x01) wins;
 *      otherwise the left type is kept.
 * The winner is written into p->n_type.
 */
void
mergetype(struct node *p)
{
    int lt, rt;

    lt = p->n_left->n_type;
    rt = p->n_right->n_type;

    if      (typeflags[lt] & 0x80) p->n_type = lt;
    else if (typeflags[rt] & 0x80) p->n_type = rt;
    else if (typeflags[lt] & 0x01) p->n_type = lt;
    else if (typeflags[rt] & 0x01) p->n_type = rt;
    else                           p->n_type = lt;
}

/* settypeptr - 0x006FF0: p->n_type = 8 ("Ptr").                   [V] */
void
settypeptr(struct node *p)
{
    p->n_type = 8;
}

/*
 * getldown - 0x006EA2                                              [V]
 * getrdown - 0x006EE6                                              [V]
 * Return the "goal" to use when descending into a node's left/right
 * child.  getldown handles only op 0x45 (the un-named operator at
 * opname index 49) and fatals otherwise.  getrdown dispatches through
 * the 19-entry table at DATA 0x00A546 indexed by n_op - 0x1B, i.e. ops
 * 0x1B..0x2D; the shift and xor ops answer from the right child's
 * addressing-mode set, the comparisons answer from its type, and the
 * seven compound assignments in the middle of the range are fatal
 * ("Bad getrdown call: op=%d") because getrdown is never called on
 * them.
 */
int
getldown(struct node *p)
{
    if (p->n_op != 0x45)
        fatal("Bad getldown call: op=%d", p->n_op);
    return (p->n_type == 13) ? 1 : 4;
}

int
getrdown(struct node *p)
{
    struct node *r = p->n_right;
    long m = r->n_mode;

    switch (p->n_op - 0x1B) {
    case  0:                            /* ^   */
    case 10:                            /* ^=  */
        return (m & 0x10003800L) ? 5 : 2;       /* 0x006F18 */
    case  1: case  2:                   /* <<  >>  */
    case 11: case 12:                   /* <<= >>= */
        return (m & 0x00004200L) ? 5 : 2;       /* 0x006F2A */
    case 13: case 14: case 15:
    case 16: case 17: case 18:          /* == != > >= <= < */
        return (typeflags[r->n_type] & 0x08) ? 2 : 5;   /* 0x006F34 */
    default:
        fatal("Bad getrdown call: op=%d", p->n_op);
        return 0;
    }
}

/* ================================================================== *
 * 13.  REGISTER ALLOCATION - pickreg(), 0x002E72                  [V]
 *
 *  Scans the 17-entry register table at DATA 0x00D000 (12 bytes each,
 *  bounded by 0x00D0CC) from the HIGHEST index downwards and stops at
 *  index 2 - so a7 (index 0) and a6 (index 1) are never candidates.
 *  Returns the register number, or -1 (0xFF) when nothing is free.
 * ================================================================== */

int
pickreg(struct node *p, short want, short kind)
{
    struct reg *r;
    short tmask, need;

    tmask = typeinfo[p->n_type].t_rclass;       /* 0xD1CE, col +6 */
    need  = want | busymask;
    if (kind != 2)
        need |= busymask2;

    for (r = &regtab[16]; r >= &regtab[2]; r--) {   /* 0x002EB2 */
        if (need & r->r_conflict)               /* +0x0A */
            continue;
        if (kind == 0) {
            if (!(tmask & r->r_hold2))          /* +0x02 */
                continue;
        } else {
            if (!(tmask & r->r_hold1))          /* +0x00 */
                continue;
        }
        return r - regtab;                      /* 0x002EDE */
    }
    return -1;                                  /* 0x002EEC */
}

/* ================================================================== *
 * 14.  NODE CONSTRUCTION - all [V]
 * ================================================================== */

/* newnode - 0x001DE6.  26 bytes out of a 9100-byte arena = 350 nodes. */
struct node *
newnode(void)
{
    struct node *p;

    if (nodeptr >= nodebase + 0x238C)           /* 9100 */
        fatal("expression too complex");
    p = (struct node *)nodeptr;
    nodeptr += 0x1A;                            /* 26 */
    memset(p, 0, 0x1A);
    p->n_reg1 = 17;                             /* regname[17] = "None" */
    p->n_reg2 = 17;
    return p;
}

/* initnodes - 0x001E4C: malloc the arena once, then reset it. */
void
initnodes(void)
{
    if (nodebase == 0)
        if ((nodebase = galloc(0x238C)) == 0)   /* 0x001E5C */
            interr("clearnode");
    nodeptr = nodebase;
}

/* iconst - 0x001C84 */
struct node *
iconst(short v)
{
    struct node *p = newnode();
    p->n_op   = L_ICON;
    p->n_type = 2;                              /* S16 */
    *(short *)&p->n_left = v;
    return p;
}

/* lconst - 0x001CB0 */
struct node *
lconst(long v)
{
    struct node *p = newnode();
    p->n_op   = L_LCON;
    p->n_type = 4;                              /* S32 */
    *(long *)&p->n_left = v;
    return p;
}

/* mkconst - 0x001CDC: pick the width from typeflags[]. */
struct node *
mkconst(short type, long lv, short iv)
{
    if (typeflags[type] & 0x01)                 /* 4-byte type */
        return lconst(lv);
    return iconst(iv);
}

/* copynode - 0x001D14.
 * NOTE [V]: the copy loop is `move.w #$1a,d0 / dbra` so it copies 27
 * bytes, one more than the 26-byte node.  Harmless (the arena is
 * contiguous and the next node is about to be overwritten anyway) but
 * it is what the code does. */
struct node *
copynode(struct node *p)
{
    struct node *q = newnode();
    memcpy(q, p, 27);
    return q;
}

/* mknode1 - 0x001D46.  n_val is only stored for aggregate types
 * (typeflags bit 0x40 = Blk and Ptb). */
struct node *
mknode1(short op, short type, short val)
{
    struct node *p = newnode();
    p->n_op   = op;
    p->n_type = type;
    if (typeflags[type] & 0x40)
        p->n_val = val;
    return p;
}

/* mknode - 0x001D88, 40 callers: the workhorse constructor. */
struct node *
mknode(short op, struct node *l, short type, short val)
{
    struct node *p = mknode1(op, type, val);
    p->n_left = l;
    return p;
}

/* skipconv - 0x001DB8: strip Cast and Conversion wrappers. */
struct node *
skipconv(struct node *p)
{
    while (p->n_op == O_CONV || p->n_op == O_CAST)
        p = p->n_left;
    return p;
}

/* copytree - 0x006E46: deep copy, stopping at 0x43 ("Field")'s
 * missing right child. */
struct node *
copytree(struct node *p)
{
    struct node *q = copynode(p);

    if (p->n_op >= 0x14) {
        if (p->n_left)
            q->n_left = copytree(p->n_left);
        if (p->n_op != O_FIELD && p->n_right)
            q->n_right = copytree(p->n_right);
    }
    return q;
}

/* ================================================================== *
 * 15.  FUNCTION FRAME AND ABI - all [V]
 *
 *  This is the second-most useful thing in the file after the node
 *  numbering: the callee-saved register set falls straight out of
 *  doepilog()'s mask.
 * ================================================================== */

/* doprolog - 0x004EB8: reset the frame accounting. */
void
doprolog(void)
{
    framesize = 0;
    maxframe  = 0;
    lastsym   = 0;              /* 0x0000D7EE */
    usedregs  = 0;
    savedregs = 0;
}

/*
 * doepilog - 0x004EDE.
 * Emits the record that tells cc2 how big the frame is and which
 * registers to save:
 *      putbyte(10); putword(maxframe); putword(savedregs);
 *
 * The mask is first ANDed with 0x38F8.  In the bit numbering used by
 * regtab[].r_conflict (bit 15 = a7, 14 = a6, 13 = a5 ... 8 = a0,
 * 7 = d7 ... 0 = d0) that is
 *
 *      0x3800 -> a5, a4, a3        0x00F8 -> d7, d6, d5, d4, d3
 *
 * so MWC 1.0.4's 68000 ABI saves a3-a5 and d3-d7 in the callee and
 * treats a0-a2 and d0-d2 as scratch, with a6 the frame pointer and a7
 * the stack pointer.  cc1 will not allocate a7 or a6 at all
 * (pickreg stops at index 2).
 */
void
doepilog(void)
{
    savedregs &= 0x38F8;
    putbyte(10);
    putword(maxframe);
    putword(savedregs);
}

/*
 * doframe - 0x004F16.  The tag 10 record cc1 READS from cc0:
 *      word framesize, word register mask.
 * cc1 keeps the running maximum of the frame size across the blocks of
 * a function and ORs the register masks together, then emits one
 * combined tag 10 at the epilog.  So nested blocks' locals are
 * overlaid, not stacked.
 */
void
doframe(void)
{
    framesize = getword();
    if (framesize > maxframe)
        maxframe = framesize;
    usedregs = getword();
    savedregs |= usedregs;
}

/* ================================================================== *
 * 16.  THE OUTPUT SIDE: tag 12 = ONE 68000 INSTRUCTION            [V]
 *
 *  Every machine instruction cc1 selects leaves the pass as
 *
 *      byte  12                        the record tag
 *      byte  opcode                    cc1's internal 68000 opcode
 *      operand [operand]               0, 1 or 2 of these
 *
 *  and an operand is a variable-length blob written by putoperand()
 *  (0x007AB8):
 *
 *      word  flags                     always
 *      word                            if (flags & 0x1000)
 *      long                            else if (flags & 0x2000)
 *      word                            if (flags & 0x4000)
 *      string (NUL-terminated)         else if (flags & 0x8000)
 *
 *  The low bits of `flags` are an addressing-mode encoding: the two
 *  hard-coded values in the binary are 0x4039 (emit_lab, one following
 *  word - a label number) and 0x103C (emit_imm, immediate).  0x39 and
 *  0x3C are the 68000 effective-address encodings for absolute-long and
 *  immediate, so `flags & 0x3F` is very likely the 68000 mode/register
 *  field - stated as inference, not read.                        [S]
 * ================================================================== */

/* emit_lab - 0x005A12: opcode + one label operand. */
void
emit_lab(short op, short lab)
{
    putbyte(12);
    putbyte(op);
    putword(0x4039);
    putword(lab);
}

/* emit_ww - 0x005A4A: opcode + two raw words. */
void
emit_ww(short op, short w1, short w2)
{
    putbyte(12);
    putbyte(op);
    putword(w1);
    putword(w2);
}

/* emit_imm - 0x005A82: opcode + immediate. */
void
emit_imm(short op, short imm, short w)
{
    putbyte(12);
    putbyte(op);
    putword(0x103C);
    putword(imm);
    putword(w);
}

/*
 * out1 - 0x007A56, out2 - 0x007A82: opcode + 1 or 2 full operands, whose
 * words are passed INLINE in the argument list.  `&op + 1` is the 68000
 * `pea $a(a6)` at 0x007A72 / 0x007A9E.                             [V]
 */
void
out1(short op, ...)
{
    putbyte(12);
    putbyte(op);
    putoperand((short *)(&op + 1));
}

void
out2(short op, ...)
{
    putbyte(12);
    putbyte(op);
    putoperand(putoperand((short *)(&op + 1)));
}

/* putoperand - 0x007AB8 */
short *
putoperand(short *p)
{
    short f;

    f = *p++;
    putword(f);
    if (f & 0x1000)      putword(*p++);
    else if (f & 0x2000) { putdword(*(long *)p); p += 2; }
    if (f & 0x4000)      putword(*p++);
    else if (f & 0x8000) { putstring(*(char **)p); p += 2; }
    return p;
}

/* emitjump - 0x004FE4: machine opcode 0x61 is the unconditional jump. */
void
emitjump(short lab)
{
    emit_lab(0x61, lab);
}

/*
 * emitbranch - 0x004FFC: emit `op` with a label operand.  The machine
 * opcode comes out of the 56-entry, 3-byte-per-entry table at DATA
 * 0x00D120 indexed by n_op - 0x14 (it covers the whole operator space,
 * 0x14..0x4B), column 0 = the signed form.  For the ten comparison ops
 * that column holds 0x57..0x60, and emitjump's 0x61 completes the run
 * of eleven branch opcodes - which is what makes this the conditional
 * branch emitter.                                                  [V]
 */
void
emitbranch(short op, short lab)
{
    emit_lab(opcodetab[op - 0x14][0], lab);
}

/*
 * emitcond - 0x004F5A: appends ONE OPERAND to an instruction that is
 * already open, chosen by the 7-entry sparse switch at DATA 0x00A3F0
 * (6 live keys + the dead default entry - see cc1-tables.md).
 *
 * CORRECTIONS, both [V] against 0x004F5A-0x004FA0 and the table dump:
 *
 *  (a) the 0x4B/0x4D and 0x51/0x53 arms were the wrong way round here.
 *      0x00A3FC/0x00A402 (keys 0x4B, 0x4D) target 0x004F80 which loads
 *      0x17; 0x00A408/0x00A40E (keys 0x51, 0x53) target 0x004F7C which
 *      loads 0x27.  Fixed below.
 *  (b) "any other key writes nothing" was wrong: the table's last entry
 *      is the sparse-switch default and targets 0x004F8C, which writes
 *      0x17 or 0x1F.  EVERY call writes exactly one word.
 *  (c) the word written is not "raw": it is an OPERAND flags word with
 *      no payload bits, i.e. a bare 68000 effective address.
 *          0x17 = mode 2 reg 7 = (a7)
 *          0x1F = mode 3 reg 7 = (a7)+
 *          0x27 = mode 4 reg 7 = -(a7)
 *      So emitcond appends a stack operand: push, pop, or "top of
 *      stack".  See section 22's note on the operand format.
 */
void
emitcond(short op, short sense)
{
    switch (op) {
    case 0x21: case 0x23:  putword(sense > 0 ? 0x27 : 0x1F); break;
    case 0x4B: case 0x4D:  putword(0x17);                    break;
    case 0x51: case 0x53:  putword(0x27);                    break;
    default:               putword(sense > 0 ? 0x17 : 0x1F); break;
    }
}

/* badadr - 0x0059F8 */
void
badadr(short op)
{
    fatal("genadr: bad address: op=%d", op);
}

/* initgen - 0x005AC6: link/unlk/rts.  An empty function.          [V] */
void
initgen(void)
{
}

/* ================================================================== *
 * 17.  SEGMENTS AND LABELS - all [V]
 * ================================================================== */

/*
 * setseg - 0x007642.  Only emits a tag 23 record when the segment
 * actually changes, and returns the previous segment.  curseg starts at
 * -1 (set in main) so the first setseg always emits.  This is a real
 * output-shrinking optimisation: runs of records in one segment carry
 * no repeated segment record.
 */
short
setseg(short seg)
{
    short old;

    old    = curseg;
    curseg = seg;
    if (old != seg) {
        putbyte(23);
        putbyte(seg);
    }
    return old;
}

/*
 * newlabel - 0x00762E.  labelcount is set to 10000 by main, so cc1's
 * own labels are 10001 upward and cannot collide with cc0's.
 */
short
newlabel(void)
{
    return ++labelcount;
}

/* ================================================================== *
 * 18.  THE I/O LAYER - all [V], all at 0x0074DA..0x0077E4
 *
 *  Multi-byte quantities are big-endian and unaligned: each is read or
 *  written a byte at a time straight into or out of the object, exactly
 *  as cc3 does.  So the .0 and .1 files are byte-order dependent and
 *  have no alignment padding.
 * ================================================================== */

int   getbyte(void)          { return getc(infp); }            /* 0x74DA */
void  getbytes(char *p)      { int i; for (i=0;i<8;i++) *p++ = getbyte(); }
void  putbytes(char *p)      { int i; for (i=0;i<8;i++) putbyte(*p++); }
short getword(void)          { short w; getn((char *)&w, 2); return w; }
void  putword(short w)       { putn((char *)&w, 2); }
long  getdword(void)         { long l; getn((char *)&l, 4); return l; }
void  putdword(long l)       { putn((char *)&l, 4); }

/* putbyte - 0x0074F0: the only place cc1 can die on output. */
void
putbyte(short c)
{
    if (putc(c & 0xFF, outfp) == -1)
        fatal("temporary file write error");
}

/* getstring - 0x007680: read up to max-1 bytes, stop at the NUL,
 * but KEEP CONSUMING until the NUL arrives (the length cap truncates
 * the copy, not the read). */
void
getstring(char *buf, short max)
{
    int c;

    while ((c = getbyte()) != 0)
        if (max > 1) { *buf++ = c; max--; }
    *buf = 0;
}

/* putstring - 0x0076B2 */
void
putstring(char *s)
{
    do putbyte(*s); while (*s++);
}

/* copybyte - 0x007798, copyword - 0x0077BE: read one and write it
 * straight back out, returning the value.  These are what tcpy() is
 * built from. */
short copybyte(void) { short c = getbyte(); putbyte(c); return c; }
short copyword(void) { short w = getword(); putword(w); return w; }

/* ================================================================== *
 * 19.  tcpy() - the type-descriptor pass-through, 0x0076DC        [V]
 *
 *  cc1 does not understand tag 27's payload; it copies it verbatim,
 *  walking the type chain so it knows where the record ends.  The
 *  20-entry table at DATA 0x00A592 is indexed by the base-type byte and
 *  divides it into three classes:
 *
 *      0..11   terminal        -> return
 *      12..17  chain continues -> read another {byte,word} pair
 *      18      aggregate       -> recurse over n+1 members
 *      19      string          -> copy a NUL-terminated string
 *
 *  which is the shape of a declarator chain: a base type, then a run of
 *  derivations (pointer/array/function), ending in a terminal.  Note
 *  the argument to the diagnostic: the switch is on `kind` but the
 *  message prints `count`.  That is what the code does (0x00777E reads
 *  d7, the copyword result, while the dispatch at 0x007746 uses d5).
 * ================================================================== */

void
tcpy(short cls)
{
    short w, kind, count;

    putbyte(cls);
    w = copyword();
    if (cls >= 29 && cls < 31)                  /* 0x0076F8 */
        lineno = w;
    else if (cls >= 38) {                       /* 0x007710 */
        copybyte();
        copybyte();
        copyword();
    }
    for (;;) {
        while (copybyte() != 0)                 /* 0x00772A  the name */
            ;
        kind  = copybyte();                     /* 0x007734 */
        count = copyword();                     /* 0x00773C */

        switch (kind) {                         /* table 0x00A592 */
        case  0: case  1: case  2: case  3:
        case  4: case  5: case  6: case  7:
        case  8: case  9: case 10: case 11:
            return;                             /* 0x00778E */
        case 12: case 13: case 14:
        case 15: case 16: case 17:
            continue;                           /* 0x007734 */
        case 18:                                /* 0x00775C */
            while (--count >= 0)
                tcpy(getbyte());
            return;
        case 19:                                /* 0x007772 */
            while (copybyte() != 0)
                ;
            return;
        default:
            fatal("bad type in tcpy: %d", count);
            return;
        }
    }
}

/* ================================================================== *
 * 20.  DIAGNOSTICS - all [V], 0x0077E4..0x0079DA
 *
 *  Four severities, one printer, one mini-printf.  Two things here are
 *  worth knowing before you try to read cc1's output:
 *
 *  (a) vflags[1] & 0x40 makes report() return before printing
 *      anything at all - a silent compiler.
 *
 *  (b) interr() DOES NOT PRINT ITS MESSAGE.  It passes the message
 *      POINTER as the %p argument of a different format string:
 *          fatal("Internal compiler error: %p", (long)(short)msg)
 *      (0x0079BA: move.l 8(a6),d0 / subi.l #0,d0 / ext.l d0).  %p in
 *      report()'s mini-printf maps to "%lx", so what the user sees is
 *      a hex number - the low 16 bits of the message's DATA address.
 *      Fifteen of cc1's diagnostics go through interr(), including
 *      "bad temporary file opcode %d", "no match, op=%d", "no ':'",
 *      "bad macro %d" and "unpoolable tree".  None of that text ever
 *      reaches the user, and the intended %d argument is dropped.
 *      cc1-tables.md lists the addresses so a number can be looked up.
 * ================================================================== */

void  error(char *fmt, ...)   { report(fmt, &fmt+1, (char *)0, 0); errcount++; }
void  warning(char *fmt, ...) { report(fmt, &fmt+1, "Warning", 0); }
void  strict(char *fmt, ...)  { report(fmt, &fmt+1, "Strict",  0); }
void  fatal(char *fmt, ...)   { report(fmt, &fmt+1, "Fatal error", 1); exit(2); }

/*
 * report - 0x00787C.  Prefixes, in this order:
 *      "%d: "     lineno   (if non-zero)
 *      "%s: "     srcfile  (if non-empty)
 *      "In %s: "  progname (only when inmod, i.e. only for fatal)
 *      "%s: "     severity (if non-null)
 * then its own printf over fmt supporting exactly %d (a word), %s and
 * %p (a long, printed with "%lx"), and finally a newline.
 */
void
report(char *fmt, void *args, char *sev, int inmod)
{
    if (vflags[1] & VF_QUIET)                   /* 0x007884 */
        return;
    if (lineno)             fprintf(stderr, "%d: ", lineno);
    if (srcfile[0])         fprintf(stderr, "%s: ", srcfile);
    if (inmod && progname)  fprintf(stderr, "In %s: ", progname);
    if (sev)                fprintf(stderr, "%s: ", sev);
    miniprintf(fmt, args);                      /* 0x0078FE, 0x007906 */
    putc('\n', stderr);
}

/* interr - 0x0079B6.  See the note above: the text is discarded. */
void
interr(char *msg)
{
    fatal("Internal compiler error: %p", (long)(short)(long)(msg - 0));
}

/* nospace - 0x0079DA */
void
nospace(void)
{
    fatal("Out of space");
}

/* setvariant - 0x0079F0 */
void
setvariant(char *s)
{
    int i, shift, d;

    for (i = 0; i < 6; i++)
        for (shift = 4; shift >= 0; shift -= 4) {
            if ((d = *s++) == 0)  return;
            d -= '0';
            if (d >= 10) {
                d -= 7;                         /* 'A'..'F' only */
                if ((unsigned)d >= 16) return;
            }
            vflags[i] |= d << shift;
        }
}

/* ================================================================== *
 * 19a. THE EXPRESSION TREE IN cc0's OUTPUT - getnode(), 0x004720  [V]
 *
 *  Every expression-bearing record (tags 14, 15, 16, 18, 21, 22)
 *  carries one of these, read by readtree() (0x00470C) which just
 *  resets the node arena and calls getnode().
 *
 *  Header, always:
 *      word  op            0 terminates a subtree (a missing child)
 *      byte  type          the sizecode, 0..13
 *      word  size          ONLY when type == 9 (Blk)
 *
 *  then a payload chosen by `op` through the 10-entry linear key table
 *  at DATA 0x00A378 (keys 1,2,3,5,6,7,8,9,0x43 and a default):
 *
 *      op 1        word                    int constant
 *      op 2        long                    long constant
 *      op 3        8 bytes                 double constant
 *      op 5        word, byte, word
 *      op 6        word, byte, string      named symbol; the byte is the
 *                                          SEGMENT (8 == "alien") and the
 *                                          string is interned by gidpool()
 *      op 7,8,9    word                    (share op 1's arm)
 *      op 0x43     byte, byte, subtree     Field: bit offset, bit width
 *      default     subtree, subtree        any operator
 *
 *  Note that the reader stores n_val only for type 9, while mknode1()
 *  stores it for typeflags bit 0x40, i.e. Blk *and* Ptb.  Both read as
 *  stated; the asymmetry is not explained here.
 * ================================================================== */

struct node *
getnode(void)
{
    struct node *p;
    short op;

    if ((op = getword()) == 0)                  /* 0x004728 */
        return (struct node *)0;

    p = newnode();
    p->n_op   = op;
    p->n_type = getbyte();
    p->n_val  = 0;
    if (p->n_type == 9)                         /* 0x004750  Blk */
        p->n_val = getword();

    switch (op) {                               /* table 0x00A378 */
    case 1: case 7: case 8: case 9:             /* 0x004780 */
        *(short *)&p->n_left = getword();
        break;
    case 2:                                     /* 0x00478E */
        *(long *)&p->n_left = getdword();
        break;
    case 3:                                     /* 0x00479C */
        getbytes((char *)&p->n_left);            /* 8 bytes: a double */
        break;
    case 5:                                     /* 0x0047AC */
        *(short *)&p->n_left  = getword();
        *(short *)((char *)p + 0x14) = getbyte();
        *(short *)((char *)p + 0x16) = getword();
        /* CORRECTED: both stores were written to &p->n_right, which is
         * +0x16, so the +0x14 value was overwritten and lost.  The
         * machine (0x0047B6/0x0047C0) writes two DIFFERENT half-words.
         * Found by transcribing putnode(), whose 0x004948 arm reads the
         * same three fields back out. */
        break;
    case 6:                                     /* 0x0047CC */
        *(short *)&p->n_left = getword();
        *(short *)((char *)p + 0x14) = getbyte();       /* segment */
        getstring(symname, 0x80);
        p->n_right = (struct node *)gidpool(symname);
        break;
    case O_FIELD:                               /* 0x004802 */
        *((char *)p + 0x16) = getbyte();        /* bit WIDTH  */
        *((char *)p + 0x17) = getbyte();        /* bit OFFSET */
        /* CORRECTED: these two were labelled the other way round here,
         * contradicting the note in section 23 below.  getfield()
         * (0x006C68) settles it: `<< (w - (p[0x16] + p[0x17]))` then
         * `>> (w - p[0x16])`, and the second shift leaves exactly
         * p[0x16] significant bits - so +0x16 is the width.  Agreed
         * independently by the CC0 pass reading the writer side. */
        p->n_left = getnode();
        break;
    default:                                    /* 0x004820 */
        p->n_left  = getnode();
        p->n_right = getnode();
        break;
    }
    return p;
}

/* readtree - 0x00470C: reset the arena, then read one tree.       [V] */
struct node *
readtree(void)
{
    initnodes();
    return getnode();
}

/* ================================================================== *
 * 20a. RUNTIME HELPER NAMES - modxfun, 0x006698 (arm at 0x006790) [S]
 *
 *  When the 68000 cannot do an operation inline, cc1 emits a call to a
 *  named library routine and BUILDS THE NAME from the operand type and
 *  the operation:
 *
 *      <type letter> [...] <"add"|"sub"|"mul"|"div"|"rem"|"cmp"|"cvt">
 *
 *  The type letter comes from typeletter[] at DATA 0x00B11A,
 *  "iuiulvfdbiippp", indexed by the sizecode:
 *
 *      S8  'i'   U8  'u'   S16 'i'   U16 'u'   S32 'l'   U32 'v'
 *      F32 'f'   F64 'd'   Ptr 'b'   Blk 'i'   Fld8 'i'
 *      Fld16 'p' Fld32 'p' Ptb 'p'
 *
 *  'l' = signed long, 'v' = unsigned long - which is exactly the
 *  prefix pair in the six pre-built names in rtname[] at DATA 0x00CF42:
 *  lrmul/vrmul, lrdiv/vrdiv, lrrem/vrrem.  So MWC's runtime library
 *  entry points for this compiler are named by that scheme, and the
 *  float ones ('f'/'d' + add/sub/mul/div/cmp/cvt) follow the same rule.
 *
 *  Control flow read at 0x006790:
 *      if (0x28 <= op <= 0x31)  op = swapcmp[op - 0x28];
 *      if (0x1E <= op <= 0x22) {           / * += -= *= /= %= * /
 *          *p++ = typeletter[type];
 *          if (node->n_op != O_IND) node = mknode(O_ADDR, node, 8, 0);
 *          else                     node = node->n_left;
 *          suffix = opsuffix[op - 0x1E];
 *      } else if (0x28 <= op <= 0x31)  suffix = "cmp";
 *        else if (0x14 <= op <= 0x18)  suffix = opsuffix[op - 0x14];
 *        else                          fatal("modxfun");
 *  The exact spelling of the middle of the name (the 'r' in "lrmul")
 *  was not traced - only the type letter and the suffix were.
 * ================================================================== */

/* ================================================================== *
 * 21.  NOT TRANSCRIBED - declarations only, with addresses        [I]
 *
 *  These are the three engines and their helpers.  See the
 *  "What is not reconstructed" section of cc1-tables.md for sizes and
 *  for what is known about each.  Writing bodies for them without
 *  having traced them would be invention, so they are stubs.
 * ================================================================== */

struct node *simpl(struct node *p, short goal, struct node *parent);
                                        /* 0x000978  1816 bytes, 27 callers */
struct node *pass0(struct node *p);     /* 0x001298   654 bytes */
struct node *rescan(struct node *p, short goal, struct node *parent);
                                        /* 0x00198E   758 bytes */
int   hascomma(short op, struct node *p);/* 0x0011EA    84 bytes */
struct node *notnode(struct node *p);   /* 0x001102    96 bytes */
struct node *foldconst2(short op, struct node *l, struct node *r);
                                        /* 0x0018D6   184 bytes */
void  emit(struct node *p, short goal, short reg, short lab);
                                        /* 0x001F92   854 bytes, 18 callers */
/* macro() IS now transcribed - see section 22.  Its declaration above
 * has been corrected to macro(struct node *p, short goal, short lab). */
int   match(struct node *p, short goal, short reg);
                                        /* 0x002F40  1098 bytes, 12 callers */
/* genadr() IS now transcribed; the stale stub that stood here
 * (genadr(struct node *, short, short, long)) conflicted with the
 * corrected declaration near the top of the file and was removed. */
/* CORRECTION: matchtree() is not void and takes three arguments.  The
 * declaration below was written before the body was read; the real
 * signature comes from the frame (8=node, C=goal word, E=reg word) and
 * from the `tst.w d0` at every call site.  Body now in the
 * INSTRUCTION SELECTOR section (0x002AD8-0x004E14).                [V] */
int   matchtree(struct node *p, short goal, short reg);
                                        /* 0x003B5E  2908 bytes - the
                                         * largest function in cc1 */
void  walk(struct node *p, void (*f)());/* 0x004840    28 bytes, 17 callers */
void  prepass(struct node *p);          /* 0x004A8E   902 bytes */
void  doswitch(short deflab, short ncase);/* 0x00502A  912 bytes */
void  doabsinit(short count);           /* 0x005ACE    56 bytes */
void  doinit(struct node *p, short type);/* 0x005B06  204 bytes */
struct node *docall(struct node *p, short goal);/* 0x0064D0 174 bytes */
void  outcall(struct node *p);          /* 0x007002   348 bytes */
int   pushargs(struct node *p, short alien);/* 0x007232 374 bytes */
void  adjstack(short n);                /* 0x0071AA   104 bytes */
void  addstore(struct node *p, short f);/* 0x0038C4   446 bytes */
/* ------------------------------------------------------------------ *
 *  THE LIBC BOUNDARY                                              [V]
 *
 *  cc1's own code ends at 0x007B2A, the rts of putoperand()
 *  (0x007AB8, 114 bytes).  The statically linked C library occupies
 *
 *      0x007B2A .. 0x00A074      9,546 bytes  (23% of TEXT)
 *
 *  plus the crt0 at 0x000000..0x000110.  0x007B2A is sbrk/morecore
 *  (called only from inside malloc at 0x007CA4); 0x007BD0 is malloc
 *  over the free list at DATA 0x00D316; 0x007CCC is a short-argument
 *  malloc wrapper; 0x007CE4 free ("Bad pointer in free."); 0x007D4A
 *  qsort; 0x007F92 strcmp; 0x007FCA strcpy; 0x007FEC strlen; 0x00800E
 *  printf; 0x008028 fprintf; 0x00807C doprnt ("You must compile with
 *  the -f flag to include printf() floating point."); 0x0084C8 getc;
 *  0x00850E putc; 0x008564 fopen; 0x008D7E exit; and from 0x009176
 *  upward the long-arithmetic helpers and the date/time code
 *  ("TIMEZONE", "SunMonTue...", "JanFebMar...", the ".CCAP????????"
 *  mktemp template) that stdio drags in.  Nothing above 0x007B2A
 *  references cc1's own globals.
 * ------------------------------------------------------------------ */

/* ================================================================== *
 * 22a. TEXT 0x000978 - 0x002AD8: THE TREE NORMALISER, THE CONSTANT
 *      FOLDER, emit() AND THE MACRO BYTE-CODE INTERPRETER
 *
 *  Added in a later pass.  Everything in this section was read
 *  instruction by instruction from CC1/text2.asm unless a claim is
 *  marked otherwise.  Eighteen functions live in 0x000978..0x002AD8;
 *  all eighteen have real bodies below.  Two of them (0x00118A and
 *  0x0005F4) are reached only through a function pointer and are
 *  therefore ABSENT from funcmap.txt - funcmap merges 0x00118A into
 *  the row for 0x001162, whose true size is 40 bytes, not 136.
 *
 *  Helpers that live outside this address range are declared here with
 *  an address-tagged name, so that whatever the owners of those ranges
 *  choose to call them cannot clash with these declarations.
 * ================================================================== */

struct node *leftmost_4E14(struct node *p);     /* 0x004E14   [V] */
void         forceload_2AD8(struct node *p);    /* 0x002AD8   [V] */
int          bitnum_2B2C(struct node *p);       /* 0x002B2C   [V] */
short        sizeop_73A8(short mod, short opc, struct node *p);
                                                /* 0x0073A8   [V] */
void         genadr_ind_4FA2(struct node *p, short a, short b,
                             char *ops);        /* 0x004FA2   [V] */
void         emit_pop_7212(void);               /* 0x007212   [V] */
int          modemiss_3AD6(long a, long b);     /* 0x003AD6   [V] */
void         printhex_4E5E(long v);             /* 0x004E5E   [V] */
int          okwithop_69B8(struct node *p, short op);
                                                /* 0x0069B8   [V] */
struct node *lastpass_5E86(struct node *p, short goal,
                           struct node *parent); /* 0x005E86  [I] */
void         f_4E78(struct node *p);            /* 0x004E78   [I] */

/* the three small constant pools the macro interpreter indexes  [V] */
extern long          modemask[28];      /* DATA 0x00CEC4, see tables */
extern unsigned short opprops[56];      /* DATA 0x00CF82             */
extern unsigned char macropool[];       /* DATA 0x00A91E, the macro
                                         * byte-code program pool     */
extern short         icons[3];          /* DATA 0x00CF34 {8,1,255}   */
extern long          lcons[2];          /* DATA 0x00CF3A {0xFFFF,
                                         *                0x80000000}*/
/* functions defined in this section */
struct node *mulreduce(struct node *p, struct node *keep,
                       struct node *cst);       /* 0x001090 */
short goalof(short op);                         /* 0x001162 */
int   log2const(struct node *p);                /* 0x00123E */
void  flatten(struct node *p, short op, short type,
              short *nop, short *nleaf,
              struct node **ops, struct node **leaves);  /* 0x001526 */
int   isconst(struct node *p);                  /* 0x001E8E */
long  grabnval(struct node *p);                 /* 0x001EBA */
int   isconstval(struct node *p, short v);      /* 0x001F1A */
struct node *mkconv(struct node *p);            /* 0x001F60 */

/*
 * ------------------------------------------------------------------
 * simpl - 0x000978, 1816 bytes, 27 callers.                      [V]
 *
 *  The tree normaliser.  It is a rewrite loop, not a single pass: the
 *  arms that change a node's shape jump back to `again` so the new
 *  shape is folded and re-dispatched.  Its 56-way switch is the table
 *  at DATA 0x00A0E8 (cc1-tables.md 1.2), indexed by n_op - 0x14 with
 *  bound 0x37, so ops 0x14..0x4B.
 *
 *  Third parameter: the parent node.  simpl never reads it; it is
 *  passed straight through to lastpass_5E86() at the tail, which is
 *  the only consumer.  Read at 0x001068.
 *
 *  NOTE, and it is a real one: the two "hoist an embedded assignment"
 *  blocks at 0x0009DA and 0x000A24 are DEAD CODE in this build.  They
 *  fire only when hascomma() returns non-zero; hascomma() (0x0011EA)
 *  ends by calling okwithop_69B8(), which returns 0 unless the node's
 *  op is 7 - and hascomma has already required that op be 0x45 or
 *  0x1E..0x27.  Both functions are short and both were transcribed in
 *  full, and okwithop has exactly one caller, so the chain is closed.
 *  The rewrite is therefore never performed.                     [V]
 * ------------------------------------------------------------------
 */
struct node *
simpl(struct node *p, short goal, struct node *parent)
{
    struct node *l, *r, *t;
    short g, op, type, n, swapped;

    g = goal;                                   /* 0x000984 */
    if (g == 8 || g == 6 || g == 7)             /* double/return/switch */
        g = 2;                                  /* -> plain rvalue */

again:                                          /* 0x00099C */
    p = pass0(p);                               /* fold this subtree   */
    op = p->n_op;
    if (op < 0x14)                              /* a leaf: nothing to do */
        goto walkout;                           /* 0x001058 */

    l = p->n_left;
    r = (op == O_FIELD) ? (struct node *)0 : p->n_right;
    type = p->n_type;

    if (hascomma(op, l)) {                      /* 0x0009CE - dead, see above */
        t = mknode(O_COMMA, l, l->n_type, l->n_val);
        t->n_right = p;
        p->n_left  = copynode(t->n_left->n_left);
        p = t;
        goto again;
    }
    if (hascomma(op, r)) {                      /* 0x000A18 - dead */
        t = mknode(O_COMMA, r, r->n_type, r->n_val);
        t->n_right = p;
        p->n_right = copynode(t->n_left->n_left);
        p = t;
        goto again;
    }

    switch (op) {                               /* table DATA 0x00A0E8 */

    case 0x4B:                                  /* 0x000A80 */
        p->n_left  = simpl(l, 2, p);
        p->n_right = simpl(r, 2, p);
        break;

    case O_CALL:                                /* 0x000A9E */
        p = docall(p, g);
        break;

    case O_FIELD:                               /* 0x000AB0 */
        p->n_left = simpl(l, g, p);
        break;

    case O_QUEST:                               /* 0x000AC8 */
        p->n_left = simpl(l, 9, p);             /* the condition */
        if (r->n_op != O_COLON)
            interr("no ':'");                   /* 0x000AE4 */
        r->n_left  = simpl(r->n_left,  g, r);
        r->n_right = simpl(r->n_right, g, r);
        break;

    case O_COLON:                               /* 0x000B22 */
        error("misplaced ':' operator");
        p->n_op = O_COMMA;
        /* FALLTHROUGH into the comma arm - this is how cc1 recovers */
    case O_COMMA:                               /* 0x000B34 */
        if (isconst(l) || l->n_op == 3) {       /* a constant left half */
            p = r;                              /* has no effect: drop it */
            goto again;
        }
        p->n_left  = simpl(l, 0, p);            /* for effect only */
        p->n_right = simpl(r, g, p);
        break;

    case O_NOT:                                 /* 0x000B68 */
        if (g != 9) {                           /* value context: */
            p = notnode(p);                     /*   !x -> x ? 1 : 0  */
            goto again;
        }
        l = simpl(l, 9, p);
        goto collapse;                          /* !!x -> x */

    case O_NEG:                                 /* 0x000B84 */
    case O_COMPL:
        l = simpl(l, (goal == 8) ? 8 : 2, p);
        goto collapse;                          /* --x -> x, ~~x -> x */

    case O_CAST:                                /* 0x000BC4 */
    case O_CONV:
        if (l->n_op == O_COMMA) {
            /* push the conversion through:  (a, b)  ->  (a, (T)b)   */
            t = l;
            for (;;) {
                t->n_type = p->n_type;          /* 0x000BCC / 0x000BDE */
                if (t->n_right->n_op != O_COMMA)
                    break;
                t = t->n_right;
            }
            p->n_left  = t->n_right;
            t->n_right = p;
            p = l;
            goto again;
        }
        if (l->n_op == O_QUEST) {
            /* distribute it into both arms:  c?a:b -> c?(T)a:(T)b   */
            t = l;                              /* 0x000BFE */
            t->n_type = p->n_type;
            t = t->n_right;                     /* the ':' node */
            t->n_type = p->n_type;
            p->n_left  = t->n_left;
            t->n_left  = p;
            t->n_right = mknode(p->n_op, t->n_right, p->n_type, 0);
            /* 0x000C28 pushes only 8 bytes: the 4th argument of
             * mknode() is NOT passed here.  K&R C, so legal in 1986. */
            p = l;
            goto again;
        }
        l = simpl(l, 2, p);
        if (l->n_type == p->n_type && l->n_val == p->n_val) {
            /* the conversion changes nothing: delete the node */
            p = l;                              /* 0x000C6A */
            goto again;
        }
        p->n_left = l;
        break;

    case O_ANDAND:                              /* 0x000C6E */
    case O_OROR:
        if (g != 9) {                           /* value context */
            p = notnode(p);
            goto again;
        }
        p->n_left  = simpl(l, 9, p);
        p->n_right = simpl(r, 9, p);
        break;

    case O_POSTINC:                             /* 0x000C94 */
    case O_POSTDEC:
        if (g == 0)                             /* value unused: */
            p->n_op -= 2;                       /*   @++ -> ++@   */
        /* FALLTHROUGH */
    case O_PREINC:                              /* 0x000C9A */
    case O_PREDEC:
        /* NB: `op` is deliberately NOT reloaded - the machine code
         * keeps the ORIGINAL opcode in d7 across the 0xC98 rewrite. */
        p->n_left = simpl(l, 4, p);             /* an lvalue */
        if (typeflags[type] & 0x08) {           /* float or double */
            p->n_op = (op == O_PREINC || op == O_POSTINC)
                        ? O_ADDA : O_SUBA;      /*  f += 1 / f -= 1  */
            if (op == O_POSTINC || op == O_POSTDEC) {
                /* the postfix value is the OLD one: (f += 1) - 1    */
                p->n_left  = copynode(p);
                p->n_right = mknode(O_CONV, iconst(1), 7, 0);
                p->n_op    = (op == O_POSTINC) ? O_SUB : O_ADD;
            }
            goto again;
        }
        p->n_right = simpl(skipconv(r), 5, p);
        break;

    case O_ADDR:                                /* 0x000D3C */
        l = simpl(l, (goal == 8) ? 8 : 4, p);
        if (l->n_op == O_IND)                   /* &*x -> x */
            goto collapse2;
        p->n_left = l;                          /* 0x000BBC */
        break;

    case O_IND:                                 /* 0x000D64 */
        l = simpl(l, (goal == 8) ? 8 : 5, p);
        if (l->n_op == O_ADDR)                  /* *&x -> x */
            goto collapse2;
        p->n_left = l;                          /* 0x000BBC */
        break;

    case 0x45:                                  /* 0x000D8C - plain "=" */
        p->n_left  = simpl(l, 4, p);            /* destination: lvalue */
        p->n_right = simpl(r, 2, p);
        break;

    case O_DIV: case O_REM:                     /* 0x000D94 */
    case 0x21:  case 0x22:                      /*  /=   %=  */
        l = simpl(l, goalof(op), p);
        r = simpl(r, 5, p);
        n = log2const(r);
        if (n >= 0 && (n == 0 || (typeflags[type] & 0x04))) {
            /* an unsigned divide/remainder by a power of two */
            if (op == O_DIV || op == 0x21) {
                p->n_op   += 6;                 /*  /  -> >>,  /= -> >>= */
                p->n_left  = l;
                p->n_right = iconst(n);
            } else {
                p->n_op   += 1;                 /*  %  -> &,   %= -> &=  */
                p->n_left  = l;
                p->n_right = mkconst(type, (1L << n) - 1, 0);
                /* 0x000E16 passes only (type, value): 6 bytes. */
            }
            goto again;
        }
        p->n_left = l; p->n_right = r;
        break;

    case O_MUL: case 0x20:                      /* 0x000E32   *  and  *= */
        l = simpl(l, goalof(op), p);
        r = simpl(r, 5, p);
        if ((t = mulreduce(p, l, r)) != 0) { p = t; goto again; }
        if (op == O_MUL
            && (t = mulreduce(p, r, l)) != 0) { p = t; goto again; }
        p->n_left = l; p->n_right = r;
        break;

    case O_ADD: case O_SUB: case O_AND:         /* 0x000E9C */
    case O_OR:  case O_XOR: case O_LSH: case O_RSH:
        l = simpl(l, (goal == 8) ? 8 : 2, p);
        r = simpl(r, (goal == 8) ? 8 : 5, p);
        if (isconstval(r, 0)) {
            if (op == O_AND) {                  /*  x & 0  ->  0   */
                r->n_type = type;
                r->n_val  = p->n_val;
                p = r;
                goto again;
            }
            /*  x+0  x-0  x|0  x^0  x<<0  x>>0   ->   x            */
            l->n_type = type;
            l->n_val  = p->n_val;
            p = l;
            goto again;
        }
        if (op == O_SUB && r->n_op == L_ICON
            && (!(typeflags[r->n_type] & 0x04)
                || *(short *)&r->n_left >= 0)) {  /* 0x000F30 */
            /*  x - c   ->   x + (-c)                              */
            p->n_op--;                          /* 0x15 -> 0x14 */
            p->n_type = 2;                      /* 0x000F3C: verified
                                                 * `move.b d0,$2(a5)`,
                                                 * i.e. the SUM is retyped
                                                 * S16.  pass0() re-runs
                                                 * mergetype() on it on the
                                                 * way back round, which is
                                                 * why this is harmless. */
            *(short *)&r->n_left = - *(short *)&r->n_left;
            prepass(r);
            p->n_left = l; p->n_right = r;
            goto again;
        }
        p->n_left = l; p->n_right = r;
        break;

    case O_ADDA: case O_SUBA:                   /* 0x000F60 */
    case 0x23: case 0x24: case 0x25: case 0x26: case 0x27:
        l = simpl(l, 4, p);
        r = simpl(r, 5, p);
        if (!isconstval(r, 0)) { p->n_left = l; p->n_right = r; break; }
        if (op == 0x23) {                       /*  x &= 0  ->  x = 0  */
            p->n_op   = 0x45;
            p->n_left = l; p->n_right = r;
            goto again;
        }
        /*  x += 0,  x -= 0,  x |= 0, ...   ->   x                 */
        l->n_type = type;
        l->n_val  = p->n_val;
        p = l;
        goto again;

    case O_EQ: case O_NE: case O_GT: case O_GE: /* 0x000FA8 */
    case O_LE: case O_LT: case O_UGT: case O_UGE:
    case O_ULE: case O_ULT:
        if (g != 9) {                           /* value context */
            p = notnode(p);                     /*  ->  cond ? 1 : 0  */
            goto again;
        }
        l = pass0(l);
        r = pass0(r);
        swapped = isconstval(l, 0);
        if (swapped || isconstval(r, 0)) {
            if (swapped) {
                /* put the constant zero on the right */
                op = p->n_op = swapcmp[op - O_EQ];
                t = l; l = r; r = t;
            }
            if (op == O_EQ || op == O_NE) {
                /* "x == 0" wants x itself evaluated as a condition */
                p->n_left = simpl(l, 9, p);
                p->n_right = simpl(r, 5, p);
                break;
            }
        }
        p->n_left  = simpl(l, 2, p);
        p->n_right = simpl(r, 5, p);
        break;

    default:                                    /* 0x00104C: ops 0x44,
                                                 * 0x46..0x4A - nothing */
        break;
    }

    p = pass0(p);                               /* 0x00104C */

walkout:                                        /* 0x001058 */
    walk(p, prepass);
    if ((t = lastpass_5E86(p, goal, parent)) != 0) {
        p = t;
        goto again;
    }
    return p;

collapse:                                       /* 0x000BA4 */
    /* the child turned into the same operator: the two cancel */
    if (l->n_op != op) {
        p->n_left = l;                          /* 0x000BBC */
        p = pass0(p);
        goto walkout;
    }
collapse2:                                      /* 0x000BA8 */
    l = l->n_left;
    l->n_type = p->n_type;
    l->n_val  = p->n_val;
    p = l;
    goto again;
}

/*
 * mulreduce - 0x001090, 114 bytes.  Strength-reduces a multiply.  [V]
 *      x * 0   ->  0                (and  x *= 0  ->  x = 0)
 *      x * 2^n ->  x << n           (and  x *= 2^n -> x <<= n)
 * Returns 0 when neither applies.  `cst` is the operand tested; simpl
 * calls it twice for `*`, once with each operand, because `*` commutes.
 */
struct node *
mulreduce(struct node *p, struct node *keep, struct node *cst)
{
    short n;

    if (isconstval(cst, 0)) {                   /* 0x0010A4 */
        if (p->n_op == 0x20) {                  /*  x *= 0   ->   x = 0 */
            p->n_op = 0x45;
            return p;
        }
        cst->n_type = p->n_type;                /*  x * 0    ->   0     */
        cst->n_val  = p->n_val;
        return cst;
    }
    if ((n = log2const(cst)) < 0)               /* 0x0010D4 */
        return (struct node *)0;
    p->n_op   += 6;                             /*  * -> <<,  *= -> <<= */
    p->n_left  = keep;
    p->n_right = iconst(n);
    return p;
}

/*
 * notnode - 0x001102, 96 bytes.                                   [V]
 * Materialises a condition as a value:   p   ->   p ? 1 : 0.
 * Used for `!`, `&&` and `||` and for every comparison when the goal
 * is not 9 (branch).  Both constants are type 2 (S16).
 */
struct node *
notnode(struct node *p)
{
    struct node *c;

    c = mknode(O_COLON, iconst(1), 2, 0);       /* 0x001126 */
    c->n_right = iconst(0);
    p = mknode(O_QUEST, p, 2, 0);               /* 0x001148 */
    p->n_right = c;
    return p;
}

/*
 * goalof - 0x001162, 40 bytes.                                    [V]
 * The goal to hand the LEFT child of an arithmetic node: a compound
 * assignment needs an lvalue (4), anything else an rvalue (2).
 *
 * funcmap.txt gives this function a size of 136 bytes; that is wrong.
 * It ends at its rts at 0x001188 and 0x00118A is a separate function.
 */
short
goalof(short op)
{
    return (op >= 0x1E && op <= 0x27) ? 4 : 2;
}

/*
 * pass2 - 0x00118A, 96 bytes.                                     [V]
 *
 *  A walk() callback - it appears in NO call site in the binary, only
 *  as the immediate `move.l #$118a,-(a7)` at 0x000948 inside
 *  simplify().  That is exactly the shape BRIEF.md warns about, and it
 *  is why funcmap.txt does not list it.
 *
 *  What it does:  x + (negative signed constant)  ->  x - constant,
 *  and the same for `+=`.  The constant must be an int constant
 *  (op 1) of a SIGNED type whose value is negative.
 */
void
pass2(struct node *p)
{
    struct node *r;

    if (p->n_op != O_ADD && p->n_op != O_ADDA)  /* 0x001196 */
        return;
    r = p->n_right;
    if (r->n_op != L_ICON)                      /* 0x0011A6 */
        return;
    if (typeflags[r->n_type] & 0x04)            /* unsigned: leave it */
        return;
    if (*(short *)&r->n_left >= 0)              /* 0x0011C4 */
        return;
    p->n_op++;                                  /*  + -> -,  += -> -=  */
    *(short *)&r->n_left = - *(short *)&r->n_left;
    prepass(r);
}

/*
 * hascomma - 0x0011EA, 84 bytes.                                  [V]
 *
 *  The name in the existing forward declaration is a guess and it is
 *  wrong: nothing here concerns the comma operator.  The test is
 *
 *      op is  0x45 (plain "=")  or  0x14..0x1D (a binary arithmetic op)
 *      AND p is  0x45  or  0x1E..0x27 (a compound assignment)
 *      AND okwithop_69B8(p, op)
 *
 *  and okwithop_69B8() opens with `if (p->n_op != 7) return 0;`.  The
 *  second test above has already forced p->n_op into {0x45, 0x1E..0x27},
 *  so the third can never succeed: **hascomma() always returns 0**, and
 *  the two arms in simpl() that call it are unreachable.  Both
 *  functions are transcribed in full and okwithop has exactly one
 *  caller (0x00122C), so this is a closed argument, not a guess.
 */
int
hascomma(short op, struct node *p)
{
    short o;

    if (op != 0x45 && (op < 0x14 || op > 0x1D)) return 0;
    if (p == 0)                                 return 0;
    o = p->n_op;
    if (o != 0x45 && (o < 0x1E || o > 0x27))    return 0;
    return okwithop_69B8(p, op);
}

/*
 * log2const - 0x00123E, 90 bytes.                                 [V]
 * If p is a constant that is an exact power of two, return its base-2
 * logarithm; otherwise -1.  Zero and negatives are rejected by the
 * `< 1` test, and the classic `v & (v-1)` trick rejects the rest.
 */
int
log2const(struct node *p)
{
    long v;
    short n;

    if (!isconst(p))                    return -1;
    v = grabnval(p);
    if (v < 1)                          return -1;
    if (v & (v - 1))                    return -1;
    for (n = 0; !(v & 1); v >>= 1)
        n++;
    return n;
}

/*
 * ------------------------------------------------------------------
 * pass0 - 0x001298, 654 bytes.                                   [V]
 *
 *  The constant folder AND the re-associator.  Its frame tiles
 *  exactly: 12 bytes of saved a3-a5, then ops[20] at -0xAE, leaves[20]
 *  at -0x5E and 14 bytes of scalars at -0x0E, which is 0xBA, the exact
 *  `link` displacement.  That is how the two arrays are known to hold
 *  20 entries each - the same 20 that flatten() enforces with
 *  fatal("associative expression too complex").
 * ------------------------------------------------------------------
 */
struct node *
pass0(struct node *p)
{
    struct node *ops[20], *leaves[20], **q, *t, *l;
    short op, nop, nleaf, i;
    long v;

    op = p->n_op;
    if (op == O_NEG && p->n_left->n_op == 3) {  /* 0x0012A8: -(double) */
        p = p->n_left;
        *(char *)&p->n_left ^= 0x80;            /* flip the IEEE sign bit */
        return p;
    }
    if (op < 0x14)                              /* a leaf */
        return p;
    if (typeflags[p->n_type] & 0x08)            /* float: never folded */
        return p;

    if (op == O_CONV || op == O_CAST) {         /* 0x0012EE */
        l = p->n_left;
        if (l->n_op == L_ICON || l->n_op == L_LCON) {
            v = grabnval(l);
            t = (typeflags[p->n_type] & 0x01)
                    ? lconst(v) : iconst((short)v);
            t->n_type = p->n_type;
            t->n_val  = p->n_val;
            return t;
        }
    }

    if (op != O_ADD && op != O_MUL && op != O_AND
        && op != O_OR  && op != O_XOR) {        /* 0x00136C */
        /* not associative: try to fold this one node and stop */
        t = foldconst(op, p->n_left, p->n_right);
        if (t == 0)
            return p;
        t->n_type = p->n_type;
        t->n_val  = p->n_val;
        return t;
    }

    /* + * & | ^ : flatten the whole run, fold the tail, rebuild */
    nop = 0; nleaf = 0;                         /* 0x0013B4 */
    flatten(p, op, p->n_type, &nop, &nleaf, ops, leaves);
    nleaf--;
    q = &leaves[nleaf];
    for (i = nleaf; i > 0; i--) {               /* 0x001406 */
        t = foldconst(op, q[0], q[-1]);
        if (t == 0)
            break;
        nleaf--;
        *--q = t;
    }
    p = *q;

    if (op == O_ADD || op == O_OR || op == O_XOR) {
        if (nleaf > 0 && isconstval(p, 0))      /* x+0, x|0, x^0 */
            nleaf--;
    }
    if (nleaf <= 0)
        return leaves[0];

    if (op == O_MUL || op == O_AND) {           /* 0x001476 */
        if (isconstval(p, 0))                   /* x*0 -> 0, x&0 -> 0 */
            return p;
        if (op == O_MUL && nleaf > 0 && isconstval(p, 1))
            nleaf--;                            /* x*1 -> x */
    }
    if (nleaf <= 0)
        return leaves[0];

    q = &leaves[0];                             /* 0x0014C2 */
    p = leaves[0];
    for (i = 0; i < nleaf; i++) {
        t = ops[i];
        q++;
        t->n_right = *q;
        t->n_left  = p;
        p = t;
        if (op == O_ADD && p->n_type != 13)     /* 13 == Ptb */
            mergetype(p);
    }
    return p;
}

/*
 * flatten - 0x001526, 312 bytes, recursive.                       [V]
 *
 *  Walks a run of one associative operator and splits it into
 *      ops[]     the interior operator nodes, in pre-order
 *      leaves[]  the operands
 *  Both are capped at 20 entries; overflowing either is
 *  fatal("associative expression too complex") - a cc1 diagnostic that
 *  now has a cause attached to it.
 *
 *  The insertion into leaves[] is not an append: everything whose op
 *  is >= 5 bubbles toward index 0, so the small leaves (op < 5, the
 *  constants) collect at the high end, which is exactly where pass0()
 *  starts folding.  Two operands refuse to be moved past a neighbour:
 *  an `&@` will not pass a non-simple node, and an `*@` will not pass
 *  another `*@`.  Both restrictions exist so that reassociation cannot
 *  move a memory reference across another one.                   [S]
 */
void
flatten(struct node *p, short op, short type, short *nop, short *nleaf,
        struct node **ops, struct node **leaves)
{
    short i, k;
    struct node *q;

    if (p->n_op == op && p->n_type == type) {   /* 0x00153A */
        i = (*nop)++;
        if (i >= 20)
            fatal("associative expression too complex");
        ops[i] = p;
        flatten(p->n_left,  op, type, nop, nleaf, ops, leaves);
        flatten(p->n_right, op, type, nop, nleaf, ops, leaves);
        return;
    }
    k = (*nleaf)++;                             /* 0x0015CC */
    if (k >= 20)
        fatal("associative expression too complex");
    if (p->n_op >= 5) {
        while (k > 0) {                         /* 0x0015FC */
            q = leaves[k - 1];
            if (p->n_op == O_ADDR && q->n_op >= 5) break;
            if (p->n_op == O_IND  && q->n_op == O_IND) break;
            leaves[k] = q;
            k--;
        }
    }
    leaves[k] = p;
}

/*
 * ------------------------------------------------------------------
 * foldconst - 0x00165E, 632 bytes.                               [V]
 *
 *  Folds one operator over one or two constant operands.  Returns the
 *  new node, or 0 when nothing could be folded.  Its 45-arm switch is
 *  the jump table at DATA 0x00A1C8 (cc1-tables.md 1.3), indexed by
 *  op - 0x14 with bound 0x2C.
 *
 *  Everything is computed in `long`, and the result is emitted as a
 *  long constant only when one of the operands was one AND the
 *  operator is not `&&`, `||` or a comparison - those always produce
 *  an int.  The result carries the WIDER of the two operand types.
 * ------------------------------------------------------------------
 */
struct node *
foldconst(short op, struct node *l, struct node *r)
{
    struct node *t;
    long lv, rv;
    short type, islong;

    if ((t = foldconst2(op, l, r)) != 0)        /* &sym +/- const */
        return t;

    islong = 0;
    if (l->n_op != L_ICON && l->n_op != L_LCON) /* 0x00168A */
        return (struct node *)0;
    lv   = grabnval(l);
    type = l->n_type;
    if (l->n_op == L_LCON)
        islong++;

    if (op == O_QUEST)                          /* 0x0016C4 */
        return lv ? r->n_left : r->n_right;     /* r is the ':' node */

    rv = 0;
    if (r != 0) {                               /* 0x0016EA */
        if (r->n_op != L_ICON && r->n_op != L_LCON)
            return (struct node *)0;
        rv = grabnval(r);
        if (type < r->n_type)
            type = r->n_type;
        if (r->n_op == L_LCON)
            islong++;
    }
    if ((unsigned short)(op - 0x14) > 0x2C)     /* 0x00173A */
        return (struct node *)0;

    switch (op) {                               /* table DATA 0x00A1C8 */
    case O_COMPL:   lv = ~lv;                     break;   /* 0x0017A2 */
    case O_NOT:     lv = !lv;                     break;   /* 0x0017AE */
    case O_NEG:     lv = -lv;                     break;   /* 0x0017BC */
    case O_ADD:     lv += rv;                     break;
    case O_SUB:     lv -= rv;                     break;
    /* the three long-arithmetic helpers the 68000 lacks; the machine
     * code calls them as f(lv, &rv) and they return in d0.           */
    case O_MUL:     lv = lv * rv;                 break;   /* 0x009718 */
    case O_DIV:     if (rv == 0) return (struct node *)0;
                    lv = lv / rv;                 break;   /* 0x0096D4 */
    case O_REM:     if (rv == 0) return (struct node *)0;
                    lv = lv % rv;                 break;   /* 0x00974E */
    case O_AND:     lv &= rv;                     break;
    case O_OR:      lv |= rv;                     break;
    case O_XOR:     lv ^= rv;                     break;
    case O_LSH:     lv <<= (short)rv;             break;
    case O_RSH:     lv >>= (short)rv;             break;   /* always ASR */
    case O_EQ:      lv = (lv == rv);              break;
    case O_NE:      lv = (lv != rv);              break;
    case O_GT:      lv = (lv >  rv);              break;
    case O_GE:      lv = (lv >= rv);              break;
    case O_LE:      lv = (lv <= rv);              break;
    case O_LT:      lv = (lv <  rv);              break;
    case O_ANDAND:  lv = (lv && rv);              break;   /* 0x0018B4 */
    case O_OROR:    lv = (lv || rv);              break;   /* 0x0018C0 */
    default:        return (struct node *)0;
    }

    if (islong && op != O_ANDAND && op != O_OROR
        && (op < O_EQ || op > O_ULT))
        t = lconst(lv);                         /* 0x00177C */
    else
        t = iconst((short)lv);                  /* 0x00178A */
    t->n_type = type;
    return t;
}

/*
 * foldconst2 - 0x0018D6, 184 bytes.                               [V]
 *
 *  Folds a constant into the OFFSET WORD of a symbol reference:
 *
 *      &sym + c   ->   &sym            with sym's +0x12 word += c
 *      &sym - c   ->   &sym            with sym's +0x12 word -= c
 *      c + &sym   ->   &sym            likewise
 *
 *  Only leaf ops 5 and 6 qualify, i.e. exactly the two leaf kinds
 *  whose payload starts with a word at +0x12 (see getnode()).  So the
 *  word at +0x12 of a leaf-5/leaf-6 node is a byte OFFSET, and that is
 *  how cc1 turns `&structvar.member` into a single addressing mode.
 */
struct node *
foldconst2(short op, struct node *l, struct node *r)
{
    struct node *b;

    if (op != O_ADD && op != O_SUB)
        return (struct node *)0;

    if (l->n_op == O_ADDR && (r->n_op == L_LCON || r->n_op == L_ICON)) {
        b = l->n_left;
        if (b->n_op == 5 || b->n_op == 6) {
            short d = (short)grabnval(r);
            if (op == O_ADD) *(short *)&b->n_left += d;
            else             *(short *)&b->n_left -= d;
            return l;
        }
    }
    if (op == O_ADD && r->n_op == O_ADDR
        && (l->n_op == L_LCON || l->n_op == L_ICON)) {
        b = r->n_left;
        if (b->n_op == 5 || b->n_op == 6) {
            *(short *)&b->n_left += (short)grabnval(l);
            return r;
        }
    }
    return (struct node *)0;
}

/*
 * ------------------------------------------------------------------
 * rescan - 0x00198E, 758 bytes.                                  [V]
 *
 *  The third pass over a normalised tree: it re-computes the goal for
 *  every child out of opprops[] (DATA 0x00CF82) and inserts the
 *  op-0x49 "materialise" nodes where the addressing-mode set says the
 *  operand cannot be used where it stands.
 *
 *  The goal for each child is packed into opprops[]:  bits 5..9 give
 *  the LEFT child's goal, bits 0..4 the RIGHT child's, with two escape
 *  values -- 10 means "inherit the parent's goal" and 12 means "ask
 *  getldown()/getrdown()".  This is the first reading of what those
 *  property words contain, and it accounts for the two 5-bit fields;
 *  the remaining bits of the word are still unread.              [V]
 *
 *  Note the third parameter.  rescan's body never touches it; three of
 *  its four call sites push only two arguments and simplify() (at
 *  0x000960) pushes three.  The declaration is kept at three so that
 *  simplify()'s transcription still compiles.
 * ------------------------------------------------------------------
 */
struct node *
rescan(struct node *p, short goal, struct node *unused)
{
    struct node *q, *base, *r;
    short g, op, lgoal, rgoal, isptr;
    unsigned short props;
    long mode;

    g = goal;
    if (g == 8 || g == 6 || g == 7)
        g = 2;
    op = p->n_op;

    if ((op == O_EQ || op == O_NE) && isconstval(p->n_right, 0)) {
        /* "x == 0" / "x != 0": the left side is a condition, not a value */
        q = p->n_left;                          /* 0x0019E4 */
        while (q->n_op == 0x49)
            q = q->n_left;
        p->n_left = rescan(q, 9, (struct node *)0);
        return p;
    }

    if (op >= 0x14) {                           /* 0x001A26 */
        props = opprops[op - 0x14];
        lgoal = (props >> 5) & 0x1F;
        if (lgoal == 10)      lgoal = g;
        else if (lgoal == 12) lgoal = getldown(p);      /* + g, ignored */
        rgoal = props & 0x1F;
        if (rgoal == 10) {
            rgoal = g;
            if (op == O_QUEST && (rgoal == 4 || rgoal == 5))
                rgoal = 2;                      /* 0x001A96 */
        } else if (rgoal == 12) {
            rgoal = getrdown(p);                /* + g, ignored */
        }
        q = p->n_left;
        while (q->n_op == 0x49) q = q->n_left;
        p->n_left = rescan(q, lgoal, (struct node *)0);
        if (op != O_FIELD && (q = p->n_right) != 0) {
            while (q->n_op == 0x49) q = q->n_left;
            p->n_right = rescan(q, rgoal, (struct node *)0);
        }
    }

    if (goal == 8)          return p;           /* 0x001B1E */
    if (p->n_op == 0x49)    return p;
    mode = p->n_mode;
    if ((mode & 0x0C01F801L) == 0)  return p;

    if ((mode & 0x0C01F800L) == 0) {            /* 0x001B44 */
        base  = leftmost_4E14(p);
        isptr = 0;
        q = p;
        for (;;) {                              /* 0x001B68 */
            r = q->n_right;
            if (r != 0 && (typeflags[r->n_type] & 0x80))
                isptr = 1;
            if (q->n_left == base)
                break;
            q = q->n_left;
        }
        mode = base->n_mode;
        if ((mode & 0x0C01F801L) != 0 && base->n_op != 0x49) {
            base = mkconv(base);                /* 0x001BDE */
            prepass(base);
            q->n_left = base;
        }
        if ((base->n_op == 0x49 || base->n_op == O_CONV
             || base->n_op == O_CAST) && !isptr)
            settypeptr(base);                   /* 0x001C2E */
    }

    if (goal == 4 || goal == 5)  return p;      /* 0x001C3A */
    if (p->n_op == 0x49)         return p;
    p = mkconv(p);                              /* 0x001C50 */
    if (goal == 3)
        f_4E78(p);
    prepass(p);
    return p;
}

/* isconst - 0x001E8E: an integer or long constant leaf.           [V] */
int
isconst(struct node *p)
{
    return p->n_op == L_ICON || p->n_op == L_LCON;
}

/*
 * grabnval - 0x001EBA, 96 bytes.                                  [V]
 * The value of a constant leaf, always widened to long.  An op-1 leaf
 * is zero-extended when typeflags says the type is unsigned and
 * sign-extended otherwise; an op-2 leaf is already 32 bits.  Anything
 * else is interr("grabnval") - and that string at DATA 0x00A7F1 is one
 * of the very few ORIGINAL identifiers surviving in this binary, so
 * this function really was called `grabnval`.
 */
long
grabnval(struct node *p)
{
    if (p->n_op == L_ICON) {
        if (typeflags[p->n_type] & 0x04)
            return (long)(unsigned short) *(short *)&p->n_left;
        return (long) *(short *)&p->n_left;
    }
    if (p->n_op == L_LCON)
        return *(long *)&p->n_left;
    interr("grabnval");
    return 0;
}

/* isconstval - 0x001F1A: p is the constant v.                     [V] */
int
isconstval(struct node *p, short v)
{
    return isconst(p) && grabnval(p) == (long)v;
}

/*
 * mkconv - 0x001F60, 50 bytes.                                    [V]
 * Wraps a node in an op-0x49 node of the same type and width.  Op 0x49
 * is cc1's own "put this where it can be used" marker: it has no
 * opname, it is skipped by every tree walk that looks for structure,
 * and emit() has a special arm for it.
 */
struct node *
mkconv(struct node *p)
{
    return mknode(0x49, p, p->n_type, p->n_val);
}

/*
 * ------------------------------------------------------------------
 * emit - 0x001F92, 854 bytes, 18 callers.                        [V]
 *
 *  The bridge between a matched tree and the macro interpreter.  It
 *  handles, itself and without any pattern:
 *      the comma operator      - evaluate left for effect, loop
 *      the ?: operator         - two labels and a jump
 *      the whole of branch context (goal 9): !, &&, ||, the ten
 *          comparisons, and constant conditions
 *  and then either calls outcall() (for a Call node) or macro().
 *
 *  The single most informative line in it is 0x002262:
 *
 *          goal = cmp - 0x1B;
 *
 *  When cc1 is emitting a conditional branch, the goal handed to
 *  macro() is NOT a goal at all - it is the COMPARISON OPERATOR minus
 *  0x1B, so goals 13..22 mean "branch on ==, !=, >, >=, <=, <, +>,
 *  +>=, +<=, +<".  That is why macro op 0xD8 tests `goal >= 13` and
 *  why macro ops 0xE8..0xEC index opcodetab[] at row `goal + 7`.
 * ------------------------------------------------------------------
 */
void
emit(struct node *p, short goal, short sense, short lab)
{
    struct node *q;
    short op, cmp, l1, l2;

top:                                            /* 0x001F9E */
    op = p->n_op;

    if (op == O_COMMA) {                        /* 0x001FA2 */
        emit(p->n_left, 0, 0, 0);
        p = p->n_right;
        goto top;
    }

    if (op == O_QUEST) {                        /* 0x001FC2 */
        l1 = newlabel();
        l2 = newlabel();
        emit(p->n_left, 9, 0, l1);              /* false falls to l1 */
        q = p->n_right;                         /* the ':' node */
        emit(q->n_left, goal, sense, lab);
        emitjump(l2);
        outlabel(l1);
        emit(q->n_right, goal, sense, lab);
        outlabel(l2);
        return;
    }

    if (goal == 9) {                            /* 0x002056  branch */

        if (op == O_NOT) {                      /* 0x002060 */
            sense = !sense;
            p = p->n_left;
            goto top;
        }

        if (op == 0x49) {                       /* 0x00207E */
            q = p->n_left;
            if (q->n_op == L_ICON || q->n_op == L_LCON) {
                if ((grabnval(q) != 0) == sense)
                    emitjump(lab);              /* constant condition */
                return;
            }
        }

        if (op == O_ANDAND || op == O_OROR) {   /* 0x0020BC */
            if (sense == (op == O_OROR)) {
                /* both halves branch to the same place */
                emit(p->n_left,  9, sense, lab);
                emit(p->n_right, 9, sense, lab);
                return;
            }
            l1 = newlabel();                    /* 0x002114 */
            emit(p->n_left,  9, !sense, l1);
            emit(p->n_right, 9,  sense, lab);
            outlabel(l1);
            return;
        }

        cmp = O_NE;                             /* 0x002164: default */
        if (op >= O_EQ && op <= O_ULT) {
            cmp = op;
            if (isconstval(p->n_right, 0)
                && p->n_left->n_op != O_QUEST) {
                if      (cmp == O_ULE) cmp = O_EQ;   /* +<= 0  is  == 0 */
                else if (cmp == O_UGT) cmp = O_NE;   /* +>  0  is  != 0 */
                p = p->n_left;                  /* 0x0021BA */
                q = p;
                while (q->n_op == O_COMMA)
                    q = q->n_right;
                op = q->n_op;
                if ((op >= O_EQ && op <= O_ULT) || op == O_NOT
                    || op == O_ANDAND || op == O_OROR) {
                    switch (cmp) {              /* table DATA 0x00A27C,
                                                 * 9 entries, index
                                                 * cmp - 0x28          */
                    case O_EQ: case O_LE: case O_ULE:
                        sense = !sense;         /* 0x00220C */
                        goto top;
                    case O_NE: case O_GT: case O_UGT:
                        goto top;               /* 0x001F9E */
                    default:                    /* >= < +>= : 0x002220 */
                        break;
                    }
                }
            }
        }

        if (!sense)                             /* 0x002220 */
            cmp = negcmp[cmp - O_EQ];
        while (p->n_op == O_COMMA) {            /* 0x00223E */
            emit(p->n_left, 0, 0, 0);
            p = p->n_right;
        }
        op   = p->n_op;
        goal = cmp - 0x1B;                      /* 0x002262 - see above */
    }

    if (op == O_CALL) {                         /* 0x00226E */
        outcall(p);
        /* 0x00227E actually pushes (p, goal, lab) - eight bytes.  The
         * forward declaration of outcall() above is one-argument; it is
         * not corrected here because 0x007002 is outside this range. */
        return;
    }

    if (op == 0x4A) {                           /* 0x002286 */
        emit(p->n_left, 2, 0, 0);
        q = p->n_left;
        q->n_op = 7;                            /* now a register leaf */
        *(short *)&q->n_left = q->n_reg2;
        walk(p, prepass);
    }

    macro(p, goal, lab);                        /* 0x0022CC */
}

/*
 * ==================================================================
 * macro - 0x0022E8, 2032 bytes, one caller (emit, at 0x0022D6).  [V]
 *
 *  THE INSTRUCTION EMITTER.  Every 68000 instruction cc1 produces
 *  comes out of this function.  The matched rule's +0x0A field points
 *  at a byte-code program in the pool at DATA 0x00A91E; this
 *  interprets it.
 *
 *  Frame, all 100 bytes of it, verified to tile exactly:
 *
 *      -0x04  tp        the matched rule (node->n_patp)
 *      -0x08  lmode     left child's n_mode
 *      -0x0C  rmode     right child's n_mode
 *      -0x10  lreq      modemask[tp->b6 - 1]
 *      -0x14  rreq      modemask[tp->b8 - 1]
 *      -0x18  opnode    the node the next operand is built from
 *      -0x1A  op0       the node's own n_op, saved before rewriting
 *      -0x1C  lab1      lazily allocated label 1, init -1
 *      -0x1E  lab2      lazily allocated label 2, init -1
 *      -0x22  pc        the byte-code pointer
 *      -0x24  c         the byte just fetched
 *      -0x26  skipping
 *      -0x28  opc       the machine opcode being assembled
 *      -0x2A  sizemod   0 / 0xEF / 0xF0 / 0xF1
 *      -0x2C  nopnd     operands emitted for this instruction
 *      -0x2E  nmods     modifier count for genadr()
 *      -0x30  indflag   set by macro op 0xE5
 *      -0x32  nbuf      bytes in buf[]
 *      -0x3A  buf[8]    modifier bytes for genadr()
 *      -0x3C  tmp
 *      -0x3E  fmask     bit mask of a Field node
 *      -0x58  opn       a 26-BYTE FAKE NODE built on the stack, from
 *                       which most operands are emitted
 *
 *  The fake node is the key to reading the operand ops: they fill in
 *  opn.n_op / opn.n_type / the word at +0x12 / the byte at +0x14 / the
 *  long at +0x16 and hand &opn to genadr(), so the leaf kinds they
 *  build are exactly the leaf kinds getnode() reads from cc0:
 *      op 1 = int constant, op 2 = long constant, op 5 = label,
 *      op 6 = named symbol, op 7 = register.
 * ==================================================================
 */
void
macro(struct node *p, short goal, short lab)
{
    struct node opn;                    /* the fake operand node, -0x58 */
    struct node *opn_from;
    struct pat *tp;
    struct node *l, *r, *q;
    unsigned char *pc;
    char buf[8];
    long lmode, rmode, lreq, rreq;
    short c, opc, sizemod, nopnd, nmods, indflag, nbuf;
    short skipping, op0, lab1, lab2, fmask, n;

    tp = p->n_patp;
    if (tp == 0) {                              /* 0x0022F4 */
        printf("tp = ");
        printhex_4E5E((long)p);
        printf("\n");
        interr("no patp");
    }

    l = p->n_left;                              /* 0x002330 */
    fmask = 0;
    if (l->n_op == O_FIELD) {
        /* +0x16 is the WIDTH and +0x17 the SHIFT - the mask formula
         * settles which is which, and it is the opposite way round
         * from the comment on getnode() above.  Correction recorded
         * rather than silently applied there.                    [V] */
        fmask = (short)(((1 << *((char *)l + 0x16)) - 1)
                            << *((char *)l + 0x17));
        l = l->n_left;
    }
    lmode = l->n_mode;
    lreq  = ((unsigned char *)tp)[6]
              ? modemask[((unsigned char *)tp)[6] - 1] : 0L;
    rreq  = 0L;
    rmode = 0L;
    r = p->n_right;
    if (r != 0) {                               /* 0x00239E */
        rmode = r->n_mode;
        if (((unsigned char *)tp)[8])
            rreq = modemask[((unsigned char *)tp)[8] - 1];
    }

    /* --- five fix-up passes, run before a single byte is emitted --- */

    /* (a) the operand must be in a register and is not: load it */
    if (modemiss_3AD6(lreq, lmode)              /* 0x0023D4 */
        && (lreq  & 0x0C004004L) == 0x0C004004L
        && (lmode & 0x0C004000L) == 0
        && (lmode & 0x8L) == 0)
        forceload_2AD8(l);
    if (modemiss_3AD6(rreq, rmode)              /* 0x00241C */
        && (rreq  & 0x0C004004L) == 0x0C004004L
        && (rmode & 0x0C004000L) == 0
        && (rmode & 0x8L) == 0)
        forceload_2AD8(r);

    /* (b) the operand must be addressable and is not: evaluate the
     *     address into a register and re-run prepass over the subtree */
    if (modemiss_3AD6(lreq, lmode)              /* 0x002464 */
        && (lreq  & 0x0C004004L) == 0x0C004000L
        && (lmode & 0x0C004000L) == 0) {
        q = (lmode & 1L) ? leftmost_4E14(l) : l;
        emit(q, 1, 0, 0);
        q->n_op = 7;
        *(short *)&q->n_left = q->n_reg2;
        walk(l, prepass);
    }
    if (modemiss_3AD6(rreq, rmode)              /* 0x0024F4 */
        && (rreq  & 0x0C004004L) == 0x0C004000L
        && (rmode & 0x0C004000L) == 0) {
        q = (rmode & 1L) ? leftmost_4E14(r) : r;
        emit(q, 1, 0, 0);
        q->n_op = 7;
        *(short *)&q->n_left = q->n_reg2;
        walk(r, prepass);
    }

    /* (c) bit 1 of the requirement means "evaluate it now, goal 2"  */
    if (rreq & 2L) emit(r, 2, 0, 0);            /* 0x002584 */
    if (lreq & 2L) emit(l, 2, 0, 0);

    /* (d) bit 3 of the operand's own mode means "must be loaded"    */
    if (lmode & 8L) forceload_2AD8(l);          /* 0x0025C4 */
    if (rmode & 8L) forceload_2AD8(r);

    /* --- run the program ------------------------------------------ */

    op0      = p->n_op;                         /* 0x0025F0 */
    lab1     = -1;
    lab2     = -1;
    indflag  = 0;
    nbuf     = 0;
    nmods    = 0;
    sizemod  = 0;
    nopnd    = 0;
    skipping = 0;
    opc      = 0;
    pc = *(unsigned char **)((char *)tp + 0x0A);  /* the program */

    for (;;) {                                  /* 0x002624 */
        c = *pc++;
        if (c == 0xC8)                          /* end of program */
            break;

        if (skipping) {
            /* While a conditional region is being skipped ONLY the
             * region terminator and the three jumps are examined.
             * Jumps stay live on purpose: the byte-code tail-merges
             * heavily (161 of the 1773 instructions in the pool are
             * jump targets), so a skipped arm still has to reach the
             * shared 0xDE that ends it.                          [V] */
            if (c == 0xDE) { skipping = 0; continue; }
            if (c != 0xF3 && c != 0xF4 && c != 0xF5) continue;
        }

        switch (c) {                            /* table DATA 0x00A2A0 */

        /* ---- literal machine opcode -------------------------- */
        default:                                /* 0x002782 */
            if (c >= 0xC8) {
                interr("bad macro %d");     /* 0x002796 - the real
                                             * call passes c too      */
                /* 0x0027A2 falls straight into the 0xD7 arm below;
                 * harmless, but it is what the code does. */
                nmods++;
                continue;
            }
            opc = c;
            goto emitopcode;

        /* ---- opcode out of opcodetab[] for THIS node ---------- */
        case 0xC9: case 0xCA: case 0xCB:        /* 0x00270C */
            opc = opcodetab[op0 - 0x14][c - 0xC9];
        emitopcode:                             /* 0x00273A */
            opc = sizeop_73A8(sizemod, opc, p);
            putbyte(12);
            putbyte(opc);
            sizemod = 0;
            nopnd   = 0;
            continue;

        /* ---- operands ---------------------------------------- */
        case 0xCC: opn_from = l;  goto operand;         /* 0x00281E */
        case 0xCD: opn_from = r;  goto operand;         /* 0x002824 */
        case 0xE3: opn_from = p;  goto operand;         /* 0x0027CC */

        case 0xD0:                                      /* 0x00282A */
            *(short *)&opn.n_left = p->n_reg1;
            opn.n_type = p->n_type;
            opn.n_op   = 7;
            opn_from   = &opn;  goto operand;
        case 0xCE:                                      /* 0x00284A */
            *(short *)&opn.n_left = l->n_reg2;
            opn.n_type = l->n_type;
            opn.n_op   = 7;
            opn_from   = &opn;  goto operand;
        case 0xCF:                                      /* 0x00285C */
            *(short *)&opn.n_left = r->n_reg2;
            opn.n_type = r->n_type;
            opn.n_op   = 7;
            opn_from   = &opn;  goto operand;
        case 0xE2:                                      /* 0x00286E */
            opn.n_op = 7;
            *(short *)&opn.n_left = *pc++;      /* a literal reg number;
                                                 * n_type is NOT set     */
            opn_from = &opn;  goto operand;

        case 0xE1:                                      /* 0x002886 */
            n = *pc++;
            *(short *)&opn.n_left = icons[n - 1];
            opn.n_op = 1; opn.n_type = 2;
            opn_from = &opn;  goto operand;
        case 0xDB:                                      /* 0x0028BC */
            *(short *)&opn.n_left = p->n_val;
            opn.n_op = 1; opn.n_type = 2;
            opn_from = &opn;  goto operand;
        case 0xF2:                                      /* 0x0028C4 */
            *(short *)&opn.n_left = (p->n_val + 1) & ~1;
            opn.n_op = 1; opn.n_type = 2;
            opn_from = &opn;  goto operand;
        case 0xDC:                                      /* 0x00295C */
            *(short *)&opn.n_left = bitnum_2B2C(l);
            opn.n_op = 1; opn.n_type = 2;
            opn_from = &opn;  goto operand;
        case 0xDD:                                      /* 0x00296A */
            *(short *)&opn.n_left = bitnum_2B2C(r);
            opn.n_op = 1; opn.n_type = 2;
            opn_from = &opn;  goto operand;

        case 0xEE:                                      /* 0x0028D0 */
            n = *pc++;
            *(long *)&opn.n_left = lcons[n - 1];
            opn.n_op = 2; opn.n_type = 4;
            opn_from = &opn;  goto operand;
        case 0xD3:                                      /* 0x002902 */
            *(long *)&opn.n_left = (long)(unsigned short)fmask;
            opn.n_op = 2; opn.n_type = 4;
            opn_from = &opn;  goto operand;
        case 0xDA:                                      /* 0x00290A */
            *(long *)&opn.n_left = (long)(unsigned short)~fmask;
            opn.n_op = 2; opn.n_type = 4;
            opn_from = &opn;  goto operand;

        case 0xE6:                                      /* 0x002918 */
            n = *pc++;
            opn.n_op   = 6;                     /* a named symbol */
            opn.n_right = (struct node *)gidpool(rtname[n - 1]);
            *(short *)((char *)&opn + 0x14) = 6;        /* segment 6 */
            *(short *)&opn.n_left = 0;                  /* offset 0  */
            opn_from = &opn;  goto operand;

        case 0xD5:                                      /* 0x002988 */
            if (lab1 < 0) lab1 = newlabel();
            n = lab1;  goto labelopnd;
        case 0xD6:                                      /* 0x0029A6 */
            if (lab2 < 0) lab2 = newlabel();
            n = lab2;  goto labelopnd;
        case 0xD4:                                      /* 0x002A0A */
            n = lab;
        labelopnd:
            opn.n_op = 5;                       /* a label leaf */
            *(short *)((char *)&opn + 0x16) = n;
            *(short *)((char *)&opn + 0x14) = 6;
            *(short *)&opn.n_left = 0;
            opn_from = &opn;
        operand:                                /* 0x0027D0 */
            if (indflag) genadr_ind_4FA2(opn_from, nmods, nbuf, buf);
            else         genadr(opn_from, nmods, nbuf, buf);
            indflag = 0;
            nbuf    = 0;
            nmods   = 0;
            nopnd++;
            continue;

        /* ---- operand modifiers ------------------------------- */
        case 0xD1: case 0xD2:                   /* 0x0027AC */
            buf[nbuf++] = (char)c;              /* the byte-code opcode
                                                 * itself is the modifier */
            continue;
        case 0xD7: nmods++;   continue;         /* 0x0027A4 */
        case 0xE5: indflag++; continue;         /* 0x0027C4 */
        case 0xEF: case 0xF0: case 0xF1:        /* 0x002702 */
            sizemod = c;
            continue;

        /* ---- conditionals ------------------------------------ */
        case 0xD8:                              /* 0x0026F8 */
            skipping = (goal >= 13) ? 0 : 1;    /* "is this a branch?" */
            continue;
        case 0xD9:                              /* 0x0026D4 */
            skipping = (goal == 1 || goal == 2) ? 0 : 1;
            continue;
        case 0xE7:                              /* 0x0026EE */
            skipping = (goal != 0) ? 1 : 0;     /* "is the value unused?" */
            continue;
        case 0xDE: continue;                    /* 0x002624 - no-op when
                                                 * not skipping          */

        /* ---- labels and condition codes ---------------------- */
        case 0xDF:                              /* 0x0029BE */
            if (lab1 < 0) lab1 = newlabel();
            putbyte(2); putword(lab1);          /* define label 1 */
            continue;
        case 0xE0:                              /* 0x0029E8 */
            if (lab2 < 0) lab2 = newlabel();
            putbyte(2); putword(lab2);
            continue;
        case 0xE4:                              /* 0x00296E */
            emitcond(opc, nopnd++);
            continue;

        /* ---- branch opcodes from the comparison in `goal` ----- */
        case 0xE8: case 0xE9:                   /* 0x002A12 */
            putbyte(12);
            putbyte(opcodetab[goal + 7][c - 0xE8]);
            nopnd = 0;
            continue;
        case 0xEA: case 0xEB: case 0xEC:        /* 0x002A54 */
            putbyte(12);
            opc = goal + 0x1B;                  /* back to a comparison */
            if (c == 0xEC) {
                if (opc >= O_GT && opc <= O_LT)
                    opc += 4;                   /* signed -> unsigned */
                putbyte(opcodetab[opc - 0x14][0]);
            } else {
                if (c == 0xEB)
                    opc = swapcmp[opc - O_EQ];  /* operands reversed */
                putbyte(opcodetab[opc - 0x14][2]);
            }
            nopnd = 0;
            continue;

        /* ---- misc -------------------------------------------- */
        case 0xED:                              /* 0x002774 */
            emit_pop_7212();                    /* putbyte(12);
                                                 * putbyte(0x64)         */
            continue;

        /* ---- control transfer, base 0x00A91E ----------------- */
        case 0xF3:                              /* 0x002688 */
            pc = macropool + *pc;               /* 8-bit absolute  */
            continue;
        case 0xF4:                              /* 0x0026BC */
            pc = macropool + (pc[0] | (pc[1] << 8));
            continue;                           /* 16-bit absolute, LOW
                                                 * BYTE FIRST            */
        case 0xF5:                              /* 0x0026A4 */
            pc = pc - 1 - *pc;                  /* short backward jump */
            continue;
        }
    }
}

/* ================================================================== *
 * 22.  THE INSTRUCTION SELECTOR - TEXT 0x002AD8 .. 0x004E14
 *
 *  (NOTE: a second section further down also numbers itself 22 - it
 *   covers 0x004E00 upward.  The two were written in parallel; the
 *   numbering, not the content, is what collides.)
 *
 *  Everything in this section was read instruction by instruction from
 *  CC1/text2.asm and is marked [V] unless a comment says otherwise.
 *  The 30 functions of funcmap.txt that start in this window tile the
 *  window exactly (0x002AD8 + sizes == 0x004E14 with no gap anywhere),
 *  so there is no pointer-only routine hiding here.
 *
 *  The chain is:
 *
 *      gen()  ->  trymatch()  ->  match()  ->  matchtree()
 *                                    |            |
 *                                    |            +-- picks a struct pat
 *                                    |                and stores it in
 *                                    |                node->n_patp
 *                                    +-- handles the operators that have
 *                                        no rules at all (, ?: && || !
 *                                        the ten comparisons, Call)
 *
 *  and then emit() (0x001F92) walks the same tree again and runs
 *  macro() (0x0022E8) on each node's n_patp->p_macro.
 *
 *  REGISTER NUMBERING.  Every register number in this section is a
 *  regtab[] index, 0..16, and cc1-tables.md section 6 has the mapping
 *  (0=a7, 1=a6, ... 7=a0, 8=d7, ... 15=d0, 16=fpac).  Four independent
 *  confirmations of it fall out of this range, all [V]:
 *      - prepass() at 0x004C58 sets mode bit 0x8000 for register leaves
 *        whose register is < 8 and 0x4000 for >= 8, i.e. 0..7 are the
 *        address registers;
 *      - tempslot() at 0x0049E2 builds the frame-pointer reference out
 *        of register *1*, so index 1 is a6;
 *      - findreg() at 0x002E72 scans 16 down to 2, i.e. it will never
 *        allocate index 0 or 1 - sp and fp;
 *      - regtab[16] (fpac) reports 14 and 15 as its halves and conflicts
 *        with exactly those two indices, so fpac is d1:d0.
 *
 *  Register codes >= 17 are classes, not registers:
 *      17  None      18  Anyr (any data register)
 *      19  Anyl (any address register)
 *      20  Pair      21  Temp (= "same as the result register")
 *      22  Lo        23  Hi
 *  21/22/23 are resolved by mapreg() and by matchtree()'s p_reg2 arm;
 *  20/22/23 turn out to be unreachable with the rule table this binary
 *  ships (see the note on mapreg below).
 *
 *  GOAL CODES.  Goals 0..3 and 13..22 are the ones a rule can match;
 *  goalmask[] (DATA 0x00A892) gives 0 for 4..12, so no rule can ever
 *  match those.  Goals 13..22 are the ten condition codes and are
 *  manufactured in match() as `cmpop - 0x1B`:
 *      13 ==   14 !=   15 >    16 >=   17 <=   18 <
 *      19 +>   20 +>=  21 +<=  22 +<
 *  Goal 1 means "into an address register", goal 2 "into a data
 *  register" (see regclassgoal() at 0x0046BA), goal 0 "for effect",
 *  goal 3 "as a call argument".
 * ================================================================== */

/* helpers that live outside this range; names are ours. */
int          isintconst(struct node *p);                /* 0x001E8E */
long         constval(struct node *p);                  /* 0x001EBA */
int          isconstval(struct node *p, short v);       /* 0x001F1A */
struct node *mkfetch(struct node *p);                   /* 0x001F60 */
struct node *addrbase(struct node *p);                  /* 0x004E14 */
void         widentype(struct node *p);                 /* 0x004E78 */
short        allocreg(struct node *p, short code, short doit);  /* 0x007424 */
int          canuse(struct node *p, short goal, short reg);     /* 0x0074B6 */
int          stubzero(struct node *p);                          /* 0x0074D0 */

extern unsigned short goalclass[36];    /* DATA 0x00CE34 */
extern unsigned short typeclass[36];    /* DATA 0x00CE7C */
extern unsigned long  modeclass[28];    /* DATA 0x00CEC4 */
extern unsigned short goalmask[23];     /* DATA 0x00A892 */
extern struct { struct pat *r_pat; short r_count; } ruleindex[56];
                                        /* DATA 0x00CCE4, by n_op-0x14 */

extern unsigned char  typerank[14];     /* DATA 0x00CFF2 */

/* forward declarations for the bodies below */
void         forcebase(struct node *p);
short        bitnum(struct node *p);
void         poolconst(struct node *p);
int          regbusy(short r);
void         setbusy(short r);
void         clrbusy(short r);
short        findreg(struct node *p, short busy, short kind);
short        mapreg(short code, short r);
void         fixnode(struct node *p, short goal, short reg);
void         markreg(struct node *p, short r);
int          matchargs(struct node **pp);
void         getoperand(struct node *p, short which, short *deferred);
void         sellv(struct node *p, short xreg, short which, short *deferred);
int          deadcast(struct node *p);
int          modesdisjoint(long a, long b);
struct node *stripfix(struct node *p, short deep);
short        regclassgoal(short goal, short reg);
void         walknode(struct node *p, struct node *parent, void (*f)());
struct node *tempslot(struct node *p, short alloc);

/*
 * regtab[].r_mask at +6 is really two SIGNED BYTE fields.  The word is
 * 0xFFFF for every real register and 0xFF0F for fpac, so:
 *      +6  R_PAIR   -1 everywhere, including fpac
 *      +7  R_HI     -1 everywhere except fpac, where it is 15 (d0)
 *      +8  r_hw     the index itself, except fpac, where it is 14 (d1)
 * The three one-line accessors at 0x002DB4/0x002DD0/0x002DEC read those
 * three bytes.  Values are sign-extended by the caller.            [V]
 */
#define R_PAIR(r)  (((signed char *)&regtab[r])[6])     /* 0x002DEC */
#define R_HI(r)    (((signed char *)&regtab[r])[7])     /* 0x002DB4 */
#define R_LO(r)    (((signed char *)&regtab[r])[8])     /* 0x002DD0 = r_hw */


/* ------------------------------------------------------------------ *
 *  22.1  forcebase - 0x002AD8, 84 bytes, 5 callers                [V]
 *
 *  Called from four places inside macro() and once from outcall().
 *  Emits the base subtree of an address expression right now, into an
 *  address register, and then REPLACES that subtree in place with a
 *  register leaf (op 7) naming the register it landed in.  Finally it
 *  re-runs prepass over the parent so the addressing-mode bits are
 *  recomputed against the new leaf.
 * ------------------------------------------------------------------ */
void
forcebase(struct node *p)
{
    struct node *q;

    q = addrbase(p);                    /* 0x002AE4 */
    emit(q, 1, 0, 0);                   /* 0x002AF8, goal 1 = address reg */
    q->n_op   = 7;                      /* 0x002B04, register leaf */
    q->n_left = (struct node *)(long)(short)(signed char)q->n_reg2;
                                        /* 0x002B0C: the WORD at +0x12 */
    walk(p, prepass);                   /* 0x002B1A */
}

/* ------------------------------------------------------------------ *
 *  22.2  bitnum - 0x002B2C, 140 bytes, 1 caller (0x00295E, in macro)
 *
 *  The operand of a btst/bset/bclr/bchg.  Given a constant node whose
 *  mode says it has exactly one bit set (or clear), return that bit's
 *  number.  Which half of a long constant to look at, and whether to
 *  complement first, both come out of the mode bits computed by
 *  prepass():
 *      0x003C0000  any of the four "single bit" flags - else "bad bit"
 *      0x000C0000  the flags that describe the HIGH half of a long
 *      0x00280000  the two "single bit CLEAR" flags               [V]
 * ------------------------------------------------------------------ */
short
bitnum(struct node *p)
{
    short v, n;

    if ((p->n_mode & 0x003C0000L) == 0)
        interr("bad bit");                      /* 0x002B44 */
    while (p->n_op == 0x49)                     /* 0x002B56 */
        p = p->n_left;
    if (p->n_op == L_ICON)
        v = (short)(long)p->n_left;             /* the word at +0x12 */
    else if (p->n_mode & 0x000C0000L)
        v = (short)(((long)p->n_left) >> 16);   /* high half of the long */
    else
        v = *(short *)((char *)p + 0x14);       /* low half of the long */
    if (p->n_mode & 0x00280000L)
        v = ~v;                                 /* 0x002B98 */
    for (n = 0; (v & 1) == 0; n++)              /* 0x002B9E */
        v >>= 1;
    return n;
}

/* ------------------------------------------------------------------ *
 *  22.3  poolconst - 0x002BB8, 508 bytes                          [V]
 *
 *  cc1's LITERAL POOL.  A constant that cannot be an immediate (a
 *  double, an 8-byte aggregate, a long that some pattern wants in
 *  memory, the address of a static) is interned on a list whose head is
 *  the DATA word pair at 0x00A820, emitted once into segment 1 behind a
 *  fresh label, and the node is rewritten in place into leaf op 5 -
 *  "the object with this label".
 *
 *  Poolable node kinds are exactly ops 1, 2, 3, 5, 6 and 0x33; anything
 *  else is interr("unpoolable tree").  Entries are 16 bytes from
 *  galloc():
 *      +0 next   +4 kind   +6 label   +8 value (2, 4 or 8 bytes)
 *      +A extra word for kind 5,  +C extra word for kind 6
 *
 *  O_ADDR (0x33) entries are UNLINKED and freed again immediately after
 *  being emitted (0x002D9A), i.e. they are never shared.            [V]
 * ------------------------------------------------------------------ */
struct pool {
    struct pool *pl_next;
    short        pl_kind;
    short        pl_label;
    long         pl_val;
    short        pl_extra;
};
extern struct pool *poolhead;           /* DATA 0x00A820 */

void
poolconst(struct node *p)
{
    struct pool *e;
    char *pv, *nv;
    short kind, seg, i, ok;

    kind = p->n_op;
    if (kind != 1 && kind != 2 && kind != 3 &&
        kind != 5 && kind != 6 && kind != O_ADDR) {
        interr("unpoolable tree");              /* 0x002D72 */
        e = 0;
        goto rewrite;
    }
    nv = (char *)p + 0x12;                      /* the node's payload */
    for (e = poolhead; e; e = e->pl_next) {     /* 0x002BEC */
        if (e->pl_kind != kind)
            continue;
        pv = (char *)e + 8;                     /* the entry's payload */
        ok = 0;
        switch (kind) {
        case 1:  ok = *(short *)pv == *(short *)nv;              break;
        case 2:  ok = *(long  *)pv == *(long  *)nv;              break;
        case 3:  for (i = 0; i < 8 && pv[i] == nv[i]; i++) ;
                 ok = (i == 8);                                  break;
        case 5:  ok = *(short *)pv == *(short *)(nv + 4) &&
                      *(short *)(pv + 2) == *(short *)nv;        break;
        case 6:  ok = *(long  *)pv == *(long  *)(nv + 4) &&
                      *(short *)(pv + 4) == *(short *)nv;        break;
        default: ok = 0;                        /* O_ADDR never matches */
        }
        if (ok) break;
    }
    if (e == 0) {
        e = (struct pool *)galloc(16);          /* 0x002C8C */
        if (e == 0) {
            nospace();  /* 0x002D6A, "pool malloc" is
                                                 * pushed and discarded */
            goto rewrite;
        }
        e->pl_next  = poolhead;                 /* 0x002C9C */
        poolhead    = e;
        e->pl_kind  = kind;
        e->pl_label = newlabel();               /* 0x002CAC */
        pv = (char *)e + 8;
        switch (kind) {                         /* 0x002CB6 */
        case 1: *(short *)pv = *(short *)nv;                     break;
        case 2: *(long  *)pv = *(long  *)nv;                     break;
        case 3: for (i = 0; i < 8; i++) pv[i] = nv[i];           break;
        case 5: *(short *)pv       = *(short *)(nv + 4);
                *(short *)(pv + 2) = *(short *)nv;               break;
        case 6: *(long  *)pv       = *(long  *)(nv + 4);
                *(short *)(pv + 4) = *(short *)nv;               break;
        }
        seg = setseg(1);                        /* 0x002D1C, the data seg */
        outlabel(e->pl_label);                  /* 0x002D2A */
        doinit(p, (kind == 5 || kind == 6) ? 8 : p->n_type);
        setseg(seg);                            /* 0x002D56 */
    }
  rewrite:
    p->n_op = 5;                                /* 0x002D80 */
    *(short *)((char *)p + 0x16) = e->pl_label;
    *(short *)((char *)p + 0x14) = 1;           /* segment 1 */
    p->n_left = 0;
    if (kind == O_ADDR) {                       /* 0x002D94 */
        poolhead = e->pl_next;
        free(e);
    }
}

/* ------------------------------------------------------------------ *
 *  22.4  the four one-line register predicates                    [V]
 *
 *  0x002DB4 R_HI, 0x002DD0 R_LO and 0x002DEC R_PAIR are the macros
 *  above.  These three are the rest.  busymask (0x00D77E) is the live
 *  set; regtab[].r_conflict is that register's movem bit.
 * ------------------------------------------------------------------ */
int  regbusy(short r) { return (regtab[r].r_conflict & busymask) != 0; }  /*2E08*/
void setbusy(short r) { busymask |=  regtab[r].r_conflict; }             /*2E30*/
void clrbusy(short r) { busymask &= ~regtab[r].r_conflict; }             /*2E50*/

/* ------------------------------------------------------------------ *
 *  22.5  findreg - 0x002E72, 134 bytes, 8 callers                 [V]
 *
 *  Allocate a register able to hold p's type.  `busy` is the caller's
 *  extra live set (always some node's n_flags); busymask is added, and
 *  busymask2 as well unless kind == 2.  kind != 0 means "an address
 *  register" (regtab[].r_hold1), kind == 0 means "a data register or
 *  the fpac" (r_hold2).  The scan runs DOWNWARD from index 16 to index
 *  2, so it prefers fpac, then d0..d7, then a0..a5, and can never
 *  return a6 or a7.  Returns -1 when nothing is free.
 * ------------------------------------------------------------------ */
short
findreg(struct node *p, short busy, short kind)
{
    struct reg *rp;
    short want;

    want   = typeinfo[p->n_type].t_rclass;      /* 0x002E8E, +6 */
    busy  |= busymask;                          /* 0x002E98 */
    if (kind != 2)
        busy |= busymask2;                      /* 0x002EA6 */
    for (rp = &regtab[17]; --rp >= &regtab[2]; ) {      /* 0x002EB2 */
        if (busy & rp->r_conflict)
            continue;
        if (kind == 0) { if (want & rp->r_hold2) return rp - regtab; }
        else           { if (want & rp->r_hold1) return rp - regtab; }
    }
    return -1;                                  /* 0x002EEC, moveq #$FF */
}

/* ------------------------------------------------------------------ *
 *  22.6  mapreg - 0x002EF8, 72 bytes                              [V]
 *
 *  Resolve the pseudo register codes 21/22/23 against a concrete
 *  register.  NOTE, and this is a real fact about the shipped binary:
 *  the only values that ever reach `code` here are 6, 7, 16, 17, 18 and
 *  19 (they come from pat.p_lreg / pat.p_rreg, and those are the only
 *  six values that occur in all 499 rules), so **mapreg always returns
 *  its first argument unchanged in this build**, and R_HI/R_PAIR are
 *  never read with a valid index anywhere inside this range.       [V]
 * ------------------------------------------------------------------ */
short
mapreg(short code, short r)
{
    if (code == 21) return r;                   /* "Temp" */
    if (code == 22) return R_LO(r);             /* "Lo"   */
    if (code == 23) return R_HI(r);             /* "Hi"   */
    return code;
}

/* ------------------------------------------------------------------ *
 *  22.7  match - 0x002F40, 1098 bytes, 12 callers                 [V]
 *
 *  The operators that CANNOT be described by a rule are dealt with
 *  here, and everything else is handed to matchtree().  Which those are
 *  is exactly the set with a zero count in ruleindex[]:
 *      ,  ?:  *@  &@  !@  &&  ||  Field  Call  and 0x44/0x46/0x47/0x4B.
 *
 *  The third parameter doubles as a SENSE (0 or 1) when goal == 9,
 *  which is how translate()'s "branch if true / branch if false" tags
 *  reach the comparison logic.
 *
 *  0x0007D6, which this function calls five times, is trymatch() -
 *  already reconstructed in section 9.  It is not a private helper of
 *  match(): it is the wrapper that runs match() and then drains the
 *  hoisted-store list, and match() calls it for every child whose
 *  evaluation may itself need to hoist.
 * ------------------------------------------------------------------ */
int
match(struct node *p, short goal, short reg)
{
    struct node *q;
    short op, cmpop, isrel, sense;

    op = p->n_op;

    if (op == O_COMMA) {                                /* 0x002F4E */
        if (!trymatch(&p->n_left, 0, 18))  return 0;
        if (!trymatch(&p->n_right, goal, reg)) return 0;
        p->n_flags = p->n_left->n_flags | p->n_right->n_flags;
        p->n_reg1  = p->n_right->n_reg1;
        p->n_reg2  = p->n_right->n_reg2;
        return 1;
    }

    if (op == O_QUEST) {                                /* 0x002FB4 */
        if (!trymatch(&p->n_left, 9, 0)) return 0;      /* the condition */
        q = p->n_right;                                 /* the O_COLON */
        if (!trymatch(&q->n_left, goal, reg)) return 0;
        q->n_reg2 = 17;
        if (goal == 1 || goal == 2) {                   /* 0x002FF4 */
            reg = q->n_left->n_reg2;                    /* both arms in
                                                         * the same register */
            q->n_reg2 = reg;
        }
        if (!trymatch(&q->n_right, goal, reg)) return 0;
        q->n_reg1  = 17;
        q->n_flags = q->n_left->n_flags | q->n_right->n_flags;
        p->n_reg2  = q->n_reg2;
        p->n_reg1  = 17;
        p->n_flags = p->n_left->n_flags | q->n_flags;
        return 1;
    }

    if (goal == 9) {                                    /* 0x00306A */
        sense = reg;

        if (op == O_NOT) {                              /* 0x003074 */
            sense = !sense;
            goto matchcond;
        }
        if (op == 0x49) {                               /* 0x00308E */
            q = p->n_left;
            if (q->n_op == L_ICON || q->n_op == L_LCON)
                return 1;                               /* constant test */
        }
        if (op == O_ANDAND || op == O_OROR) {           /* 0x0030A8 */
            short lsense = sense;
            if ((op == O_OROR) != sense)
                lsense = !lsense;                       /* a no-op in fact:
                                                         * sense is 0 or 1 */
            if (!trymatch(&p->n_left,  9, lsense)) return 0;
            if (!trymatch(&p->n_right, 9, sense))  return 0;
            p->n_flags = p->n_left->n_flags | p->n_right->n_flags;
            p->n_reg2  = 17;
            p->n_reg1  = 17;
            return 1;
        }

        cmpop = O_NE;                                   /* 0x003136 */
        isrel = 0;
        if (op >= O_EQ && op <= O_ULT) {
            cmpop = op;
            /* "<relational> against 0", and the left side is itself a
             * condition -> fold the comparison away.  0x00315A */
            if (isconstval(p->n_right, 0) && p->n_left->n_op != O_QUEST) {
                if (cmpop == O_ULE) cmpop = O_EQ;        /* +<= 0  ==  == 0 */
                else if (cmpop == O_UGT) cmpop = O_NE;   /* +>  0  ==  != 0 */
                q = p->n_left;
                isrel = 1;
                while (q->n_op == O_COMMA)
                    q = q->n_right;                      /* 0x003196 */
                op = q->n_op;
                if ((op >= O_EQ && op <= O_ULT) ||
                     op == O_NOT || op == O_ANDAND || op == O_OROR) {
                    switch (cmpop - O_EQ) {              /* jump 0x00A354 */
                    case 0: case 4: case 8:              /* == <= +<= */
                        sense = !sense;
                        goto matchcond;
                    case 1: case 2: case 6:              /* != > +> */
                        goto matchcond;
                    default:                             /* 3 5 7 and 9 */
                        break;
                    }
                }
            }
        }
        if (!sense)                                     /* 0x0031E0 */
            cmpop = negcmp[cmpop - O_EQ];
        goal = cmpop - 0x1B;                            /* goals 13..22 */
        reg  = 18;
        if (isrel)
            goto matchleft;
    }

    if (op == O_CALL) {                                 /* 0x003218 */
        p->n_flags = 0xC707;                            /* the clobber set:
                                                         * a0-a2 d0-d2 a6 a7 */
        if (p->n_right) {                               /* the argument list */
            if (!matchargs(&p->n_right)) return 0;
            p->n_flags |= p->n_right->n_flags;
        }
        q = p->n_left;                                  /* the callee */
        if ((q->n_mode & 0x0C004000L) == 0) {
            if ((q->n_mode & 1) == 0)
                interr("call not ofs");                 /* 0x00326C */
            q = addrbase(q);
            if (!match(q, 1, 19)) return 0;             /* into an addr reg */
            p->n_flags |= q->n_flags;
        }
        p->n_reg1 = 17;
        p->n_reg2 = typeinfo[p->n_type].t_reg;          /* d0 or fpac */
        goto checkreg;
    }

    if (matchtree(p, goal, reg)) {                      /* 0x003306 */
        if (goal != 1 && goal != 2)
            return 1;
        goto checkreg;
    }
    if (goal == 2) return 0;                            /* 0x003324 */
    if (!matchtree(p, 2, 18)) return 0;                 /* second chance */
    goto fixup;

  checkreg:                                             /* 0x0032BC */
    if (goal == 1 || goal == 2) {
        if (reg >= 17) return 1;
        if (p->n_reg2 == reg) return 1;
    } else
        return 1;
  fixup:
    fixnode(p, goal, reg);                              /* 0x0032F0 */
    return 1;

  matchcond:                                            /* 0x003358 */
    if (!trymatch(&p->n_left, goal, sense)) return 0;
    p->n_flags = p->n_left->n_flags;
    return 1;

  matchleft:                                            /* also 0x003358 */
    if (!trymatch(&p->n_left, goal, reg)) return 0;
    p->n_flags = p->n_left->n_flags;
    return 1;
}

/* ------------------------------------------------------------------ *
 *  22.8  fixnode - 0x00338A, 172 bytes, 1 caller                  [V]
 *
 *  match() could not produce the value where the caller wanted it.  The
 *  fix is a beautiful piece of 1986 economy: build a throw-away node
 *      0x4A( leaf-7 holding the register we DID get )
 *  on the STACK, match THAT (which finds a plain register-to-register
 *  move or widening rule), then swap the real subtree back underneath
 *  the 0x4A node.  The pattern that was chosen stays in n_patp, so
 *  emit() later runs the move over the real operand.
 *
 *  op 0x4A is therefore "coerce my child into my register", and op 7 is
 *  "a value already in the register named by the word at +0x12".  The
 *  same leaf shape is built by forcebase() at 0x002AD8.
 * ------------------------------------------------------------------ */
void
fixnode(struct node *p, short goal, short reg)
{
    struct node  tmp;
    struct node *q;

    q = copynode(p);                            /* 0x003398 */
    widentype(p);                               /* 0x0033A4 */

    tmp.n_op   = 7;                             /* 0x0033AC */
    tmp.n_type = p->n_type;
    tmp.n_val  = p->n_val;
    tmp.n_left = (struct node *)(long)(short)(signed char)p->n_reg2;

    p->n_op    = 0x4A;                          /* 0x0033C8 */
    p->n_left  = &tmp;
    p->n_right = 0;
    walk(p, prepass);                           /* 0x0033E0 */
    if (!match(p, goal, reg))
        interr("node will not fix");            /* 0x003404 */
    p->n_left  = q;                             /* 0x00340C, put it back */
    p->n_flags = q->n_flags;
    if (reg < 17)
        markreg(p, reg);                        /* 0x003424 */
}

/* markreg - 0x003436, 34 bytes, 9 callers.  n_flags is the movem mask
 * of every register the subtree touches; trymatch() ORs it into
 * savedregs and doepilog() masks that with 0x38F8.               [V] */
void
markreg(struct node *p, short r)
{
    p->n_flags |= regtab[r].r_conflict;
}

/* ------------------------------------------------------------------ *
 *  22.9  matchargs - 0x003458, 150 bytes                          [V]
 *
 *  Walks a call's argument list.  op 0x48 is the list link (left =
 *  earlier arguments, right = this one); its n_flags is the union of
 *  its children's.  A leaf argument of type 13 goes to goal 1 in
 *  register 7 (a0); everything else to goal 3, register 18.
 * ------------------------------------------------------------------ */
int
matchargs(struct node **pp)
{
    struct node *q = *pp;

    if (q == 0) return 1;
    if (q->n_op == 0x48) {
        if (!matchargs(&q->n_left))  return 0;
        if (!matchargs(&q->n_right)) return 0;
        q->n_flags = 0;
        if (q->n_left)  q->n_flags |= q->n_left->n_flags;
        if (q->n_right) q->n_flags |= q->n_right->n_flags;
        return 1;
    }
    if (q->n_type == 13)
        return trymatch(pp, 1, 7);
    return trymatch(pp, 3, 18);
}

/* ------------------------------------------------------------------ *
 *  22.10  getoperand - 0x0034EE, 376 bytes, 2 callers             [V]
 *
 *  matchtree() has found a rule whose mode class does not fit one of
 *  the operands.  This tries, in order:
 *      1. if the operand is a poolable constant  (mode & 0x10013800)
 *         intern it in the literal pool and re-run prepass;
 *      2. if it is an addressing expression (mode & 1) load its BASE
 *         into a register (an address register when the parent is a
 *         cast/conversion/0x49/0x4A, otherwise whatever findreg gives);
 *      3. load the whole operand into a data register;
 *      4. failing all that, hoist it into the store list (addstore) and
 *         set *deferred, which makes matchtree() start over.
 * ------------------------------------------------------------------ */
void
getoperand(struct node *p, short which, short *deferred)
{
    struct node *q, *t;
    short kind, r;

    kind = 1;
    if (p->n_op == O_CONV || p->n_op == O_CAST ||
        p->n_op == 0x4A   || p->n_op == 0x49)
        kind = 2;                                       /* 0x003516 */
    q = which ? p->n_right : p->n_left;

    if (q->n_mode & 0x10013800L) {                      /* 0x00352E */
        t = q;
        while (t->n_op == 0x49) t = t->n_left;
        poolconst(t);
        walk(q, prepass);
        return;
    }
    if (q->n_mode & 1) {                                /* 0x003566 */
        t = addrbase(q);
        r = findreg(t, p->n_flags, kind);
        if (r >= 0) {
            if (kind == 1) setbusy(r);
            if (match(t, 1, r)) {
                p->n_flags |= t->n_flags;
                return;
            }
            if (kind == 1) clrbusy(r);
        }
    }
    r = findreg(q, p->n_flags, 0);                      /* 0x0035EA */
    if (r >= 0) {
        setbusy(r);
        if (match(q, 2, r)) {
            q->n_mode = 0;                              /* now a register */
            p->n_flags |= q->n_flags;
            return;
        }
        clrbusy(r);
    }
    addstore(p, which);                                 /* 0x00363C */
    walk(q, prepass);
    *deferred = 1;
}

/* ------------------------------------------------------------------ *
 *  22.11  sellv - 0x003666, 606 bytes, 3 callers (one recursive)  [V]
 *
 *  "select lvalue": the operand has to end up as a real 68000
 *  addressing mode, so its base (and, when `xreg` >= 0, its index) must
 *  be in registers.  A Field operand is unwrapped and recursed on.  The
 *  two diagnostics are interr("sellv: not an ofs") when the operand is
 *  not an addressing expression at all, and interr("sellv") when the
 *  base cannot be matched after being wrapped in a fetch.
 * ------------------------------------------------------------------ */
void
sellv(struct node *p, short xreg, short which, short *deferred)
{
    struct node *q, *base, *par;
    short r;

    q = which ? p->n_right : p->n_left;
    if (q->n_op == O_FIELD) {                           /* 0x003688 */
        q->n_flags = p->n_flags;
        sellv(q, xreg, 0, deferred);
        p->n_flags |= q->n_flags;
        return;
    }
    if ((q->n_mode & 1) == 0)
        interr("sellv: not an ofs");                    /* 0x0036CE */

    if (xreg < 0) {                                     /* 0x0036D6 */
        base = addrbase(q);
        r = findreg(base, p->n_flags, 1);               /* an address reg */
        if (r >= 0) {
            setbusy(r);
            if (match(base, 1, r)) {
                q->n_flags |= base->n_flags;
                p->n_flags |= base->n_flags;
                return;
            }
            clrbusy(r);
        }
        addstore(q, 0);                                 /* 0x00374C */
        walk(q, prepass);
        *deferred = 1;
        return;
    }

    base = addrbase(q);                                 /* 0x003772 */
    for (par = q; par->n_left != base; par = par->n_left)
        ;                                               /* base's parent */
    if ((base->n_mode & 0x0C004000L) == 0) {
        if ((p->n_flags & regtab[xreg].r_conflict) == 0 &&
             match(base, 1, xreg))                      /* 0x0037C0 */
            goto done;
        r = findreg(base, p->n_flags, 1);               /* 0x0037DC */
        if (r >= 0) {
            setbusy(r);
            if (match(base, 1, r)) {
                p->n_flags |= base->n_flags;
                q->n_flags |= base->n_flags;
                return;
            }
            clrbusy(r);
        }
        addstore(par, 0);                               /* 0x003834 */
        walk(q, prepass);
        *deferred = 1;
        return;
    }
    base = par->n_left;                                 /* 0x003854 */
    if (base->n_op != 0x49) {
        base = mkfetch(base);
        base->n_mode = par->n_left->n_mode;
        par->n_left  = base;
    }
    if (!match(base, 1, xreg))                          /* 0x003884 */
        interr("sellv");
    q->n_mode |= 8;                                     /* 0x00389E */
  done:
    q->n_flags |= base->n_flags;
    p->n_flags |= base->n_flags;
}

/* ------------------------------------------------------------------ *
 *  22.12  addstore - 0x0038C4, 446 bytes, 3 callers               [V]
 *
 *  Supersedes the [S] stub: this is now read instruction by
 *  instruction.  The subtree that could not be covered is replaced in
 *  the tree by a fresh stack temporary, and a separate assignment tree
 *      0x45( temp, value )
 *  is pushed on stores[], which trymatch() later matches for effect and
 *  chains in front of the whole expression with commas.  So op 0x45 is
 *  cc1's internal ASSIGNMENT node - which is also why 0x45 gets its own
 *  82-rule list in ruleindex[] while "=" itself has none.
 *
 *  A ++/--/@++/@-- node is handled by copying the WHOLE node into the
 *  temporary rather than one of its children, since the side effect
 *  must move with it.
 *
 *  LATENT BUG, recorded because it is real: the copy at 0x003980 is
 *      move.w #$1A,d0 ... dbra d0
 *  i.e. 0x1A + 1 = 27 iterations over a 26-byte node (newnode() bumps
 *  by 0x1A and clears 0x1A).  It writes one byte past the node, into
 *  the HIGH byte of the following arena node's n_op.  Harmless in
 *  practice - ops are < 0x100 so that byte is zero on both sides - but
 *  it is a `for (i = 0; i <= sizeof(x); i++)` in the original.       [V]
 * ------------------------------------------------------------------ */
void
addstore(struct node *p, short which)
{
    struct node *sub, *tmp, *asg, *rhs;
    short kind, i;

    if (nstores >= 20)
        interr("more than %d stores");                  /* 0x0038DA, the
                                                 * bound 20 is pushed too */

    kind = 5;
    if (p->n_op >= O_PREINC && p->n_op <= O_POSTDEC) {  /* 0x0038EE */
        if (which)
            interr("store");
        sub  = copynode(p);
        kind = 2;
    } else
        sub = which ? p->n_right : p->n_left;

    tmp = tempslot(sub, 1);                             /* 0x003948 */
    if (kind == 2)
        tmp = mkfetch(tmp);
    walk(tmp, prepass);

    if (kind == 2) {
        for (i = 0; i <= 26; i++)                       /* see the note */
            ((char *)p)[i] = ((char *)tmp)[i];
    } else if (which) p->n_right = tmp;
    else              p->n_left  = tmp;
    prepass(p);                                         /* 0x0039AE */

    asg = tempslot(sub, 0);                             /* 0x0039BA */
    asg = mknode(0x45, asg, asg->n_type, asg->n_val);   /* the assignment */

    while (sub->n_op == 0x49)                           /* 0x0039E2 */
        sub = sub->n_left;
    if (asg->n_type != sub->n_type)
        rhs = mknode(O_CONV, sub, asg->n_type, asg->n_val);
    else if (sub->n_mode & 0x0C01F801L)
        rhs = mkfetch(sub);
    else
        rhs = sub;
    asg->n_right = stripfix(rhs, 0);                    /* 0x003A38 */
    widentype(asg);
    walk(asg, prepass);
    stores[nstores++] = asg;                            /* 0x003A5E */
}

/* ------------------------------------------------------------------ *
 *  22.13  three small predicates                                  [V]
 * ------------------------------------------------------------------ */

/* deadcast - 0x003A82, 84 bytes.  True when p is a Cast/Conversion that
 * does not widen, using typerank[] at DATA 0x00CFF2. */
int
deadcast(struct node *p)
{
    if (p->n_op != O_CONV && p->n_op != O_CAST) return 0;
    return typerank[p->n_left->n_type] >= typerank[p->n_type];
}

/* modesdisjoint - 0x003AD6, 30 bytes, 6 callers.  Two mode masks share
 * nothing except possibly bit 0 ("is an addressing expression"). */
int
modesdisjoint(long a, long b)
{
    return ((a & b) & ~1L) == 0;
}

/* stripfix - 0x003AF4, 106 bytes, 4 callers.  Removes the 0x4A wrappers
 * fixnode() put in (and, when `deep`, the 0x49 fetches too) so the tree
 * can be matched again from scratch. */
struct node *
stripfix(struct node *p, short deep)
{
    short op = p->n_op;

    if (op >= 0x14) {
        p->n_left = stripfix(p->n_left, deep);
        if (op != O_FIELD && p->n_right)
            p->n_right = stripfix(p->n_right, deep);
    }
    if (op == 0x4A || (op == 0x49 && deep))
        p = p->n_left;
    return p;
}

/* ------------------------------------------------------------------ *
 *  22.14  matchtree - 0x003B5E, 2908 bytes, 4 callers             [V]
 *
 *  THE RULE MATCHER.  cc1's largest function and the whole point of the
 *  pass.  It walks ruleindex[n_op - 0x14]'s list of struct pat in order
 *  and takes the FIRST rule all of whose criteria hold; there is no
 *  cost model and no backtracking beyond the restart described below.
 *
 *  The criteria, in the order they are tested (0x003D68 onward):
 *      goalclass[p_goal-1]  & goalmask[goal]              must be != 0
 *      typeclass[p_type-1]  & typeinfo[node ->type].t_bit  ... if p_type
 *      typeclass[p_ltype-1] & typeinfo[left ->type].t_bit  ... if p_ltype
 *      typeclass[p_rtype-1] & typeinfo[right->type].t_bit  ... if p_rtype
 *      modeclass[p_lmode-1] against left ->n_mode  ) "soft" unless the
 *      modeclass[p_rmode-1] against right->n_mode  )  mask has bit 0x10
 *  A zero criterion byte means "no constraint".  A mode class that does
 *  not hold and does not have bit 0x10 does NOT reject the rule - it
 *  instead means the operand has to be brought into range, which is
 *  what the getoperand()/sellv() block near the end does.
 *
 *  Two bits of goalclass[] are not goals at all:
 *      0x8000  the RIGHT operand is also the destination
 *      0x4000  the LEFT  operand is also the destination
 *  (never both - this is a two-address machine).
 *
 *  On success the rule goes into p->n_patp, p->n_reg1 comes from
 *  p_reg (bound through allocreg() if it is still a class) and
 *  p->n_reg2 from p_reg2.
 * ------------------------------------------------------------------ */
int
matchtree(struct node *p, short goal, short reg)
{
    struct pat *rp;
    struct node *l, *r, *t;
    long   lmode, rmode, lmask, rmask;
    short  nbit, lbit, rbit, gmask, gclass;
    short  count, op;
    short  resreg, lreg, rreg, lxreg, rxreg, creg, cgoal;
    short  savebusy, savebusy2, deferred;

    if (goal == 1 && reg < 17 &&                        /* 0x003B66 */
        (regtab[reg].r_hold1 & typeinfo[p->n_type].t_rclass) == 0)
        goal = 2;                       /* it cannot be an address reg */

  restart:                                              /* 0x003BA8 */
    gmask = goalmask[goal];                             /* DATA 0x00A892 */
    nbit  = typeinfo[p->n_type].t_bit;                  /* DATA 0x00D1CC */
    if (p->n_op < 0x14)
        return 0;                                       /* leaves never match */

    l = p->n_left;
    if (deadcast(l) && l->n_left->n_op >= 0x14) {       /* 0x003BF6 */
        p->n_left = l->n_left;                          /* try without it */
        if (matchtree(p, goal, reg))
            return 1;
        p->n_left = l;
    }
    lbit = typeinfo[l->n_type].t_bit;
    if (l->n_op == O_FIELD)                             /* 0x003C5A */
        l = l->n_left;
    lmode = l->n_mode;

    rbit  = 0;
    rmode = 0;
    r     = 0;
    op    = p->n_op;
    if (op != O_FIELD && (r = p->n_right) != 0) {       /* 0x003C7C */
        if (deadcast(r) && r->n_left->n_op >= 0x14) {
            p->n_right = r->n_left;
            if (matchtree(p, goal, reg))
                return 1;
            p->n_right = r;
        }
        rbit  = typeinfo[r->n_type].t_bit;
        rmode = r->n_mode;
    }

    rp    = ruleindex[op - 0x14].r_pat - 1;             /* 0x003D10 */
    count = ruleindex[op - 0x14].r_count;
    savebusy  = busymask;                               /* 0x003D30 */
    savebusy2 = busymask2;
    p->n_patp = 0;

    for (;;) {
      nextrule:                                         /* 0x003D40 */
        busymask  = savebusy;
        busymask2 = savebusy2;
        p->n_patp = 0;
        if (--count < 0)
            return 0;                                   /* -> "no match" */
        rp++;

        gclass = rp->p_goal ? goalclass[rp->p_goal - 1] : 0;
        if ((gmask & gclass) == 0)              continue;
        if (rp->p_type  && !(typeclass[rp->p_type  - 1] & nbit)) continue;
        if (rp->p_ltype && !(typeclass[rp->p_ltype - 1] & lbit)) continue;
        if (rp->p_rtype && !(typeclass[rp->p_rtype - 1] & rbit)) continue;

        lmask = rp->p_lmode ? modeclass[rp->p_lmode - 1] : 0;
        if (lmask && !(lmask & lmode)) {                /* 0x003E1C */
            if (lmask & 0x10L) continue;                /* hard requirement */
            if (stubzero(p) && lmode == 0 && !(lmask & 2L))
                continue;                               /* dead: 0x0074D0
                                                         * always returns 0 */
        }
        rmask = rp->p_rmode ? modeclass[rp->p_rmode - 1] : 0;
        if (rmask && !(rmask & rmode) && (rmask & 0x10L))
            continue;                                   /* 0x003E9C */

        /* ---- this rule is taken ---- */
        p->n_patp  = rp;                                /* 0x003EA4 */
        p->n_flags = 0;

        rreg = 17;                                      /* 0x003EB0 */
        if (rmask & 2L) {
            rreg = (signed char)rp->p_rreg;
            if (rreg < 17) {
                if (regbusy(rreg)) goto nextrule;
            } else if ((lmask & 2L) && !(gclass & 0x8000)) {
                rreg = findreg(r, p->n_flags, 0);
                if (rreg < 0) goto nextrule;
            } else
                goto skipr;
            markreg(p, rreg);                           /* 0x003F26 */
        }
      skipr:
        lreg = 17;                                      /* 0x003F2E */
        if (lmask & 2L) {
            lreg = (signed char)rp->p_lreg;
            if (lreg < 17) {
                if (regbusy(lreg)) goto nextrule;
            } else if ((rmask & 2L) && !(gclass & 0x4000)) {
                lreg = findreg(l, p->n_flags, 0);
                if (lreg < 0) goto nextrule;
            } else
                goto skipl;
            markreg(p, lreg);                           /* 0x003FA4 */
        }
      skipl:
        resreg = (signed char)rp->p_reg;                /* 0x003FAC */
        if (resreg < 17) {
            if (regbusy(resreg)) goto nextrule;
        } else if (resreg != 17) {
            /* the rule says "any register"; prefer the one asked for */
            if ((goal == 1 || goal == 2) && reg < 17) { /* 0x003FDE */
                short want = reg, bad = 0;
                if (resreg == 20) {             /* "Pair" - unreachable,
                                                 * no rule has p_reg == 20 */
                    want = R_PAIR(want);
                    if (R_LO(want) != reg && regbusy(R_LO(want))) bad++;
                    if (R_HI(want) != reg && regbusy(R_HI(want))) bad++;
                }
                if (!bad && canuse(p, goal, want))      /* 0x004082 */
                    resreg = want;
            }
            if (resreg >= 17 &&                         /* 0x004094 */
                (resreg == 20 || lreg == 22 || lreg == 23 ||
                                 rreg == 22 || rreg == 23)) {
                resreg = allocreg(p, resreg, 1);
                if (resreg < 0) goto nextrule;
            }
        }
        if (resreg < 17)
            markreg(p, resreg);                         /* 0x0040F4 */

        /* ---- index registers for the two "0x0C004004" mode classes ---- */
        rxreg = lxreg = -1;                             /* 0x0040FC */
        if ((rmask & 0x0C00400CL) == 0x0C004004L &&
            !(rmode & 0x0C004000L)) {
            if (!(rmode & 1)) fatal("no rofs");
            t = addrbase(r);
            rxreg = findreg(t, p->n_flags, 2);
            if (rxreg < 0) goto nextrule;
            busymask2 |= regtab[rxreg].r_conflict;      /* 0x00417E */
        }
        if ((lmask & 0x0C00400CL) == 0x0C004004L &&
            !(lmode & 0x0C004000L)) {
            if (!(lmode & 1)) fatal("no lofs");
            t = addrbase(l);
            lxreg = findreg(t, p->n_flags, 2);
            if (lxreg < 0) goto nextrule;
            busymask2 |= regtab[lxreg].r_conflict;
        }

        /* ---- match the right operand ---- */
        if (rmask & 2L) {                               /* 0x004202 */
            if ((gclass & 0x8000) && (rreg == 19 || rreg == 18) &&
                reg < 17 && canuse(p, goal, reg))
                creg = reg;
            else
                creg = mapreg(rreg, resreg);
            cgoal = regclassgoal(goal, creg);
            if (!match(r, cgoal, creg)) goto nextrule;
            p->n_flags |= r->n_flags;
            if (gclass & 0x8000) {              /* right IS the destination */
                if ((resreg == 19 || resreg == 18) &&
                     canuse(p, goal, r->n_reg2))
                    resreg = r->n_reg2;
                else if (rp->p_rreg == rp->p_reg && resreg != r->n_reg2)
                    goto nextrule;
            } else
                setbusy(r->n_reg2);                     /* 0x00430A */
        }
        /* ---- match the left operand, exactly symmetrical ---- */
        if (lmask & 2L) {                               /* 0x004312 */
            if ((gclass & 0x4000) && (lreg == 19 || lreg == 18) &&
                reg < 17 && canuse(p, goal, reg))
                creg = reg;
            else
                creg = mapreg(lreg, resreg);
            cgoal = regclassgoal(goal, creg);
            if (!match(l, cgoal, creg)) goto nextrule;
            p->n_flags |= l->n_flags;
            if (gclass & 0x4000) {
                if ((resreg == 19 || resreg == 18) &&
                     canuse(p, goal, l->n_reg2))
                    resreg = l->n_reg2;
                else if (rp->p_lreg == rp->p_reg && resreg != l->n_reg2)
                    goto nextrule;
            } else
                setbusy(l->n_reg2);
        }

        if (resreg >= 17 && resreg != 17) {             /* 0x004422 */
            resreg = allocreg(p, resreg, 1);
            if (resreg < 0) goto nextrule;
        }
        p->n_reg1 = resreg;                             /* 0x00445A */
        if (resreg != 17 && r)
            markreg(p, resreg);
        if (!(lmask & 2L) && (signed char)rp->p_lreg < 17)
            markreg(p, (signed char)rp->p_lreg);        /* 0x00449A */
        if (!(rmask & 2L) && (signed char)rp->p_rreg < 17)
            markreg(p, (signed char)rp->p_rreg);        /* 0x0044C2 */

        /* ---- bring operands into range, and restart if we had to ---- */
        deferred = 0;                                   /* 0x0044CA */
        if (modesdisjoint(rmask, rmode) &&
            (rmask & 0x0C004004L) == 0x0C004000L &&
            !(rmode & 0x0C004000L))
            getoperand(p, 1, &deferred);
        if (modesdisjoint(lmask, lmode) &&
            (lmask & 0x0C004004L) == 0x0C004000L &&
            !(lmode & 0x0C004000L))
            getoperand(p, 0, &deferred);
        if (modesdisjoint(rmask, rmode) &&
            (rmask & 0x0C004004L) == 0x0C004004L &&
            !(rmode & 0x0C004000L))
            sellv(p, rxreg, 1, &deferred);
        if (modesdisjoint(lmask, lmode) &&
            (lmask & 0x0C004004L) == 0x0C004004L &&
            !(lmode & 0x0C004000L))
            sellv(p, lxreg, 0, &deferred);
        if (deferred) {                                 /* 0x0045F2 */
            p = stripfix(p, 0);
            busymask  = savebusy;
            busymask2 = savebusy2;
            goto restart;
        }

        if (resreg != 17)                               /* 0x00461E */
            markreg(p, resreg);
        creg = (signed char)rp->p_reg2;                 /* 0x004636 */
        if (creg == 21)      creg = resreg;             /* "Temp" */
        else if (creg == 22) creg = R_LO(resreg);       /* never happens */
        else if (creg == 23) creg = R_HI(resreg);       /* never happens */
        p->n_reg2 = creg;
        if (creg != 17)
            markreg(p, creg);
        busymask  = savebusy;                           /* 0x00469E */
        busymask2 = savebusy2;
        return 1;
    }
}

/* ------------------------------------------------------------------ *
 *  22.15  regclassgoal - 0x0046BA, 82 bytes                       [V]
 *
 *  What goal to hand a child that must end up in register `reg`:
 *  regtab[].r_class is 1 for the address registers and 2 for the data
 *  registers and the fpac, and those ARE the goal codes.  Class code 19
 *  ("Anyl") also means an address register.  The first parameter is
 *  read nowhere in the body - a dead argument in the original source.
 * ------------------------------------------------------------------ */
short
regclassgoal(short goal, short reg)
{
    short g;

    if (reg < 17) {
        g = regtab[reg].r_class;
        if (g < 0) fatal("goal");
        return g;
    }
    if (reg == 19) return 1;
    return 2;
}

/* ------------------------------------------------------------------ *
 *  22.16  walk - 0x004840 / walknode - 0x00485C                   [V]
 *
 *  Postorder: left, then right (a Field node has no right), then the
 *  callback, which receives (node, parent).  prepass() ignores the
 *  second argument, which is why it can also be called directly.
 * ------------------------------------------------------------------ */
void
walk(struct node *p, void (*f)())
{
    walknode(p, (struct node *)0, f);
}

void
walknode(struct node *p, struct node *parent, void (*f)())
{
    if (p->n_op >= 0x14) {
        walknode(p->n_left, p, f);
        if (p->n_op != O_FIELD && p->n_right)
            walknode(p->n_right, p, f);
    }
    (*f)(p, parent);
}

/* ------------------------------------------------------------------ *
 *  22.17  putnode - 0x0048BA..0x0049E1 = 296 bytes                 [V]
 *                   UNREACHABLE
 *
 *  The inverse of getnode() (0x004720): it writes a tree back out as a
 *  record stream.  Its own 10-entry sparse switch is at DATA 0x00A3B4,
 *  immediately after getnode()'s at 0x00A378, and both decode as nine
 *  (key,target) pairs plus a sentinel whose key duplicates the lowest
 *  real key (1) and whose address is the default arm:
 *
 *      key   1  2  3  5  6  7  8  9  67   | sentinel 1
 *      get  4780 478E 479C 47AC 47CC 4780 4780 4780 4802 | 4820
 *      put  4926 492C 493A 4948 4968 4926 4926 4926 499A | 49C0
 *
 *  Its ONLY two callers are its own two recursive calls (0x0049C4 and
 *  0x0049D0).  Nothing else in TEXT references 0x0048BA and no long in
 *  DATA holds it, so it is in no pointer table either.  296 bytes of
 *  cc1 are dead: the tree writer survives from a version of the pass
 *  that could hand a tree on unchanged, or from a debugging dump.  [V]
 *
 *  READ, NOT MIRRORED.  This body was previously left as a bare
 *  declaration with the note "its shape is fully determined by
 *  getnode()".  That was wrong twice over, and transcribing it shows
 *  why - the same way writing out AS's stubbed putbyte()/putlong()
 *  exposed a bias bug in the putword() that had been transcribed:
 *
 *    - Case 6 is NOT a mirror.  getnode() reads the name into symname
 *      and interns it (gidpool), so a mirror would have written from a
 *      128-byte buffer.  putnode() has no buffer at all: it writes the
 *      interned string in place, as g->name, reaching it by the literal
 *      +4 the compiler emitted (0x004980..0x00498E adds 4 to n_right
 *      before the call).  The reader's buffer is an artefact of reading,
 *      not a symmetric part of the format.
 *    - Case 5 and case 6 pass a value held in a 16-bit field (+0x14) to
 *      putbyte(), just as getnode() stores a byte-returning getbyte()
 *      into that same 16-bit field.  The field is a word; the wire
 *      format is a byte.  Symmetric here, but only because it was
 *      checked - the widths are not forced to agree.
 *
 *  A third thing only visible from the machine code: the instruction at
 *  0x004922 (bra.w 0x49D8, a bare return) is unreachable.  It is not a
 *  branch target and not in the switch table.  getnode() has the exact
 *  same orphan at 0x00477C (bra.w 0x4834).  This is an MWC CODEGEN
 *  SIGNATURE, not source: the sparse-switch emitter always plants a
 *  "bra end-of-switch" right after the dispatch jmp (a0), and it is
 *  dead because the dispatch loop's own fall-through already delivers
 *  the default through the sentinel's address.  Swept across the five
 *  compiled binaries, 27 of the 31 dispatches whose tables could be
 *  decoded mechanically carry it (90 dispatches exist; the other 59
 *  build the table pointer in a form the sweep did not match, and the
 *  4 exceptions were not chased).  Anyone decompiling MWC output
 *  should expect this dead branch after every sparse switch and not
 *  try to account for it in the source.  It is 2 bytes (bra.s) or 4
 *  (bra.w) by distance - both of cc1's own are bra.w, 4 bytes.  An
 *  earlier version of this note said "6 dead bytes", which was wrong
 *  (probably a conflation with the 6-byte switch-table entry).
 *
 *  ORIGIN, established later with CC2: it is the switch's OWN forward
 *  jump to the dispatch (cc1 tag 16's emitjump), relocated by cc2's
 *  extra-jump arm 4b at 0x000E0C, which moves the dispatch up into
 *  that jump's slot and retargets the jump to breaklab - stranding it
 *  above the case bodies.  Confirmed empirically on a guard-less
 *  five-case switch.  See CC2/relocating-arms.md.                 [V]
 *
 *  Tail merging is visible throughout: the op-1/7/8/9 arm at 0x004926
 *  jumps into the middle of the null-pointer arm (0x0048CC) to share
 *  its putword() call, and 0x0049D0/0x0049D6 are shared by the Field
 *  arm and the default arm.  This is the same cross-jump machinery
 *  documented for merge()/commonseq() - cc1's own compiler applied to
 *  cc1.                                                            [V]
 * ------------------------------------------------------------------ */

void
putnode(struct node *p)
{
    short op;

    if (p == (struct node *)0) {                /* 0x0048C6 */
        putword(0);                             /* 0 terminates a subtree */
        return;
    }

    op = p->n_op;                               /* 0x0048D8 */
    putword(op);
    putbyte(p->n_type);                         /* 0x0048E4 */
    if (p->n_type == 9)                         /* 0x0048F4  Blk */
        putword(p->n_val);

    switch (op) {                               /* table 0x00A3B4 */
    case 1: case 7: case 8: case 9:             /* 0x004926 */
        putword(*(short *)&p->n_left);
        break;
    case 2:                                     /* 0x00492C */
        putdword(*(long *)&p->n_left);
        break;
    case 3:                                     /* 0x00493A */
        putbytes((char *)&p->n_left);           /* 8 bytes: a double */
        break;
    case 5:                                     /* 0x004948 */
        putword(*(short *)&p->n_left);
        putbyte(*(short *)((char *)p + 0x14));
        putword(*(short *)((char *)p + 0x16));
        break;
    case 6:                                     /* 0x004968 */
        putword(*(short *)&p->n_left);
        putbyte(*(short *)((char *)p + 0x14));  /* segment */
        putstring(((struct gid *)p->n_right)->name);    /* +4, in place */
        break;
    case O_FIELD:                               /* 0x00499A */
        putbyte(*((char *)p + 0x16));           /* bit WIDTH  */
        putbyte(*((char *)p + 0x17));           /* bit OFFSET */
        putnode(p->n_left);                     /* one child only */
        break;
    default:                                    /* 0x0049C0 */
        putnode(p->n_left);
        putnode(p->n_right);
        break;
    }
}

/* ------------------------------------------------------------------ *
 *  22.18  tempslot - 0x0049E2, 172 bytes, 2 callers               [V]
 *
 *  Build the tree for a stack temporary:
 *
 *      *(T *)( fetch(reg a6) - stackdepth )
 *
 *  i.e. O_IND( O_SUB( 0x49(leaf-7 reg 1), iconst(stackdepth) ) ).
 *  With `alloc` set, stackdepth is first advanced by the type's push
 *  size (typeinfo[].t_pushsize), so the first call allocates the slot
 *  and the second call names the same one.  Register 1 is a6.
 * ------------------------------------------------------------------ */
struct node *
tempslot(struct node *p, short alloc)
{
    struct node *q;

    if (alloc)
        stackdepth += typeinfo[p->n_type].t_pushsize;   /* 0x0049FA */
    q = mknode1(7, 8, 0);               /* only two args in the original */
    q->n_left = (struct node *)(long)1; /* the WORD at +0x12: register 1 */
    q = mkfetch(q);                                     /* 0x004A2E */
    q = mknode(O_SUB, q, 8, 0);                         /* 0x004A46 */
    q->n_right = iconst(stackdepth);                    /* 0x004A58 */
    q = mknode(O_IND, q, p->n_type, p->n_val);          /* 0x004A76 */
    return q;
}

/* ------------------------------------------------------------------ *
 *  22.19  prepass - 0x004A8E, 902 bytes, 6 callers                [V]
 *
 *  THE ADDRESSING-MODE ANALYSER, run bottom-up by walk().  It computes
 *  n_mode (the long at +0x0A), which is the only thing the rule table's
 *  mode classes ever look at.  Every bit below was read here; the whole
 *  32-bit vocabulary of cc1 is in this one function.
 *
 *      0x00000001  is an addressing expression (set only for O_IND)
 *      0x00000040  constant 0, or an all-zero 8-byte constant
 *      0x00000080  constant 1
 *      0x00000100  constant 2
 *      0x00000200  constant in 1..8      (addq/subq/moveq range)
 *      0x00000400  constant in -128..127
 *      0x00000800  is a constant at all
 *      0x00001000  constant fits a signed word
 *      0x00002000  O_ADDR
 *      0x00004000  register leaf, register >= 8   -> a DATA register
 *      0x00008000  register leaf, register <  8   -> an ADDRESS register
 *      0x00010000  op 3, the 8-byte constant
 *      0x00020000  <ptr> +/- <word const>, i.e. d16(An) is available
 *      0x00040000  long constant: high half has exactly one bit SET
 *      0x00080000  long constant: high half has exactly one bit CLEAR
 *      0x00100000  low half has exactly one bit SET
 *      0x00200000  low half has exactly one bit CLEAR
 *      0x00400000  long constant: high half == 0
 *      0x00800000  low half == 0
 *      0x01000000  long constant: high half == 0xFFFF
 *      0x02000000  low half == 0xFFFF
 *      0x04000000  -(An) / (An)+ is available
 *      0x08000000  absolute memory (a named static or extern), and any
 *                  O_IND that resolves onto an address register
 *      0x10000000  the -128..127 constant is >= 0
 *      0x20000000  the signed-word constant is >= 0
 *
 *  Bits 0x02, 0x04, 0x08, 0x10 and 0x20 are NEVER set here.  They occur
 *  only in the modeclass[] table, where they are directives rather than
 *  tests: 0x02 "put this operand in a register", 0x10 "this class is a
 *  hard requirement", 0x04/0x08 select the sellv()/getoperand() arms.
 *
 *  n_cost (+3) is also maintained here, as the maximum of the
 *  children's - and it starts at 0 for every leaf and is written
 *  nowhere else in the binary, so IT IS IDENTICALLY ZERO.  That makes
 *  commute()'s `l->n_cost > r->n_cost` test at 0x006D96 permanently
 *  false: the "swap the more complex operand left" heuristic is present
 *  but inert in this build.                                        [V]
 * ------------------------------------------------------------------ */
void
prepass(struct node *p)
{
    long  mode, v;
    unsigned char cost;
    unsigned short hi, lo;
    struct node *q;
    short op, i;

    op = p->n_op;
    if (op == 0x49) {                                   /* 0x004A9E */
        p->n_mode = p->n_left->n_mode;                  /* a fetch is
                                                         * transparent */
        p->n_cost = p->n_left->n_cost;
        return;
    }
    mode = 0;
    cost = 0;

    if (op == L_ICON || op == L_LCON) {                 /* 0x004AC2 */
        mode |= 0x800L;
        v = constval(p);
        if      (v == 0) mode |= 0x40L;
        else if (v == 1) mode |= 0x80L;
        else if (v == 2) mode |= 0x100L;
        if (v >= 1 && v <= 8)        mode |= 0x200L;
        if (v >= -128 && v <= 127) { mode |= 0x400L;
                                     if (v >= 0) mode |= 0x10000000L; }
        if (op == L_LCON) {                             /* 0x004B50 */
            hi = (unsigned short)(v >> 16);
            if      (hi == 0)      mode |= 0x400000L;
            else if (hi == 0xFFFF) mode |= 0x1000000L;
            else if ((hi & (hi - 1)) == 0)                 mode |= 0x40000L;
            else if ((unsigned short)(~hi & (~hi - 1)) == 0) mode |= 0x80000L;
            if (v >= -32768L && v <= 32767L) {
                mode |= 0x1000L;
                if (v >= 0) mode |= 0x20000000L;
            }
        } else {
            mode |= 0x1000L;
            if (v >= 0) mode |= 0x20000000L;
        }
        lo = (unsigned short)v;                         /* 0x004BC4 */
        if      (lo == 0)      mode |= 0x800000L;
        else if (lo == 0xFFFF) mode |= 0x2000000L;
        else if ((lo & (lo - 1)) == 0)                   mode |= 0x100000L;
        else if ((unsigned short)(~lo & (~lo - 1)) == 0) mode |= 0x200000L;
        goto done;
    }
    if (op == 3) {                                      /* 0x004C14 */
        mode |= 0x10000L;
        for (i = 0; i < 8; i++)
            if (((char *)p)[0x12 + i]) break;
        if (i == 8) mode |= 0x40L;                      /* all-zero double */
        goto done;
    }
    if (op == 7) {                                      /* 0x004C52 */
        if ((short)(long)p->n_left < 8) mode |= 0x8000L;    /* address reg */
        else                            mode |= 0x4000L;    /* data reg    */
        goto done;
    }
    if (op == O_ADDR)   { mode |= 0x2000L;    goto done; }  /* 0x004C74 */
    if (op == 5 || op == 6) { mode |= 0x8000000L; goto done; } /* 0x004C84 */

    if (op == O_ADD || op == O_SUB) {                   /* 0x004C9A */
        if (typeflags[p->n_type] & 0x80) {              /* pointer-ish */
            if ((p->n_right->n_mode & 0x1000L) &&
                (p->n_left ->n_mode & 0x8000L))
                mode |= 0x20000L;                       /* d16(An) */
        }
    }
    if (op == O_IND) {                                  /* 0x004CEC */
        q = p->n_left;
        if (q->n_op == 0x49) q = q->n_left;
        if (q->n_op == O_POSTINC || q->n_op == O_PREDEC) {
            if ((q->n_left->n_mode  & 0x8000L) &&       /* base in An */
                (q->n_right->n_mode & 0x200L)  &&       /* step 1..8  */
                constval(q->n_right) == typeinfo[p->n_type].t_size)
                mode |= 0x4000000L;                     /* -(An) / (An)+ */
        }
        if (q->n_op == O_ADD || q->n_op == O_SUB) {
            if (q->n_mode & 0x20000L) mode |= 0x8000000L;
        }
        if (q->n_mode & 0x8000L)      mode |= 0x8000000L;
        mode |= 1L;
        goto done;
    }
    if (op == O_NEG || op == O_COMPL || op == O_CONV ||
        op == 0x4A  || op == O_FIELD || op == O_CAST) { /* 0x004DA6 */
        cost = p->n_left->n_cost;
    } else if (op > 9) {
        cost = p->n_left->n_cost;
        if (p->n_right && cost < p->n_right->n_cost)
            cost = p->n_right->n_cost;
    }
  done:
    p->n_mode = mode;                                   /* 0x004DFE */
    p->n_cost = cost;
}

/* ================================================================== *
 * 23.  THE OUTPUT SIDE, TRANSCRIBED - TEXT 0x004E00 .. 0x007B2A
 *
 *  Everything from here to the libc boundary.  Sections 1-21 above
 *  were written first and left seven functions in this range as [I];
 *  they are transcribed below, together with twenty-two that no
 *  earlier pass had named.  Corrections to sections 4, 16 and 19a are
 *  recorded inline at the point of the error and repeated here.
 *
 *  ---------------------------------------------------------------
 *  23.0  THE OPERAND, FULLY DECODED                             [V]
 *  ---------------------------------------------------------------
 *
 *  Section 16 guessed that `flags & 0x3F` is the 68000 mode/register
 *  field and marked it [S].  It is now [V], from two independent
 *  sites that BUILD the field arithmetically rather than using a
 *  constant:
 *
 *    * genadr()'s register leaf (0x00544E) and addrmode()'s register
 *      leaf (0x005950) both compute  flags = (~regindex) & 0x0F.
 *      regtab[] is ordered a7,a6,a5,a4,a3,a2,a1,a0,d7..d0,fpac, so
 *      (~i)&0x0F maps  d0->0x00 .. d7->0x07,  a0->0x08 .. a7->0x0F -
 *      exactly the 68000 "mode 0 = Dn / mode 1 = An" encoding.
 *    * addrmode() edits the field with `& 0xFFC7 | 0x10` (-> mode 2,
 *      (An)), `| 0x28` (-> mode 5, d16(An)), `+ 8` (-> mode 3, (An)+)
 *      and `+ 0x10` (-> mode 4, -(An)), and dispatches on
 *      `flags & 0x38` - the mode field alone.
 *
 *  So a tag-12 record's operand is
 *
 *      word  flags                 low 6 bits = 68000 mode<<3|reg
 *      word  value                 if (flags & 0x1000)
 *      long  value                 else if (flags & 0x2000)
 *      word  label number          if (flags & 0x4000)
 *      string symbol name, NUL     else if (flags & 0x8000)
 *
 *  and the two payload slots are INDEPENDENT: putinitval() emits
 *  0x603C = immediate + long displacement + label, and 0xA03C =
 *  immediate + long displacement + symbol.  The 0x1000/0x2000 slot is
 *  a literal number; the 0x4000/0x8000 slot is a RELOCATABLE
 *  reference.  A `sym+8` initialiser is therefore one operand
 *  {0xA03C, 8L, "sym"}.
 *
 *  Effective addresses actually emitted by cc1:
 *      0x00..0x07  d0..d7        0x08..0x0F  a0..a7
 *      0x10..0x17  (a0)..(a7)    0x18..0x1F  (a0)+..(a7)+
 *      0x20..0x27  -(a0)..-(a7)  0x28..0x2F  d16(a0)..d16(a7)
 *      0x38 abs.w  0x39 abs.l    0x3C immediate
 *
 *  ---------------------------------------------------------------
 *  23.1  THE MACHINE-OPCODE NUMBER SPACE                        [V]
 *  ---------------------------------------------------------------
 *
 *  sizeop() at 0x0073A8 is the whole answer: for any opcode 0..0x54
 *  it returns  op+1 if the type is 8-bit, op+2 if the type is 32-bit,
 *  and op unchanged otherwise.  So opcodes come in triples and the
 *  BASE of each triple is the WORD form:
 *
 *      op+0 = .w      op+1 = .b      op+2 = .l
 *
 *  Reading opcodetab[] (DATA 0x00D120) through that rule names 29
 *  triples' worth of the space, and every opcode used by a literal
 *  emitter in this range then falls into place:
 *
 *      0x00 add    0x08 adda(.l)   0x09 addq   0x0C sub
 *      0x18 cmp    0x21 move       0x27 movea  0x2A and
 *      0x30 or     0x36 eor        0x3C asl/lsl 0x3F asr  0x42 lsr
 *      0x4B neg    0x4E not        0x54 tst    0x65/0x66 divs/divu
 *      0x67/0x68 muls/mulu         0x69 lea
 *      0x57..0x60  the ten Bcc, in opname order (== >= > +> +>= <=
 *                  +< +<= < !=)
 *      0x61 bra-to-label           0x62 jmp <ea>
 *      0x64 jsr <ea>               0x74 alien jsr <ea>  (see below)
 *      0x73 .byte  0x74 .word  0x75 .long  0x76 .long <label>
 *      0x77 pointer datum
 *      0x78, 0x79  the two dbcc loop forms (one operand: a label)
 *
 *  *** A CONTRADICTION worth recording. ***  0x74 is emitted BOTH as
 *  the alien-call opcode (0x0070EE, putbyte(12); putbyte(0x74) then
 *  genadr()) AND as the ".word" data directive (0x00534C and 0x00538A
 *  in doswitch()'s sparse table, and putinitval()'s default at
 *  0x005C50).  Both readings are [V].  Either cc2 disambiguates 0x74
 *  by segment, or one of the two is a bug.  Whoever holds CC2's
 *  opcode table should settle it; cc1 cannot.
 *
 *  ---------------------------------------------------------------
 *  23.2  THE REGISTER MASK PAIR 0xD77E / 0xD780                 [V]
 *  ---------------------------------------------------------------
 *
 *  A full grep of text2.asm finds 24 references, and they divide the
 *  two words cleanly:
 *
 *    busymask (0xD77E) is the LIVE set.  It has a get/set/clear trio
 *      of one-line accessors, all keyed on regtab[r].r_conflict:
 *          0x002E08  isbusy(r)   -> (busymask & regtab[r].r_conflict)
 *          0x002E30  markbusy(r) -> busymask |= ...
 *          0x002E50  freereg(r)  -> busymask &= ~...
 *      It is initialised from usedregs at gen() (0x00075C) and both
 *      saved and restored around every subtree trial.
 *
 *    busymask2 (0xD780) is the RESERVED set and is WRITE-ONLY-OR:
 *      there is no clear-one-bit accessor anywhere in the binary.  It
 *      is OR-ed at exactly two sites (0x00417E and 0x0041FC), each
 *      immediately after a successful pickreg(), and it is zeroed
 *      wholesale at gen() (0x000766) and at the top of each store in
 *      trymatch() (0x00085C).  It is saved/restored as a pair with
 *      busymask at 0x003D30/0x003D40 and 0x00460A/0x00469E.
 *
 *  So the discipline is: busymask holds registers a subtree really
 *  owns and can hand back; busymask2 holds registers a match ATTEMPT
 *  has laid claim to, which are only ever released by rolling the
 *  whole pair back.  Both allocators read the union.
 *
 *  ---------------------------------------------------------------
 *  23.3  RUNTIME HELPER NAMES - section 20a completed           [V]
 *  ---------------------------------------------------------------
 *
 *  Section 20a said "the exact spelling of the middle of the name
 *  (the 'r' in lrmul) was not traced".  It is memarg() at 0x006966:
 *  the character is 'l' when the right operand is a MEMORY reference
 *  of the right type ("left"/lvalue form, passed by address) and 'r'
 *  otherwise (passed by value).  The complete scheme, from
 *  modxfun() at 0x006698:
 *
 *      binary + - * / % and the ten comparisons
 *          typeletter[result]                <'l'|'r'> <suffix>
 *      compound assignment += -= *= /= %=
 *          typeletter[result] typeletter[lhs] <'l'|'r'> <suffix>
 *      Cast / Conversion
 *          typeletter[dest]   typeletter[src] "cvt"
 *
 *  suffix is opsuffix[] = {add,sub,mul,div,rem} or the literal "cmp".
 *  "lrmul" is therefore  'l' (S32 result) + 'r' (rhs by value) +
 *  "mul", and "vrmul" the U32 form - which is exactly rtname[].
 *  rtname[] holds SIX names and they are precisely the six the rule
 *  in xform() can demand of 32-bit integers: mul, div, rem, signed
 *  and unsigned.  32-bit add and sub never call out, because the
 *  68000 has add.l/sub.l.  Three tables agreeing is the strongest
 *  cross-check in this file.
 * ================================================================== */

/* accessors for the node fields the reader packs by hand ---------- */
#define N_IVAL(p)   (*(short *)&(p)->n_left)                 /* +0x12 w */
#define N_LVAL(p)   (*(long  *)&(p)->n_left)                 /* +0x12 l */
#define N_SEG(p)    (*(short *)((char *)(p) + 0x14))         /* +0x14 w */
#define N_LABEL(p)  (*(short *)((char *)(p) + 0x16))         /* +0x16 w */
#define N_GID(p)    (*(struct gid **)((char *)(p) + 0x16))   /* +0x16 l */
/* CORRECTION to section 19a [V]: the Field node's two bytes are
 * WIDTH at +0x16 and OFFSET at +0x17, not "offset then width".
 * Proved twice, by the mask built at 0x006AB8 ((1 << p[0x16]) - 1,
 * then << p[0x17]) and by the sign-extension pair at 0x006C68
 * (<< width-(p[0x16]+p[0x17]), then >> width-p[0x16]). */
#define F_WIDTH(p)  (*((unsigned char *)(p) + 0x16))
#define F_OFFSET(p) (*((unsigned char *)(p) + 0x17))

#define O_ASSIGN 0x45           /* "=" - see the note in section 23.9 */
#define O_ARGS   0x48           /* the argument-list operator          */
#define O_XPAR   0x49           /* a transparent wrapper, skipped      */

extern unsigned char halfsize[14];      /* DATA 0x00A8DC, see tables  */

/* helpers outside this range that the code below calls */
long  getconst(struct node *p);         /* 0x001EBA */
int   issimple(struct node *p, short f);/* 0x001F1A */
void  fixleaf(struct node *p);          /* 0x002AD8 */
int   fpconst(struct node *p);          /* 0x002BB8 */
short reghigh(short r);                 /* 0x002DB4  regtab[r] byte +7 */
short reglow(short r);                  /* 0x002DD0  regtab[r] byte +8 */

/* forward declarations for this section */
struct node *basenode(struct node *p);
void  prhex(long v);
void  promote(struct node *p);
void  genadrind(struct node *p, short c, short n, char *ops);
int   addrmode(struct node *p, short *fp, long *offp, short *labp,
               struct gid **symp, short neg, short c);
void  putinitval(struct node *p, short type, short emitop);
void  ltodouble(char *buf, long v);
void  shl8(char *buf);
struct node *xform(struct node *p, short goal);
short basetype(short t);
struct node *mkblkmove(struct node *dst, struct node *src, short size);
struct node *doargs(struct node *p, struct node *parent, short alien);
struct node *modxfun(struct node *p);
int   memarg(short op, short type, struct node *r);
int   regok(struct node *p, short op);
struct node *dofield(struct node *p, short goal);
struct node *getfield(struct node *p, struct node *f, short goal,
                      short trunc);
void  alienname(struct node *p);
void  putcallop(short unused);
short sizeop(short which, short op, struct node *p);
short allocreg(struct node *p, short reg, short kind);

/* ------------------------------------------------------------------ *
 * 23.4  TREE UTILITIES                                          [V]
 * ------------------------------------------------------------------ */

/*
 * basenode - 0x004E14, 10 callers, all inside the matcher and the
 * macro interpreter.  Descend the left spine of an address expression
 * for as long as the node is a + or - whose RIGHT operand is a plain
 * constant offset (addressing-mode bit 0x1000).  Note that the very
 * first thing it does is take n_left, so it never returns its own
 * argument.
 */
struct node *
basenode(struct node *p)
{
    for (;;) {
        p = p->n_left;                          /* 0x004E1C */
        if (p->n_op != O_ADD && p->n_op != O_SUB)
            return p;
        if (!(p->n_right->n_mode & 0x1000L))    /* 0x004E48 */
            return p;
    }
}

/*
 * prhex - 0x004E5E.  A debugging leftover: printf("%08X", v) straight
 * to stdout.  Its ONE caller is macro()'s prologue at 0x00230C, which
 * runs only when a node reaches the interpreter with n_patp == 0:
 *      printf("tp = "); prhex(p); printf("\n"); interr("no patp");
 * (and interr() then throws the text away - see section 20).  Note
 * that this also settles macro()'s signature: it takes the NODE, and
 * reads the matched rule out of n_patp itself, so the declaration
 * "void macro(struct pat *tp)" in section 4 is wrong.       [V]
 */
void
prhex(long v)
{
    printf("%08X", (unsigned int)v);   /* the binary passes a long to
                                          * a %08X - as written    [V] */
}

/*
 * promote - 0x004E78.  The usual unary/default-argument promotion,
 * done in place: S8 -> S16, U8 -> U16, F32 -> F64.  Nothing else
 * moves.  F32's promotion is not cosmetic: typeinfo[6].t_rclass is 0,
 * so no register in regtab[] can hold an F32 at all, and cc1 does all
 * floating arithmetic in F64 in the fpac.
 */
void
promote(struct node *p)
{
    switch (p->n_type) {
    case 0: p->n_type = 2; break;               /* S8  -> S16 */
    case 1: p->n_type = 3; break;               /* U8  -> U16 */
    case 6: p->n_type = 7; break;               /* F32 -> F64 */
    }
}

/*
 * basetype - 0x006418.  Drop the signedness of the two integer sizes
 * that have both flavours: U16 -> S16, U32 -> S32.  Used by xform()
 * to delete a conversion that only changes signedness.
 */
short
basetype(short t)
{
    if (t == 3) return 2;
    if (t == 5) return 4;
    return t;
}

/*
 * mkblkmove - 0x006442.  Build a block assignment
 *      (Ptb)&dst  =  (Ptb)&src        , n_val = size
 * Both addresses are run through simpl() with goal 2 first.  Note the
 * operator: 0x45, the same one getldown() is the only handler for.
 * NOTE [V]: the two simpl() calls at 0x006472 and 0x00649C push only
 * SIX bytes, i.e. they pass two arguments to a three-argument
 * function.  1986 C allowed that; the `parent` argument is junk on
 * those two paths.  Written as (…, 0) here.
 */
struct node *
mkblkmove(struct node *dst, struct node *src, short size)
{
    struct node *a, *b, *q;

    b = mknode(O_ADDR, src, 13, size);          /* 13 = Ptb */
    b = simpl(b, 2, (struct node *)0);
    a = mknode(O_ADDR, dst, 13, size);
    a = simpl(a, 2, (struct node *)0);
    q = mknode(O_ASSIGN, a, 13, size);
    q->n_right = b;
    return q;
}

/*
 * regok - 0x0069B8, one caller (0x00122C).  "Can the 68000 apply this
 * operator directly to a value sitting in this register?"  The two
 * rules are real hardware constraints: an address register only does
 * add and subtract, and muls/divs/divu are 16-bit only.
 */
int
regok(struct node *p, short op)
{
    if (p->n_op != 7)                           /* not a register leaf */
        return 0;
    if (typeflags[p->n_type] & 0x80)            /* address register */
        return (op == O_ADD || op == O_SUB);
    if (op == O_MUL || op == O_DIV || op == O_REM)
        return (typeflags[p->n_type] & 0x02) ? 1 : 0;   /* 16-bit only */
    return 1;
}

/* ------------------------------------------------------------------ *
 * 23.5  THE ADDRESS AND OPERAND WRITERS                         [V]
 *
 *  genadr() is the single most important function in this range: it is
 *  what actually writes an operand into the record stream.  Its four
 *  arguments are the node, an "address context" flag, and the macro
 *  interpreter's pending operand-modifier byte string with its count.
 * ------------------------------------------------------------------ */

/*
 * addrmode - 0x0056DC.  Fold an address expression into ONE 68000
 * effective address, accumulating a displacement and at most one
 * relocatable reference.  Returns 0 when the tree will not fit an EA.
 * Recursive; `neg` is flipped for the right operand of a subtract, and
 * `c` (genadr's second argument) means "an address is wanted, not a
 * value" and suppresses both the &@ -> immediate rewrite and the
 * auto-increment/decrement forms.
 *
 * The eleven live keys of the sparse switch at DATA 0x00A43E are
 * ops 1, 2, 5, 6, 7, 0x14, 0x15, 0x32, 0x33, 0x3A, 0x3B; everything
 * else fails.
 */
int
addrmode(struct node *p, short *fp, long *offp, short *labp,
         struct gid **symp, short neg, short c)
{
    long v;
    short op;

    while ((op = p->n_op) == O_XPAR)             /* 0x0056EC */
        p = p->n_left;

    switch (op) {                                /* table 0x00A43E */

    case 1:                                      /* int  constant */
    case 2:                                      /* long constant */
        v = getconst(p);                         /* 0x005898 */
        if (neg) v = -v;
        *offp += v;
        return 1;

    case 5:                                      /* label + offset */
        if (*fp & 0xC000) return 0;              /* 0x0058BC */
        if (neg)          return 0;
        *fp  |= 0x4000;
        *labp = N_LABEL(p);
        *offp += (long)N_IVAL(p);
        return 1;

    case 6:                                      /* symbol + offset */
        if (*fp & 0xC000) return 0;              /* 0x0058EA */
        if (neg)          return 0;
        *fp  |= 0x8000;
        *symp = N_GID(p);
        *offp += (long)N_IVAL(p);
        return 1;

    case 7:                                      /* a register */
        if ((*fp & 0x3F) != 0x39) return 0;      /* 0x00592A */
        if (neg)                  return 0;
        *fp &= 0xFFC0;
        *fp |= (~N_IVAL(p)) & 0x0F;              /* the 68000 EA */
        savedregs |= regtab[N_IVAL(p)].r_conflict;
        return 1;

    case O_ADD:                                  /* 0x00581E */
    case O_SUB:
        if (!addrmode(p->n_left, fp, offp, labp, symp, neg, c))
            return 0;
        if (op == O_SUB)
            neg = !neg;
        return addrmode(p->n_right, fp, offp, labp, symp, neg, c);

    case O_IND:                                  /* 0x005768 */
        if (!addrmode(p->n_left, fp, offp, labp, symp, neg, c))
            return 0;
        if ((*fp & 0x3F) == 0x39)
            /* still bare absolute-long: an indirection through a plain
             * number IS abs.l, but one through a label or a symbol is
             * a second dereference and cannot be an EA.            */
            return (*fp & 0xC000) ? 0 : 1;
        switch (*fp & 0x38) {                    /* table 0x00A41A */
        case 0x00:                               /* Dn: never */
            return 0;
        case 0x08:                               /* An -> (An) / d16(An) */
            if (*offp == 0) { *fp = (*fp & 0xFFC7) | 0x10; return 1; }
            *fp = (*fp & 0xFFC7) | 0x28;
            return 1;
        case 0x10:                               /* (An) */
            if (*offp == 0) return 1;
            *fp = (*fp & 0xFFC7) | 0x28;
            return 1;
        case 0x18:                               /* (An)+ */
        case 0x20:                               /* -(An): no room for
                                                  * a displacement */
            return (*offp == 0);
        default:                                 /* d16(An), abs, imm */
            return 1;
        }

    case O_ADDR:                                 /* 0x005720 */
        if (!addrmode(p->n_left, fp, offp, labp, symp, neg, c))
            return 0;
        if (c) return 1;
        *fp = (*fp & 0xFFC0) | 0x3C;             /* -> immediate */
        return 1;

    case O_PREDEC:                               /* 0x3A  0x005980 */
    case O_POSTINC:                              /* 0x3B */
        if (!addrmode(p->n_left, fp, offp, labp, symp, neg, c))
            return 0;
        if ((*fp & 0x38) != 0x08)                /* must be a bare An */
            return 0;
        *fp = (*fp & 0xFFC7) | 0x10;             /* (An) */
        if (c) return 1;
        *fp += (op == O_POSTINC) ? 0x08 : 0x10;  /* (An)+  /  -(An) */
        return 1;

    default:
        return 0;
    }
}

/*
 * genadr - 0x0053BA.  Write one operand for node `p`.
 *
 *  `ops` and `n` are the macro interpreter's pending operand-modifier
 *  bytes, scanned from the LAST one backwards.  A byte of 0xD2 selects
 *  the LOW half of the value and anything else the HIGH half; the
 *  amount halves at each step, so two 0xD2's on an F64 give byte
 *  offset 6.  halfsize[] (DATA 0x00A8DC) is the type's size/2.  For a
 *  register operand the same bytes walk regtab's sub-register columns
 *  instead - and the only register with sub-registers is the fpac,
 *  whose high half is d0 (+7) and low half d1 (+8); every other entry
 *  has +7 == 0xFF ("no high half") and +8 == itself.
 */
void
genadr(struct node *p, short c, short n, char *ops)
{
    struct node *q;
    short  flags, lab, r, half, i;
    long   offs, lval;
    struct gid *sym;
    short  op;

    q = p;
    while ((op = q->n_op) == O_XPAR)             /* 0x0053C6 */
        q = q->n_left;

    if (op == 7) {                               /* a register leaf */
        r = N_IVAL(q);
        if (r >= 0x11)                           /* 17 = "None" */
            badadr(op);
        for (i = n; i-- != 0; )                  /* 0x0053FA */
            r = ((unsigned char)ops[i] == 0xD2) ? reglow(r) : reghigh(r);
        savedregs |= regtab[r].r_conflict;
        putword((~r) & 0x0F);
        return;
    }

    offs = 0;
    half = halfsize[q->n_type];                  /* 0x00A8DC */
    for (i = n; i-- != 0; ) {                    /* 0x005484 */
        if ((unsigned char)ops[i] == 0xD2)
            offs += half;
        half >>= 1;
    }

    switch (op) {

    case 1:                                      /* int constant */
        putword(0x103C);
        putword(N_IVAL(q));
        return;

    case 2:                                      /* long constant */
        if (n == 0) {                            /* whole long */
            putword(0x203C);
            putdword(N_LVAL(q));
            return;
        }
        if      (offs == 2) lval = N_LVAL(q);    /* low  word */
        else if (offs == 0) lval = N_LVAL(q) >> 16;   /* high word */
        else { badadr(op); lval = 0; }
        putword(0x103C);
        putword((short)lval);
        return;

    case 3:                                      /* double constant */
        if (offs == 0)
            lval = ((long)(unsigned char)*((char *)q + 0x12) << 24)
                 | ((long)(unsigned char)*((char *)q + 0x13) << 16)
                 | ((long)(unsigned char)*((char *)q + 0x14) <<  8)
                 |  (long)(unsigned char)*((char *)q + 0x15);
        else if (offs == 4)
            lval = ((long)(unsigned char)*((char *)q + 0x16) << 24)
                 | ((long)(unsigned char)*((char *)q + 0x17) << 16)
                 | ((long)(unsigned char)*((char *)q + 0x18) <<  8)
                 |  (long)(unsigned char)*((char *)q + 0x19);
        else { badadr(op); return; }
        putword(0x203C);
        putdword(lval);
        return;

    default:
        flags = 0x39;                            /* start as abs.l */
        lab   = 0;
        sym   = 0;
        if (!addrmode(q, &flags, &offs, &lab, &sym, 0, c))
            badadr(op);
        if (offs == 0)
            putword(flags);
        else if ((long)(short)offs == offs) {    /* fits a word */
            putword(flags | 0x1000);
            putword((short)offs);
        } else {
            putword(flags | 0x2000);
            putdword(offs);
        }
        if      (flags & 0x4000) putword(lab);
        else if (flags & 0x8000) putstring(sym->name);
        return;
    }
}

/*
 * genadrind - 0x004FA2, one caller (emit(), 0x0027E6).  Wrap the node
 * in a throwaway stack-allocated  *@ (Ptr)  node and emit that, so
 * that the operand comes out as a memory reference rather than as the
 * address itself.  NOTE [V]: the prepass() call at 0x004FBE pushes 8
 * bytes - a second, unused argument.
 */
void
genadrind(struct node *p, short c, short n, char *ops)
{
    struct node tmp;

    tmp.n_op   = O_IND;
    tmp.n_type = 8;                              /* Ptr */
    tmp.n_left = p;
    prepass(&tmp);
    genadr(&tmp, c, n, ops);
}

/* ------------------------------------------------------------------ *
 * 23.6  doswitch() - 0x00502A                                   [V]
 *
 *  Three code shapes, chosen from the sorted case table.  The middle
 *  one is the direct ancestor of the `dbeq` sparse switch that
 *  BRIEF.md documents in these very binaries - and reading the
 *  GENERATOR settles why the last table entry's key is always a
 *  duplicate of an earlier one: cc1 deliberately repeats cases[0]'s
 *  value in the sentinel slot (0x00537E), where it can never win a
 *  comparison because entry 0 always matches first.  The slot exists
 *  only so that a dbeq that falls off the end still lands on a
 *  {value, target} pair whose target is the default label.
 * ------------------------------------------------------------------ */
void
doswitch(short deflab, short ncase)
{
    short i, lab, loop, back, lo, hi, range, v;
    unsigned char *opp;

    if (ncase < 3) {                             /* 0x005032 */
        /* -------- compare chain -------- */
        for (i = 0; i < ncase; i++) {
            v = cases[i].value;
            if (v == 0)
                out1(0x54, 0);                   /* tst.w  d0        */
            else
                emit_imm(0x18, v, 0);            /* cmp.w  #v,d0     */
            emitbranch(O_EQ, cases[i].label);    /* beq              */
        }
        emitjump(deflab);
        setseg(0);
        return;
    }

    lo    = cases[0].value;
    hi    = cases[ncase - 1].value;
    range = hi - lo;

    if (range > 0 && ncase * 3 >= range) {
        /* -------- dense: a jump table -------- */
        if (lo != 0) {                           /* 0x0050F0 */
            opp = &opcodetab[O_SUB - 0x14][0];   /* 0xD123 */
            if (lo < 0) {
                opp = &opcodetab[O_ADD - 0x14][0];      /* 0xD120 */
                lo  = -lo;
            }
            emit_imm(*opp, lo, 0);               /* sub.w/add.w #lo,d0 */
        }
        emit_imm(0x18, range, 0);                /* cmp.w  #range,d0  */
        emitbranch(O_UGT, deflab);               /* bhi    deflab     */
        emit_imm(0x3C, 2, 0);                    /* asl.w  #2,d0      */
        emit_ww(0x27, 0, 8);                     /* movea.w d0,a0     */
        lab = newlabel();
        out2(0x08, 0x403C, lab, 0x0008);         /* adda.l #lab,a0    */
        emit_ww(0x29, 0x10, 8);                  /* movea.l (a0),a0   */
        out1(0x62, 0x10);                        /* jmp    (a0)       */

        setseg(2);                               /* NOTE: setseg returns
                                                  * discarded; the tail
                                                  * always setseg(0). */
        putbyte(20); putbyte(0);                 /* align 0           */
        outlabel(lab);
        i = 0;
        for (v = cases[0].value; v <= hi; v++) { /* 0x0051E6 */
            lab = deflab;
            if (cases[i].value == v)
                lab = cases[i++].label;
            emit_lab(0x76, lab);                 /* .long <label>     */
        }
        setseg(0);
        return;
    }

    /* -------- sparse: a searched {word,long} table -------- */
    lab = newlabel();                            /* 0x005236 */
    out2(0x29, 0x403C, lab, 0x0008);             /* movea.l #tab,a0   */
    emit_imm(0x21, ncase, 1);                    /* move.w  #n,d1     */
    loop = newlabel();
    emitjump(loop);                              /* bra  loop         */
    back = newlabel();
    outlabel(back);                              /* back:             */
    emit_imm(0x09, 4, 8);                        /* addq.w  #4,a0     */
    outlabel(loop);                              /* loop:             */
    emit_ww(0x18, 0x18, 0);                      /* cmp.w  (a0)+,d0   */
    emit_lab(0x78, back);                        /* dbeq   d1,back    */
    emit_ww(0x29, 0x10, 8);                      /* movea.l (a0),a0   */
    out1(0x62, 0x10);                            /* jmp    (a0)       */

    setseg(2);
    putbyte(20); putbyte(0);
    outlabel(lab);
    for (i = 0; i < ncase; i++) {
        out1(0x74, 0x1038, cases[i].value);      /* .word  value      */
        emit_lab(0x76, cases[i].label);          /* .long  label      */
    }
    out1(0x74, 0x1038, cases[0].value);          /* the dead sentinel */
    emit_lab(0x76, deflab);                      /* -> default        */
    setseg(0);
}

/* ------------------------------------------------------------------ *
 * 23.7  STATIC INITIALISERS - 0x005ACE .. 0x005E86              [V]
 * ------------------------------------------------------------------ */

/* doabsinit - 0x005ACE: copy `count` raw bytes through as .byte data. */
void
doabsinit(short count)
{
    while (count-- > 0)
        out1(0x73, 0x1038, getbyte());
}

/*
 * doinit - 0x005B06.  The initialiser for one datum.  Anything that is
 * not float or double goes to putinitval(); float and double are
 * expanded to their eight raw bytes and emitted one .byte at a time,
 * four of them for F32.
 */
void
doinit(struct node *p, short type)
{
    char  buf[8];
    char *q;
    short i, n;

    p = skipconv(p);
    if (!(typeflags[type] & 0x08)) {             /* not floating */
        putinitval(p, type, 1);
        return;
    }
    if (p->n_op == 1 || p->n_op == 2) {          /* an integer constant */
        ltodouble(buf, getconst(p));
        q = buf;
    } else if (p->n_op == 3) {                   /* already 8 raw bytes */
        q = (char *)p + 0x12;
    } else {
        error("Initializer too complex");
        q = (char *)0xD7E6;                      /* a BSS scratch area */
    }
    n = (type == 6) ? 4 : 8;                     /* F32 keeps 4 bytes */
    for (i = 0; i < n; i++)
        out1(0x73, 0x1038, q[i] & 0xFF);
}

/*
 * putinitval - 0x005BD2.  One scalar initialiser.  When `emitop` the
 * data-directive opcode is written first:
 *      Ptr    -> 0x77   32-bit -> 0x75   8-bit -> 0x73   else -> 0x74
 * Then the value, as ONE operand - and this is where the two payload
 * slots are seen to be independent:
 *      &label            0x403C  + word label
 *      &label + n        0x603C  + long n + word label
 *      &symbol           0x803C  + string
 *      &symbol + n       0xA03C  + long n + string
 *      16-bit constant   0x1038  + word
 *      32-bit constant   0x2039  + long
 */
void
putinitval(struct node *p, short type, short emitop)
{
    short op;
    long  v;

    if (emitop) {
        putbyte(12);
        if      (type == 8)                 op = 0x77;   /* Ptr    */
        else if (typeflags[type] & 0x01)    op = 0x75;   /* 32-bit */
        else if (typeflags[type] & 0x20)    op = 0x73;   /*  8-bit */
        else                                op = 0x74;   /* 16-bit */
        putbyte(op);
    }

    if (p->n_op == O_ADDR) {                     /* 0x005C5E */
        p = p->n_left;
        if (p->n_op == 5) {                      /* a label */
            if (N_IVAL(p)) {
                putword(0x603C);
                putdword((long)N_IVAL(p));
            } else
                putword(0x403C);
            putword(N_LABEL(p));
        } else if (p->n_op == 6) {               /* a symbol */
            if (N_IVAL(p)) {
                putword(0xA03C);
                putdword((long)N_IVAL(p));
            } else
                putword(0x803C);
            putstring(N_GID(p)->name);
        } else
            error("Initializer too complex");
        return;
    }
    if (p->n_op == 1 || p->n_op == 2) {
        v = getconst(p);
        if (typeflags[type] & 0x22) {            /* 8- or 16-bit */
            putword(0x1038);
            putword((short)v);
        } else {
            putword(0x2039);
            putdword(v);
        }
        return;
    }
    error("Initializer too complex");
}

/*
 * shl8 - 0x005E3E: shift the 8-byte big-endian buffer left one bit.
 * buf[0] is the most significant byte.
 */
void
shl8(char *buf)
{
    short i, carry, next;

    carry = 0;
    for (i = 7; i >= 0; i--) {
        next  = carry;
        carry = (buf[i] & 0x80) ? 1 : 0;
        buf[i] <<= 1;
        buf[i]  |= next;
    }
}

/* ------------------------------------------------------------------ *
 * ltodouble - 0x005D70.  Convert a long to MWC's 64-bit float format.
 *
 *  THE FLOATING FORMAT, read straight out of this routine.        [V]
 *  It is NOT IEEE 754.  It is the PDP-11 / VAX shape:
 *
 *      byte 0  bit 7      sign
 *      byte 0  bits 6..0  exponent, high 7 bits
 *      byte 1  bit 7      exponent, low bit          -> 8-bit exponent
 *      byte 1  bits 6..0 and bytes 2..7   fraction   -> 55 bits
 *
 *  with a hidden leading 1 and a fraction in [0.5, 1), so the value is
 *  0.1fffff * 2^(exponent - 128).  The bias falls out of the constant
 *  0xB8 = 184: the integer is planted at bit 31 of the 64-bit buffer
 *  and normalised up to bit 55, so for v == 1 the loop runs 55 times
 *  and the exponent is 184 - 55 = 129, i.e. excess-128 with an
 *  exponent of 1.  A `float` is simply the first four bytes, giving
 *  sign + 8-bit exponent + 23-bit fraction (see doinit()).
 * ------------------------------------------------------------------ */
void
ltodouble(char *buf, long v)
{
    short i, exp, sign;

    for (i = 0; i < 8; i++)
        buf[i] = 0;
    if (v == 0)
        return;                                  /* zero is all-zero */

    sign = 0;
    if (v < 0) { v = -v; sign = 0x80; }

    buf[4] = (char)(v >> 24);                    /* bits 31..0 of the */
    buf[5] = (char)(v >> 16);                    /* 64-bit buffer     */
    buf[6] = (char)(v >>  8);
    buf[7] = (char)v;

    exp = 0xB8;
    do {
        exp--;
        shl8(buf);
    } while (!(buf[1] & 0x80));                  /* normalise to bit 55 */

    buf[1] &= 0x7F;                              /* drop the hidden 1 */
    buf[1] |= (exp << 7) & 0x80;                 /* exponent bit 0    */
    buf[0]  = sign | ((exp >> 1) & 0x7F);        /* sign + exp 7..1   */
}

/* ------------------------------------------------------------------ *
 * 23.8  xform() - 0x005E86, the machine-dependent tree rewriter
 *
 *  Called from exactly one place, simpl()'s tail at 0x001072, and it
 *  returns NULL when it has nothing to say.  It is where every
 *  68000-specific decision that is NOT a pattern match lives, and its
 *  most useful product is the exact rule for when cc1 gives up and
 *  calls a runtime helper.
 *
 *  Control flow and every arm below were read; marked [V] except where
 *  noted.
 *
 *  THE needcall GUARDS ARE NOW VERIFIED EMPIRICALLY, not just read.
 *  An earlier pass transcribed a few of them "as read" and said so in its
 *  report, though it left no [S] marker here.  They have since been tested
 *  by compiling one function per case with the real 1.0.4 toolchain under
 *  emulation (`cc -S -f`; sources in ../emulation/T6.C):
 *
 *      long * long   -> llmul     long + long  -> INLINE, no helper
 *      long / long   -> lldiv     long - long  -> INLINE, no helper
 *      long % long   -> llrem     ulong * ulong-> vlmul
 *      long * 3      -> lrmul     ulong / ulong-> vldiv
 *      double < double -> ilcmp   (long)double -> ldcvt
 *      double + double -> dladd   (double)long -> dlcvt
 *
 *  Every guard behaves as transcribed.  The two 32-bit cases that do NOT
 *  call - add and subtract - are the ones the comment below predicts, and
 *  they are why rtname[] holds six names rather than ten.
 *
 *  One thing the test corrected elsewhere: `long * 3' emits the `r'
 *  variant (lrmul) while every other case emits `l'.  That is the
 *  short-constant arm below, which widens the constant IN PLACE - so the
 *  operand is a value, not an address, exactly as memarg() decides.  A
 *  claim in ../FLOAT-ABI.md that cc1 "only emits r variants" was wrong and
 *  is corrected there.
 * ------------------------------------------------------------------ */
struct node *
xform(struct node *p, short goal0)
{
    struct node *l, *r, *q, *s;
    short goal, op, t, lt, rt, needcall, v, n, save;

    goal = goal0;
    if (goal == 6 || goal == 7 || goal == 8)     /* 0x005E98 */
        goal = 2;
    op = p->n_op;

    /* ---- leaves ---------------------------------------------- */
    if (op < 0x14) {
        if (op == 8 || op == 9) {
            /* A frame-relative local or parameter becomes an explicit
             * indirection through the frame pointer:
             *      leaf(8|9, offset)   ->   *@( reg(1) + offset )
             * regtab index 1 is a6.  This is where cc1 commits to a
             * frame pointer.                                    [V] */
            v = N_IVAL(p);                       /* 0x005ED4 */
            p->n_op    = O_IND;
            p->n_right = 0;
            q = mknode1(O_ADD, 8, 0);
            p->n_left  = q;
            s = mknode1(7, 8, 0);                /* a register leaf   */
            q->n_left  = s;
            N_IVAL(s)  = 1;                      /* regtab[1] == a6   */
            q->n_right = iconst(v);
            return p;
        }
        goto other;
    }

    /* ---- a bit-field on the left of an assignment ------------- */
    if (op == O_ASSIGN                            /* 0x00601E */
        || (op >= 0x1E && op <= 0x27)             /* the ten op= */
        || (op >= 0x39 && op <= 0x3C)) {          /* ++ -- both ways */
        if (p->n_left->n_op == O_FIELD && p->n_left->n_type < 10)
            return dofield(p, goal);
    }

    t  = p->n_type;                               /* 0x006070 */
    lt = rt = 0;
    l  = p->n_left;
    if (l) lt = l->n_type;
    r  = 0;
    if (op != O_FIELD) {
        r = p->n_right;
        if (r) rt = r->n_type;
    }

    /* ---- does this need a runtime call? ----------------------- *
     * The complete rule, from 0x0060A8-0x006206:                  *
     *   32-bit  * / %                      -> call                *
     *   32-bit  *= /= %=                   -> rewritten as a = a op b *
     *   float   + - * / % and the op= forms-> call                *
     *   float <- non-float conversion      -> call                *
     *   float operand, any comparison      -> call                *
     *   float operand, conversion to non-float -> call            *
     * 32-bit + and - are NOT in the list, because the 68000 has   *
     * add.l/sub.l - which is exactly why rtname[] holds six names *
     * and not ten.                                                */
    needcall = 0;
    if (typeflags[t] & 0x01) {                    /* 32-bit result */
        if (op >= O_MUL && op <= O_REM) {
            if (op == O_MUL && rt == 2 && (typeflags[lt] & 0x01)) {
                /* long * short-constant: widen the constant in place
                 * so the helper sees two longs.                  [V] */
                r->n_op   = 2;                    /* long constant   */
                r->n_type = 4;                    /* S32             */
                N_LVAL(r) = (long)N_IVAL(r);
                walk(r, prepass);
            }
            needcall = 1;
        } else if (op >= 0x20 && op <= 0x22) {
            /*  a *= b   ->   a = a * b   (0x00612A)               [V] */
            q = p;
            q->n_op -= 10;                        /* 0x20..0x22 -> 0x16..0x18 */
            p = mknode(O_ASSIGN, l, q->n_type, q->n_val);
            p->n_right = q;
            q->n_left  = copytree(l);
            return p;
        } else
            goto floatcheck;
    } else if (typeflags[t] & 0x08) {             /* float result */
        if (op == O_CONV || op == O_CAST)
            needcall = (typeflags[lt] & 0x08) ? 0 : 1;
        else if ((op >= O_ADD && op <= O_REM)
              || (op >= 0x1E && op <= 0x22))
            needcall = 1;
    } else {
floatcheck:
        if (typeflags[lt] & 0x08) {               /* float operand */
            if ((op >= O_EQ && op <= O_ULT)
             || op == O_CONV || op == O_CAST)
                needcall = 1;
        }
    }
    if (needcall)
        return modxfun(p);

    /* ---- the op-specific rewrites, table 0x00A486 ------------- */
    switch (op) {

    case O_AND:                                   /* 0x00639E */
        /* DEAD CODE [V]: both arms of this test jump to the same
         * "no rewrite" label at 0x005F38, so nothing it computes is
         * used.  Left in as evidence of a withdrawn optimisation:
         *      if (goal == 9 && (p->n_right->n_mode & 0x00140000)) ;
         */
        goto other;

    case O_LSH:                                   /* 0x0063BE */
    case O_RSH:
        /* The 68000 shifts by an immediate 1..8 only, so a constant
         * shift of more than 8 is split into  (x << 8) << (n - 8).
         * simpl() re-enters, so a shift of 20 becomes three.     [V] */
        if (r->n_op != 1) goto other;
        n = N_IVAL(r);
        if (n <= 8) goto other;
        p = mknode(op, p, p->n_type, 0);
        N_IVAL(r)  = 8;
        p->n_right = iconst(n - 8);
        return p;

    case O_GT: case O_GE: case O_LE: case O_LT:   /* 0x00623A */
        /* A signed 16-bit comparison in which either side is a
         * widened UNSIGNED CHAR becomes the unsigned comparison
         * (op + 4 is exactly the signed->unsigned step in the opname
         * ordering: > -> +>, >= -> +>=, <= -> +<=, < -> +<).     [V] */
        if (lt != 2 || rt != 2) goto other;
        if ((l->n_op == O_CONV && l->n_left->n_type == 1)
         || (r->n_op == O_CONV && r->n_left->n_type == 1))
            p->n_op += 4;
        goto other;

    case O_CAST:                                  /* 0x006376 */
    case O_CONV:
        /* A SECOND cast-elimination rule, distinct from docast()'s in
         * section 10: a conversion that only changes SIGNEDNESS of a
         * 16- or 32-bit type is deleted outright.                [V] */
        if (basetype(l->n_type) == basetype(p->n_type))
            return l;
        goto other;

    case O_FIELD:                                 /* 0x00627C */
        if (goal == 4) goto other;                /* an lvalue: keep */
        return getfield(p->n_left, p, goal, 1);

    case O_ASSIGN:                                /* 0x0062A2 */
        if (goal == 0 && r->n_op == O_ASSIGN && issimple(r->n_right, 0)) {
            /*  a = (b = c)  for effect  ->  (b = c), a = c'      [V] */
            p->n_right = copynode(r->n_right);
            q = mknode(O_COMMA, r, r->n_type, r->n_val);
            q->n_right = p;
            return q;
        }
        if (t != 9) goto other;                   /* not a Blk store */
        if (narrowblk(r) | narrowblk(l) | narrowblk(p))
            return p;                             /* fits a register */
        p = mkblkmove(l, r, p->n_val);
        if (goal)
            p = mknode(O_IND, p, 9, p->n_val);
        return p;
    }

other:
    /* ---- returning a struct by value ------------------------- *
     * 0x005F38.  A Blk value wanted as the function's RETURN value
     * is copied into a per-function static buffer reserved in
     * segment 5 and its ADDRESS is returned:
     *      (blockmove(tmp, value), &tmp)
     * The buffer is emitted once per function - lastsym (BSS
     * 0x0000D7EE, cleared by doprolog) is its label - as
     *      setseg(5); label: tag 6 <size>
     * which incidentally pins tag 6 down as "reserve N bytes".  [V] */
    if (p->n_type != 9)  return (struct node *)0;
    if (goal0 != 6)      return (struct node *)0;

    if (lastsym == 0) {
        lastsym = newlabel();
        save = setseg(5);
        outlabel(lastsym);
        putbyte(6);
        putword(p->n_val);
        setseg(save);
    }
    q = mknode1(5, 9, p->n_val);                  /* the static temp  */
    N_LABEL(q) = lastsym;
    p = mkblkmove(q, p, p->n_val);
    p = mknode(O_COMMA, p, 8, 0);
    s = mknode1(5, 8, 0);
    N_LABEL(s) = lastsym;
    p->n_right = mknode(O_ADDR, s, 8, 0);
    return p;
}

/* ------------------------------------------------------------------ *
 * 23.9  CALLS AND ARGUMENTS
 *
 *  Three operator numbers above cc3's opname[] table are pinned down
 *  here, and none of them had a name before:                     [V]
 *
 *      0x45  assignment "=".  mkblkmove() builds one; xform()'s arm
 *            handles Blk stores; getldown() is its only goal helper.
 *      0x48  the argument-list operator.  doargs() and pushargs()
 *            both recurse on it and nothing else builds one.
 *      0x49  a transparent wrapper.  genadr() and addrmode() both
 *            open with `while (op == 0x49) p = p->n_left;` and no
 *            other site mentions it.
 * ------------------------------------------------------------------ */

/*
 * docall - 0x0064D0.  Was [S]; now [V], and the struct-return ABI
 * falls out of it:
 *   - a call returning a Blk normally returns a POINTER to the value,
 *     and cc1 wraps it in an indirection when the value is wanted;
 *   - under the ALIEN convention a 1..4 byte struct comes back in a
 *     register instead (narrowblk retypes it to a word or a long).
 */
struct node *
docall(struct node *p, short goal)
{
    short alien = 0;

    if ((vflags[3] & VF_ALIEN)                   /* 0x0064DE */
        && p->n_left->n_op == 6
        && N_SEG(p->n_left) == 8)                /* segment 8 = "alien" */
        alien = 1;

    p->n_left  = simpl(p->n_left, 4, (struct node *)0);
    p->n_right = doargs(p->n_right, (struct node *)0, alien);

    if (p->n_type == 9) {                        /* returns a struct */
        if (!(alien && narrowblk(p))) {
            p->n_type = 8;                       /* -> Ptr */
            if (goal)
                p = mknode(O_IND, p, 9, p->n_val);
        }
    }
    return p;
}

/*
 * doargs - 0x00657E.  Normalise the argument list.  A struct argument
 * that will not fit a register becomes, under the native convention,
 *      (Ptb) &( *@( &arg + size ) )
 * i.e. the address of the END of the struct, tagged with its size -
 * which is what pushargs() then copies backwards with -(a0),-(a7).
 * Under the alien convention the struct is passed BY ADDRESS instead.
 */
struct node *
doargs(struct node *p, struct node *parent, short alien)
{
    short size;

    if (p == 0)
        return p;
    if (p->n_op == O_ARGS) {                     /* 0x006594 */
        p->n_left  = doargs(p->n_left,  p, alien);
        p->n_right = doargs(p->n_right, p, alien);
        return p;
    }
    if (p->n_type == 9 && !narrowblk(p)) {
        if (alien) {                             /* 0x0065E8 */
            p = mknode(O_ADDR, p, 8, 0);
            return simpl(p, 2, parent);
        }
        size = p->n_val;                         /* 0x006604 */
        p = mknode(O_ADDR, p, 8, 0);
        p = mknode(O_ADD,  p, 8, 0);
        p->n_right = iconst(size);
        p = mknode(O_IND,  p, 9, size);
        p = mknode(O_ADDR, p, 13, size);         /* 13 = Ptb */
        return simpl(p, 2, parent);
    }
    return simpl(p, 3, parent);                  /* goal 3 = argument */
}

/*
 * modxfun - 0x006698.  Replace the node with a call to a named
 * runtime helper.  Section 20a described the tail of this; the whole
 * of it is here.  The name is built in symname (BSS 0x0000D5DE) and
 * interned by gidpool().
 */
struct node *
modxfun(struct node *p)
{
    struct node *fn, *l, *r, *t2;
    char  *suffix, *q;

    suffix = "";                                 /* fatal() never returns */
    short  op, t, lt;

    fn = mknode1(6, 8, 0);                       /* the callee leaf */
    op = p->n_op;
    l  = p->n_left;
    r  = p->n_right;
    t  = p->n_type;
    lt = 0;
    if (l) lt = l->n_type;
    q  = symname;

    if (op == O_CONV || op == O_CAST) {          /* 0x0066EE */
        *q++ = typeletter[t];
        if (lt == 6 && t != 7)                   /* F32 source reads as */
            lt = 7;                              /* the F64 helper      */
        *q++ = typeletter[lt];
        suffix = "cvt";
        goto build;
    }

    walk(p, prepass);                            /* 0x006728 */
    *q++ = typeletter[t];

    if (op == O_ADD || op == O_MUL
        || (op >= O_EQ && op <= O_ULT)) {
        /* commutative: put the "harder" operand on the left      [V] */
        if (((l->n_mode & 0x0C01F801L) == 0
             || (r->n_mode & 0x0C01F801L) == 0)
            && !(l->n_op != 3 || r->n_op == 3)) {
            /* NOTE: the binary reaches the swap either when exactly
             * one side has addressing-mode bits, or when the left is
             * a double constant and the right is not.  Written here
             * as the same two conditions the code tests at
             * 0x00675C-0x00677E. */
            l = r;
            r = p->n_left;
            if (op >= O_EQ && op <= O_ULT)
                op = swapcmp[op - O_EQ];
        }
    }

    if (op >= 0x1E && op <= 0x22) {              /* += -= *= /= %= */
        *q++ = typeletter[lt];
        if (l->n_op != O_IND) l = mknode(O_ADDR, l, 8, 0);
        else                  l = l->n_left;
        suffix = opsuffix[op - 0x1E];
    } else if (op >= O_EQ && op <= O_ULT) {
        suffix = "cmp";
    } else if (op >= O_ADD && op <= O_REM) {
        suffix = opsuffix[op - O_ADD];
    } else
        fatal("modxfun");

    if (r->n_op == 3) {                          /* a double constant */
        fpconst(r);                              /* 0x002BB8 */
        r->n_mode = 0x08000000L;
    }
    if (memarg(op, t, r)) {                      /* 0x006854 */
        *q++ = 'l';                              /* passed by address */
        if (r->n_op != O_IND) r = mknode(O_ADDR, r, 8, 0);
        else                  r = r->n_left;
    } else
        *q++ = 'r';                              /* passed by value   */

build:
    while ((*q++ = *suffix++) != 0)
        ;
    *q = 0;                                      /* 0x006896 */
    fn->n_right = (struct node *)gidpool(symname);

    if (op != O_CONV && op != O_CAST) {          /* 0x0068AE */
        t2 = mknode(O_ARGS, l, 8, 0);
        t2->n_right = r;
        l = t2;
    }
    p->n_op    = O_CALL;
    p->n_left  = fn;
    p->n_right = l;
    promote(p);                                  /* 0x0068F0 */
    if (t != p->n_type && t != 6)
        p = mknode(O_CONV, p, t, 0);
    if (op >= O_EQ && op <= O_ULT) {
        /* the helper returns a number; re-form the comparison against
         * zero so the matcher can pick a branch                  [V] */
        p = mknode(op, p, 2, 0);
        p->n_right = iconst(0);
    }
    return p;
}

/*
 * memarg - 0x006966.  'l' or 'r' for the helper name: 1 means the
 * right operand is a memory reference of the expected type and will
 * be passed by address.  For a comparison the expected type is always
 * F64, because the only comparisons that reach a helper are floating.
 */
int
memarg(short op, short type, struct node *r)
{
    if (op >= O_EQ && op <= O_ULT) {
        if (r->n_type != 7) return 0;            /* F64 */
    } else {
        if (r->n_type != type) return 0;
    }
    if (r->n_op == O_IND)              return 1;
    if (r->n_mode & 0x08000000L)       return 1;
    return 0;
}

/* ------------------------------------------------------------------ *
 * 23.10  BIT FIELDS - 0x006A2E and 0x006B6A                     [V]
 *
 *  Together these are cc1's complete bit-field implementation, and
 *  they are what proves the Field node's +0x16 / +0x17 byte order.
 * ------------------------------------------------------------------ */

/*
 * dofield - 0x006A2E.  Rewrite an assignment whose destination is a
 * bit field.  The value is shifted up to the field's position, and
 * for the bitwise forms is masked so the surrounding bits survive:
 *      f  =  v   ->   f  =  ((v << off) &  mask)
 *      f &= v    ->   f &= ((v << off) | ~mask)
 *      f |= v    ->   f |= ((v << off) &  mask)
 *      f ^= v    ->   f ^= ((v << off) &  mask)
 * The shift is skipped for *=, /=, <<= and >>=, whose right operand
 * is a count rather than a value.  Finally the destination's type is
 * narrowed to Fld8 or Fld16.
 */
struct node *
dofield(struct node *p, short goal)
{
    struct node *f, *r;
    short op, mask, newop;

    op = p->n_op;
    f  = p->n_left;                              /* the Field node */

    if (op != 0x20 && op != 0x21 && op != 0x26 && op != 0x27) {
        r = p->n_right;                          /* 0x006A6C */
        r = mknode(O_LSH, r, r->n_type, 0);
        r->n_right = iconst(F_OFFSET(f));
        p->n_right = r;
    }
    if (op == 0x23 || op == 0x24 || op == 0x25 || op == O_ASSIGN) {
        mask = (1 << F_WIDTH(f)) - 1;            /* 0x006AB8 */
        if (F_OFFSET(f))
            mask <<= F_OFFSET(f);
        newop = O_AND;
        if (op == 0x23) {                        /* &= : keep the rest */
            mask  = ~mask;
            newop = O_OR;
        }
        r = p->n_right;
        r = mknode(newop, r, r->n_type, 0);
        r->n_right = iconst(mask);
        p->n_right = r;
    }
    if (goal)
        p = getfield(p, f, goal, 0);             /* 0x006B22 */

    if (typeflags[f->n_type] & 0x20) f->n_type = 10;    /* Fld8  */
    if (typeflags[f->n_type] & 0x02) f->n_type = 11;    /* Fld16 */
    return p;
}

/*
 * getfield - 0x006B6A.  Extract a bit field's value.
 *   goal 9 (a condition)  ->  just AND with the mask in place
 *   unsigned field        ->  >> offset, then AND (when `trunc`)
 *   signed field          ->  << (width-(w+off)) then >> (width-w)
 * The signed form is the classic two-shift sign extension, and it is
 * the second independent proof that +0x16 is the WIDTH.
 *
 * NOTE [V], possible latent bug: for a field whose containing type is
 * 8-bit the local `width` stays 8 while the node is first widened to
 * a 16-bit type (0x006B96), so the signed two-shift pair leaves the
 * sign bit at bit 7 of a 16-bit value and the arithmetic right shift
 * cannot sign-extend it.  Read as written; not tested against a
 * compiled example.
 */
struct node *
getfield(struct node *p, struct node *f, short goal, short trunc)
{
    short width, t, off, n, mask;

    width = 16;
    t = p->n_type;
    if (typeflags[t] & 0x20) {                   /* 8-bit container */
        width = 8;
        p = mknode(O_CONV, p, t, 0);
        promote(p);
        t = p->n_type;
    }

    if (goal == 9) {                             /* 0x006BBC */
        mask = (1 << F_WIDTH(f)) - 1;
        if (F_OFFSET(f))
            mask <<= F_OFFSET(f);
        p = mknode(O_AND, p, t, 0);
        p->n_right = iconst(mask);
        return p;
    }

    if (typeflags[t] & 0x04) {                   /* unsigned field */
        off = F_OFFSET(f);
        if (off) {
            p = mknode(O_RSH, p, t, 0);
            p->n_right = iconst(off);
        }
        if (trunc && width > F_WIDTH(f)) {
            p = mknode(O_AND, p, t, 0);
            p->n_right = iconst((1 << F_WIDTH(f)) - 1);
        }
        return p;
    }

    n = width - (F_WIDTH(f) + F_OFFSET(f));      /* 0x006C68 */
    if (n) {
        p = mknode(O_LSH, p, t, 0);
        p->n_right = iconst(n);
    }
    n = width - F_WIDTH(f);
    if (n) {
        p = mknode(O_RSH, p, t, 0);
        p->n_right = iconst(n);
    }
    return p;
}

/* ------------------------------------------------------------------ *
 * 23.11  CALL EMISSION - 0x007002 .. 0x0073A8                   [V]
 * ------------------------------------------------------------------ */

/*
 * outcall - 0x007002.  Was [S]; now [V].  Two conventions:
 *
 *  NATIVE:  arguments are pushed RIGHT to LEFT, the call is opcode
 *           0x64 with the callee as its one operand, and the CALLER
 *           removes the argument area with adjstack().
 *  ALIEN:   arguments are pushed LEFT to RIGHT, room for the return
 *           value is reserved on the stack BEFORE them, the call is
 *           opcode 0x74, the CALLEE removes the arguments, and the
 *           result is popped off with move (a7)+,d0.
 *
 *  This settles what the "-VALIEN" variant bit actually buys: a
 *  Pascal/GEM calling convention, complete with a different symbol
 *  name (see alienname).
 */
void
outcall(struct node *p)
{
    struct node *fn;
    short alien, n, t;

    alien = 0;
    if ((vflags[3] & VF_ALIEN)                   /* 0x007010 */
        && p->n_left->n_op == 6
        && N_SEG(p->n_left) == 8) {
        alien = 1;
        alienname(p->n_left);
        t = p->n_type;
        if (t == 13)                             /* Ptb */
            n = (p->n_val > 2) ? 4 : 2;
        else if (t == 0)
            n = 0;
        else
            n = typeinfo[t].t_pushsize;
        adjstack(-n);                            /* room for the result */
        pushargs(p->n_right, alien);
    } else {
        n = pushargs(p->n_right, alien);         /* bytes pushed */
    }

    fn = p->n_left;
    if (!(fn->n_mode & 0x0C004000L)) {           /* not directly callable */
        if (alien)
            fatal("outcall");
        fixleaf(fn);                             /* 0x002AD8 */
    }

    if (alien) {
        putbyte(12); putbyte(0x74);              /* the alien call */
        genadr(fn, 0, 0, (char *)0);
        if (n)                                   /* pop the result */
            emit_ww((n == 2) ? 0x21 : 0x23, 0x1F, 0);
    } else {
        putcallop(0);                            /* tag 12, opcode 0x64 */
        genadr(fn, 0, 0, (char *)0);
        adjstack(n);                             /* caller pops args */
    }
}

/*
 * alienname - 0x00715E.  Copy the callee's interned name into symname,
 * DROP ITS LAST CHARACTER (`clr.b -2(a4)` at 0x007186, after the copy
 * loop has stepped past the NUL), and re-intern the result.  What the
 * dropped character is - MWC's C-linkage decoration - is not visible
 * from cc1; only the truncation is.                             [V]/[I]
 */
void
alienname(struct node *p)
{
    struct gid *g;
    char *s, *d;

    s = N_GID(p)->name;
    d = symname;
    while ((*d++ = *s++) != 0)
        ;
    d[-2] = 0;                                   /* drop the last char */
    g = gidpool(symname);
    N_GID(p) = g;
}

/*
 * adjstack - 0x0071AA.  Move the stack pointer by n bytes.  Positive n
 * releases (adds to a7), negative reserves.  |n| <= 8 uses the quick
 * add/sub immediate; anything else uses lea n(a7),a7.  Note 0x0F is
 * simply a7's effective address, mode 1 register 7.
 */
void
adjstack(short n)
{
    if (n > 0 && n <= 8)
        emit_imm(0x00, n, 0x0F);                 /* add.w  #n,a7      */
    else if (n < 0 && n >= -8)
        emit_imm(0x0C, -n, 0x0F);                /* sub.w  #-n,a7     */
    else if (n != 0)
        out2(0x69, 0x102F, n, 0x0F);             /* lea    n(a7),a7   */
}

/*
 * putcallop - 0x007212.  Open a native call record.  Takes one word
 * argument and never reads it.                                   [V]
 */
void
putcallop(short unused)
{
    putbyte(12);
    putbyte(0x64);
}

/*
 * pushargs - 0x007232.  Push one argument list and return the number
 * of bytes pushed.  Two facts drop out:
 *
 *  ARGUMENT ORDER.  For an O_ARGS node the native path evaluates the
 *  RIGHT subtree first and the LEFT second; the alien path does the
 *  left first.  So native pushes right-to-left (the C convention,
 *  which is what lets varargs work) and alien pushes left-to-right.
 *
 *  BLOCK ARGUMENTS.  A Ptb argument is copied word by word with
 *  move -(a0),-(a7), starting from the END of the source - which is
 *  why doargs() hands over `&arg + size`.  Above eight words the copy
 *  becomes a dbra loop; below it is unrolled, longs first.
 */
int
pushargs(struct node *p, short alien)
{
    short n, words, lab;

    if (p == 0)
        return 0;

    if (p->n_op == O_ARGS) {                     /* 0x007248 */
        n = 0;
        if (alien)
            n += pushargs(p->n_left, alien);
        n += pushargs(p->n_right, alien);
        if (!alien)
            n += pushargs(p->n_left, alien);
        return n;
    }

    if (p->n_type == 13) {                       /* Ptb: a block */
        n = p->n_val;
        if (n)
            emit(p, 2, 0, 0);                    /* address into a0 */
        words = (unsigned short)n >> 1;
        if (words > 8) {
            emit_imm(0x21, (words >> 1) - 1, 0); /* move.w #cnt-1,d0 */
            lab = newlabel();
            outlabel(lab);
            emit_ww(0x23, 0x20, 0x27);           /* move.l -(a0),-(a7) */
            emit_lab(0x79, lab);                 /* dbra   d0,lab      */
            if (words & 1)
                emit_ww(0x21, 0x20, 0x27);       /* move.w -(a0),-(a7) */
        } else {
            while (words-- != 0) {               /* 0x007338 */
                if (words != 0) {
                    emit_ww(0x23, 0x20, 0x27);   /* a long  */
                    words--;
                } else
                    emit_ww(0x21, 0x20, 0x27);   /* a word  */
            }
        }
        return n;
    }

    n = typeinfo[p->n_type].t_pushsize;          /* 0xD1CA, column +2 */
    emit(p, 3, 0, 0);
    return n;
}

/* ------------------------------------------------------------------ *
 * 23.12  THE MACRO INTERPRETER'S TWO HELPERS                    [V]
 * ------------------------------------------------------------------ */

/*
 * sizeop - 0x0073A8, one caller: the macro interpreter at 0x002744.
 * Turn a macro's base opcode into the sized form for a node's type.
 * `which` selects whose type to use:
 *      0xF1  the node's LEFT child
 *      0xF0  the node's RIGHT child
 *      0xEF  the node itself
 * anything else leaves the opcode alone.  This is the function that
 * defines cc1's whole machine-opcode numbering: base = word form,
 * base+1 = byte form, base+2 = long form, for every opcode 0..0x54.
 */
short
sizeop(short which, short op, struct node *p)
{
    short t;

    if      (which == 0xF1) p = p->n_left;
    else if (which == 0xF0) p = p->n_right;
    else if (which != 0xEF) return op;

    t = p->n_type;
    if (op < 0 || op > 0x54)
        return op;
    if (typeflags[t] & 0x20)                     /*  8-bit */
        return op + 1;
    if (!(typeflags[t] & 0x02))                  /* not 16-bit => 32 */
        return op + 2;
    return op;                                   /* 16-bit: the base */
}

/*
 * allocreg - 0x007424, two callers, both inside matchtree (0x0040D0,
 * 0x00443E).  cc1's SECOND register allocator, and the one the brief
 * asked about: it is the site that reads the 0xD77E/0xD780 pair
 * inside this range.
 *
 *  - `kind` 0 means "do not allocate", and the caller's `reg` is
 *    returned unchanged;
 *  - otherwise scan regtab[16] down to regtab[2] - so fpac first,
 *    then d0..d7, then a0..a5, and never a6 or a7 - skipping any
 *    register whose r_conflict bit is set in busymask|busymask2;
 *  - `reg == 19` ("Anya", any ADDRESS register) selects r_hold1,
 *    which is non-zero only for a0..a7; anything else selects
 *    r_hold2, non-zero only for d0..d7 and the fpac.  The wanted
 *    register class is typeinfo[type].t_rclass.
 *  - 0xFF (-1) when nothing is free.
 *
 * Compare pickreg() (0x002E72, section 13): same table, same bounds,
 * same direction, but pickreg ORs an explicit `want` mask into the
 * busy set and only consults busymask2 when its `kind` is not 2.
 * allocreg always consults both.
 */
short
allocreg(struct node *p, short reg, short kind)
{
    struct reg *r;
    short want, busy;

    if (kind == 0)
        return reg;

    want = typeinfo[p->n_type].t_rclass;         /* 0xD1CE, column +6 */
    busy = busymask | busymask2;                 /* 0xD77E | 0xD780   */

    for (r = &regtab[16]; r >= &regtab[2]; r--) {
        if (busy & r->r_conflict)
            continue;
        if (reg == 19) {                         /* want an An */
            if (want & r->r_hold1)
                return (short)(r - regtab);
            continue;
        }
        if (want & r->r_hold2)
            return (short)(r - regtab);
    }
    return (short)0xFF;
}

/*
 * TWO STUBS.  These are the clearest surviving evidence in cc1 of the
 * conditional compilation BRIEF.md warns about: both have a real MWC
 * prologue, save registers they never use, and return a constant.
 *
 *  0x0074B6, five callers, all in matchtree (0x004082, 0x00423E,
 *  0x0042C8, 0x00434E, 0x0043D8).  Takes three arguments, loads the
 *  third into d7, ignores it, returns 1.  Whatever constraint it once
 *  checked, this build always passes it.
 *
 *  0x0074D0, one caller (0x003E3E).  Returns 0.
 */
int
matchhook(long a, short b, short c)              /* 0x0074B6 */
{
    (void)a; (void)b; (void)c;
    return 1;
}

int
matchhook0(void)                                 /* 0x0074D0 */
{
    return 0;
}
