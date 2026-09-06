/*
 * cc0.c - reconstructed source for CC0.PRG
 *
 *      Mark Williams C for the Atari ST, Version 1.0.4
 *      Copyright 1984-1986, Mark Williams Co., Chicago.
 *
 * NOT the original source.  Reconstructed by disassembling CC0.PRG (49 574
 * bytes on disk).  The GEMDOS symbol table is empty, so every identifier
 * and comment here is ours, except where the binary names a routine in one
 * of its own diagnostics: `restlocals', `talloc', `grablval', `new'.
 *
 * Build stamp surviving at DATA 0x00A75E (stored with '/' separators):
 *      /usr/src/c/m68000/st/n0/cc0   1986/6/23 22:53
 * Usage line at DATA 0x00A899:
 *      "Usage: cc0 variant in out"
 *
 * Segments:  TEXT 0x000000-0x00A24A (41 546)   DATA 0x00A24A-0x00BCF2 (6 824)
 *            BSS  0x00BCF2-0x00D3BA (5 832)
 *      12 147 instructions, 220 call targets in funcmap.txt.
 *
 *      0x000000-0x00010F   crt0 (argv/ARGV= unpacking, Mshrink, isatty setup)
 *      0x000110-0x007DA7   cc0 proper - 153 functions, 32 168 bytes
 *      0x007DA8-0x00A249   bundled libc - 67 functions, 9 378 bytes
 *                          (sbrk/malloc/free, stdio, _doprnt, ctime, GEMDOS)
 *
 * Confidence markers, per claim:
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, code paraphrased
 *      [I] identified from strings/call graph, body NOT transcribed
 *
 * WHAT cc0 IS.  cc0 is the parser / front end.  It reads preprocessed C on
 * stdin-like FILE* (argv[2], opened "r") and writes a stream of tagged
 * binary records to argv[3] (opened "wb").  It does the whole of:
 * lexing, the symbol table, declaration and type construction, expression
 * trees with full type checking and the usual arithmetic conversions,
 * statement structure, and constant folding.  It emits *unlowered
 * expression trees*; no machine code, no registers, no addressing modes.
 *
 * THE ONE BIG RESULT of this pass.  cc0's type system is a linear,
 * size-ordered 19-value code plus a derivation list, and every binary
 * operator's type behaviour - including where a widening `Conversion' node
 * is inserted and on which operand - is a single 13x13 table of 16-bit
 * bitfields at DATA 0x00AD96, indexed [ltype-1][rtype-1].  That table plus
 * the 56-entry operator-property table at DATA 0x00AD26 *is* cc0's semantic
 * analyser.  Both are fully decoded in cc0-tables.md; the conversion
 * decision itself is `binop()' below, verified instruction by instruction.
 *
 * Addresses in comments refer to CC0/text2.asm (TEXT based at 0).
 */

#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <stdlib.h>

#include "cc0tok.h"

/* ------------------------------------------------------------------ *
 *  Types - the codes are cc0's own, and they are NOT cc1/cc3's codes
 * ------------------------------------------------------------------ *
 *
 * [V] Established four independent ways, all agreeing:
 *   - sizetab[] at DATA 0x00A7CC (read by tsize, 0x006C50) gives the byte
 *     size of each code;
 *   - promote[] at DATA 0x00ABA8 maps each code to its promoted code;
 *   - the 13x13 conversion table's rows behave exactly as K&R requires
 *     for char/uchar/short/ushort/int/uint/long/ulong/float/double;
 *   - literal comparisons in the code: `#$7' guarded by the "illegal use
 *     of a pointer" flag (0x0032E6), `#$c' -> "illegal operation on void
 *     type" (0x003194), `#$d' -> "illegal use of a structure or union"
 *     (0x003318), `#$a'/`#$b' -> isfloat() (0x003A4C), `#$e'/`#$10'/`#$12'
 *     -> "size of %s is not known" with the names enumeration / structure /
 *     union (0x006DA2, 0x006DD0).
 *
 * The codes are ordered BY REPRESENTATION WIDTH, and samesize() (0x000712)
 * relies on that: 1..2 are one byte, 3..6 are two, 7..9 are four.
 */
#define TY_NONE      0       /* size 0 - "no type yet"                     */
#define TY_CHAR      1       /* size 1                                     */
#define TY_UCHAR     2       /* size 1                                     */
#define TY_SHORT     3       /* size 2                                     */
#define TY_USHORT    4       /* size 2                                     */
#define TY_INT       5       /* size 2  <- int is 16 bits in MWC/ST        */
#define TY_UINT      6       /* size 2                                     */
#define TY_PTR       7       /* size 4  <- note: a POINTER, ranked here    */
#define TY_LONG      8       /* size 4                                     */
#define TY_ULONG     9       /* size 4                                     */
#define TY_FLOAT    10       /* size 4                                     */
#define TY_DOUBLE   11       /* size 8                                     */
#define TY_VOID     12       /* size 0                                     */
#define TY_STRUCT   13       /* size from the tag block                    */
#define TY_STRUCTF  14       /* incomplete struct tag ("size not known")   */
#define TY_UNION    15       /* size from the tag block                    */
#define TY_UNIONF   16       /* incomplete union tag                       */
#define TY_ENUM     17       /* base type read out of the tag block        */
#define TY_ENUMF    18       /* incomplete enum tag; etype() -> TY_INT      */

/*
 * [V] The derivation list.  A declarator's array/function/pointer layers
 * hang off the base type as a singly linked list, outermost first.
 * Built by mktlist() at 0x003F92 (8-byte cells from talloc).
 */
#define TL_PTR      0       /* pointer to ...                             */
#define TL_FUNC     1       /* function returning ...                     */
#define TL_ARRAY    2       /* array [t_dim] of ...                       */
#define TL_FLEX     3       /* MWC "flexible" array [] of ...             */

typedef struct tlist {
    struct tlist *t_next;   /* +0x00                                      */
    short         t_kind;   /* +0x04  TL_*                                */
    short         t_dim;    /* +0x06  element count for TL_ARRAY          */
} TLIST;                    /* sizeof 8 (talloc(8) at 0x003F9A)           */

/* ------------------------------------------------------------------ *
 *  Expression tree nodes
 * ------------------------------------------------------------------ *
 * [V] Every node is exactly 20 bytes (talloc(0x14), eighteen sites).
 * The e_op space is shared between leaves (1..19) and operators (>= 0x14);
 * the test "is this an operator" is literally `e_op >= 0x14' (0x0006A0,
 * 0x003266).
 */
typedef struct node {
    short         e_op;     /* +0x00  leaf kind 1..19, or operator code   */
    short         e_type;   /* +0x02  T_* (rewritten to a wire code just
                             *        before output, see fixtree())       */
    TLIST        *e_tlist;  /* +0x04  derivation list, NULL for scalars   */
    long          e_x;      /* +0x08  tag block / dimension / aux         */
    struct node  *e_left;   /* +0x0C  also: inline constant value         */
    struct node  *e_right;  /* +0x10  also: symbol ptr, or the pointer-
                             *        arithmetic scale constant           */
} NODE;

/* leaf kinds [V] where marked, [S] otherwise -------------------------- */
#define N_ICON      1       /* [V] int constant, value = *(short *)&e_left  */
#define N_LCON      2       /* [V] long constant, value = *(long *)&e_left  */
#define N_FCON      3       /* [V] double constant, 8 bytes at &e_left      */
                            /*     (built at 0x002AF8 from the lexer's
                             *      0x00BE54; e_type = TY_DOUBLE)            */
/*      4               [S] a leaf; lvalue (kinds 4..19 pass the lvalue
 *                          test at 0x003266) but no constructor found     */
#define N_STATIC    5       /* [V] static/absolute: e_op+0x0E = segment,
                             *     +0x10 = word offset  (class 2)          */
#define N_EXTERN    6       /* [V] named symbol: +0x0E = segment,
                             *     +0x10 = SYM *      (classes 3,4,5,7)    */
#define N_REG       7       /* [V] register variable, regno in e_left
                             *     (class 12; guarded by "cannot apply
                             *      unary '&' to a register variable")     */
#define N_AUTO      8       /* [V] frame offset in e_left (class 1)        */
#define N_ARG       9       /* [S] word in e_left (class 19)               */

/* operator codes [V] -------------------------------------------------- *
 * These are cc3's opname[] indices plus 0x14.  Verified by decoding the
 * 45-arm constant folder (0x0041A2, jump table 0x00A45E): its arms are
 * add, sub, mul, div, mod, and, or, xor, lsl, asr, then ten unfoldable
 * assignment ops, then the six relationals in cc3's order (== != > >= <= <),
 * then not/compl/neg, then &&/||.  0x41/0x42/0x43 = 0x14 + cc3's 45/46/47
 * = Cast / Conversion / Field, which is why cc3's dump prints "Cast" and
 * "Conversion" for the wrapper nodes.
 */
#define O_ADD    0x14
#define O_SUB    0x15
#define O_MUL    0x16
#define O_DIV    0x17
#define O_MOD    0x18
#define O_AND    0x19
#define O_OR     0x1A
#define O_XOR    0x1B
#define O_LSH    0x1C
#define O_RSH    0x1D
#define O_ADDEQ  0x1E       /* 0x1E..0x27: += -= *= /= %= &= |= ^= <<= >>= */
#define O_RSHEQ  0x27
#define O_EQ     0x28
#define O_NE     0x29
#define O_GT     0x2A
#define O_GE     0x2B
#define O_LE     0x2C
#define O_LT     0x2D
#define O_UGT    0x2E       /* cc3 prints these "+>" "+>=" "+<=" "+<"      */
#define O_ULT    0x31
#define O_DEREF  0x32       /* cc3 "*@"                                    */
#define O_ADDR   0x33       /* cc3 "&@"                                    */
#define O_NEG    0x34
#define O_COMPL  0x35
#define O_NOT    0x36
#define O_QUEST  0x37
#define O_COLON  0x38
#define O_PREINC 0x39       /* 0x39..0x3C: ++@ --@ @++ @--                 */
#define O_POSTDEC 0x3C
#define O_COMMA  0x3D
#define O_CALL   0x3E
#define O_ANDAND 0x3F
#define O_OROR   0x40
#define O_CAST   0x41
#define O_CONV   0x42
#define O_FIELD  0x43
/*
 * 0x44..0x48 are cc0-internal: they never reach cc1/cc3, which is why
 * cc3's opname[] stops at 47 (= 0x43 - 0x14).
 */
#define O_SIZEOF 0x44       /* [V] folded to a constant at 0x0030D4        */
#define O_ASSIGN 0x45       /* [V] plain `='; the lexer maps '=' to 0x45   */
#define O_TYPEOK 0x46       /* [S] type-check-only wrapper; binop() returns
                             *     its left operand untouched (0x00381E)   */
#define O_INIT   0x47       /* [S] initialiser, built at 0x0059DC          */
#define O_ARG    0x48       /* [V] argument-list separator: a ',' parsed in
                             *     argument context becomes 0x48 (0x00296A)*/

/* operator property bits, table opflags[] at DATA 0x00AD26 [V] --------- */
#define OF_PREC    0x001F   /* binding power, 0 = not a binary operator    */
#define OF_NOSTRL  0x0020   /* left operand may not be struct/union        */
#define OF_RIGHTA  0x0040   /* right associative                           */
#define OF_LVAL    0x0080   /* left operand must be an lvalue              */
#define OF_NOFLT   0x0100   /* floating point not allowed (either side)    */
#define OF_NOPTRR  0x0200   /* right operand may not be a pointer          */
#define OF_NOPTRL  0x0400   /* left operand may not be a pointer           */
#define OF_TRUTHR  0x0800   /* right operand used in a truth context       */
#define OF_TRUTHL  0x1000   /* left operand used in a truth context        */
#define OF_ASGOP   0x2000   /* assignment shaped: result type from left    */
#define OF_NOSTRR  0x4000   /* right operand may not be struct/union       */

/* conversion table entry bits, cvttab[13][13] at DATA 0x00AD96 [V] ----- */
#define CV_TYPE    0x003F   /* result type code (T_*)                      */
#define CV_ASGCVT  0x0040   /* assignment: wrap the right operand          */
#define CV_CVTR    0x0080   /* wrap the right operand                      */
#define CV_CVTL    0x0100   /* wrap the left operand                       */
#define CV_FROML   0x0200   /* take result type/tlist/x from left operand  */
#define CV_FROMR   0x0400   /* take result type/tlist/x from right operand */
#define CV_UNSIGN  0x0800   /* result of the conversions is unsigned       */
#define CV_ASGCAST 0x1000   /* assignment: use O_CAST, not O_CONV          */
#define CV_NOCVT   0x11C0   /* the bits samesize() clears                  */

/* ------------------------------------------------------------------ *
 *  Symbols
 * ------------------------------------------------------------------ *
 * [V] Layout from newsym() at 0x001490: xalloc(namelen + 27), then each
 * field cleared individually, so every offset below is a real field.  The
 * name is inline at +0x1A, which is why the header is 26 bytes.
 */
typedef struct sym {
    struct sym *s_next;     /* +0x00  hash chain                          */
    char        s_class;    /* +0x04  SC_* 1..19                          */
    char        s_type;     /* +0x05  T_*                                 */
    TLIST      *s_tlist;    /* +0x06                                      */
    long        s_x;        /* +0x0A  tag block, or aux                    */
    short       s_space;    /* +0x0E  name space (lookup/install key)     */
    char        s_level;    /* +0x10  block nesting level                 */
    char        s_flags;    /* +0x11  bit 0x04 = referenced (0x003B5C)    */
    char        s_fwidth;   /* +0x12  [V] bit-field width in bits, 0 if the
                             *        member is not a field.  Was s_pad12[0],
                             *        marked [I]; identified in declcheck
                             *        (0x0021CC) and dbgsym1 (0x0019CA).    */
    char        s_foff;     /* +0x13  [V] bit offset of the field within its
                             *        byte, 0..7 (declcheck 0x0021DE).  Was
                             *        s_pad12[1].                           */
    char        s_seg;      /* +0x14  segment number, cc3's segname[];
                             *        newsym defaults it to 6 = "any"      */
    char        s_pad15;
    short       s_line;     /* +0x16  declaration line, for the "is not
                             *        used" diagnostic (0x000FC0)          */
    short       s_value;    /* +0x18  frame offset / regno / enum value /
                             *        keyword token                        */
    char        s_name[1];  /* +0x1A                                      */
} SYM;

/*
 * Storage classes.  [V] for 8, 10, 11, 12; [S] for the rest, from the
 * 19-arm jump table at 0x00A3D6 in symnode() and the 14-arm table at
 * 0x00A24A in the unused-identifier warning.
 */
#define SC_AUTO      1      /* [S] -> N_AUTO, frame offset in s_value     */
#define SC_STATIC    2      /* [S] -> N_STATIC                            */
#define SC_EXTERN    3      /* [S] -> N_EXTERN  (3,4,5,7 all do)          */
#define SC_LABEL     8      /* [V] "label" in the unused warning          */
#define SC_KEYWORD  10      /* [V] set by initkw(); lookup/install skip it*/
#define SC_TYPEDEF  11      /* [V] "type definition"                      */
#define SC_REGISTER 12      /* [V] "register variable" -> N_REG           */
#define SC_ENUMTAG  15      /* [V] 0x0050BA: else ""%s" is not an enum tag*/
#define SC_ECONST   18      /* [S] enum constant: symnode() folds it to an
                             *     N_ICON of s_value (0x003B62)            */

/* ------------------------------------------------------------------ *
 *  Globals.  Addresses are BSS unless marked DATA.
 * ------------------------------------------------------------------ */
FILE   *cc0in;              /* 0x00BDBE  argv[2], fopen mode "r"          */
FILE   *cc0out;             /* 0x00BDC2  argv[3], fopen mode "wb"         */
char   *progname;           /* 0x00BA4A  = "cc0" (DATA 0x00A86A)          */
short   lineno;             /* DATA 0x00A866  current source line         */
short   errcount;           /* 0x00BA48  nonzero -> exit(1)               */
short   token;              /* 0x00D2F8  the lookahead token              */
short   blevel;             /* 0x00BE4C  block nesting level [S]          */
char    variant[6];         /* 0x00BDC6  decoded from argv[1]             */
char    lexeme[128];        /* 0x00BD3E  current identifier, cap 0x00BDBD */
short   hashval;            /* 0x00BE5C  sum of lexeme bytes & 0x3F       */
SYM    *hashtab[64];        /* 0x00BE5E                                   */
long    lconval;            /* 0x00BE50  value of an integer literal      */
double  dconval;            /* 0x00BE54  value of a floating literal      */
char   *treep;              /* 0x00BF6C  bump pointer into the tree arena */
char    treearena[0x1388];  /* 0x00BF70 .. 0x00D2F8 - see talloc()        */

extern short sizetab[20];   /* DATA 0x00A7CC                              */
extern char  promote[19];   /* DATA 0x00ABA8                              */
extern char  wiretype[19];  /* DATA 0x00A7F2                              */
extern short opflags[56];   /* DATA 0x00AD26, index op - 0x14             */
extern short cvttab[13][13];/* DATA 0x00AD96, index [lt-1][rt-1]          */

/* ------------------------------------------------------------------ *
 *  Forward declarations.  Prototypes are ours; the original is K&R and
 *  had none.  Addresses are in the definition or the [I] block below.
 * ------------------------------------------------------------------ */
void   usage(void);
void   setvariant(char *s);
void   initkw(void);
void   nullinit(void);
void   endfile(void);
short  gettoken(void);
void   extdef(void);
SYM   *newsym(int namelen);
SYM   *lookup(int space);
SYM   *install(int space, int level);
char  *talloc(int n);
char  *xalloc(int n);
void   treereset(void);
void   memzero(char *p, int n);
short  etype(NODE *e);
int    isfloat(short t);
int    isincomplete(short t);
int    samesize(short op, short t1, short t2);
int    cvtok(short t1, short t2);
short  tsize(short type, SYM *sym, TLIST *tl);
short  tsize1(NODE *e);
short  eltsize(NODE *e);
short  sizeguess(char *what, int n);
void   sizeunknown(short type, SYM *sym);
NODE  *mkicon(short v);
TLIST *mktlist(TLIST *next, short kind, short dim);
NODE  *wrap(NODE *child, NODE *templ);
NODE  *mkconv(NODE *child, short type, TLIST *tl, long x, NODE *scale);
int    iszerocon(NODE *e);
void   settype(NODE *e, short type, TLIST *tl, long x);
void   unflex(NODE *e);
NODE  *arraydecay(NODE *e);
NODE  *funcdecay(NODE *e);
NODE  *symnode(SYM *s);
NODE  *expr(int minprec);
NODE  *unary(void);
NODE  *binop(short op, NODE *l, NODE *r);
void   expect(int tok);
void   truthcheck(NODE *e);
NODE  *fold(short op, NODE *l, NODE *r);
long   grablval(NODE *e);       /* [corrected] returns a long, not a NODE * */
NODE  *fixtree(NODE *e, short ctx, short parentop);
void   outexpr(NODE *e);        /* [corrected] returns nothing */
void   outrecord(short tag, short val, NODE *e);
void   putbyte(int c);
void   putword(int v);
void   putlong(long v);
void   putstring(char *s);
void   error(char *fmt, ...);
void   warning(char *fmt, ...);
void   strictwarn(char *fmt, ...);
void   fatalerr(char *fmt, ...);
void   icerror(char *s);
void   fatal(char *s);

/* ================================================================== *
 *  main and the driver                     0x0007CC [V]
 * ================================================================== */
int main(int argc, char **argv)
{
    progname = "cc0";                               /* 0x0007D0 */
    if (argc < 4)
        usage();                                    /* 0x0008F2 */
    setvariant(argv[1]);                            /* 0x0007D42 */
    if ((cc0in = fopen(argv[2], "r")) == NULL) {
        fprintf(stderr, "%s: cannot open.\n", argv[2]);
        exit(1);
    }
    if ((cc0out = fopen(argv[3], "wb")) == NULL) {
        fprintf(stderr, "%s: cannot create.\n", argv[3]);
        exit(1);
    }
    nullinit();             /* 0x000110 - an EMPTY function: link/unlk/rts.
                             * Left in the shipped binary; presumably a
                             * debug hook compiled out. [V] */
    initkw();                                       /* 0x0013B0 */
    /* 0x000894: clr.w 0x00D2FA, then 0x00BA46 = -1.  Neither identified. */
    while (gettoken() != -1)                        /* 0x005A80 */
        extdef();                                   /* 0x00091A */
    /* 0x0008B6: 0x00BE4C = -1 */
    endfile();                                      /* 0x000E8E */
    putbyte(3);             /* record tag 3 = end of stream                */
    if (errcount)
        exit(1);
    exit(0);
}

/* 0x0008F2 [V] */
void usage(void)
{
    fprintf(stderr, "Usage: cc0 variant in out\n");
    exit(1);
}

/*
 * setvariant - 0x007D42 [V]
 *
 * Same hex-string convention as cc2 and cc3, but SIX flag bytes, not the
 * five cc3 uses: up to twelve hex digits, each pair OR-ed into one byte of
 * variant[] at BSS 0x00BDC6, high nibble first.  Stops at the first
 * non-hex-digit or NUL.  The loop bound is `d7 < 6' at 0x007D50 and the
 * nibble shift `d6 = 4, step -4' at 0x007D56.
 */
void setvariant(char *s)
{
    int i, sh, c;

    for (i = 0; i < 6; i++)
        for (sh = 4; sh >= 0; sh -= 4) {
            if ((c = *s++) == 0)
                return;
            c -= '0';
            if (c >= 10) {
                c -= 7;                     /* 'A'..'F' / 'a'..'f' */
                if ((unsigned)c >= 16)
                    return;
            }
            variant[i] |= c << sh;
        }
}

/*
 * Variant flag bits actually tested in the binary.  Each entry is a real
 * `move.b variant[n]; andi.w #bit' site; the *meaning* is [S] where the
 * surrounding function is identified by its strings, [I] otherwise.
 *
 *  variant[0] 0x00BDC6
 *      0x01  0x000F86  [S] warn about unused register variables only
 *      0x02  0x000220, 0x0003B6, 0x000F78
 *                      [S] warn about every unused identifier, not just
 *                          `register' ones (it bypasses the class==12 test)
 *      0x08  0x007702  [I] inside the diagnostic printer
 *      0x10  0x002722  [I] in the postfix/member parser
 *      0x20  0x00250A  [S] enable "construction not in Kernighan and
 *                          Ritchie" (the -VK strictness check)
 *      0x40  0x006398  [I] in the number scanner
 *      0x80  0x003956  [S] enable "potentially nonportable structure
 *                          access" (tail of binop)
 *  variant[1] 0x00BDC7   0x01 (0x0076D4), 0x20 (0x000AAC), 0x40 (0x007BD6) [I]
 *  variant[2] 0x00BDC8   0x04, 0x08, 0x10 - all inside 0x001528..0x001A70,
 *                        the debug/symbol-record emitter.  0x10 gates the
 *                        tag-0x1B debug records; 0x04 a lighter form. [S]
 *  variant[3] 0x00BDC9
 *      0x01  0x0013DC  [V] enable the `alien' keyword: initkw() SKIPS the
 *                          table entry whose token is 180 unless this bit
 *                          is set.  So `alien' is a variant-gated keyword.
 *      0x02  0x004AAA, 0x004CF2  [I] in the struct-body parser
 *  variant[4], variant[5] 0x00BDCA/0x00BDCB - decoded but never read. [V]
 */

/* ================================================================== *
 *  Symbol table                            0x001026 .. 0x0014E3
 * ================================================================== */

/*
 * initkw - 0x0013B0 [V]
 *
 * Walks the 32-entry keyword table at DATA 0x00A948 (see cc0tok.h) and
 * installs each name as a symbol of class SC_KEYWORD with the token in
 * s_value.  Note it computes the hash inline rather than calling a helper,
 * and that it enters names directly at the head of the bucket - keywords
 * therefore always precede ordinary symbols in a chain, which is what lets
 * lookup() and install() skip them with a single class test.
 */
void initkw(void)
{
    struct kw *kp;
    char *p;
    int c;
    SYM *s;

    for (kp = keywords; kp->k_name; kp++) {
        if (kp->k_token == 180 && !(variant[3] & 1))
            continue;                       /* `alien' is variant-gated */
        p = lexeme;
        hashval = 0;
        while ((c = *kp->k_name++) != 0)
            if (p < &lexeme[127]) {
                *p++ = c;
                hashval += c;
            }
        *p = 0;
        hashval &= 0x3F;
        s = newsym(p - lexeme);
        s->s_next = hashtab[hashval];
        hashtab[hashval] = s;
        s->s_class = SC_KEYWORD;
        s->s_value = kp->k_token;
        strcpy(s->s_name, lexeme);
    }
}

/*
 * newsym - 0x001490 [V]
 * 27 = 26 bytes of header + the NUL.
 */
SYM *newsym(int namelen)
{
    SYM *s = (SYM *)xalloc(namelen + 27);

    s->s_next = 0;  s->s_class = 0;  s->s_type = 0;
    s->s_tlist = 0; s->s_x = 0;      s->s_space = 0;
    s->s_level = 0; s->s_flags = 0;  s->s_seg = 6;    /* 6 = "any" */
    s->s_line = 0;  s->s_value = 0;
    return s;
}

/*
 * lookup - 0x001026 [V]
 * The caller has already put the name in lexeme[] and its hash in hashval
 * (both are globals; the lexer fills them).  `space' separates ordinary
 * identifiers from tags, members and labels.
 */
SYM *lookup(int space)
{
    SYM *s;

    for (s = hashtab[hashval]; s; s = s->s_next) {
        if (s->s_class == SC_KEYWORD)
            continue;
        if (s->s_space != space)
            continue;
        if (strcmp(lexeme, s->s_name) == 0)
            return s;
    }
    return 0;
}

/*
 * install - 0x001084 [V]
 * Returns an existing symbol in the same space AND at the same level, or
 * makes a new one.  The insertion at 0x00111C keeps each bucket ordered by
 * DESCENDING s_level (keywords, which are skipped, first), so an inner
 * block's declaration shadows an outer one by chain position alone -
 * lookup() needs no level argument at all.  That is the whole scoping
 * mechanism.
 */
SYM *install(int space, int level)
{
    SYM *s, *p, *prev;

    for (s = hashtab[hashval]; s; s = s->s_next) {
        if (s->s_class == SC_KEYWORD)
            continue;
        if (s->s_space == space && s->s_level == level
            && strcmp(lexeme, s->s_name) == 0)
            return s;
    }
    s = newsym(strlen(lexeme));
    s->s_space = space;
    s->s_level = level;
    strcpy(s->s_name, lexeme);

    prev = 0;
    for (p = hashtab[hashval]; p; p = p->s_next) {
        if (p->s_class != SC_KEYWORD && p->s_level <= level)
            break;
        prev = p;
    }
    s->s_next = p;
    if (prev)
        prev->s_next = s;
    else
        hashtab[hashval] = s;
    return s;
}

/* ================================================================== *
 *  Storage
 * ================================================================== */

/*
 * talloc - 0x003FC4 [V]
 *
 * The expression-tree allocator is a bump pointer into a FIXED 4 872-byte
 * arena at BSS 0x00BF70, hard-limited by a literal `cmpi.l #$d2f8'.
 * Overflow is the fatal "talloc".  The block is zeroed (via the memset at
 * 0x001508) but never freed individually: treereset() below rewinds the
 * whole arena.  So the size of the largest expression cc0 can compile is a
 * link-time constant.
 */
char *talloc(int n)
{
    char *p = treep;

    treep += n;
    if (treep > (char *)0xD2F8)
        fatal("talloc");                    /* 0x007D2C */
    memzero(p, n);
    return p;
}

/* treereset - 0x004016 [V] - called from 13 places, once per statement */
void treereset(void)
{
    treep = treearena;
}

/* xalloc - 0x0023B4 [V] - malloc + fatal("new"); symbols are never freed */
char *xalloc(int n)
{
    char *p = malloc(n);

    if (p == 0)
        fatal("new");
    return p;
}

/* ================================================================== *
 *  Type queries
 * ================================================================== */

/*
 * etype - 0x003F2A [V]
 *
 * The *classified* type of a node: what the conversion table is indexed
 * with.  Three rules, and they matter:
 *   - any node with a derivation list classifies as TY_PTR, whatever its
 *     base type.  So arrays and functions, after decay, are pointers here.
 *   - an incomplete enum reads as int; a complete one reads the base type
 *     out of its tag block.
 *   - EVERY aggregate (13..18) collapses to 13.  That is why one row and
 *     one column of the 13x13 table cover struct, union and enum tags.
 */
short etype(NODE *e)
{
    short t;

    if (e->e_tlist != 0)
        return TY_PTR;
    t = e->e_type;
    if (t == TY_ENUMF)
        return TY_INT;
    if (t == TY_ENUM)
        return *(short *)(e->e_x + 4);
    if (t > TY_VOID)
        return TY_STRUCT;
    return t;
}

/* isfloat - 0x003A40 [V] */
int isfloat(short t)
{
    return t == TY_FLOAT || t == TY_DOUBLE;
}

/* isincomplete - 0x006DA2 [V] */
int isincomplete(short t)
{
    return t == TY_STRUCTF || t == TY_UNIONF || t == TY_ENUMF;
}

/*
 * samesize - 0x000712 [V]
 *
 * "Do these two types already have the same machine representation, so
 * that no conversion node is needed?"  Called from exactly two places:
 * binop() (which uses the answer to clear CV_NOCVT out of the conversion
 * table entry) and cvtok() below.
 *
 * The type codes are ordered by width, so the tests are ranges:
 * 3..6 are the two-byte types, 7..9 the four-byte ones.  Note the LAST
 * clause: for a comparison, a two-byte integer and a four-byte pointer are
 * also declared "same size", i.e. compared with no conversion at all.
 * That is the integer/pointer pun the "integer pointer comparison"
 * diagnostic warns about, and it is a real property of this compiler, not
 * an artefact of the reading - the range test at 0x00078A is `3 <= t <= 7'
 * on both operands, having already excluded 3..6/3..6 and 7..9/7..9.
 */
int samesize(short op, short t1, short t2)
{
    if (op == O_ASSIGN || op == O_CAST || (op >= O_EQ && op <= O_ULT)) {
        if (t1 >= TY_SHORT && t1 <= TY_UINT && t2 >= TY_SHORT && t2 <= TY_UINT)
            return 1;
    } else
        return 0;
    if (t1 >= TY_PTR && t1 <= TY_ULONG && t2 >= TY_PTR && t2 <= TY_ULONG)
        return 1;
    if (op == O_CAST)
        return 0;
    if ((t1 == TY_PTR || t2 == TY_PTR) && op == O_ASSIGN)
        return 0;
    if (t1 >= TY_SHORT && t1 <= TY_PTR && t2 >= TY_SHORT && t2 <= TY_PTR)
        return 1;
    return 0;
}

/* cvtok - 0x003F76 [V] - "is a cast from t1 to t2 a no-op?" */
int cvtok(short t1, short t2)
{
    return samesize(O_CAST, t1, t2);
}

/*
 * tsize - 0x006C50 [V] (via the one-argument wrapper at 0x006BA0)
 *
 * The size in bytes of (type, symbol, tlist).  Multiplies out every array
 * layer, then either takes the pointer size, the aggregate size out of the
 * tag block, or sizetab[type].  A size above 0x7FFF is "size of %s too
 * large" - so 32 767 bytes is the object limit, and it is enforced here.
 *
 * The wrapper at 0x006BA0 adds one thing: if the size came out zero and
 * the node is an N_EXTERN whose symbol has class 5, it reports
 * "sizeof(%s) set to %d" and carries on.  That is the only place cc0
 * guesses a size.
 */
short tsize(short type, SYM *sym, TLIST *tl)
{
    char *what = "object";
    long n = 1;

    while (tl && (tl->t_kind == TL_ARRAY || tl->t_kind == TL_FLEX)) {
        what = "array";
        n *= tl->t_dim;
        tl = tl->t_next;
    }
    if (n == 0)
        return 0;
    if (tl && tl->t_kind == TL_FUNC)
        return sizeguess("function", 1);            /* 0x006E1E */
    if (tl)
        n *= sizetab[TY_PTR];
    else if (type == TY_VOID)
        return sizeguess("void", 0);
    else if (isincomplete(type)) {
        sizeunknown(type, sym);                     /* 0x006DD0 */
        return 0;
    } else if (type == TY_STRUCT || type == TY_UNION) {
        what = (type == TY_STRUCT) ? "structure" : "union";
        n *= *(short *)((char *)sym + 4);
    } else {
        if (type == TY_ENUM)
            type = *(short *)((char *)sym + 4);
        n *= sizetab[type];
    }
    if (n > 0x7FFFL) {
        error("size of %s too large", what);
        return 0;
    }
    return (short)n;
}

/*
 * eltsize - 0x003E22 [V]
 * sizeof(*e), computed by temporarily unlinking one pointer layer.  This
 * is what supplies the pointer-arithmetic scale factor in binop().
 */
short eltsize(NODE *e)
{
    TLIST *tl = e->e_tlist;
    short n;

    if (tl == 0 || tl->t_kind != TL_PTR)
        return 1;
    e->e_tlist = tl->t_next;
    n = tsize1(e);                                  /* 0x006BA0 */
    e->e_tlist = tl;
    return n;
}

/* ================================================================== *
 *  Node construction
 * ================================================================== */

/* mkicon - 0x003C22 [V] - an int constant.  Note e_type = TY_INT and the
 * value is a *word*: that is the direct proof that int is 16 bits. */
NODE *mkicon(short v)
{
    NODE *e = (NODE *)talloc(sizeof(NODE));

    e->e_op = N_ICON;
    e->e_type = TY_INT;
    *(short *)&e->e_left = v;
    return e;
}

/* mktlist - 0x003F92 [V] */
TLIST *mktlist(TLIST *next, short kind, short dim)
{
    TLIST *t = (TLIST *)talloc(sizeof(TLIST));

    t->t_next = next;
    t->t_kind = kind;
    t->t_dim = dim;
    return t;
}

/*
 * wrap - 0x003AEC [V]
 *
 * Allocate a node, copy e_op/e_type/e_tlist/e_x from a template held in
 * the caller's frame, hang `child' off e_left, and copy the template's
 * e_right too.  binop() keeps exactly one such template on its stack and
 * calls this for the left operand, the right operand, or the right-hand
 * side of an assignment; that is why one function serves all three.
 */
NODE *wrap(NODE *child, NODE *templ)
{
    NODE *e = (NODE *)talloc(sizeof(NODE));

    e->e_op    = templ->e_op;
    e->e_type  = templ->e_type;
    e->e_tlist = templ->e_tlist;
    e->e_x     = templ->e_x;
    e->e_left  = child;
    e->e_right = templ->e_right;
    return e;
}

/* mkconv - 0x003AB6 [V] - the convenience form: build the template
 * in-line with op = O_CONV and call wrap(). */
NODE *mkconv(NODE *child, short type, TLIST *tl, long x, NODE *scale)
{
    NODE templ;

    templ.e_op = O_CONV;
    templ.e_type = type;
    templ.e_tlist = tl;
    templ.e_x = x;
    templ.e_right = scale;
    return wrap(child, &templ);
}

/*
 * iszerocon - 0x003A68 [V]
 * "Is this a constant zero, ignoring any Cast/Conversion wrappers?"  Used
 * only by binop()'s O_COLON arm, to allow `cond ? p : 0'.
 */
int iszerocon(NODE *e)
{
    while (e) {
        if (e->e_op == O_CONV || e->e_op == O_CAST) {
            e = e->e_left;
            continue;
        }
        if (e->e_op == N_ICON && *(short *)&e->e_left == 0)
            return 1;
        if (e->e_op == N_LCON && *(long *)&e->e_left == 0)
            return 1;
        return 0;
    }
    return 0;
}

/*
 * settype - 0x003D74 [V]
 *
 * Assign a type to a node AND PUSH IT DOWN through the address/indirection
 * chain, adding or removing a pointer layer at each step.  This is how a
 * cast of an lvalue reaches the leaf; it is also how cc0 accepts a cast
 * used as an lvalue.
 */
void settype(NODE *e, short type, TLIST *tl, long x)
{
    for (;;) {
        e->e_type = type;
        e->e_tlist = tl;
        e->e_x = x;
        if (e->e_op == O_ADDR) {
            if (tl == 0)
                return;
            if (tl->t_kind != TL_PTR && tl->t_kind != TL_FLEX)
                return;
            tl = tl->t_next;
        } else if (e->e_op == O_DEREF) {
            tl = mktlist(tl, TL_PTR, 0);
        } else {
            if (tl && tl->t_kind == TL_FLEX)
                tl = mktlist(tl->t_next, TL_PTR, 0);
            if (e->e_op != O_CAST)
                return;
            if (!cvtok(etype(e->e_left), etype(e)))
                return;
        }
        e = e->e_left;
    }
}

/*
 * The three decay steps, applied to each operand at the top of binop().
 * [V] all three.
 */
/* unflex - 0x0039DA: a "flexible" array layer becomes a plain pointer. */
void unflex(NODE *e)
{
    TLIST *tl = e->e_tlist;

    if (tl && tl->t_kind == TL_FLEX) {
        tl->t_kind = TL_PTR;
        tl->t_dim = 0;
    }
}

/* arraydecay - 0x003EB4: array -> pointer to element, by inserting an
 * O_ADDR node and calling settype() on it. */
NODE *arraydecay(NODE *e)
{
    NODE *a;
    TLIST *tl = e->e_tlist;

    if (tl == 0 || tl->t_kind != TL_ARRAY)
        return e;
    a = (NODE *)talloc(sizeof(NODE));
    a->e_op = O_ADDR;
    a->e_type = e->e_type;
    a->e_tlist = mktlist(tl->t_next, TL_PTR, 0);
    a->e_x = e->e_x;
    a->e_left = e;
    settype(a, a->e_type, a->e_tlist, a->e_x);
    return a;
}

/* funcdecay - 0x003E60: function -> pointer to function. */
NODE *funcdecay(NODE *e)
{
    TLIST *tl = e->e_tlist;

    if (tl == 0 || tl->t_kind != TL_FUNC)
        return e;
    e = binop(O_ADDR, e, (NODE *)0);
    settype(e, e->e_type, e->e_tlist, e->e_x);
    return e;
}

/*
 * symnode - 0x003B50 [S]
 *
 * Turn a symbol into a leaf node.  Marks the symbol referenced
 * (s_flags |= 4), folds an enum constant to an N_ICON, and otherwise
 * dispatches on s_class through the 19-arm jump table at DATA 0x00A3D6.
 * The common tail copies s_type / s_tlist / s_x into e_type / e_tlist /
 * e_x, which is where a declaration's type first meets an expression.
 * Classes with no arm produce "identifier "%s" not usable" and an N_ICON.
 */
NODE *symnode(SYM *s)
{
    NODE *e;

    s->s_flags |= 4;
    if (s->s_class == SC_ECONST)
        return mkicon(s->s_value);
    e = (NODE *)talloc(sizeof(NODE));
    switch (s->s_class) {
    case 1:                                     /* auto */
        e->e_op = N_AUTO;
        *(short *)&e->e_left = s->s_value;
        break;
    case 2:                                     /* static */
        e->e_op = N_STATIC;
        *(short *)((char *)e + 0x0E) = s->s_seg;
        *(short *)&e->e_right = s->s_value;
        break;
    case 3: case 4: case 5: case 7:             /* external */
        e->e_op = N_EXTERN;
        *(short *)((char *)e + 0x0E) = s->s_seg;
        e->e_right = (NODE *)s;
        break;
    case 12:                                    /* register */
        e->e_op = N_REG;
        *(short *)&e->e_left = s->s_value;
        break;
    case 19:
        e->e_op = N_ARG;
        *(short *)&e->e_left = s->s_value;
        break;
    default:
        error("identifier \"%s\" not usable", s->s_name);
        e->e_op = N_ICON;
        return e;
    }
    e->e_type  = s->s_type;
    e->e_tlist = s->s_tlist;
    e->e_x     = s->s_x;
    return e;
}

/* ================================================================== *
 *  THE EXPRESSION PARSER
 * ================================================================== */

/*
 * expr - 0x00256C
 *
 * A precedence-climbing parser driven entirely by opflags[].  Two details
 * worth keeping:
 *
 *  - bit 0x80 of the *argument* means "argument-list context".  In that
 *    context a ',' at this level is retagged O_ARG (0x48) instead of
 *    O_COMMA, which is how cc0 separates a call's arguments from a comma
 *    expression without a separate parser (0x00296A).
 *
 *  - associativity is bit OF_RIGHTA of opflags[]: the recursive call is
 *    always expr(prec), and a left-associative operator gets out of its
 *    own right operand by the test at 0x0028F2.
 *
 * ****  SUPERSEDED - see section P1-8 for the full [V] transcription. ****
 * The body below is the first pass's reading of the precedence loop
 * only.  It is kept verbatim because it is right as far as it goes, but
 * it is incomplete and two details in it are wrong:
 *
 *  (1) The loop head is NOT the binary-operator test; it is the POSTFIX
 *      dispatch at 0x002594 (search table DATA 0x00A2F6), and every
 *      binary operator branches back to it.  Six postfix forms - `(',
 *      `[', `.', `->', `++', `--' - are handled there, and that is where
 *      `a[i]' becomes `*(a+i)' and `x.m' becomes `(&x)->m'.
 *  (2) There are two early exits before the precedence test: `:' is
 *      never consumed by the loop (0x00288C), and a top-level `,' ends
 *      the expression while `commastop' is set and we are not in an
 *      argument list (0x00287C).
 * It is left in place, and renamed, rather than overwritten.
 */
NODE *expr_precedence_loop_only(int minprec)
{
    NODE *left, *mid, *right;
    short opf, prec, op;
    int arglist = 0;

    if (minprec & 0x80) {
        arglist = 1;
        minprec &= ~0x80;
    }
    left = unary();                                 /* 0x002A92 */
    for (;;) {
        if (token < 0x14 || token >= 0x50)
            break;
        opf = opflags[token - 0x14];
        prec = opf & OF_PREC;
        if (prec == 0 || prec < minprec)
            break;
        if (!(opf & OF_RIGHTA) && prec == minprec)
            break;
        op = token;
        if (op == O_QUEST) {
            gettoken();
            mid = expr(0);
            expect(O_COLON);                        /* 0x0023E8 */
            right = expr(prec - 1);
            mid = binop(O_COLON, mid, right);
            left = binop(O_QUEST, left, mid);
            continue;
        }
        if (op == O_COMMA && arglist)
            op = O_ARG;
        gettoken();
        right = expr(prec);
        left = binop(op, left, right);
    }
    return left;
}

/*
 * ==================================================================
 *  binop - 0x0030CC [V] - THE conversion decision
 * ==================================================================
 *
 * This is the function the whole reconstruction was after.  It is 2 318
 * bytes, the largest in cc0, and it is where a `Conversion' node is or is
 * not inserted.  The structure is:
 *
 *   1. sizeof is folded here and returns immediately.
 *   2. Both operands are decayed (unflex, array->ptr, func->ptr) and
 *      CLASSIFIED with etype() into lt and rt.  The left operand skips the
 *      function decay for O_ADDR and O_CALL, so `&f' and `f()' still see a
 *      function.
 *   3. opflags[op] is fetched and the six operand legality bits are
 *      checked, producing "lvalue required", "illegal use of floating
 *      point", "illegal use of a pointer", "illegal use of a structure or
 *      union" and the truth-context warnings.
 *   4. Constant folding is attempted (fold(), 0x0041A2).  If it succeeds
 *      the folded constant is the whole answer.
 *   5. cvttab[lt-1][rt-1] is fetched.  If samesize() says the two
 *      representations already agree, CV_NOCVT is cleared out of it.
 *   6. The result type is the entry's low six bits, unless CV_FROML /
 *      CV_FROMR says to take the whole (type, tlist, x) triple from an
 *      operand - which is how pointer arithmetic keeps the pointer's type.
 *      In that case CV_ASGCVT|CV_CVTR|CV_CVTL also means "build the
 *      pointer scale constant", eltsize() -> mkicon(), parked in the
 *      template's e_right.
 *   7. Then the two paths: assignment (opflags & OF_ASGOP) and everything
 *      else.  Each decides which operand gets wrapped, with what op.
 *
 * The two-line summary of what governs widening:
 *      CV_CVTL (0x0100) -> wrap the LEFT operand
 *      CV_CVTR (0x0080) -> wrap the RIGHT operand
 * and the wrapper's type is the table entry's result type.  A widening is
 * therefore inserted AT THE OPERAND, in the tree, before any code
 * generator sees it - not at the point of use.
 */
NODE *binop(short op, NODE *l, NODE *r)
{
    short lt, rt;               /* -0x24, -0x22: classified operand types */
    short cvt;                  /* -0x28: the conversion table entry      */
    short opf;                  /* -0x26: opflags[op]                     */
    NODE templ;                 /* -0x1C .. -0x0C, plus scale in e_right  */
    NODE *folded, *dom;

    /* 1. sizeof --------------------------------------------------- */
    if (op == O_SIZEOF)                                     /* 0x0030D4 */
        return mkicon(tsize1(l));

    /* 2. decay and classify --------------------------------------- */
    rt = 0;
    if (r) {
        unflex(r);
        r = funcdecay(arraydecay(r));
        rt = etype(r);
    }
    unflex(l);
    l = arraydecay(l);
    if (op != O_ADDR && op != O_CALL)                       /* 0x003152 */
        l = funcdecay(l);
    lt = etype(l);

    if (op == O_TYPEOK)
        goto build;

    /* void operands ----------------------------------------------- */
    if (op != O_COMMA && rt == TY_VOID)
        goto voiderr;
    if (op != O_COMMA && op != O_COLON && lt == TY_VOID) {
    voiderr:
        error("illegal operation on \"void\" type");
        lt = rt = TY_INT;
    }

    /* address-of restrictions ------------------------------------- */
    if (op == O_ADDR && l->e_op == N_REG)
        error("cannot apply unary '&' to a register variable");
    if (op == O_ADDR && l->e_op == O_FIELD)
        error("cannot apply unary '&' to a bit field");
    if (op == O_ADDR && l->e_op == N_EXTERN
        && *(short *)((char *)l + 0x0E) == 8 /* segment "alien" */)
        error("cannot apply unary '&' to an alien function");

    /* 3. operand legality, straight from opflags[] ---------------- */
    opf = opflags[op - 0x14];
    if (opf & OF_LVAL)                                      /* 0x00325C */
        if (l->e_op <= 3
            || (l->e_op >= 0x14 && l->e_op != O_DEREF && l->e_op != O_FIELD))
            error("lvalue required");
    if (opf & OF_NOFLT)
        if (isfloat(lt) || isfloat(rt))
            error("illegal use of floating point");
    if (((opf & OF_NOPTRL) && lt == TY_PTR)
        || ((opf & OF_NOPTRR) && rt == TY_PTR))
        error("illegal use of a pointer");
    if (((opf & OF_NOSTRL) && lt == TY_STRUCT)
        || ((opf & OF_NOSTRR) && rt == TY_STRUCT))
        error("illegal use of a structure or union");
    if (opf & OF_TRUTHL)
        truthcheck(l);                                      /* 0x00769C */
    if (opf & OF_TRUTHR)
        truthcheck(r);

    /* 4. constant folding ----------------------------------------- */
    if ((folded = fold(op, l, r)) != 0)                     /* 0x0041A2 */
        return folded;

    /* 5. the conversion table ------------------------------------- */
    templ.e_op = O_CONV;                                    /* 0x00338A */
    templ.e_tlist = 0;
    templ.e_x = 0;
    switch (op) {
        /* the 23-arm jump table at DATA 0x00A37A, ops 0x32..0x48,
         * handles the operators whose result type is not a function of
         * (lt, rt): deref, addr, call, '?', ',', '&&', '||', '!'.  Its
         * default arm - which covers ':', the increments, sizeof and
         * the internal pseudo-ops - falls through to the table lookup
         * below.
         *
         * [CORRECTION, second pass, with evidence.]  This arm was
         * written as `case O_COLON' and the next as `!@ && ||' with
         * '?' folded in.  The table was then dumped: 0x00A37A + 4*i
         * for i = op - 0x32 gives
         *      0x37 '?'  -> 0x0033BA        0x38 ':'  -> 0x0034E4
         *      0x3D ','  -> 0x0033D4        0x48 arg  -> 0x0033D4
         *      0x36 '!@' -> 0x0033FC        0x3F '&&' -> 0x0033FC
         *      0x40 '||' -> 0x0033FC
         * so 0x0033BA is **'?'**, not ':', and ':' has NO special arm
         * - it goes to the cvttab lookup like any binary operator,
         * which is exactly why the `op == ':'` code at 0x0036DE is
         * live rather than dead.  A third arm, 0x0033D4, was missed
         * altogether: it serves ',' and the argument comma and takes
         * the result triple from the RIGHT operand.  cc0-tables.md
         * §4.2's arm list is corrected in §20.9.
         *
         * The consequence for the tree is real: a '?' node NEVER
         * consults cvttab and never wraps either operand.  The two
         * arms of a conditional are reconciled by the ':' node
         * (through cvttab, with the null-pointer Cast case at
         * 0x003708), and '?' simply copies the ':' node's triple.
         */
    case O_QUEST:                                           /* 0x0033BA */
        if (r->e_op != O_COLON)
            error("mismatched conditional");
        /* FALLTHROUGH into the ',' arm */
    case O_COMMA: case O_ARG:                               /* 0x0033D4 */
        templ.e_type  = r->e_type;
        templ.e_tlist = r->e_tlist;
        templ.e_x     = r->e_x;
        goto typed;
    case O_NOT: case O_ANDAND: case O_OROR:                 /* 0x0033FC */
        templ.e_type = TY_INT;
        goto typed;
    case O_CALL:                                            /* 0x003406 */
        if (l->e_tlist == 0 || l->e_tlist->t_kind != TL_FUNC)
            error("call of non function");
        else
            templ.e_tlist = l->e_tlist->t_next;
        if (r && r->e_op != O_ARG)
            r = binop(O_TYPEOK, r, (NODE *)0);
        templ.e_type = l->e_type;
        templ.e_x    = l->e_x;
        goto typed;
    case O_DEREF:                                           /* 0x00348A */
        if (l->e_tlist == 0 || l->e_tlist->t_kind != TL_PTR)
            error("indirection through non pointer");
        else
            templ.e_tlist = l->e_tlist->t_next;
        templ.e_type = l->e_type;
        templ.e_x    = l->e_x;
        goto typed;
    case O_ADDR:                                            /* 0x0034BE */
        templ.e_type  = l->e_type;
        templ.e_tlist = mktlist(l->e_tlist, TL_PTR, 0);
        goto typed;
    }

    /* --- the 13x13 lookup, 0x0034E4 ------------------------------ */
    if (rt == 0)
        rt = lt;                                            /* unary */
    cvt = cvttab[lt - 1][rt - 1];                           /* 0x0034F0 */
    if (samesize(op, lt, rt))                               /* 0x00351E */
        cvt &= ~CV_NOCVT;                                   /* 0x00352A */

    templ.e_type = cvt & CV_TYPE;
    templ.e_right = 0;                          /* pointer scale slot */
    if (cvt & (CV_FROML | CV_FROMR)) {                      /* 0x003540 */
        dom = (cvt & CV_FROML) ? l : r;
        templ.e_type  = dom->e_type;
        templ.e_tlist = dom->e_tlist;
        templ.e_x     = dom->e_x;
        if (cvt & (CV_ASGCVT | CV_CVTR | CV_CVTL))          /* 0x003586 */
            templ.e_right = mkicon(eltsize(dom));
    }
    if (templ.e_type == 0 && op != O_TYPEOK && lt != TY_VOID)
        error("type clash");                                /* 0x0035C0 */

    /* 7a. assignment-shaped operators ----------------------------- */
    if (opf & OF_ASGOP) {                                   /* 0x0035CE */
        templ.e_type  = l->e_type;
        templ.e_tlist = l->e_tlist;
        templ.e_x     = l->e_x;
        if (templ.e_tlist == 0) {
            /* the value of an assignment is promoted */
            if (templ.e_type == TY_CHAR  || templ.e_type == TY_UCHAR
             || templ.e_type == TY_SHORT || templ.e_type == TY_ENUM
             || templ.e_type == TY_ENUMF)
                templ.e_type = TY_INT;
            if (templ.e_type == TY_USHORT)
                templ.e_type = TY_UINT;
            if (templ.e_type == TY_FLOAT)
                templ.e_type = TY_DOUBLE;
        }
        if (op == 0x26 || op == O_RSHEQ) {      /* <<= and >>= */
            if (!cvtok(TY_INT, rt))
                r = mkconv(r, TY_INT, (TLIST *)0, 0L, (NODE *)0);
        } else if (cvt & CV_ASGCVT) {                       /* 0x003694 */
            r = wrap(r, &templ);
        } else if (cvt & CV_ASGCAST) {                      /* 0x0036B0 */
            templ.e_op = O_CAST;
            templ.e_right = 0;
            r = wrap(r, &templ);
        }
        goto typed;
    }

    /* 7b. everything else ----------------------------------------- */
    if (op >= O_PREINC && op <= O_POSTDEC)                  /* 0x0036C8 */
        cvt &= ~CV_CVTL;            /* ++/-- never convert their lvalue */

    if (op == O_COLON && lt != rt) {                        /* 0x0036DE */
        /* the two arms of a conditional: only a null pointer constant
         * may face a pointer */
        if (lt == TY_PTR && iszerocon(r)) {
            templ.e_op = O_CAST;
            templ.e_right = 0;
        } else if (rt == TY_PTR && iszerocon(l)) {
            templ.e_op = O_CAST;
            templ.e_right = 0;
        } else
            error("type clash");
    }

    if (cvt & CV_CVTL)                                      /* 0x00373A */
        l = wrap(l, &templ);

    if (op == O_LSH || op == O_RSH) {                       /* 0x003758 */
        /* the shift count is converted to int on its own; the RESULT
         * type is the left operand's type after its own conversion, so a
         * shift never takes its signedness from the count. */
        if (!cvtok(TY_INT, rt))
            r = mkconv(r, TY_INT, (TLIST *)0, 0L, (NODE *)0);
        templ.e_type  = l->e_type;
        templ.e_tlist = l->e_tlist;
        templ.e_x     = l->e_x;
    } else if (r && (cvt & CV_CVTR))                        /* 0x0037BE */
        r = wrap(r, &templ);

    if ((cvt & CV_UNSIGN) && op >= O_GT && op <= O_LT)      /* 0x0037E2 */
        op += 4;                    /* > >= <= <  ->  +> +>= +<= +<     */

    if (op >= O_EQ && op <= O_ULT) {                        /* 0x003800 */
        templ.e_type = TY_INT;       /* a comparison yields int */
        templ.e_x = 0;
        templ.e_tlist = 0;
    }

typed:
    if (op == O_TYPEOK)                                     /* 0x00381E */
        return l;
build:
    {
        NODE *e = (NODE *)talloc(sizeof(NODE));             /* 0x00382E */

        e->e_op    = op;
        e->e_type  = templ.e_type;
        e->e_tlist = templ.e_tlist;
        e->e_x     = templ.e_x;
        e->e_left  = l;
        e->e_right = r;
        /* 0x003956: if variant[0] & 0x80, the tail warns
         * "potentially nonportable structure access" */
        return e;
    }
}

/*
 * fold - 0x0041A2 [V]
 *
 * Constant folding, 45 arms through the jump table at DATA 0x00A45E
 * (ops 0x14..0x40 - exactly the operators cc3 names).  Returns 0 when
 * either operand is not an N_ICON/N_LCON, or when the operator has no
 * arm (all ten assignment ops, the unsigned comparisons, deref, addr,
 * '?', ':', the increments, ',' and Call).
 *
 * Everything is computed in 32 bits.  The result is an N_LCON of type
 * TY_LONG if EITHER operand was an N_LCON, else an N_ICON of type TY_INT
 * holding the low word.  So `1 + 2' is int and `1 + 2L' is long, decided
 * purely by the operand node kinds and without consulting cvttab at all.
 * Division and modulus by zero are diagnosed here ("divide by zero",
 * "zero modulus") and the fold is abandoned.
 *
 * Note the multiply/divide/modulus arms call out to 0x0098EE / 0x0098AA /
 * 0x009924, the libc 32-bit helpers - the 68000 has no 32x32 multiply.
 */
/* fold     0x0041A2  [V], described above                            */
/* grablval 0x004418  named by its own diagnostic "grablval"      [I] */

/* ================================================================== *
 *  Output: the record stream
 * ================================================================== */

/*
 * fixtree - 0x0005D0 [V]
 *
 * Called on every expression immediately before it is written, and
 * recursively on both children.  It does three things, and the first is
 * the one that matters:
 *
 *  (a) POINTER ARITHMETIC IS LOWERED HERE.  A Conversion node that has
 *      acquired a scale constant (e_right, set by binop) is rewritten
 *      into a real multiply or divide:
 *          converting TO a pointer   -> O_MUL, e_type = TY_ULONG
 *          converting FROM a pointer -> O_DIV
 *      and a char/uchar operand gets an extra Conversion to int first.
 *      So `p + i' leaves cc0 as `p + (i * sizeof *p)' and `p - q' as
 *      `(p - q) / sizeof *p'.  cc1 and cc2 never see pointer scaling as
 *      such.
 *
 *  (b) e_type is rewritten from cc0's own T_* code to the WIRE code -
 *      wiretype[] at DATA 0x00A7F2, whose values are exactly cc3's
 *      sizecode[] indices (S8 U8 S16 U16 S32 U32 F32 F64 Ptr Blk).
 *      A node with a derivation list becomes Ptr (8) regardless.  An
 *      incomplete tag reports "size of %s is not known" and becomes S16.
 *
 *  (c) a Conversion with no scale whose type ended up equal to its
 *      child's type is collapsed away (0x0006EA).  That is cc0's only
 *      peephole on its own trees.
 */
/* fixtree  0x0005D0  [V], described above                            */

/*
 * outrecord - 0x004028 [V]
 *
 * The interface to cc1.  fixtree() the expression, write the one-byte
 * record tag, write a word operand for tags 0x15/0x16, then walk the
 * tree with outexpr() (0x004080).
 *
 * The tags cc0 writes are literally the tags cc3 reads: this pass and
 * cc3's reader share one format, and the ones cc0 emits with a constant
 * are 1,2,3,5,6,7,8,10,11,13,17,18,19,20,23,25,27 (the rest come from
 * variables).  Tags 0x15 and 0x16 are cc3's "jump if true"/"jump if
 * false", and they are exactly the two cc0 gives a word payload.  So
 * cc1 is a rewriter over this stream, not a translator into a different
 * one - which settles the open question at the head of
 * ../CC3/intermediate-format.md from the writer's side.
 */
void outrecord(short tag, short val, NODE *e)
{
    e = fixtree(e, tag, -1);    /* [corrected: arg 2 is the RECORD TAG, arg 3
                                 * the parent opcode - see section P1-2] */
    putbyte(tag);                                   /* 0x0079B0 */
    if (tag == 0x15 || tag == 0x16)
        putword(val);                               /* 0x007A1A */
    outexpr(e);                                     /* 0x004080 */
}

/*
 * outexpr - 0x004080 [S]
 * Recursive tree writer, 290 bytes.  Dispatches leaves through the
 * 10-entry search table at DATA 0x00A422 (keys 1,2,3,5,6,7,8,9,0x43 and a
 * default) and writes e_type as a byte for every node.  Not transcribed.
 */
/* outexpr  0x004080  [S]                                             */

/* the byte/word/long/string primitives, all [I] except putbyte's error */
/* putbyte   0x0079B0, 54 callers; the string "temporary file write
 *           error" lives here, so it checks ferror
 * putword   0x007A1A, 33 callers
 * putlong   0x007A4A
 * putstring 0x007B0C                                                 */

/* ================================================================== *
 *  Diagnostics - all [I], identified by their format strings
 * ================================================================== */
/* error       0x007B36, 98 callers
 * warning     0x007B5A, "Warning"
 * strictwarn  0x007B7C, "Strict"
 * fatalerr    0x007B9E, "Fatal error"                                */
                                    /* 0x007BCE: the shared formatter,
                                     * 314 bytes, "In %s: ", with its
                                     * own %d/%p/%s dispatch through the
                                     * 4-entry table at DATA 0x00A6B6 */
/* icerror     0x007D08, "Internal compiler error: %p"
 * fatal       0x007D2C, "Out of space"                               */

/* ================================================================== *
 *  Everything below is IDENTIFIED, NOT TRANSCRIBED.  [I]
 *  Address, size, and what its own strings say it is.
 * ================================================================== */

/* --- lexer ------------------------------------------------------- */
/* gettoken    -- [TRANSCRIBED - see section R2]
                      * 0x005A80  1276 b, 73 callers.  Stores the token in
                      * `token' (0x00D2F8) and dispatches through the
                      * 17-entry search table at DATA 0x00A58A.  Strings:
                      * "illegal character (%d decimal)", "illegal #
                      * construct", "nested comments", "file ends within a
                      * comment", "illegal character constant".  Uses the
                      * character-class table at DATA 0x00B676. */
/* [SUPERSEDED - see section R2.  These are TWO functions, not one:
                      * 0x00601A is skipjunk() and 0x006042 is escapechar().]
                      * 0x00601A / 0x006042  258 b.  "nonterminated string
                      * or character constant"; escape letters through the
                      * 17-entry table at DATA 0x00A5F0 ('0'-'7', a b f n
                      * r t v). */
short number(int c, int isfloat);
                              /* [TRANSCRIBED - see section R2; the "void
                      * number(void)" prototype here was corrected: it takes
                      * (int firstchar, int isfloat) and returns the token]
                      * 0x006144  658 b.  "number has too many digits",
                      * "constant \"%s\" promoted to long".  Fills
                      * lconval/dconval. */
/* [WITHDRAWN - there is no separate `identifier' function.  0x005E90 is
                      * the identifier ARM of gettoken(), inline; section R2 has it. */

/* --- declarations ------------------------------------------------ */
/* extdef      -- 0x00091A  722 b.  Top-level definition: "bad
                      * external storage class", "external syntax",
                      * "missing '='", "missing semicolon". */
void funcbody(SYM *s);        /* [TRANSCRIBED - see section P1-3; the "(void)"
                      * prototype here was corrected: it takes the function's
                      * symbol]  0x000C1A  516 b.  "bad argument storage class",
                      * "compound statement required", "missing right
                      * brace". */
void declspecs(short *pclass, short *ptype, TLIST **ptl, long *px, short *pquals);
                     /* [TRANSCRIBED - see section C8] 0x004480  698 b.  The adjective loop, driven by the
                      * 20-entry search table at DATA 0x00A512 whose keys
                      * are the keyword tokens 0x96..0xB4 from cc0tok.h.
                      * "multiple classes", "too many adjectives",
                      * "inappropriate \"long\"/\"short\"/\"unsigned\"" */
void typecheck(short type, long *px);
                     /* [TRANSCRIBED - see section C9] 0x00473A 58 b "multiple types" */
int  declarator(SYM **psym, TLIST **ptl, TLIST *suffix, short class, short space);
                     /* [TRANSCRIBED - see section C10] 0x004774  810 b.  "declarator syntax", "argument
                      * list has incorrect syntax", "too many arguments" */
void structbody(short *ptype, long *px);
                     /* [TRANSCRIBED - see section C11] 0x004A9E 1446 b.  "\"%s\" is not a tag", "\"%s\" is
                      * not a typedef name", "missing type in structure
                      * body", "class not allowed in structure body",
                      * "bad field width", "bad filler field width" */
void enumbody(short *ptype, long *px);
                     /* [TRANSCRIBED - see section C12] 0x005044  584 b.  "\"%s\" is not an \"enum\" tag",
                      * "unexpected end of enumeration list", "error in
                      * enumeration list syntax".  Its tag resolver at
                      * 0x005098 is what proves TY_ENUM/TY_ENUMF = 17/18. */
short arraybound(void);
                     /* [TRANSCRIBED - see section C17] 0x0053DA  136 b.  "array bound must be a
                      * constant/positive", "array bound too large" */
void tagcheck(SYM *s);
                     /* [TRANSCRIBED - see section C18] 0x005462 64 b */
SYM *declcheck();    /* K&R: 8 parameters, called with 6, 7 or 8 */
                     /* [TRANSCRIBED - see section P1-6; the "void declcheck(void)"
                      * prototype here was corrected - it has EIGHT parameters and
                      * returns the symbol]  0x001CD0 1344 b.  All the declaration legality
                      * rules: "function cannot return an array/a
                      * function", "cannot declare array of functions",
                      * "functions cannot be parameters", "bad flexible
                      * array declaration", "cannot declare flexible
                      * automatic array", "illegal use of \"void\" type" */
void redeclare(void);         /* 0x002210 region; "identifier \"%s\" is being
                      * redeclared" at 0x0021F6 */
void ambiguous(void);         /* 0x00117C  262 b.  "ambiguous reference to \"%s\"" */

/* --- initialisers ------------------------------------------------ */
void initialiser(SYM *s, TLIST *tl, short offset, short open);
                     /* [TRANSCRIBED - see section C19] 0x0054A2  668 b.  "too many initializers",
                      * "array row has 0 length" */
void structinit(SYM *s, short offset);
                     /* [TRANSCRIBED - see section C20] 0x00573E  510 b.  "cannot initialize unions",
                      * "cannot initialize fields", "too many structure
                      * initializers" */
                     /* 0x00593C   38 b.  "trailing ',' in initialization
                      * list" */
                     /* 0x0059CE builds the O_INIT (0x47) node */

/* --- expressions ------------------------------------------------- */
/* unary       -- 0x002A92  974 b.  Prefix operators and casts,
                      * 15-entry search table at DATA 0x00A320 (keys 1,2,3
                      * = the three literal kinds, 0x15 0x16 0x19 0x35 0x36
                      * = - * & ~ !, 0x39 0x3A = ++ --, 0x44 = sizeof,
                      * 0x6E = '(', 0x70 = identifier, 0x73 = string).
                      * "error in expression syntax", "cannot cast
                      * structure or union", "cannot cast double to
                      * pointer", "cannot cast pointer to double" */
NODE *castspec(void);
                     /* [TRANSCRIBED - see section C1] 0x002E60  240 b.  "storage class not allowed in
                      * cast", "type required in cast", "illegal use of
                      * void type in cast" */
void postfix(void);           /* 0x00259A region inside expr(); 7-entry search table
                      * at DATA 0x00A2F6 (0x39 ++, 0x3A --, 0x64 '.',
                      * 0x65 '->', 0x6C '[', 0x6E '(') */
void member(void);            /* 0x002990  258 b.  "structure \"%s\" does not
                      * contain member \"%s\"", "union \"%s\" does not
                      * contain member \"%s\"", "potentially nonportable
                      * structure access" */
short constexpr(void);        /* [corrected: returns short] 0x003A0A   54 b [V] - parse an expression, require
                      * an N_ICON, return its word.  "constant expression
                      * required" */
/* truthcheck  -- [TRANSCRIBED - see section R6]
                      * 0x00769C  176 b.  "structure or union used in truth
                      * context", "constant used in truth context", "risky
                      * type in truth context" */

/* --- statements -------------------------------------------------- */
void statement(void);         /* [TRANSCRIBED - see section R6]
                      * 0x006E4C 2128 b.  The statement dispatcher, 16-entry
                      * search table at DATA 0x00A656: key 0xFFFF = EOF,
                      * 0x66 ';', 0x6A '{', 0x70 identifier, and the
                      * keyword tokens 0xA6..0xB2 (default do goto if
                      * return switch continue for while break case).
                      * "break/continue not in a loop", "case not in a
                      * switch", "default label not in a switch", "only one
                      * default label allowed", "switch of non integer",
                      * "empty switch", "return(e) illegal in void
                      * function", "return type/function type mismatch",
                      * "missing label name in goto", "unexpected end of
                      * file" */
void label(void);             /* [TRANSCRIBED - see section R6; 0x007786 is
                      * label() and 0x0077FA is gotolabel(), two functions]
                      * 0x007786  116 b "illegal label \"%s\"";
                      * 0x0077FA  114 b "identifier \"%s\" is not a
                      * label"; 0x000E8E 208 b "label \"%s\" undefined" */
/* [SUPERSEDED - 0x00786C is addcase(int), transcribed in section R6]
                              324 b.  "duplicated case constant" */

/* --- frame / storage layout -------------------------------------- */
                     /* 0x00019C   80 b "restlocals" - named by its own
                      *            internal-error string */
                     /* 0x0001EC  174 b "auto \"%s\" is not addressible",
                      *            "identifier \"%s\" not bound to
                      *            register" */
                     /* 0x0004F2  222 b [V] structure member and bit-field
                      *            layout: alignment is 1 byte for TY_CHAR
                      *            and 2 bytes for everything else, and a
                      *            field may not be wider than
                      *            8 * sizetab[base] with that capped at 16
                      *            ("bad base type for field", "field too
                      *            wide", "non scalar field") */
                     /* 0x001528  166 b [S] the tag-0x1B debug record
                      *            (filename + line), gated by
                      *            variant[2] & 0x14 */
                     /* 0x00643C  896 b, 0x006964 494 b - the segment /
                      *            storage assignment machinery */
                     /* 0x000F5E  200 b [V] the "%s \"%s\"%s is not used"
                      *            warning; class names through the
                      *            14-entry table at DATA 0x00A24A */

/*
 * ## What is not reconstructed
 *
 * See cc0-tables.md for the full table inventory; this is the code side.
 *
 * NOT TRANSCRIBED, cc0 proper (bodies; every one has a declaration above
 * with its address, size and its own diagnostic strings):
 *
 *   0x000118-0x0004F1   956 b   frame/register allocation, restlocals
 *   0x000712-0x0007CB   186 b   samesize is transcribed; 0x0007AE (30 b)
 *                               is not
 *   0x00091A-0x000E1D  1284 b   extdef, funcbody
 *   0x000E1E-0x000F5D   112 b   two small helpers
 *   0x001180-0x001325   422 b   ambiguous(), plus 0x001282 (94 b)
 *   0x001326-0x0013AF   138 b   unidentified
 *   0x001508-0x001C21  1818 b   debug-record emission (variant[2]) and the
 *                               0x0015CE/0x001806/0x00196A cluster
 *   0x001CD0-0x00250F  2112 b   declaration legality, redeclaration
 *   0x00256C-0x002FFF  2578 b   expr/unary/postfix/member/cast - the
 *                               precedence loop IS transcribed (0x0028?6-
 *                               0x002980), the rest is not
 *   0x003084-0x0030CB   112 b   unidentified
 *   0x003C54-0x003D73   288 b   0x003C54 (224 b) and 0x003D34 (64 b),
 *                               node helpers
 *   0x004080-0x0041A1   290 b   outexpr - the tree writer's inner loop
 *   0x004418-0x00447F   104 b   grablval
 *   0x004480-0x005A7F  5630 b   the WHOLE declaration parser
 *   0x005A80-0x00643B  2492 b   the WHOLE lexer
 *   0x00643C-0x006B51  1814 b   segment/storage assignment
 *   0x006E4C-0x00769B  2128 b   the WHOLE statement parser
 *   0x00769C-0x007D41  1702 b   labels, switch tables, diagnostics
 *
 * NOT LOOKED AT AT ALL:
 *   0x007DA8-0x00A249  9378 b   bundled libc, 67 functions.  Entry points
 *                               reached from cc0: 0x007F4A malloc,
 *                               0x007F62 (8 callers, string helper),
 *                               0x007FC8 strcmp, 0x008000 strcpy,
 *                               0x008022 strlen, 0x00805E fprintf,
 *                               0x008076 sprintf, 0x0080B2 _doprnt,
 *                               0x00873A fopen, 0x008F54 exit,
 *                               0x0098AA/0x0098EE/0x009924 the 32-bit
 *                               divide/multiply/modulus helpers,
 *                               0x0099C6 32-bit multiply-with-overflow.
 *                               DATA 0x00BBC0-0x00BCF1 belongs to it
 *                               (printf's -f message, ctime tables,
 *                               "TIMEZONE").
 *
 * BSS not identified:
 *   0x00BCF2-0x00BD3D    76 b   before the lexeme buffer
 *   0x00BDCC-0x00BE4B   128 b
 *   0x00BF5E-0x00BF6B    14 b
 *   0x00D2FA-0x00D3B9   192 b   after `token'; 0x00D2FA is cleared by main
 */

/* ****************************************************************** *
 *                                                                    *
 *  RANGE 0x002E60 - 0x00593B, second pass.  Sections C1..C20.        *
 *                                                                    *
 *  41 funcmap rows cover 0x002E60..0x00593C inclusive; the last of
 *  them (0x00593C, 38 b) belongs to the next range, so 40 functions
 *  are in scope here.  Their sizes TILE the region exactly with no
 *  gaps, and a scan of text2.asm finds no `link.w' in the region that
 *  is not a funcmap row, and no DATA long in 0x002E60..0x00593C that
 *  is not an arm of one of the five dispatch tables 0x00A37A,
 *  0x00A3D6, 0x00A422, 0x00A45E, 0x00A512.  So there are NO
 *  pointer-reached functions hidden in this range and no funcmap size
 *  here is an over-estimate.  [V]
 *
 *  Already transcribed by the first pass and NOT repeated: binop
 *  (0x0030CC), unflex, isfloat, iszerocon, mkconv, wrap, symnode,
 *  mkicon, settype, eltsize, funcdecay, arraydecay, etype, cvtok,
 *  mktlist, talloc, treereset, outrecord.  Everything else in the
 *  range now has a body below, in address order.
 *
 *  CORRECTIONS TO THE FIRST PASS, recorded rather than overwritten:
 *
 *  (a) `tsize()' second parameter is NOT a `SYM *'.  It is the type's
 *      `x' word: a TAG * for a complete tag (it reads `+4' as the
 *      byte size) and a SYM * for an INCOMPLETE one (it hands the
 *      same pointer to sizeunknown(), which prints a name).  Read off
 *      the two wrappers 0x006B52 and 0x006C02, which pass
 *      `s->s_x' there.  The prototype above is left alone so the
 *      first pass's text still reads; the callers below use the
 *      wrappers.
 *
 *  (b) `settype()' calls cvtok(etype(e), etype(e->e_left)), not the
 *      other way round (push order at 0x003DF2-0x003E0C).  Harmless:
 *      every test in samesize() is symmetric in its two type
 *      arguments.
 *
 *  (c) 0x007F62 is `free()', not a "string helper".  It is called
 *      with one pointer and no result at 0x0052F0, 0x0053AE - both
 *      inside chain/​array reallocation - and sits directly after
 *      malloc (0x007F4A).
 *
 *  (d) The single declaration `void escape(void); / * 0x00601A /
 *      0x006042 * /' conflates TWO routines with different
 *      signatures: 0x00601A is called with no arguments as
 *      error-recovery ("swallow one token") at 0x004A8A and
 *      0x005186, while 0x006042 is called with a word terminator
 *      character and returns the next character or -1, at 0x003C7E
 *      ('"') and 0x0055D6 ('"').  Declared separately below.
 *
 *  (e) cc0-tables.md §7 says tags 0x15/0x16 are "the two that get a
 *      word payload".  True of `outrecord()' only.  Three more tags
 *      are written with a payload by their own callers: tag 6 +
 *      word (zero fill, 0x0056EE, 0x00591C, 0x005872), tag 0x13 +
 *      length byte + bytes (string data, 0x003D44), tag 0x17 + byte
 *      (set segment, 0x007AAC), and tag 13 + word (line number,
 *      0x002536).
 * ****************************************************************** */

/* ------------------------------------------------------------------ *
 *  The TAG block - the `x' half of a type triple            [V]
 * ------------------------------------------------------------------ *
 * Created by xalloc(6) at 0x004C0A (struct/union) and 0x005120
 * (enum), grown by addlist() (0x005348), read by tsize() (`+4'),
 * etype() (`+4' for an enum), outexpr() (`+4' for a Blk node) and
 * declspecs() (`++*(short *)x' - so `+0' is a reference count).
 */
typedef struct tag {
    short t_ref;                /* +0x00  reference count, starts at 1  */
    short t_n;                  /* +0x02  members / enumerators so far  */
    short t_size;               /* +0x04  struct/union: size in BYTES;
                                 *        enum: the base TYPE CODE      */
    SYM  *t_item[1];            /* +0x06  members, in declaration order */
} TAG;                          /* header 6 bytes; grown 16 slots at a
                                 * time by addlist()                    */

/* ------------------------------------------------------------------ *
 *  Globals first identified in this range
 * ------------------------------------------------------------------ */
short  commastop;               /* 0x00BDCC  [V] depth counter: while it
                                 * is nonzero a top-level ',' TERMINATES
                                 * an expression instead of being the
                                 * comma operator (tested at 0x00287C).
                                 * Bracketed by ++/-- around every
                                 * constant-expression parse: array
                                 * bound 0x00301C, field width 0x004DE8
                                 * and 0x004E80, enum value 0x0051B8,
                                 * initialiser element 0x00564E. */
short  nargs;                   /* 0x00BDD0  [V] K&R parameter names so
                                 * far in the declarator being parsed  */
SYM   *argtab[30];              /* 0x00BDD2  [V] them; the cap 30 is the
                                 * literal `cmpi.w #$1e' at 0x0048CE,
                                 * over-run is fatalerr("too many
                                 * arguments").  30*4 = 120 bytes, so
                                 * 0x00BDD2..0x00BE49, which accounts
                                 * for most of the 128-byte BSS hole the
                                 * first pass could not attribute.     */
short  curseg;                  /* 0x00BA46  [V] the segment records are
                                 * currently being written to; main()
                                 * seeds it with -1 (that is what the
                                 * first pass saw at 0x000894) so the
                                 * first setseg() always emits a tag 23 */
short  tagserial;               /* DATA 0x00A868  [V] next member name
                                 * space; bumped once per struct/union
                                 * body unless variant[3] & 2          */

/* ------------------------------------------------------------------ *
 *  Forward declarations for this range
 * ------------------------------------------------------------------ */
TAG   *addlist(TAG *t, SYM *m);
TLIST *tlappend(TLIST *head, short kind, short dim);
TLIST *tlappendx(TLIST *head, short kind, short dim);
TLIST *tlcopy(TLIST *tl);
void   tlfree(TLIST *tl);
NODE  *castspec(void);
TLIST *absdecl(TLIST *suffix);
NODE  *strnode(void);
void   putstrchunk(char *p, short n);
short  symsize(SYM *s);                /* 0x006B52               */
short  symsizetl(SYM *s, TLIST *tl);   /* 0x006C02               */
/*
 * Routines OUTSIDE this range that the code below calls.  The
 * signatures are read off the call sites (push order and the bytes
 * popped); the original source, being K&R, declared none of them.
 */
int    endsinfunc(TLIST *tl);          /* 0x002382  last cell TL_FUNC?  */
int    isaggregate(short t);           /* 0x0022DA  13 <= t <= 16       */
int    isdynamic(SYM *s);              /* 0x005962  class 1, 19 or 12   */
void   initstore(NODE *e, short off, SYM *s, TLIST *tl);  /* 0x005998   */
void   trailcomma(void);               /* 0x00593C                      */
void   skipjunk(void);                 /* 0x00601A - see correction (d) */
int    escapechar(int term);           /* 0x006042 - see correction (d) */
void   notkr(void);                    /* 0x00250A  variant[0] & 0x20   */
short  setseg(int seg);                /* 0x007A8E  -> old segment      */
short  newlab(void);                   /* 0x0024E4  newlabel + putlabel */
void   putdouble(char *p);             /* 0x0079F0  8 B, D_floating     */
NODE  *exprline(void);                 /* 0x00252E  tag 13 + line word  */
void   tagrelease(short type, long x); /* 0x000E58                      */
long   lmul(long a, long *b);          /* 0x0098EE  libc 32x32 multiply */
long   ldiv_(long a, long *b);         /* 0x0098AA  libc 32/32 divide   */
long   lmod(long a, long *b);          /* 0x009924  libc 32%32 modulus  */
long   bitalign(short type, TLIST *tl, long x, short width, long bitoff);
                                       /* 0x0004F2                      */
/*
 * `dclcheck' IS `declcheck' (0x001CD0), transcribed elsewhere in this
 * file.  It is declared a second time, under a second name, for one
 * reason: THE BINARY CALLS IT WITH THREE DIFFERENT ARITIES and no
 * single prototype can express that.  Read off the bytes each site
 * pops:
 *      SIX  args (18 B)  0x004906  0x005010  0x005256
 *      SEVEN     (20 B)  0x005202
 *      EIGHT     (24 B)  0x004EEC
 * The parameters are at $8 sym, $c class, $e type, $10 tlist, $14 x,
 * $18 quals, $1a arg7, $1c arg8; the callee reads $1a only on the
 * enum-constant and member paths (0x0021B6, 0x0021CC) and $1c only on
 * the member path (0x0021D4, 0x0021DE).  So a six-argument call is
 * SAFE only because those paths are unreachable for its class - which
 * is worth knowing before anyone "fixes" the signature.  [V] on the
 * call shapes and on which offsets are read; [I] on the rest of the
 * body.
 */
SYM   *dclcheck(SYM *s, short class, short type, TLIST *tl, long x,
                short quals, ...);

/* extern the two small word tables decoded below */
extern short basetype[5];       /* DATA 0x00B374 */
extern short classmap[5];       /* DATA 0x00B37E */

/* ================================================================== *
 *  C1.  castspec - 0x002E60  240 b  [V]
 * ==================================================================
 * The `(' has already been eaten by unary().  Parses a type name,
 * eats the `)', and returns a CHILDLESS Cast node that the caller
 * hangs its operand on - so a cast is a template, exactly like the
 * ones binop() keeps on its stack.  Returns 0 when what follows the
 * `(' is not a type name at all, which is how unary() distinguishes
 * `(expr)' from `(type)expr' with no backtracking.
 *
 * WHAT SURVIVES INTO THE TREE.  A cast contributes one node whose
 * (type, tlist, x) triple is the WHOLE of what the source said.  The
 * spelling is gone: `(unsigned)' and `(unsigned int)' produce the
 * identical node, and so do `(char *)' and `(char(*))'.
 */
NODE *castspec(void)
{
    short  class, type, quals;
    TLIST *tl;
    long   x;
    NODE  *e;

    declspecs(&class, &type, &tl, &x, &quals);      /* 0x002E7C */
    if (class == 0 && type == 0 && quals == 0)
        return (NODE *)0;               /* not a type name - 0x002E98 */

    if (quals != 0 || class != 0)                   /* 0x002E9E */
        error("storage class not allowed in cast");
    if (type == 0) {                                /* 0x002EB8 */
        error("type required in cast");
        type = TY_INT;
    }
    tl = absdecl(tl);                               /* 0x002ED6 */
    /*
     * `(void)' is legal only when the declarator made it a function
     * type - i.e. `(void (*)())'.  endsinfunc() asks whether the
     * derivation chain's LAST cell is TL_FUNC.
     */
    if (type == TY_VOID && tl != 0 && !endsinfunc(tl)) {
        error("illegal use of void type in cast");  /* 0x002F00 */
        type = TY_INT;
    }
    expect(0x6F);                       /* ')' */
    e = (NODE *)talloc(sizeof(NODE));               /* 0x002F24 */
    e->e_op    = O_CAST;                /* 0x41 */
    e->e_type  = type;
    e->e_tlist = tl;
    e->e_x     = x;
    return e;
}

/* ================================================================== *
 *  C2.  absdecl - 0x002F50  308 b  [V]  - the abstract declarator
 * ==================================================================
 * Parses the declarator part of a type name - `*', `()', `[n]' and
 * parenthesised grouping - and returns the derivation chain.  The
 * chain is OUTERMOST FIRST and is built by APPENDING at the tail
 * (tlappend, 0x003084), which is what makes the ordering come out
 * right: `(*)[]' appends PTR inside the parens and then ARRAY, giving
 * {PTR, ARRAY} = "pointer to array", while `*[]' recurses first and
 * appends PTR afterwards, giving {ARRAY, PTR} = "array of pointer".
 *
 * `suffix' is a chain contributed by the base type (a typedef name's
 * own derivation list); it is COPIED cell by cell onto the tail, not
 * linked, so a typedef's chain is never shared with a use of it.
 *
 * Note the array bound is parsed with the whole tree arena saved and
 * restored around it (treep at 0x00BF6C), not with treereset(): an
 * abstract declarator can appear inside an expression, so the caller's
 * partly built tree must survive.  The declarator proper (C10) is not
 * inside an expression and simply calls treereset().
 */
TLIST *absdecl(TLIST *suffix)
{
    TLIST *r;
    char  *save;
    short  dim;

    if (token == 0x16) {                /* '*'            0x002F58 */
        gettoken();
        r = tlappend(absdecl((TLIST *)0), TL_PTR, 0);
        goto tail;
    }
    r = 0;
    if (token == 0x6E) {                /* '('            0x002F88 */
        gettoken();
        if (token != 0x6F) {
            r = absdecl((TLIST *)0);
            expect(0x6F);               /* ')' */
        } else {
            gettoken();                 /* `()' - a function */
            r = tlappend(r, TL_FUNC, 0);
        }
    }
    for (;;) {                                      /* 0x002FD4 */
        if (token == 0x6E) {            /* '(' - another function layer */
            gettoken();
            expect(0x6F);
            r = tlappend(r, TL_FUNC, 0);
            continue;
        }
        if (token != 0x6C)              /* '[' */
            break;
        gettoken();
        if (token == 0x6D) {            /* `[]' */
            gettoken();
            dim = 0;
        } else {
            save = treep;                           /* 0x003016 */
            commastop++;
            dim = arraybound();
            commastop--;
            treep = save;
            expect(0x6D);               /* ']' */
        }
        r = tlappend(r, TL_ARRAY, dim);
    }
tail:
    while (suffix) {                                /* 0x00304A */
        r = tlappend(r, suffix->t_kind, suffix->t_dim);
        suffix = suffix->t_next;
    }
    return r;
}

/* ================================================================== *
 *  C3.  tlappend - 0x003084  72 b  [V]
 * ==================================================================
 * Appends one derivation cell at the TAIL of a chain and returns the
 * head.  This is the counterpart of mktlist() (0x003F92), which
 * PREPENDS.  Both allocate 8 bytes; the difference in which end they
 * write is the whole reason cc0's chains come out outermost-first from
 * a declarator and innermost-first from settype()/arraydecay().
 *
 * tlappendx() at 0x00528C is byte-for-byte the same function with
 * xalloc() (0x0023B4) in place of talloc() (0x003FC4).  That is a
 * lifetime distinction, and it matters: a chain built while parsing a
 * DECLARATION is permanent heap and lives as long as its symbol, while
 * a chain built while building an EXPRESSION is in the 4 872-byte
 * arena and dies at the next treereset().  Nothing else separates
 * them, so a chain must never be moved between the two worlds - which
 * is why absdecl() (in an expression) uses tlappend and declarator()
 * (in a declaration) uses tlappendx, and why both COPY an incoming
 * `suffix' chain instead of linking it.
 */
TLIST *tlappend(TLIST *head, short kind, short dim)
{
    TLIST *t = (TLIST *)talloc(sizeof(TLIST));
    TLIST *p;

    t->t_next = 0;
    t->t_kind = kind;
    t->t_dim  = dim;
    if ((p = head) == 0)
        return t;
    while (p->t_next)
        p = p->t_next;
    p->t_next = t;
    return head;
}

/* ================================================================== *
 *  C4.  the string literal        strnode - 0x003C54  224 b  [V]
 * ==================================================================
 * THIS IS WHERE A STRING LITERAL LEAVES THE COMPILER.  The bytes are
 * written into the output stream AT THE POINT THE LITERAL IS PARSED,
 * as a run of tag-19 records in segment 3, and what is left in the
 * tree is only an N_STATIC leaf naming that segment and label.  So a
 * string's contents never appear in an expression node, and cc1 and
 * cc2 cannot see them.
 *
 * Chunking, exactly as read: at most TEN characters per tag-19
 * record (the buffer is 10 bytes at -0x0E and the flush test is
 * `d6 >= 10'), with the terminating NUL in a record of its own or
 * appended to a short last chunk.
 *
 * The node's type is `char' with a one-cell chain {TL_ARRAY, len+1}.
 * len counts the characters escapechar() returned, so `"a\tb"'
 * gives 3 and a dimension of 4.  Adjacent-literal concatenation does
 * NOT happen here - it is not in this compiler.
 */
NODE *strnode(void)
{
    char  buf[10];
    short prevseg, label;
    short n, len, c;
    NODE *e;

    prevseg = setseg(3);                            /* 0x003C60 */
    label   = newlab();                           /* 0x003C6C */
    n = len = 0;
    while ((c = escapechar('"')) >= 0) {            /* 0x003C7E */
        len++;
        if (n >= 10) {
            putstrchunk(buf, n);
            n = 0;
        }
        buf[n++] = (char)c;
    }
    if (n >= 10) {                                  /* 0x003CB0 */
        putstrchunk(buf, n);
        n = 0;
    }
    buf[n++] = 0;
    putstrchunk(buf, n);
    setseg(prevseg);                                /* 0x003CE0 */

    e = (NODE *)talloc(sizeof(NODE));               /* 0x003CF0 */
    e->e_op    = N_STATIC;
    e->e_type  = TY_CHAR;
    e->e_tlist = mktlist((TLIST *)0, TL_ARRAY, len + 1);
    *(short *)((char *)e + 0x10) = label;           /* 0x003D1C */
    *(short *)((char *)e + 0x0E) = 3;   /* segment 3 */
    return e;
}

/* putstrchunk - 0x003D34  64 b  [V]  record tag 19 = literal bytes */
void putstrchunk(char *p, short n)
{
    putbyte(0x13);                                  /* 0x003D44 */
    putbyte(n);
    while (n-- > 0)
        putbyte(*p++);
}

/* ================================================================== *
 *  C5.  outexpr - 0x004080  290 b  [V]
 * ==================================================================
 * The tree writer.  fixtree() has already rewritten every e_type into
 * the wire code, so this function only serialises.
 *
 * THE COMPLETE NODE WIRE FORMAT, read off here:
 *      word   e_op
 *      byte   e_type          (wiretype[] value: S8 U8 S16 U16 S32
 *                              U32 F32 F64 Ptr Blk)
 *      word   size            ONLY when e_type == 9 (Blk); taken from
 *                             the tag block's `+4'.  This is how an
 *                             aggregate's size reaches cc1 - it is a
 *                             per-node field, not a symbol lookup.
 *  then, per kind:
 *      1,7    word  value / register number
 *      2      long  value
 *      3      8 bytes, D_floating
 *      5,6,8,9 word at +0x0C, then for 5 and 6 a segment byte, then
 *              for 5 a label word and for 6 the symbol NAME as a
 *              string
 *      0x43   two bytes: bit offset, bit width; then one child
 *      other  left child, then right child (a NULL child is written
 *             as the word 0)
 *
 * Two things worth taking away.  (i) A leaf's `e_left' word is
 * written for kinds 5, 6, 8 and 9 alike; for 8 and 9 it is the frame
 * offset, and for 5 and 6 it is an extra displacement, so a static or
 * external leaf carries base + offset and member selection on a
 * static aggregate never needs an add node.  [S] on what writes it.
 * (ii) A `Field' node is written with the bit offset and width as
 * BYTES, so a bit field cannot start past bit 255 - and struct
 * offsets are computed in bits by bitalign() (0x0004F2), which is the
 * same limit from the other side.
 */
void outexpr(NODE *e)
{
    short op;

    if (e == 0) {                                   /* 0x00408C */
        putword(0);
        return;
    }
    putword(op = e->e_op);
    putbyte(e->e_type);
    if (e->e_type == 9)                 /* Blk        0x0040B6 */
        putword(((TAG *)e->e_x)->t_size);

    switch (op) {                       /* search table 0x00A422 */
    case N_ICON:                                    /* 0x0040EC */
    case N_REG:
        putword(*(short *)&e->e_left);
        break;
    case N_LCON:                                    /* 0x0040F2 */
        putlong(*(long *)&e->e_left);
        break;
    case N_FCON:                                    /* 0x004100 */
        putdouble((char *)&e->e_left);
        break;
    case N_STATIC:                                  /* 0x00410E */
    case N_EXTERN:
    case N_AUTO:
    case N_ARG:
        putword(*(short *)&e->e_left);
        if (op == N_STATIC || op == N_EXTERN) {
            putbyte(*(short *)((char *)e + 0x0E));  /* segment */
            if (op == N_STATIC)
                putword(*(short *)((char *)e + 0x10));
            else
                putstring(((SYM *)e->e_right)->s_name);
        }
        break;
    case O_FIELD:                                   /* 0x00415A */
        putbyte(*((char *)e + 0x10));   /* bit offset */
        putbyte(*((char *)e + 0x11));   /* bit width  */
        outexpr(e->e_left);
        break;
    default:                                        /* 0x004180 */
        outexpr(e->e_left);
        outexpr(e->e_right);
        break;
    }
}

/* ================================================================== *
 *  C6.  fold - 0x0041A2  630 b  [V]  - the constant folder
 * ==================================================================
 * Called from binop() before the conversion table is consulted, so
 * ANYTHING IT FOLDS NEVER SEES cvttab AT ALL.  That is the single
 * most consequential thing about it, and it has three visible
 * consequences, all read here:
 *
 *  1. The result type comes from the operand NODE KINDS, not from the
 *     types: long if either operand was an N_LCON, else int.  So
 *     `1+2' is int, `1+2L' is long, and `(long)1+2' - where the cast
 *     leaves an N_ICON under a Cast node, not an N_LCON - is folded
 *     only if the Cast is not in the way, i.e. it is not folded.
 *
 *  2. A COMPARISON of two long constants folds to a LONG constant.
 *     The comparison arms reach the shared result builder without
 *     clearing the long flag, and binop()'s "a comparison yields
 *     int" at 0x003800 is downstream of the early return.  `1L==2L'
 *     therefore leaves cc0 as `long 0'.  `&&' and `||' DO clear the
 *     flag (0x0043F6) and always fold to int, and so does `!'
 *     - no: `!' goes through the shared path too, so `!0L' folds to
 *     long 1.  Both are read, not inferred.
 *
 *  3. The 32-bit widening of each operand is decided by grablval()
 *     from the NODE's own e_type: unsigned char / unsigned short /
 *     unsigned int, or any node with a derivation list, zero-extend;
 *     everything else, `char' included, sign-extends.  So folding
 *     has its own, simpler signedness rule than cvttab's.
 *
 * Also here and not previously recorded: `?:' IS FOLDED.  When the
 * condition is a constant, fold() checks that the right operand is a
 * `:' node and returns its left or right child directly (0x0041E6),
 * so the dead arm is dropped in the front end and never reaches cc1.
 * `?' has no arm in the jump table because it is handled before the
 * switch.
 *
 * Refusal rules, exactly: an N_ICON with a derivation list is not
 * folded, an N_LCON with one IS (the tlist test at 0x0041C2 and
 * 0x00423A sits only under the ICON branch).  `/' and `%' by zero
 * are a warning() - not an error - and the fold is abandoned.
 */
NODE *fold(short op, NODE *l, NODE *r)
{
    long  lv = 0, rv = 0;
    short islong = 0;
    short k;
    NODE *e;

    k = l->e_op;                                    /* 0x0041AC */
    if (k != N_LCON) {
        if (k != N_ICON)
            return (NODE *)0;
        if (l->e_tlist != 0)
            return (NODE *)0;
    }
    lv = grablval(l);
    if (k == N_LCON)
        islong++;

    if (op == O_QUEST) {                            /* 0x0041E6 */
        if (r->e_op != O_COLON)
            return (NODE *)0;
        return lv ? r->e_left : r->e_right;
    }
    if (r != 0) {                                   /* 0x00421A */
        k = r->e_op;
        if (k != N_LCON) {
            if (k != N_ICON)
                return (NODE *)0;
            if (r->e_tlist != 0)
                return (NODE *)0;
        }
        rv = grablval(r);
        if (k == N_LCON)
            islong++;
    }

    switch (op) {                       /* jump table 0x00A45E */
    case O_ADD:   lv += rv;                     break;  /* 0x0042DC */
    case O_SUB:   lv -= rv;                     break;
    case O_MUL:   lv = lmul(lv, &rv);           break;  /* 0x0098EE */
    case O_DIV:
        if (rv == 0) { warning("divide by zero"); return (NODE *)0; }
        lv = ldiv_(lv, &rv);                    break;  /* 0x0098AA */
    case O_MOD:
        if (rv == 0) { warning("zero modulus"); return (NODE *)0; }
        lv = lmod(lv, &rv);                     break;  /* 0x009924 */
    case O_AND:   lv &= rv;                     break;
    case O_OR:    lv |= rv;                     break;
    case O_XOR:   lv ^= rv;                     break;
    case O_LSH:   lv <<= (short)rv;             break;  /* count = LOW
                                                         * WORD of rv  */
    case O_RSH:   lv >>= (short)rv;             break;  /* arithmetic  */
    case O_EQ:    lv = (lv == rv);              break;  /* 0x00438A */
    case O_NE:    lv = (lv != rv);              break;
    case O_GT:    lv = (lv >  rv);              break;  /* arm 0x0043C6 */
    case O_GE:    lv = (lv >= rv);              break;  /* arm 0x0043D4 */
    case O_LE:    lv = (lv <= rv);              break;  /* arm 0x0043B8 */
    case O_LT:    lv = (lv <  rv);              break;  /* arm 0x0043AA */
    case O_NEG:   lv = -lv;                     break;
    case O_COMPL: lv = ~lv;                     break;
    case O_NOT:   lv = (lv == 0);               break;
    case O_ANDAND: lv = (lv && rv); islong = 0; break;  /* 0x0043E2 */
    case O_OROR:   lv = (lv || rv); islong = 0; break;  /* 0x0043FC */
    default:
        return (NODE *)0;               /* no arm: all ten compound
                                         * assignments, the four
                                         * unsigned comparisons, *@ &@
                                         * : ++ -- , Call            */
    }

    e = (NODE *)talloc(sizeof(NODE));               /* 0x00427E */
    if (islong) {
        e->e_op   = N_LCON;
        e->e_type = TY_LONG;
        *(long *)&e->e_left = lv;
    } else {
        e->e_op   = N_ICON;
        e->e_type = TY_INT;
        *(short *)&e->e_left = (short)lv;   /* the LOW WORD */
    }
    return e;
}

/* ================================================================== *
 *  C7.  grablval - 0x004418  104 b  [V]
 * ==================================================================
 * The binary names this one itself: its own icerror() string is
 * "grablval".  It is "the 32-bit value of a constant node", and the
 * widening rule is its whole content.
 */
long grablval(NODE *e)
{
    short t;

    if (e->e_op == N_ICON) {                        /* 0x004428 */
        t = e->e_type;
        if (e->e_tlist != 0
         || t == TY_UCHAR || t == TY_USHORT || t == TY_UINT)
            return (long)(unsigned short)*(short *)&e->e_left;
        return (long)*(short *)&e->e_left;          /* sign-extend */
    }
    if (e->e_op == N_LCON)
        return *(long *)&e->e_left;
    icerror("grablval");
    return 0;                           /* the real code falls out of
                                         * the epilogue with d0 dead  */
}

/* ================================================================== *
 *  C7a.  constexpr - 0x003A0A  54 b  [V]
 * ==================================================================
 * The first pass described this one but did not give it a body.  Note
 * what it demands: an N_ICON, i.e. an INT constant.  An N_LCON is
 * rejected with "constant expression required": to this function a
 * `long' constant is not a constant expression.  That splits cc0's two
 * constant-expression entry points cleanly, and the split is visible
 * from the source:
 *   - ARRAY BOUNDS go through `arraybound()' (C17), which accepts an
 *     N_LCON as well, so `char a[1L]' is legal;
 *   - BIT-FIELD WIDTHS (0x004DEE, 0x004E86) and ENUM VALUES (0x0051BE)
 *     go through here, so `int x : 2L' and `enum e { A = 1L }' are
 *     both diagnosed.
 * Read at 0x003A1A.
 */
short constexpr(void)
{
    NODE *e = exprline();                           /* 0x003A12 */

    if (e->e_op != N_ICON) {
        error("constant expression required");
        return 0;
    }
    return *(short *)&e->e_left;
}

/* ================================================================== *
 *  C8.  declspecs - 0x004480  698 b  [V]  - the adjective loop
 * ==================================================================
 * Reduces a run of declaration specifiers to the type triple plus a
 * storage class plus two qualifier bits.  Everything the source said
 * about ORDER and SPELLING is destroyed here: `unsigned long int',
 * `long unsigned' and `unsigned long' all reduce to the single code
 * TY_ULONG, and the adjective counters are counters, not a list.
 *
 * The mapping is two five-word tables (see cc0-tables.md §9) plus
 * three counters, applied in a FIXED ORDER: long first, then short,
 * then unsigned - and `unsigned' is applied as `++type', which is
 * only correct because the type codes are laid out in
 * signed/unsigned pairs.
 *
 * TWO BUGS FALL OUT OF THAT, both read, neither inferred:
 *
 *  (a) `unsigned' applied to a TYPEDEF NAME whose type is already
 *      unsigned increments again.  `typedef unsigned char uc;
 *      unsigned uc x;' gives type 2+1 = 3 = `short'.  The guard is
 *      only `type <= 8' (0x004686), which 2 passes.
 *
 *  (b) `too many adjectives' checks `nshort + nlong > 1',
 *      `nreadonly > 1' and `nalien > 1' - but never nunsigned, so
 *      `unsigned unsigned int' is accepted silently (the increment is
 *      applied once, so it is also harmless).
 *
 * The strict-K&R warning list is exact: unsigned char, unsigned
 * short, unsigned long, either enum code, void, or any use of
 * `readonly'/`alien'.  Plain `unsigned' is NOT on it.
 */
void declspecs(short *pclass, short *ptype, TLIST **ptl, long *px,
               short *pquals)
{
    short  class = 0, type = 0;
    TLIST *tl = 0;
    long   x = 0;
    short  nro = 0, nal = 0, nlong = 0, nshort = 0, nuns = 0;
    SYM   *s;

    for (;;) {                          /* search table 0x00A512 */
        switch (token) {
        case T_SHORT:    nshort++; gettoken(); continue;   /* 0x0044D2 */
        case T_LONG:     nlong++;  gettoken(); continue;   /* 0x0044D8 */
        case T_UNSIGNED: nuns++;   gettoken(); continue;   /* 0x0044DE */

        case T_INT: case T_CHAR: case T_FLOAT:
        case T_DOUBLE: case T_VOID:                        /* 0x0044E4 */
            typecheck(type, &x);
            type = basetype[token - T_INT];
            gettoken();
            continue;

        case T_STRUCT: case T_UNION:                       /* 0x004512 */
            typecheck(type, &x);
            structbody(&type, &x);
            continue;

        case T_ENUM:                                       /* 0x004536 */
            typecheck(type, &x);
            enumbody(&type, &x);
            continue;

        case T_EXTERN: case T_STATIC: case T_REGISTER:
        case T_TYPEDEF: case T_AUTO:                       /* 0x004556 */
            if (class != 0)
                error("multiple classes");
            class = classmap[token - T_EXTERN];
            gettoken();
            continue;

        case T_READONLY: nro++; gettoken(); continue;      /* 0x004586 */
        case T_ALIEN:    nal++; gettoken(); continue;      /* 0x00458E */

        case 0x70:                      /* identifier      0x004596 */
            if (type != 0)
                goto done;
            if ((s = lookup(0)) == 0 || s->s_class != SC_TYPEDEF)
                goto done;
            type  = s->s_type;
            tl    = s->s_tlist;
            x     = s->s_x;
            s->s_flags |= 4;            /* referenced */
            if (type == TY_STRUCT || type == TY_UNION || type == TY_ENUM)
                ((TAG *)x)->t_ref++;                       /* 0x0045EE */
            gettoken();
            continue;

        default:
            goto done;
        }
    }
done:
    if (nshort + nlong > 1 || nro > 1 || nal > 1)          /* 0x0045F4 */
        error("too many adjectives");

    if (nlong) {                                           /* 0x004620 */
        if (type == TY_FLOAT)
            type = TY_DOUBLE;
        else if (type == 0 || type == TY_INT)
            type = TY_LONG;
        else
            error("inappropriate \"long\"");
    }
    if (nshort) {                                          /* 0x004656 */
        if (type == 0 || type == TY_INT)
            type = TY_SHORT;
        else
            error("inappropriate \"short\"");
    }
    if (nuns) {                                            /* 0x004680 */
        if (type > TY_LONG)
            error("inappropriate \"unsigned\"");
        else {
            if (type == 0)
                type = TY_INT;
            type++;                     /* the signed/unsigned pairing */
        }
    }
    if (type == TY_UCHAR || type == TY_USHORT || type == TY_ULONG
     || type == TY_ENUM  || type == TY_ENUMF  || type == TY_VOID
     || nro || nal)
        notkr();            /* "construction not in Kernighan and
                             * Ritchie", gated by variant[0] & 0x20  */

    *pclass = class;                                       /* 0x0046F0 */
    *ptype  = type;
    *ptl    = tl;
    *px     = x;
    *pquals = 0;
    if (nro) *pquals |= 1;              /* readonly */
    if (nal) *pquals |= 2;              /* alien    */
}

/* ================================================================== *
 *  C9.  typecheck - 0x00473A  58 b  [V]
 * ==================================================================
 * "There cannot already be a type here."  Note that it RELEASES the
 * old tag block (0x000E58) before dropping it - so cc0 reference
 * counts tag blocks, and a diagnosed `struct s int x;' does not leak
 * the struct.
 */
void typecheck(short type, long *px)
{
    if (type != 0) {
        error("multiple types");
        tagrelease(type, *px);
        *px = 0;
    }
}

/* ================================================================== *
 *  C10.  declarator - 0x004774  810 b  [V]
 * ==================================================================
 * Parses one declarator, installs its identifier, and returns its
 * derivation chain.  Returns 0 if there was no identifier to install.
 *
 * WHAT SURVIVES AND WHAT DOES NOT, read off here:
 *
 *  - Parenthesised grouping leaves NO trace.  `int (x)' and `int x'
 *    produce the same symbol and the same (empty) chain; `int (*x)()'
 *    and `int (*(x))()' are indistinguishable afterwards.
 *
 *  - `[]' with no bound becomes TL_ARRAY with dim 0, which is a
 *    DIFFERENT thing from the MWC flexible array TL_FLEX; the flexible
 *    kind is produced elsewhere (declcheck), not here.
 *
 *  - A K&R PARAMETER NAME LIST is accepted only at blevel 0 and only
 *    for classes 3, 4 and 5 (the external ones), and only in the
 *    OUTERMOST declarator: the flag is cleared after a parenthesised
 *    group (0x004882).  The names go into the fixed array argtab[30]
 *    at BSS 0x00BDD2 with class 6 and type `int', and the chain gets
 *    one TL_FUNC cell that says nothing about them.  So the parameter
 *    LIST is not part of the type - it is a side table the function
 *    body then consumes.  That is why a call is type-checked one
 *    argument at a time by binop()'s O_TYPEOK and never against a
 *    parameter list.
 *
 *  - The scope an identifier is installed at is chosen HERE, from the
 *    class: classes 6, 19 and 20 go to level 1, classes 4 and 5 to
 *    level 0, everything else to blevel.
 *
 * One artefact worth recording because it looks like a bug and is
 * not: the PTR cell built for `*' is given `class' as its t_dim
 * (0x0047DA pushes $14(a6) into the dim slot).  Nothing ever reads
 * t_dim of a TL_PTR cell, so it is dead - but a reader who assumes
 * t_dim is zero on pointer cells will be surprised by a dump.
 */
int declarator(SYM **psym, TLIST **ptl, TLIST *suffix, short class,
               short space)
{
    SYM   *sym;
    SYM   *a;
    TLIST *tl;
    short  level, dim, argok;

    argok = (blevel == 0 && (class == 4 || class == 5 || class == 3));

    if (token == 0x16) {                /* '*'            0x0047A8 */
        gettoken();
        if (!declarator(psym, ptl, (TLIST *)0, class, space))
            return 0;
        *ptl = tlappendx(*ptl, TL_PTR, class);      /* see the note */
        while (suffix) {                            /* 0x0047F4 */
            *ptl = tlappendx(*ptl, suffix->t_kind, suffix->t_dim);
            suffix = suffix->t_next;
        }
        return 1;
    }
    if (token == 0x6E) {                /* '('            0x004830 */
        gettoken();
        if (!declarator(psym, ptl, (TLIST *)0, class, space))
            return 0;
        expect(0x6F);
        sym   = *psym;
        tl    = *ptl;
        argok = 0;
    } else if (token == 0x70) {         /* identifier     0x0049F6 */
        if (class == 6 || class == 19 || class == 20)
            level = 1;
        else if (class == 4 || class == 5)
            level = 0;
        else
            level = blevel;
        sym = install(space, level);
        tl  = 0;
        gettoken();
    } else {
        error("declarator syntax");                 /* 0x004A5E */
        while (token != -1 && token != 0x3D && token != 0x66)
            skipjunk();
        return 0;
    }

    for (;;) {                                      /* 0x004886 */
        if (token == 0x6E) {            /* '(' */
            gettoken();
            if (argok) {                            /* 0x0048A2 */
                nargs = 0;
                while (token != 0x6F) {
                    if (token != 0x70) {
                        error("argument list has incorrect syntax");
                        break;
                    }
                    if (nargs >= 30)
                        fatalerr("too many arguments");
                    a = install(0, 1);
                    a = dclcheck(a, 6, TY_INT, (TLIST *)0, 0L, 0);
                    argtab[nargs++] = a;
                    gettoken();
                    if (token != 0x3D)  /* ',' */
                        break;
                    gettoken();
                }
                argok = 0;
            }
            expect(0x6F);
            tl = tlappendx(tl, TL_FUNC, 0);
            continue;
        }
        if (token == 0x6C) {            /* '['            0x004970 */
            gettoken();
            dim = 0;
            if (token != 0x6D) {
                treereset();
                dim = arraybound();
            }
            expect(0x6D);
            tl = tlappendx(tl, TL_ARRAY, dim);
            continue;
        }
        break;
    }
    while (suffix) {                                /* 0x0049B2 */
        tl = tlappendx(tl, suffix->t_kind, suffix->t_dim);
        suffix = suffix->t_next;
    }
    *psym = sym;
    *ptl  = tl;
    return 1;
}

/* ================================================================== *
 *  C11.  structbody - 0x004A9E  1446 b  [V]
 * ==================================================================
 * `struct'/`union' has just been seen.  Resolves or defines the tag
 * and hands back the type code and the tag block.
 *
 * THE MEMBER NAME SPACE IS THE INTERESTING PART.  Every struct or
 * union body takes a FRESH name space number out of the counter at
 * DATA 0x00A868 - unless variant[3] & 2 is set, in which case the
 * counter is NOT bumped and every struct in the translation unit
 * shares one member name space.  That is v6/v7 C, where a member name
 * meant the same offset in every structure, and it is a switch on the
 * command line of this 1986 compiler.  The same bit also enables the
 * `union { struct inner; ... }' merge below.  [V] at 0x004AAA and
 * 0x004CF2.
 *
 * Members are installed with class 16 (struct member) or 17 (union
 * member) and that fresh space, so lookup for `.'/`->' is a hash
 * lookup keyed on the aggregate, not a scan of the member array.
 *
 * SIZES ARE COMPUTED IN BITS and rounded at the end: the running
 * offset and the union maximum are bit counts, and the final size is
 * `((bits + 15) / 16) * 2' bytes.  So EVERY struct and union is
 * padded to an even number of bytes, and a struct of three chars is
 * 4.  The 32 767-byte object limit is enforced here as well as in
 * tsize().
 *
 * A definition always INSTALLS A FRESH tag symbol at the current
 * blevel (0x004BE8), even when the lookup a few instructions earlier
 * already found or created one - so `struct s { ... }' at file scope
 * leaves two symbols named `s' in the bucket, the newer in front.
 * Harmless, and worth knowing before reading a symbol dump.
 */
void structbody(short *ptype, long *px)
{
    short  space  = tagserial;                      /* 0x004AA2 */
    short  type, tagclass, membclass;
    SYM   *tagsym = 0;
    SYM   *m, *msym;
    TAG   *tag, *inner;
    short  class, basety, quals, width, i, j, c;
    TLIST *tl, *dtl;
    long   x;
    long   bitoff = 0, maxbits = 0, nb;

    if (!(variant[3] & 2))
        tagserial++;

    type = TY_STRUCT;  tagclass = 13;  membclass = 16;     /* 0x004ABE */
    if (token == T_UNION) {
        type = TY_UNION;  tagclass = 14;  membclass = 17;
    }
    gettoken();
    if (token == 0x70) {                                   /* 0x004AF6 */
        if ((tagsym = lookup(2)) == 0)
            tagsym = install(2, blevel);
        gettoken();
        if (token != 0x6A) {            /* not `{' - a REFERENCE */
            c = tagsym->s_class;
            if (c == 0) {                                  /* 0x004B4E */
                *ptype = type + 1;      /* 13->14, 15->16: incomplete */
                *px    = (long)tagsym;
                return;
            }
            if (c == 13 || c == 14) {                      /* 0x004B6C */
                if (c != tagclass)
                    tagcheck(tagsym);
                *ptype = type;
                *px    = tagsym->s_x;
                ((TAG *)tagsym->s_x)->t_ref++;
                return;
            }
            error("\"%s\" is not a tag", tagsym->s_name);  /* 0x004BC8 */
            *ptype = TY_INT;
            *px    = 0;
            return;
        }
        tagsym = install(2, blevel);                       /* 0x004BE8 */
    }
    expect(0x6A);                       /* `{' */
    tag = (TAG *)xalloc(6);                                /* 0x004C0A */
    tag->t_ref = 1;
    tag->t_n   = 0;

    for (;;) {                          /* one declaration      0x004C32 */
        if (token == -1 || token == 0x6B)       /* `}' */
            break;
        declspecs(&class, &basety, &tl, &x, &quals);
        if (basety == 0) {                                 /* 0x004C68 */
            if (token == 0x70)
                error("\"%s\" is not a typedef name", lexeme);
            else
                error("missing type in structure body");
            while (token != -1 && token != 0x6B && token != 0x66)
                gettoken();
            if (token == 0x66)
                gettoken();
            continue;
        }
        if (quals != 0 || class != 0)                      /* 0x004CD8 */
            error("class not allowed in structure body");

        /*
         * The v6-compatibility merge: inside a UNION, a bare
         * `struct tag;' with no declarator pulls all of the inner
         * struct's members into this union's member array, skipping
         * any already present.  Gated by variant[3] & 2.  0x004CF2
         */
        if ((variant[3] & 2) && type == TY_UNION
            && basety == TY_STRUCT && token == 0x66) {
            notkr();
            gettoken();
            inner = (TAG *)x;
            nb = (long)(unsigned short)inner->t_size * 8;
            if (nb > maxbits)
                maxbits = nb;
            for (i = 0; i < inner->t_n; i++) {             /* 0x004D52 */
                m = inner->t_item[i];
                for (j = tag->t_n - 1; j >= 0; j--)
                    if (tag->t_item[j] == m)
                        break;
                if (j < 0) {
                    tag = addlist(tag, m);
                    if (tagsym)
                        m->s_flags |= 8;
                }
            }
            continue;
        }

        for (;;) {                      /* one member           0x004DD2 */
            if (token == 0x38) {        /* `:' - an unnamed filler field */
                gettoken();
                treereset();
                commastop++;
                width = constexpr();
                commastop--;
                if (width < 0)
                    error("bad filler field width");
                bitoff = bitalign(basety, (TLIST *)0, x, width, bitoff)
                         + width;                          /* 0x004E24 */
                goto sep;
            }
            if (!declarator(&msym, &dtl, tl, membclass, space))
                goto sep;                                  /* 0x004E56 */
            width = 0;
            if (token == 0x38) {        /* `:' - a bit field */
                gettoken();
                treereset();
                commastop++;
                width = constexpr();
                commastop--;
                if (width <= 0)
                    error("bad field width");
            }
            bitoff = bitalign(basety, dtl, x, width, bitoff);
            msym = dclcheck(msym, membclass, basety, dtl, x, quals,
                            width, bitoff);                /* 0x004EEC */
            tag  = addlist(tag, msym);
            if (tagsym)
                msym->s_flags |= 8;
            if (width == 0)
                bitoff += (long)(unsigned short)symsize(msym) * 8;
            else
                bitoff += width;
        sep:
            if (type == TY_UNION) {                        /* 0x004F44 */
                if (bitoff > maxbits)
                    maxbits = bitoff;
                bitoff = 0;
            }
            if (token != 0x3D)          /* `,' */
                break;
            gettoken();
        }
        tagrelease(basety, x);                             /* 0x004F74 */
        expect(0x66);                   /* `;' */
    }
    expect(0x6B);                       /* `}'              0x004F94 */

    if (type == TY_STRUCT)
        maxbits = bitoff;
    maxbits = (maxbits + 16 - 1) >> 4;          /* 16-bit words   */
    maxbits = (maxbits << 4) >> 3;              /* -> bytes       */
    if (maxbits > 0x7FFFL) {
        error("size of %s too large",
              type == TY_STRUCT ? "struct" : "union");
        maxbits = 0;
    }
    tag->t_size = (short)maxbits;                          /* 0x004FFE */
    if (tagsym)
        tagsym = dclcheck(tagsym, tagclass, 0, (TLIST *)0, (long)tag, 0);
    *ptype = type;
    *px    = (long)tag;
}

/* ================================================================== *
 *  C12.  enumbody - 0x005044  584 b  [V]
 * ==================================================================
 * Two things here are worth more than the parse.
 *
 * (1) AN ENUM'S UNDERLYING TYPE IS CHOSEN FROM THE VALUES, and the
 *     choice is `unsigned char' when the largest enumerator is <= 255
 *     and `int' otherwise (0x00523C).  Only the MAXIMUM is tracked,
 *     so a NEGATIVE enumerator with a small maximum selects
 *     `unsigned char': `enum e { A = -1 };' gives t_size = TY_UCHAR,
 *     and etype() then reports code 2 for every expression of that
 *     type.  That is a real defect, read instruction by instruction,
 *     and it is visible from the outside as an enum variable that
 *     compares unsigned and occupies one byte.
 *
 * (2) ENUM CONSTANTS ARE INSTALLED AT LEVEL 0 (install(0,0) at
 *     0x00518E) whatever block they are declared in, so an enum
 *     defined inside a function leaks its constants to file scope and
 *     they never go out of scope.  The TAG, by contrast, is installed
 *     at blevel.
 */
void enumbody(short *ptype, long *px)
{
    SYM  *tagsym = 0;
    SYM  *ec;
    TAG  *tag;
    short val = 0, maxval = 0, c;

    gettoken();
    if (token == 0x70) {                                   /* 0x005054 */
        tagsym = lookup(2);
        gettoken();
        if (token != 0x6A) {            /* not `{' - a reference */
            if (tagsym == 0)
                tagsym = install(2, blevel);
            c = tagsym->s_class;
            if (c == 0) {                                  /* 0x0050A2 */
                *ptype = TY_ENUMF;
                *px    = (long)tagsym;
                return;
            }
            if (c == SC_ENUMTAG) {                         /* 0x0050BA */
                *ptype = TY_ENUM;
                *px    = tagsym->s_x;
                ((TAG *)tagsym->s_x)->t_ref++;
                return;
            }
            error("\"%s\" is not an \"enum\" tag", tagsym->s_name);
            *ptype = TY_INT;
            *px    = 0;
            return;
        }
        tagsym = install(2, blevel);                       /* 0x005100 */
    }
    expect(0x6A);
    tag = (TAG *)xalloc(6);                                /* 0x005120 */
    tag->t_ref = 1;
    tag->t_n   = 0;
    val = maxval = 0;

    for (;;) {                                             /* 0x005148 */
        if (token == -1 || token == 0x6B) {
            error("unexpected end of enumeration list");
            break;
        }
        if (token != 0x70) {
            error("error in enumeration list syntax");
            skipjunk();
            continue;
        }
        ec = install(0, 0);             /* space 0, LEVEL 0 */
        gettoken();
        if (token == O_ASSIGN) {        /* `='              0x0051A2 */
            gettoken();
            treereset();
            commastop++;
            val = constexpr();
            commastop--;
        }
        if (val > maxval)
            maxval = val;
        tag = addlist(tag, ec);
        ec  = dclcheck(ec, SC_ECONST, 0, (TLIST *)0, 0L, 0, val);
        val++;
        if (token == 0x6B)              /* `}' */
            break;
        expect(0x3D);                   /* `,' */
    }
    if (token == 0x6B)
        gettoken();
    tag->t_size = (maxval > 0xFF) ? TY_INT : TY_UCHAR;     /* 0x00523C */
    if (tagsym)
        tagsym = dclcheck(tagsym, SC_ENUMTAG, 0, (TLIST *)0,
                          (long)tag, 0);
    *ptype = TY_ENUM;
    *px    = (long)tag;
}

/* ================================================================== *
 *  C13.  tlappendx - 0x00528C  72 b  [V]
 *  C14.  tlfree    - 0x0052D4  46 b  [V]
 *  C15.  tlcopy    - 0x005302  70 b  [V]
 *  C16.  addlist   - 0x005348  146 b [V]
 * ================================================================== */

/* the heap-allocating twin of tlappend(); see the note in C3 */
TLIST *tlappendx(TLIST *head, short kind, short dim)
{
    TLIST *t = (TLIST *)xalloc(sizeof(TLIST));
    TLIST *p;

    t->t_next = 0;
    t->t_kind = kind;
    t->t_dim  = dim;
    if ((p = head) == 0)
        return t;
    while (p->t_next)
        p = p->t_next;
    p->t_next = t;
    return head;
}

/* tlfree - free a heap chain, tail first (0x0052E6 recurses, then
 * frees, so a chain is released from the inside out).  0x007F62 is
 * free(); see correction (c). */
void tlfree(TLIST *tl)
{
    if (tl) {
        tlfree(tl->t_next);
        free((char *)tl);
    }
}

/* tlcopy - deep copy of a heap chain.  Its existence is the proof
 * that chains are never shared: a typedef's chain is copied into
 * every declaration that uses it. */
TLIST *tlcopy(TLIST *tl)
{
    TLIST *t;

    if (tl == 0)
        return (TLIST *)0;
    t = (TLIST *)xalloc(sizeof(TLIST));
    t->t_next = tlcopy(tl->t_next);
    t->t_kind = tl->t_kind;
    t->t_dim  = tl->t_dim;
    return t;
}

/*
 * addlist - append one member to a tag block, growing it 16 slots at
 * a time and returning the (possibly moved) block.  The reallocation
 * test is `t_n % 16 == 0' (divs.w #$10 then swap, 0x00535C), the new
 * size is `(t_n + 16) * 4 + 6', and t_ref and t_size are carried over
 * while t_n is rewritten - which is how the 6-byte header was
 * identified.  The old block is free()d, so a TAG * must never be
 * cached across a member declaration.
 */
TAG *addlist(TAG *t, SYM *m)
{
    TAG  *old;
    short n = t->t_n;
    short i;

    if (n % 16 == 0) {                                     /* 0x00535C */
        old = t;
        t = (TAG *)xalloc(((n + 16) << 2) + 6);
        t->t_ref  = old->t_ref;
        t->t_size = old->t_size;
        t->t_n    = n;
        for (i = n - 1; i >= 0; i--)
            t->t_item[i] = old->t_item[i];
        free((char *)old);
        n = t->t_n;
    }
    t->t_item[n] = m;                                      /* 0x0053BA */
    t->t_n++;
    return t;
}

/* ================================================================== *
 *  C17.  arraybound - 0x0053DA  136 b  [V]
 * ==================================================================
 * Parses `[' ... and returns the dimension as a WORD.
 *
 * Two exact rules, both read:
 *  - the negativity check is applied only when etype() of the
 *    constant is 1, 3, 5 or 8 - char, short, int, long, i.e. the
 *    SIGNED types.  For an unsigned constant it is skipped, so
 *    `char a[(unsigned)-1]' passes and yields 65535.
 *  - the upper limit is 0xFFFF, not 0x7FFF: t_dim is treated as an
 *    unsigned 16-bit count.  The 32 767 BYTE limit is separate and
 *    lives in tsize().
 */
short arraybound(void)
{
    NODE *e;
    long  v;
    short t;

    e = exprline();                                        /* 0x0053E2 */
    if (e->e_op == N_ICON)
        v = (long)*(short *)&e->e_left;
    else if (e->e_op == N_LCON)
        v = *(long *)&e->e_left;
    else {
        error("array bound must be a constant");
        return 0;
    }
    t = etype(e);                                          /* 0x0053FA */
    if (t == TY_CHAR || t == TY_SHORT || t == TY_INT || t == TY_LONG)
        if (v < 0) {
            error("array bound must be positive");
            return 0;
        }
    if (v > 0xFFFFL) {
        error("array bound too large");
        return 0;
    }
    return (short)v;
}

/* ================================================================== *
 *  C18.  tagcheck - 0x005462  64 b  [V]
 * ================================================================== */
void tagcheck(SYM *s)
{
    error("\"%s\" is a %s tag", s->s_name,
          s->s_class == 14 ? "union" : "structure");
}

/* ================================================================== *
 *  C19.  initialiser - 0x0054A2  668 b  [V]
 * ==================================================================
 * The scalar / array initialiser.  It walks one array LAYER, calling
 * itself for an inner row and structinit() for an aggregate element.
 *
 * `open' means "the bound is not fixed" - the caller is initialising
 * a `[]' array - and it does two things: it suppresses "array row has
 * 0 length" and "too many initializers", and it lets the element loop
 * keep going past nelem.  When more elements were supplied than the
 * declared count, the array's t_dim is REWRITTEN to the count
 * (0x00572E).  That is how `int a[] = {1,2,3}' gets its bound, and it
 * is a mutation of a chain cell after the symbol already exists.
 *
 * Data emission, exactly as read:
 *  - a braced `{' is consumed only when this level is not an
 *    unbraced aggregate: `if (token=='{' && (tl != 0 ||
 *    !isaggregate(type)))'.  So a struct's brace belongs to
 *    structinit(), not to this function.
 *  - a string literal initialising a char array is expanded HERE,
 *    character by character, into one initstore() per character plus
 *    one for the NUL - it does NOT go through strnode(), so a string
 *    initialiser and a string expression take completely different
 *    paths and the initialiser form never allocates a label.  The
 *    guard is `type < 5', i.e. char, uchar, short, ushort.
 *  - the tail of a short initialiser is zero filled with ONE record:
 *    tag 6 with a word byte count, and only for classes 2, 3 and 4 -
 *    the statically allocated ones.  An `auto' aggregate gets no
 *    fill, so MWC does not zero the rest of a partly initialised
 *    local.
 */
void initialiser(SYM *s, TLIST *tl, short offset, short open)
{
    short  type = s->s_type;
    TLIST *inner;
    short  total, esize, nelem = 0, n = 0, brace = 0, c;
    NODE  *e;

    total = symsizetl(s, tl);                               /* 0x0054BE */
    inner = tl;
    if (tl != 0 && tl->t_kind == TL_ARRAY) {
        inner = tl->t_next;
        if (total == 0 && !open)
            error("array row has 0 length");
    } else
        open = 0;

    esize = symsizetl(s, inner);                            /* 0x005508 */
    if (esize)
        nelem = (short)((unsigned short)total / (unsigned short)esize);

    if (token == 0x6A                   /* `{'              0x005530 */
        && (tl != 0 || !isaggregate(type))) {
        brace = 1;
        gettoken();
    }
    n = 0;
    for (;;) {                                             /* 0x00555A */
        if (token == 0x6B)              /* `}' */
            break;
        if (inner == 0 && isaggregate(type)) {             /* 0x005566 */
            structinit(s, offset);
        } else if (inner != 0 && inner->t_kind == TL_ARRAY) {
            initialiser(s, inner, offset, 0);              /* 0x0055AC */
        } else if (token == 0x73 && type < TY_INT && inner == 0) {
            /* a string literal into a char-sized array   0x0055BA */
            while ((c = escapechar('"')) >= 0) {
                treereset();
                initstore(mkicon(c), offset, s, inner);
                n++;
                offset++;
            }
            treereset();
            initstore(mkicon(0), offset, s, inner);        /* the NUL */
            n++;
            gettoken();
            break;                      /* 0x005646 -> the tail */
        } else {
            treereset();                                   /* 0x005648 */
            commastop++;
            e = exprline();
            commastop--;
            initstore(e, offset, s, inner);
        }
        n++;                                               /* 0x00567C */
        offset += esize;
        if (token != 0x3D)              /* `,' */
            break;
        if (n >= nelem && !open)
            break;
        trailcomma();                        /* 0x00593C */
    }
    if (brace)                                             /* 0x0056AC */
        expect(0x6B);
    if (n < nelem) {                                       /* 0x0056BE */
        c = s->s_class;
        if (c == 2 || c == 3 || c == 4) {
            putbyte(6);                 /* zero-fill record */
            putword((short)((nelem - n) * esize));
        }
    }
    if (n > nelem) {                                       /* 0x00570C */
        if (!open)
            error("too many initializers");
        if (tl)
            tl->t_dim = n;              /* the `[]' bound, decided here */
    }
}

/* ================================================================== *
 *  C20.  structinit - 0x00573E  510 b  [V]
 * ==================================================================
 * The aggregate initialiser.  Its mechanism is worth spelling out
 * because it explains something visible in the record stream: it
 * builds a SYNTHETIC SYM in its own frame (at -0x26), copying the
 * enclosing object's storage class and each member's type triple into
 * it in turn, and calls initialiser() on that.  So every element of a
 * struct initialiser is initialised as if it were a standalone object
 * of the enclosing object's class - which is why the class test for
 * zero filling is the same in both functions.
 *
 * PADDING BETWEEN MEMBERS IS EMITTED EXPLICITLY.  Before each
 * element, if the member's byte offset is ahead of what has been
 * written, a tag-6 record covers the hole (0x00586C); after the last
 * element, a tag-6 record covers the tail up to t_size (0x00591C).
 * Both are skipped for a dynamic object (isdynamic(), 0x005962 -
 * classes 1 auto, 19 argument, 12 register), because there the
 * initialiser becomes an O_INIT expression instead of segment data.
 *
 * Unions cannot be initialised at all ("cannot initialize unions"),
 * and neither can bit fields ("cannot initialize fields", tested on
 * SYM+0x12 - independent evidence that that byte is the bit-field
 * width; another read of declcheck named it s_fwidth, and the two
 * agree).
 *
 * One dead local: s->s_value is copied into the frame at 0x0057AA and
 * never read.  Recorded because it looks like a missing feature.
 */
void structinit(SYM *s, short offset)
{
    SYM   memb;                         /* the synthetic member symbol */
    TAG  *tag;
    SYM  *m;
    short class   = s->s_class;
    short type    = s->s_type;
    short brace = 0, done = 0, i = 0;
    short mo = 0, written = 0, pad;

    if (type == TY_UNION || type == TY_UNIONF)             /* 0x005762 */
        error("cannot initialize unions");
    if (type == TY_STRUCTF || type == TY_UNIONF)
        return;

    tag = (TAG *)s->s_x;
    memb.s_class = (char)class;
    if (token == 0x6A) {                /* `{' */
        brace = 1;
        gettoken();
    }
    for (;;) {                                             /* 0x0057D6 */
        if (token == 0x6B)              /* `}' */
            break;
        if (i >= tag->t_n) {                               /* 0x0057E2 */
            if (!done) {
                error("too many structure initializers");
                done = 1;
            }
            memb.s_type  = TY_INT;
            memb.s_tlist = 0;
            memb.s_x     = 0;
            mo = 0;
        } else {
            m = tag->t_item[i++];                          /* 0x005814 */
            memb.s_type  = m->s_type;
            memb.s_tlist = m->s_tlist;
            memb.s_x     = m->s_x;
            mo           = m->s_value;  /* the member's BYTE offset */
            if (m->s_fwidth != 0)
                error("cannot initialize fields");
            if (!isdynamic(&memb) && written != mo) {      /* 0x00585E */
                putbyte(6);
                putword(mo - written);
                written = mo;
            }
        }
        initialiser(&memb, memb.s_tlist, offset + mo, 0);  /* 0x0058A4 */
        written += symsize(&memb);
        if (token != 0x3D)              /* `,' */
            break;
        if (i >= tag->t_n && !brace)
            break;
        trailcomma();
    }
    if (brace)
        expect(0x6B);
    if (type == TY_STRUCT                                  /* 0x0058F0 */
        && (class == 4 || class == 2 || class == 3)) {
        pad = tag->t_size - written;
        if (pad > 0) {
            putbyte(6);
            putword(pad);
        }
    }
}

/*
 * ## What is not reconstructed, 0x002E60 - 0x00593B
 *
 * Nothing.  Every one of the 40 funcmap functions in this range now
 * has a body: 18 were transcribed by the first pass and the other 22
 * are C1..C20 + C7a above (0x00528C/0x0052D4/0x005302/0x005348 are
 * C13..C16; strnode and putstrchunk share C4; constexpr, which the
 * first pass described but did not transcribe, is C7a).  There are no
 * pointer-reached routines here (see
 * the banner at the head of this block for how that was established),
 * so the range is complete for the configuration that was built.
 *
 * Bodies OUTSIDE this range that the code above calls and that are
 * still [I]: 0x000E58 tagrelease, 0x001CD0 declcheck, 0x0022DA
 * isaggregate (read: `13 <= t <= 16'), 0x002382 endsinfunc (read:
 * "is the LAST chain cell TL_FUNC"), 0x00252E exprline (read: writes
 * record tag 13 + the line word, parses expr(0), wraps in O_TYPEOK),
 * 0x0024E4 newlabel, 0x00250A notkr (read: warns under
 * variant[0] & 0x20), 0x005962 isdynamic (read: class 1, 19 or 12),
 * 0x005998 initstore, 0x00601A skipjunk, 0x006042 escapechar,
 * 0x006B52 symsize, 0x006C02 symsizetl (both read: tsize() of a
 * symbol's triple, with the class-5 size guess), 0x007A8E setseg
 * (read: sets 0x00BA46 and emits tag 23 + a segment byte when it
 * changes), 0x0079F0 putdouble.
 */

/* ================================================================== *
 *  PART P1 - TEXT 0x000110 .. 0x002E5F
 *
 *  Sixty-four funcmap functions, transcribed in address order.  The
 *  section numbers P1-1 .. P1-9 are local to this part so they cannot
 *  collide with the C<n> numbering used elsewhere in this file.
 *
 *  Scope note: a scan of DATA for longs that fall in TEXT found NO
 *  pointer-reached routine anywhere in CC0.PRG - every TEXT address in
 *  DATA belongs to one of the jump/search tables already catalogued in
 *  cc0-tables.md, and the only `move.l #<text addr>' sites in the whole
 *  binary are libc's stdio get/put vectors (0x00855A ff.).  So for cc0
 *  "funcmap targets" and "functions" coincide, and the caveat in
 *  BRIEF.md does not bite here.  In particular there is NO `casecmp'
 *  at 0x0005F4: that address is in the middle of an instruction inside
 *  fixtree(), cc0 never calls qsort, and cc0 has no switch-table
 *  sorter at all (the switch table is written by the statement parser
 *  at 0x00786C).
 *
 *  Where that claim came from, so nobody re-imports it: `casecmp' at
 *  0x0005F4 is real, but it is CC1's - see CC1/cc1.c, where it is [V]
 *  and is passed to qsort at CC1 0x000580.  The two binaries happen to
 *  put different functions at the same address, and a CC1 landmark was
 *  carried into a CC0 worklist.  When a landmark does not check out,
 *  confirm which binary it belongs to before concluding it is wrong.
 * ================================================================== */

/* ------------------------------------------------------------------ *
 *  P1-0.  New global and BSS identifications made in this part
 * ------------------------------------------------------------------ */

/*
 * The frame/register accounting block, four consecutive BSS words.  [V]
 * All four are cleared together by initautos() (0x000118) and they are
 * the whole of cc0's storage-allocation state.
 */
short   framesize;          /* 0x00BCF6  running frame offset, NEGATIVE and
                             *           decreasing; autos live at
                             *           framesize(a6)                      */
short   regmask;            /* 0x00BCF8  68000 register mask, bit k = reg k,
                             *           bits 0..7 d0..d7, 8..15 a0..a7     */
short   maxframe;           /* 0x00BCFA  last frame size written in a tag-10
                             *           record                             */
short   maxregs;            /* 0x00BCFC  last register mask written          */

struct lsave {              /* [V] xalloc(8) in savelocals(), 0x000160       */
    struct lsave *l_next;   /* +0x00 */
    short         l_frame;  /* +0x04 */
    short         l_regs;   /* +0x06 */
};
struct lsave *lsaves;       /* 0x00BCF2  the block-nesting save stack        */

/* 0x00BDD0 / 0x00BDD2 are `nargs' and `argtab[30]', and 0x00BDCC is
 * `commastop' - all three are declared in the C-part above and are used
 * here under those names.  Independently reached and agreed on. */
short   stmtdepth;          /* 0x00BDCE  [V] the same shape as commastop,
                             *           bumped only around 0x006F72 in the
                             *           statement parser                    */
short   iconval;            /* 0x00BE4E  [V] value of an int/char literal;
                             *           written by the lexer at 0x005C7C
                             *           (character constant) and 0x0063BE   */
/* lconval  0x00BE50  value of a LONG literal (written at 0x006348)  - the
 * existing global block above calls 0x00BE50 "value of an integer literal";
 * refine that: the int/char value is the separate word at 0x00BE4E.        */
SYM    *curfunc;            /* 0x00BF66  the function being compiled         */
short   retlabel;           /* 0x00BF6A  label number of the epilogue        */
short   labelno;            /* 0x00D2FA  [V] label counter; ++ at 0x007A7A,
                             *           cleared by main() - that is the
                             *           0x00D2FA the first pass could not
                             *           identify                            */
short   dbgfileflag;        /* DATA 0x00AB58, initialised to -1 [V]          */
short   dbgline;            /* DATA 0x00AB5A                                 */

/*
 * SYM.s_flags bits, all read instruction by instruction:
 *      0x01  readonly     - from the declaration's adjective word
 *      0x02  alien        - ditto; also forces s_seg = 8
 *      0x04  referenced   - set by symnode(), findmember() and dbgbody()
 *      0x08  member of a named struct/union (set in structbody at
 *            0x004DC6 / 0x004F18; read only by memberwarn())
 *      0x20  a debug record has already been emitted for this symbol
 *            (dbgflush(), 0x0018E6)
 * The low two bits are literally OR-ed in from declspecs' adjective word
 * (declcheck, 0x0020CA), which is why they line up.
 */

/*
 * Storage classes, now complete.  [V] except where noted; every one of
 * these is pinned by at least two independent sites (a jump-table arm, a
 * predicate at 0x0022A6/0x0022F8/0x002326/0x00235A, or classmap[] at
 * DATA 0x00AB74).
 *
 *   1  auto                  9  label, referenced but not yet defined
 *   2  static (block scope) 10  keyword
 *   3  extern declaration   11  typedef
 *   4  external definition  12  register variable
 *   5  function declared,   13  struct tag
 *      no storage here      14  union tag
 *   6  parameter name, not  15  enum tag
 *      yet typed            16  struct member
 *   7  implicitly declared  17  union member / bit field
 *      function             18  enum constant
 *   8  label, defined       19  parameter passed on the stack
 *                           20  parameter declared `register'
 *
 * Class 4 is the only one putsymlabel() emits as a tag-4 (.globl) record;
 * everything else is a tag-5 static label.
 */

/*
 * The tag block (SYM.s_x / NODE.e_x of a COMPLETE aggregate) is the
 * `TAG' typedef declared in the C-part above; reached independently here
 * from its READERS - declcheck bumps `t_ref' (0x00218E), tsize and
 * dbgdim take `t_size' (+4), findmember and dbgbody walk `t_n' (+2) and
 * `t_item[]' (+6).  Both readings agree field for field.
 */

/* For an INCOMPLETE aggregate (type 14/16/18) s_x/e_x points at the tag
 * SYMBOL instead, and fixupincomplete() (0x002210) swings every such
 * symbol over to the block when the body is finally seen. */

/* ---- forward declarations for this part --------------------------- */
void   initautos(void);
void   savelocals(void);
void   restlocals(void);
void   allocauto(SYM *s);
short  allocreg(SYM *s);
void   argsonstack(void);
void   argsinregs(void);
void   regargcopy(SYM *s, short stkoff);
void   putautos(void);
void   puteven(void);
int    isfuncdecl(SYM *s);
void   putsymlabel(SYM *s);
void   popscope(void);
void   notused(SYM *s);
SYM   *findmember(NODE *e);
SYM   *findtag(TAG *t);
SYM   *implicit(int space);
SYM   *globalize(SYM *s);
void   bytecopy(char *dst, char *src, int n);
void   dbgfile(char *name);
void   dbgstmt(short tok, short line);
void   dbglabel(SYM *s);
void   dbgsym(SYM *s);
void   dbgargs(void);
void   dbglocal(SYM *s);
void   dbgflush(void);
SYM   *tagsymof(SYM *s);
void   dbgsym1(SYM *s);
void   dbgbody(SYM *s);
void   icerror2(int line);
short  dbgdim(short type, TAG *t, TLIST *tl);
void   fixupincomplete(SYM *tagsym);
void   freetag(TAG *t);
int    isextclass(short c);
int    istagclass(short c);
int    isdbgclass(short c);
int    ismember(short c);
void   putlab(short lab);
void   putjump(short lab);
void   memberwarn(NODE *e, SYM *m);
void   putname(char *s);
int    peekch(int c);
void   localdecls();            /* 0x006964, transcribed in section R4 */
extern char classmapb[22];  /* DATA 0x00AB74 - see cc0-tables.md 20.3 */
extern char tlmapb[4];      /* DATA 0x00AB70 - see cc0-tables.md 20.2 */
extern char typemapb[20];   /* DATA 0x00AB5C - see cc0-tables.md 20.1 */
short  nextlabel(void);     /* 0x007A7A */
void   putstring(char *s);
void   icerror2(int line);

/* ================================================================== *
 *  P1-1.  Frame and register allocation      0x000110 .. 0x0004F1
 * ================================================================== */

/* nullinit - 0x000110 [V].  link a6,#0 / unlk / rts.  Genuinely empty and
 * genuinely called, once, from main().  A hook compiled out. */
void nullinit(void)
{
}

/*
 * initautos - 0x000118 [V]
 *
 * Called once per function, from funcbody() at 0x000D04, BEFORE the
 * parameters are laid out.  Resets the frame accounting and emits the
 * first tag-10 (autos) record, which therefore always says 0/0.
 */
void initautos(void)
{
    framesize = 0;
    regmask   = 0;
    maxframe  = 0;
    maxregs   = 0;
    putbyte(10);
    putword(maxframe);
    putword(maxregs);
}

/*
 * savelocals - 0x000160 [V], restlocals - 0x00019C [V]
 *
 * Block entry and exit, called from the statement parser (0x006EAC and
 * 0x006F0A).  The pair is what makes register allocation BLOCK SCOPED:
 * restlocals puts the mask back, so two sibling blocks get the same
 * physical registers.  `restlocals' is cc0's own name for the second one,
 * taken from its fatal diagnostic.
 */
void savelocals(void)
{
    struct lsave *p = (struct lsave *)xalloc(8);

    p->l_next  = lsaves;
    p->l_frame = framesize;
    p->l_regs  = regmask;
    lsaves = p;
}

void restlocals(void)
{
    struct lsave *p = lsaves;

    if (p == 0)
        fatalerr("restlocals");             /* 0x007B9E, exit(2) */
    lsaves    = p->l_next;
    framesize = p->l_frame;
    regmask   = p->l_regs;
    free(p);                                /* 0x007F62 */
    putautos();
}

/*
 * allocauto - 0x0001EC [V]
 *
 * Give one local variable its storage.  A `register' request that cannot
 * be met silently becomes an auto; `-VU' (variant[0] & 2) turns that into
 * a Strict warning.
 *
 * The frame grows DOWNWARD from 0 and is rounded down to even, so every
 * auto is even-aligned; the "not addressible" test is `framesize >= 0',
 * i.e. it fires only when the running offset has wrapped past -32768.
 */
void allocauto(SYM *s)
{
    short class = s->s_class;
    short r;

    if (class == 12) {                              /* SC_REGISTER */
        if ((r = allocreg(s)) >= 0) {
            s->s_value = r;
            return;
        }
        s->s_class = 1;                             /* demote to auto */
        if (variant[0] & 2)
            strictwarn("identifier \"%s\" not bound to register", s->s_name);
    }
    if (class == 1 || class == 12) {
        framesize -= tsize1((NODE *)s);             /* 0x006B52 */
        if (framesize & 1)
            framesize--;
        if (framesize >= 0)
            error("auto \"%s\" is not addressible", s->s_name);
        s->s_value = framesize;
    }
}

/*
 * allocreg - 0x00029A [V]  ***the register allocator, in full***
 *
 * Returns cc0's register NUMBER, or -1.  The numbering is cc3's
 * `regname[]' index: 0..7 are a7..a0 and 8..15 are d7..d0, so
 *      2 3 4       = a5 a4 a3        (pointers)
 *      8 9 10 11 12 = d7 d6 d5 d4 d3 (scalars)
 * and the mask bit is the ordinary 68000 movem bit (a5 = 0x2000,
 * d7 = 0x0080), walked with `asr.w #1'.  That is the same pool the
 * prologue-reading rule in ../GUIDE.md was inferred from, here stated by
 * the compiler itself.
 *
 * Three facts fall out that were not previously stated anywhere:
 *
 *  - a `register' declaration is granted ONLY to a plain scalar of type
 *    1..9 (char..unsigned long) or to a POINTER.  `register float',
 *    `register double', `register struct', a register array and a
 *    register function are all refused here and become autos.  The test
 *    is `s_type > 9 -> -1' at 0x0002C2 and `tlist->t_kind != 0 -> -1'
 *    at 0x0002AE.
 *  - allocation is FIRST FIT over the live mask, not a running counter.
 *    Combined with savelocals/restlocals, a register freed at the end of
 *    one block is handed to the next block.
 *  - the pools are searched d7-first and a5-first, which is exactly the
 *    order `scripts/prologue.py' reads back out of a movem mask.
 */
short allocreg(SYM *s)
{
    short bit, num, last;
    TLIST *tl = s->s_tlist;

    if (tl != 0) {
        if (tl->t_kind != TL_PTR)
            return -1;
        bit = 0x2000;  num = 2;  last = 4;          /* a5, a4, a3 */
    } else {
        if (s->s_type > TY_ULONG)
            return -1;
        bit = 0x0080;  num = 8;  last = 12;         /* d7 .. d3   */
    }
    while (regmask & bit) {
        if (last < ++num)
            return -1;
        bit >>= 1;
    }
    regmask |= bit;
    return num;
}

/*
 * argsonstack - 0x0002FC [V]
 *
 * Lay out every declared parameter at a positive offset from a6, starting
 * at 8 (old a6, return address, then the arguments) and rounding each up
 * to even.  A parameter that was not declared `register' is retagged
 * class 19 here; class 20 (register parameter) is left alone for
 * argsinregs() to deal with.
 */
void argsonstack(void)
{
    short off = 8;
    short i;
    SYM *s;

    for (i = 0; i < nargs; i++) {
        s = argtab[i];
        if (s->s_class != 20)
            s->s_class = 19;
        s->s_value = off;
        off += tsize1((NODE *)s);
        if (off & 1)
            off++;
    }
}

/*
 * argsinregs - 0x000358 [V]
 *
 * Then, for each parameter that asked for a register and got one, change
 * its class to 12 and EMIT AN ASSIGNMENT `reg = arg' as an ordinary
 * effect expression.  So MWC's register parameters are not a calling
 * convention at all: every argument arrives on the stack, and a register
 * parameter is a stack argument copied into a register by a synthesised
 * statement at the top of the function body.  cc1 and cc2 see nothing
 * special.
 */
void argsinregs(void)
{
    short i, r, stkoff;
    SYM *s;

    for (i = 0; i < nargs; i++) {
        s = argtab[i];
        if (s->s_class != 20)
            continue;
        if ((r = allocreg(s)) < 0) {
            s->s_class = 19;                        /* stays on the stack */
            if (variant[0] & 2)
                strictwarn("identifier \"%s\" not bound to register",
                           s->s_name);
            continue;
        }
        stkoff = s->s_value;
        s->s_class = 12;
        s->s_value = r;
        regargcopy(s, stkoff);
    }
}

/*
 * regargcopy - 0x0003E2 [V]
 *
 * Build `<N_REG r> = <N_ARG stkoff>' and write it as a tag-15 (effect
 * expression) record.  Note that only e_type and e_tlist are copied onto
 * the two leaves - e_x is left zero, so a struct parameter in a register
 * could not be built here, which is consistent with allocreg refusing
 * aggregates.
 *
 * This is also the [V] proof of node kind 9: it is N_ARG and its e_left
 * word is the argument's FRAME OFFSET, not an index.
 */
void regargcopy(SYM *s, short stkoff)
{
    NODE *l, *r, *e;

    treereset();                                    /* 0x004016 */
    l = (NODE *)talloc(sizeof(NODE));
    l->e_op    = N_REG;
    l->e_type  = s->s_type;
    l->e_tlist = s->s_tlist;
    *(short *)&l->e_left = s->s_value;              /* register number */

    r = (NODE *)talloc(sizeof(NODE));
    r->e_op    = N_ARG;
    r->e_type  = s->s_type;
    r->e_tlist = s->s_tlist;
    *(short *)&r->e_left = stkoff;

    e = binop(O_ASSIGN, l, r);
    putautos();
    outrecord(15, 0, e);
}

/*
 * putautos - 0x00048E [V]
 *
 * Emit a tag-10 record, but only when something changed.  Two things are
 * worth recording:
 *
 *  - cc0 emits MANY autos records per function - one after every
 *    declaration that grows the frame or takes a register, and one at
 *    every block exit.  cc3's format note calls tag 10 "the autos
 *    record" as if there were one; there is one per change.
 *  - the record carries -framesize.  cc0 keeps the frame offset negative
 *    (autos are at negative displacements off a6) and negates it on the
 *    way out, which is why cc3 prints a positive byte count.
 */
void putautos(void)
{
    if (framesize == maxframe && regmask == maxregs)
        return;
    maxframe = framesize;
    maxregs  = regmask;
    putbyte(10);
    putword(-framesize);
    putword(regmask);
}

/*
 * bitalign (alignfield) - 0x0004F2 [V]
 *
 * Structure member and bit-field placement.  `bitoff' is a BIT offset,
 * and the function returns the aligned bit offset at which the member
 * starts.  (It also stores the result back into its own parameter slot,
 * which is dead - the caller uses the return value.)
 *
 * The whole alignment rule of this compiler is here, and it is short:
 *      base type of size 1  ->  byte alignment
 *      everything else      ->  16-bit alignment
 * plus a pointer member is forced to size 4 for the purpose (0x0005A8).
 *
 * For a bit field the rules are: no derivation list ("non scalar field"),
 * the base type must be at most 2 bytes ("bad base type for field" when
 * 8*size > 16), the width must fit the base type ("field too wide"), and
 * the field is packed into the current byte/word if it still fits.
 */
long bitalign(short type, TLIST *tl, long x, short width, long bitoff)
{
    short size = sizetab[type];
    short bits;

    if (width != 0) {
        if (tl != 0)
            error("non scalar field");
        bits = size * 8;
        if (bits > 16)
            error("bad base type for field");
        if (bits < width)
            error("field too wide");
        if (size == 1) {
            if (bits >= (bitoff & 7) + width)
                return bitoff;                      /* fits in this byte */
            bitoff = (bitoff + 7) & ~7L;
            return bitoff;
        }
        if (bits >= (bitoff & 15) + width)
            return bitoff;                          /* fits in this word */
    } else {
        if (tl != 0 && tl->t_kind == TL_PTR)
            size = 4;
        if (size == 1) {
            bitoff = (bitoff + 7) & ~7L;
            return bitoff;
        }
    }
    bitoff = (bitoff + 15) & ~15L;
    return bitoff;
}

/* ================================================================== *
 *  P1-2.  fixtree                            0x0005D0 .. 0x000711
 * ================================================================== */

/*
 * fixtree - 0x0005D0 [V] - transcribed in full.
 *
 * CORRECTION to the description already in this file: the SECOND argument
 * is the RECORD TAG the tree is being written under, and the third is the
 * parent's opcode.  The third argument is passed at all three call sites
 * and is NEVER READ (checked: no reference to 0x000E(a6) anywhere in
 * 0x0005D0..0x000711).  outrecord()'s call was written `fixtree(e, -1,
 * tag)' above and has been corrected in place.
 *
 * WHAT IT REWRITES, exactly:
 *
 *  (a) Conversion -> multiply.  A `Conversion' (0x42) whose OWN type has
 *      a derivation list and whose child's has not becomes O_MUL with
 *      e_type = TY_ULONG, e_tlist = NULL.  The node's e_right already
 *      holds mkicon(eltsize) from binop(), so flipping the opcode turns
 *      "convert this integer to a pointer, scale factor n" into
 *      "child * n".  A char or unsigned char child first gets its own
 *      `Conversion int' (0x000612).
 *
 *      *** and it is suppressed when tag == 14 ***, i.e. at the top of a
 *      `return' expression, and only at the top (the recursion passes 15
 *      downward, 0x0006B2).  That test exists because the statement
 *      parser builds the return-value coercion itself, at 0x0075F6: if
 *      cvtok() says the representation differs it wraps the value in a
 *      Conversion carrying the FUNCTION'S return type and NO scale
 *      constant.  For a function returning a pointer that node is
 *      indistinguishable from a pointer-arithmetic Conversion, and
 *      without the guard fixtree would turn `return p;' into a multiply
 *      by a null pointer.  Tag 14 is emitted at exactly one site in the
 *      whole binary (0x007630), so the guard is exactly as narrow as it
 *      needs to be.
 *
 *  (b) Conversion -> divide.  A Conversion whose own type has NO
 *      derivation list, whose child's HAS one, and which carries a scale
 *      (e_right != 0) becomes O_DIV.  e_type is left alone.  Note the
 *      asymmetry: the multiply arm does not test e_right, the divide arm
 *      does.
 *
 *  (c) the type code is rewritten to the wire encoding, and
 *  (d) a scale-less Conversion whose type ended up equal to its child's
 *      is collapsed - compared AFTER both have been rewritten, so the
 *      comparison is between wire codes, not cc0 codes.
 *
 *  The right child is NOT visited when e_op is Field (0x43): a Field
 *  node's e_right is not a node, it is two packed bytes (width, bit
 *  offset) - see the member arm of expr() below.
 */
NODE *fixtree(NODE *e, short tag, short parentop)
{
    NODE *c;
    short t, subtag;

    if (e->e_op == O_CONV) {
        c = e->e_left;
        if (e->e_tlist != 0 && c->e_tlist == 0 && tag != 14) {
            e->e_op = O_MUL;                        /* 0x0005FA */
            e->e_tlist = 0;
            if (c->e_type == TY_CHAR || c->e_type == TY_UCHAR)
                e->e_left = mkconv(c, TY_INT, (TLIST *)0, 0L, (NODE *)0);
            e->e_type = TY_ULONG;
        } else if (e->e_tlist == 0 && c->e_tlist != 0 && e->e_right != 0)
            e->e_op = O_DIV;                        /* 0x000646 */
    }

    if (e->e_tlist != 0)
        t = 8;                                      /* wire code Ptr */
    else {
        t = e->e_type;
        if (t == TY_STRUCTF || t == TY_UNIONF || t == TY_ENUMF) {
            sizeunknown(t, (SYM *)e->e_x);          /* 0x006DD0 */
            t = 2;                                  /* wire code S16 */
        } else {
            if (t == TY_ENUM)
                t = ((TAG *)e->e_x)->t_size;
            t = wiretype[t];
        }
    }
    e->e_type = t;

    if (e->e_op >= 0x14) {
        subtag = (tag == 14) ? 15 : tag;
        e->e_left = fixtree(e->e_left, subtag, e->e_op);
        if (e->e_op != O_FIELD && e->e_right != 0)
            e->e_right = fixtree(e->e_right, subtag, -1);
        if (e->e_op == O_CONV && e->e_right == 0
            && e->e_type == e->e_left->e_type)
            e = e->e_left;                          /* 0x0006EA */
    }
    return e;
}

/* puteven - 0x0007AE [V].  Emits tag 20 (.even) with a zero alignment
 * byte.  All three callers push one argument, which the function ignores
 * (its frame is `link a6,#0' and it reads nothing off a6). */
void puteven(void)
{
    putbyte(20);
    putbyte(0);
}

/* ================================================================== *
 *  P1-3.  Top-level definitions              0x00091A .. 0x000F5D
 * ================================================================== */

/*
 * extdef - 0x00091A [V] structure, [S] the two output tails
 *
 * One external declaration or definition.  The interesting parts are
 * the storage-class canonicalisation and the segment choice.
 *
 * CLASS CANONICALISATION at file scope (0x00094C):
 *      no class given -> 4  (external definition)
 *      `static'  (2)  -> 3  (file-scope static)
 *      5 and 11 (typedef) are kept
 *      anything else -> "bad external storage class" and 4
 *
 * SEGMENT CHOICE (and this is the whole of it):
 *      an initialiser follows (token `=')  ->  segment 4 (data),
 *                                              or 2 (pure) if `readonly'
 *      no initialiser                      ->  segment 5 (bss),
 *                                              or 2 (pure) if `readonly'
 * so `readonly' is what puts an object in the shared/pure segment.
 * Under variant[1] & 0x20 an uninitialised class-4 object is emitted as
 * a tag-25 `.comm' record (name + size) instead of a segment + label +
 * tag-6 block, and its class becomes 5 so nothing else is written for it.
 */
void extdef(void)
{
    short class, type, quals;                   /* -0x12, -0x14, -0x16 */
    long  x;                                    /* -0x10 */
    TLIST *suffix;                              /* -0x08 */
    TLIST *tl;                                  /* -0x0C */
    SYM   *s;                                   /* -0x04 */
    short seg;                                  /* -0x18 */

    if (token == 0x66)                          /* a bare `;' */
        return;
    declspecs(&class, &type, &suffix, &x, &quals);
    if (class == 0)
        class = 4;
    else if (class == 2)
        class = 3;
    else if (class != 5 && class != 11) {
        error("bad external storage class");
        class = 4;
    }
    if (token == 0x66)                          /* just the specifiers */
        goto out;
    if (type == 0)
        type = TY_INT;
    for (;;) {
        if (!declarator(&s, &tl, suffix, class, 0)) {
            error("external syntax");
            while (token != -1 && token != 0x66
                   && token != 0x6A && token != 0x6B)
                skipjunk();                     /* 0x00601A */
            if (token == 0x6A) {                /* stray `{' - a body */
                gettoken();
                statement();
            }
            goto out;
        }
        s = dclcheck(s, class, type, tl, x, quals);
        if (class == 5 || s->s_class == 5 || s->s_class == 11)
            goto next;                          /* nothing to emit */
        if (isfuncdecl(s)) {
            funcbody(s);
            goto out;
        }
        if (token == -1 || token == 0x3D || token == 0x66) {
            seg = 2;
            if (!(quals & 1))                   /* not `readonly' */
                seg = 5;                        /* bss */
            s->s_seg = seg;
            if ((variant[1] & 0x20) && s->s_class == 4 && seg == 5) {
                s->s_class = 5;
                putbyte(25);                    /* tag 25 = .comm */
                putname(s->s_name);
            } else {
                setseg(seg);
                puteven();
                putsymlabel(s);
                putbyte(6);                     /* tag 6 = .blkb */
            }
            putword(symsize(s));
        } else {
            seg = 2;
            if (!(quals & 1))
                seg = 4;                        /* data */
            s->s_seg = seg;
            setseg(seg);
            puteven();
            putsymlabel(s);
            if (token != 0x45)                  /* `=' */
                warning("missing '='");
            else
                gettoken();
            initialiser(s, s->s_tlist, 0, 1);   /* 0x0054A2 */
        }
        dbgsym(s);
    next:
        if (token == 0x3D)                      /* `,' - another declarator */
            gettoken();
        else if (token == 0x66)                 /* `;' */
            goto out;
        else {
            error("missing semicolon");
            goto out;
        }
    }
out:
    tagrelease(type, x);                        /* 0x000E58 */
}

/* isfuncdecl - 0x000BEC [V] */
int isfuncdecl(SYM *s)
{
    TLIST *tl = s->s_tlist;

    return tl != 0 && tl->t_kind == TL_FUNC;
}

/*
 * funcbody - 0x000C1A [V]
 *
 * The K&R parameter-declaration list, then the body.  The order of the
 * output records here IS the shape of a function in the stream:
 *
 *      tag 10  autos 0,0                    initautos()
 *      tag 23  segment 0 (code)             setseg(0)
 *      tag 4/5 the function's own label     putsymlabel()
 *      tag 7   prolog
 *      tag 15  reg = arg, once per register parameter
 *      tag 27  debug symbols for the function and its parameters
 *      tag 27  debug `{' marker
 *      tag 10  autos <frame>,<mask>         putautos(), and again after
 *                                           every declaration that changes
 *                                           either
 *      ...statements...
 *      tag 27  debug `}' marker
 *      tag 8   epilog
 *
 * So cc0 DOES emit tags 7, 8, 10 and 11, three of the five cc3 has no
 * assembly path for.  cc1 consumes and replaces them; cc3, fed cc1's
 * output, never sees them.  That settles the open remark in
 * ../CC3/intermediate-format.md ("those five records evidently do not
 * occur in the stream cc3 is normally fed") from the writer's side: they
 * occur in cc0's output and not in cc1's.
 */
void funcbody(SYM *s)
{
    short class, type, quals, line;
    long  x;
    TLIST *suffix, *tl;
    SYM   *a;

    for (;;) {                                  /* 0x000C2E */
        line = lineno;      /* 0x000C26: WRITTEN AND NEVER READ.  -0x18(a6)
                             * is stored on every pass round this loop and
                             * there is no other reference to it in
                             * 0x000C1A..0x000E1D - a dead local in the
                             * original source, kept here because it is
                             * what the binary does. */
        declspecs(&class, &type, &suffix, &x, &quals);
        if (class == 0 && type == 0)
            break;                              /* no more declarations */
        if (class == 0)
            class = 19;                         /* stack parameter */
        else if (class == 12)
            class = 20;                         /* register parameter */
        else {
            error("bad argument storage class");
            class = 19;
        }
        if (type == 0)
            type = TY_INT;
        for (;;) {
            if (declarator(&a, &tl, suffix, class, 0))
                a = dclcheck(a, class, type, tl, x, quals);
            if (token != 0x3D)                  /* not `,' */
                break;
            gettoken();
        }
        tagrelease(type, x);
        expect(0x66);                           /* `;' */
    }
    initautos();                                /* 0x000118 */
    argsonstack();                              /* 0x0002FC */
    setseg(0);                                  /* code segment */
    s->s_seg = 0;
    putsymlabel(s);
    putbyte(7);                                 /* tag 7 = prolog */
    argsinregs();                               /* 0x000358 */
    dbgsym(s);
    dbgargs();                                  /* 0x001756 */
    dbgstmt(0x6A, lineno);                      /* debug `{' */
    curfunc = s;
    retlabel = nextlabel();                     /* 0x007A7A */
    if (token != 0x6A)
        error("compound statement required");
    else
        gettoken();
    blevel = 2;
    localdecls();                               /* 0x006964 */
    putautos();
    while (token != -1 && token != 0x6B)
        statement();                            /* 0x006E4C */
    if (token != 0x6B)
        error("missing right brace");
    blevel = 0;
    popscope();                                 /* 0x000E8E */
    putlab(retlabel);                           /* tag 2, the epilogue label */
    dbgstmt(0x6B, lineno);                      /* debug `}' */
    putbyte(8);                                 /* tag 8 = epilog */
    curfunc = 0;
}

/*
 * putsymlabel - 0x000E1E [V]
 *
 * Class 4 - an external DEFINITION - gets tag 4 (`.globl name' then
 * `name:'); everything else gets tag 5 (a plain static label).  The name
 * goes out through putname() (0x007ACC), which appends an underscore.
 * So the `_' in MWC's `main_' is put there by cc0, not by the assembler.
 */
void putsymlabel(SYM *s)
{
    putbyte(s->s_class == 4 ? 4 : 5);
    putname(s->s_name);
}

/*
 * tagrelease (endtag) - 0x000E58 [V]
 *
 * Drop the reference a declaration took on a tag block - but only if the
 * type was COMPLETE.  For 14/16/18 the `x' is the tag SYMBOL, not a
 * refcounted block, so it must not be freed.
 */
void tagrelease(short type, long x)
{
    if (type != TY_STRUCTF && type != TY_UNIONF && type != TY_ENUMF)
        freetag((TAG *)x);                      /* 0x00227E */
}

/*
 * popscope - 0x000E8E [V]  (the routine declared `endfile()' above)
 *
 * Called at every block exit (blevel already decremented), at the end of
 * a function body with blevel = 0, and once from main() with blevel = -1.
 * It walks all 64 buckets and discards every symbol declared deeper than
 * the level we have just returned to, warning about the unused ones on
 * the way.  Two rules are worth having:
 *
 *   - LABELS (classes 8 and 9) are exempt while blevel != 0: a label
 *     declared in an inner block stays visible for the whole function,
 *     which is what C requires and is implemented here by simply not
 *     unlinking it.
 *   - class 9 - a label that was `goto'-ed but never defined - is
 *     diagnosed here, at blevel == 0, i.e. at the end of the function.
 *
 * With blevel = -1 (main()) every level-0 global is removed and the
 * unused warning is skipped, so `is not used' is a function-scope
 * diagnostic only.
 */
void popscope(void)
{
    SYM *s, *prev, *next;
    short b, class;

    dbgflush();                                 /* 0x001806 */
    for (b = 0; b < 64; b++) {
        prev = 0;
        s = hashtab[b];
        while (s) {
            class = s->s_class;
            if (class == 9 && blevel == 0)
                error("label \"%s\" undefined", s->s_name);
            if (s->s_level > blevel
                && !((class == 8 || class == 9) && blevel != 0)) {
                if (blevel >= 0)
                    notused(s);                 /* 0x000F5E */
                next = s->s_next;
                if (prev)
                    prev->s_next = next;
                else
                    hashtab[b] = next;
                free(s);
                s = next;
            } else {
                prev = s;
                s = s->s_next;
            }
        }
    }
}

/*
 * notused - 0x000F5E [V]
 *
 * The `-VU' / `-Vu' warning.  variant[0] & 2 warns about every unused
 * identifier; variant[0] & 1 warns only about unused REGISTER variables.
 * With neither, nothing is said.  The class name comes from the 14-arm
 * jump table at DATA 0x00A24A, index s_class - 5, and the table's own
 * arms are what fixes the class numbering (see cc0-tables.md 4.4).
 */
void notused(SYM *s)
{
    char *what;
    char *where = "";
    char buf[26];                               /* -0x20 .. -0x07 */

    if (s->s_flags & 4)                         /* referenced */
        return;
    if (!(variant[0] & 2)) {
        if (!(variant[0] & 1))
            return;
        if (s->s_class != 12)
            return;
    }
    switch (s->s_class) {
    case 8:  what = "label";               break;
    case 11: what = "type definition";     break;
    case 12: what = "register variable";   break;
    case 6: case 7: case 9: case 10:
             what = "variable";            break;
    default:
        if (s->s_class >= 5 && s->s_class <= 18)
            return;                             /* 5 and 13..18: silence */
        what = "variable";                      /* the table's default arm */
        break;
    }
    if (s->s_line) {
        sprintf(buf, " (line %d)", s->s_line);
        where = buf;
    }
    strictwarn("%s \"%s\"%s is not used", what, s->s_name, where);
}

/* ================================================================== *
 *  P1-4.  Symbol-table helpers               0x00117C .. 0x001527
 * ================================================================== */

/*
 * findmember - 0x00117C [V]  ***the pre-ANSI member lookup***
 *
 * The name is already in lexeme[]/hashval.  Two stages, and the second
 * is the pre-ANSI one:
 *
 *  1. if the left operand really is a struct or union with a known tag
 *     block, search that block's member list by name and return the hit.
 *
 *  2. otherwise search EVERY member name space (s_space >= 3) in the
 *     hash chain.  If two different symbols with the name disagree in
 *     (s_value, s_foff, s_fwidth) - i.e. they are at different places -
 *     it is "ambiguous reference to %s"; if they agree, either will do.
 *
 * So `p->m' compiles even when `p' is an `int *', which is exactly K&R
 * 1978 s.14.1, and the diagnostic tells you when it cannot pick.  This
 * routine is also the [V] source for SYM.s_fwidth/+0x12 and
 * SYM.s_foff/+0x13 being the field descriptors.
 */
SYM *findmember(NODE *e)
{
    TAG *t;
    SYM *s, *best;
    short i;

    if (e->e_type == TY_STRUCT || e->e_type == TY_UNION) {
        t = (TAG *)e->e_x;
        if (t != 0)
            for (i = 0; i < t->t_n; i++) {
                s = t->t_item[i];
                if (strcmp(s->s_name, lexeme) == 0)
                    return s;
            }
    }
    best = 0;
    for (s = hashtab[hashval]; s; s = s->s_next) {
        if (s->s_class == SC_KEYWORD)
            continue;
        if (s->s_space < 3)
            continue;
        if (strcmp(lexeme, s->s_name) != 0)
            continue;
        if (best == 0) {
            best = s;
            continue;
        }
        if (s->s_value == best->s_value
            && s->s_foff   == best->s_foff
            && s->s_fwidth == best->s_fwidth)
            continue;
        error("ambiguous reference to \"%s\"", s->s_name);
    }
    return best;
}

/*
 * findtag - 0x001282 [V]
 *
 * The inverse of "tag symbol -> tag block": given a block, find the
 * struct/union/enum TAG SYMBOL that owns it, by scanning the whole hash
 * table for a class-13/14/15 symbol whose s_x is that block.  Used by
 * the debug emitter and by memberwarn(), the only two places that need
 * to print a tag's name.
 */
SYM *findtag(TAG *t)
{
    SYM *s;
    short b;

    for (b = 0; b < 64; b++)
        for (s = hashtab[b]; s; s = s->s_next)
            if (istagclass(s->s_class) && s->s_x == (long)t)
                return s;
    return 0;
}

/*
 * implicit - 0x0012E0 [V]
 *
 * Manufacture a symbol for a name that was used before being declared.
 * It is installed at the CURRENT block level, given type int, marked
 * referenced so it cannot also produce an "is not used" warning, and
 * classed 16 (struct member) in the member space or 1 (auto) elsewhere.
 */
SYM *implicit(int space)
{
    SYM *s = install(space, blevel);

    s->s_type  = TY_INT;
    s->s_class = (space == 3) ? 16 : 1;
    s->s_flags |= 4;
    return s;
}

/*
 * globalize - 0x001326 [V]  [S] on the naming
 *
 * Move a declaration to file scope.  Called from exactly one place -
 * dclcheck at 0x001D6A, when a FUNCTION is declared inside a block - so
 * this is the implementation of "an `extern' function declared in a
 * block is visible to the whole file", the K&R rule.
 *
 * Buckets are kept in descending s_level order by install(), so:
 *   - if a level-0 symbol with the same name is already further down the
 *     chain, use that one;
 *   - else if `s' can simply become level 0 without breaking the order
 *     (nothing after it, or what follows is already level 0), retag it
 *     in place and return it;
 *   - else make a fresh level-0 symbol, append it at the TAIL of the
 *     chain, and copy the name over.
 * In the first and third cases the inner symbol is neutered rather than
 * unlinked: its class becomes 5 (no storage) and its name is truncated
 * to "", so lookup() can never match it again.  A cheap delete.
 */
SYM *globalize(SYM *s)
{
    SYM *t = s;

    while (t->s_next) {
        t = t->s_next;
        if (t->s_level == 0 && t->s_space == 0
            && strcmp(t->s_name, s->s_name) == 0)
            goto found;
    }
    if (s->s_next == 0 || s->s_next->s_level == 0) {
        s->s_level = 0;
        return s;
    }
    t->s_next = newsym(strlen(s->s_name));
    t = t->s_next;
    strcpy(t->s_name, s->s_name);
found:
    s->s_class = 5;
    s->s_name[0] = 0;
    return t;
}

/* bytecopy - 0x0014E4 [V].  do/while(--n), so n must be >= 1.  Used only
 * by unary() to lift the 8-byte floating literal into a node. */
void bytecopy(char *dst, char *src, int n)
{
    do
        *dst++ = *src++;
    while (--n);
}

/* memzero - 0x001508 [V].  Also do/while, so talloc(0) would clear
 * 65 536 bytes; talloc's only caller-visible sizes are 8 and 20. */
void memzero(char *p, int n)
{
    do
        *p++ = 0;
    while (--n);
}

/* ================================================================== *
 *  P1-5.  The debug-symbol emitter           0x001528 .. 0x001C21
 *
 *  All of it is gated on variant[2]: bit 0x10 is "emit debug symbols",
 *  bit 0x08 adds the type chains, bit 0x04 adds line/statement markers.
 *  Everything it writes is a tag 0x1B (27) record whose first payload
 *  byte selects a debug-entry kind; the kinds seen here are
 *      0x1C  file name        0x12  struct/union body
 *      0x1D  statement mark   0x13  named tag reference
 *  plus the per-class codes of classmap[] (0x15..0x27) and the type and
 *  derivation codes of typemap[]/tlmap[].  cc3's reader calls the whole
 *  thing "a debug symbol" and its own note on tag-27 bodies records
 *  0x12 as "struct/union body, w member count, then that many nested
 *  tag-27 bodies" - which is exactly dbgbody() below.
 * ================================================================== */

/*
 * dbgfile - 0x001528 [V], called from the lexer's `#' handler (0x005C5E)
 * with the file name cpp just announced.
 */
void dbgfile(char *name)
{
    if (!(variant[2] & 0x10) && !(variant[2] & 0x04))
        return;
    if (dbgfileflag == -1) {                    /* the first ever call */
        dbgfileflag = 1;
        putbyte(27);
        putbyte(0x1C);                          /* debug kind: file name */
        putword(lineno);
        putstring(name);
        putbyte(0);
        putword(0);
    } else
        dbgfileflag = (*name == 0);
    if (dbgfileflag)
        dbgline = lineno;
}

/*
 * dbgstmt - 0x0015CE [V]
 *
 * A statement marker.  The character written is `{', `}' or `;'; the
 * `;' form is only emitted under variant[2] & 4.  `case' and `default'
 * labels and a labelled statement (an identifier followed by `:') are
 * deliberately skipped, which is why the lookahead peekch(':') is here.
 */
void dbgstmt(short tok, short line)
{
    short c;

    if (line == 0)
        return;
    if (!(variant[2] & 0x10) && !(variant[2] & 0x04))
        return;
    if (tok == 0xB2 || tok == 0xA6)             /* case, default */
        return;
    if (tok == 0x70 && peekch(':'))             /* a label */
        return;
    if (tok == 0x6A)
        c = '{';
    else if (tok == 0x6B)
        c = '}';
    else {
        c = ';';
        if (!(variant[2] & 4))
            return;
    }
    if (dbgfileflag)
        dbgline = line;
    putbyte(27);
    putbyte(0x1D);                              /* debug kind: statement */
    putword(dbgline);
    putbyte(c);
    putbyte(0);
    putbyte(0);
    putword(0);
}

/* dbglabel - 0x0016C0 [V].  A label has no value of its own, so the
 * current debug line is lent to s_value for the duration of the call. */
void dbglabel(SYM *s)
{
    short save;

    if (!(variant[2] & 0x10))
        return;
    save = s->s_value;
    s->s_value = dbgline;
    dbgsym(s);
    s->s_value = save;
}

/*
 * dbgsym - 0x0016FE [V]
 * With only variant[2] & 8 (types, no full symbols) a plain `extern'
 * declaration (class 3) is skipped.  An `alien' symbol (s_seg == 8) is
 * never described.
 */
void dbgsym(SYM *s)
{
    if (!(variant[2] & 0x10)) {
        if (!(variant[2] & 8))
            return;
        if (s->s_class == 3)
            return;
    }
    if (s->s_seg == 8)                          /* alien */
        return;
    putbyte(27);
    dbgsym1(s);
}

/* dbgargs - 0x001756 [V].  A register parameter is described with class
 * 20, not 12 - the debug reader is told it was a parameter. */
void dbgargs(void)
{
    short i;
    SYM *s;

    if (!(variant[2] & 0x10))
        return;
    for (i = 0; i < nargs; i++) {
        s = argtab[i];
        if (s->s_class == 12) {
            s->s_class = 20;
            dbgsym(s);
            s->s_class = 12;
        } else
            dbgsym(s);
    }
}

/* dbglocal - 0x0017C0 [V].  Called per local from the storage assigner
 * (0x006B0C).  Classes 5, 7 and 11 - declared function, implicit
 * function, typedef - are handled by dbgflush() instead. */
void dbglocal(SYM *s)
{
    if (!(variant[2] & 0x10))
        return;
    if (s->s_class == 5 || s->s_class == 7 || s->s_class == 11)
        return;
    dbgsym(s);
}

/*
 * dbgflush - 0x001806 [V]
 *
 * Emit the type descriptions that are needed but were not emitted with a
 * variable.  The `do { n = 0; ... } while (n)' loop is a fixpoint
 * iteration: describing one struct marks its member types referenced,
 * which can bring in another struct, so the sweep repeats until nothing
 * new was emitted.  s_flags bit 0x20 is the "already emitted" mark.
 *
 * With blevel < 0 (end of file) it first emits every referenced class-5
 * or class-7 symbol - the functions that were only DECLARED, i.e. the
 * external references a debugger needs names for.
 */
void dbgflush(void)
{
    SYM *s;
    short b, n;

    if (!(variant[2] & 0x10) && !(variant[2] & 8))
        return;
    if (blevel < 0)
        for (b = 0; b < 64; b++)
            for (s = hashtab[b]; s; s = s->s_next)
                if ((s->s_flags & 4)
                    && (s->s_class == 5 || s->s_class == 7))
                    dbgsym(s);
    do {
        n = 0;
        for (b = 0; b < 64; b++)
            for (s = hashtab[b]; s; s = s->s_next) {
                if (s->s_level <= blevel)
                    continue;
                if (!isdbgclass(s->s_class))    /* 0x002326 */
                    continue;
                if (!(s->s_flags & 4))
                    continue;
                if (s->s_flags & 0x20)
                    continue;
                s->s_flags |= 0x20;
                n++;
                dbgsym(s);
            }
    } while (n);
}

/*
 * tagsymof - 0x001912 [V]
 *
 * "Which tag symbol describes this symbol's type?"  It is the direct
 * statement of the two-way encoding of s_x:
 *      INCOMPLETE tag type (14/16/18) -> s_x IS the tag symbol
 *      COMPLETE   tag type (13/15/17) -> s_x is the tag BLOCK, so the
 *                                        symbol has to be searched for
 *      anything else                  -> none
 */
SYM *tagsymof(SYM *s)
{
    short t = s->s_type;

    if (t == TY_STRUCTF || t == TY_UNIONF || t == TY_ENUMF)
        return (SYM *)s->s_x;
    if (t == TY_STRUCT || t == TY_UNION || t == TY_ENUM)
        return findtag((TAG *)s->s_x);
    return 0;
}

/*
 * dbgsym1 - 0x00196A [V] - one debug symbol body.
 *
 * Layout of what it writes:
 *      b   classmap[s_class]            0x15..0x27, DATA 0x00AB74
 *      w   line
 *     [b   s_fwidth, b s_foff]          only when the class code >= 0x26
 *     [w   s_value]                     only when the class code >= 0x1F
 *      s   name                         putname() for 0x15..0x17,
 *                                       putstring() otherwise
 *   then, with variant[2] & 8:
 *      per derivation-list cell:  b tlmap[t_kind], w dbgdim(...)
 *      b   typemap[type],  w dbgdim(..., 0)
 *      and, for struct/union/enum, the members via dbgbody()
 *   without variant[2] & 8:
 *      b   0, w 0
 *
 * The three tables are the ones cc0-tables.md 6 lists as undecoded;
 * they are decoded in section 20 of that file now.  Note that
 * putname() - which appends `_' - is used for exactly the three classes
 * that have external linkage, and putstring() for locals, tags and
 * members, which is the right split.
 *
 * There is a DEAD `cmpi.w #$1c, d7' at 0x001A08 whose flags nothing
 * consumes - a leftover test between the two string writers.
 */
void dbgsym1(SYM *s)
{
    short code, t;
    TLIST *tl;

    code = classmapb[s->s_class];               /* DATA 0x00AB74 */
    if (code < 0)
        icerror2(283);
    putbyte(code);
    putword(dbgfileflag ? s->s_line : dbgline);
    if (code >= 0x1F) {
        if (code >= 0x26) {
            putbyte(s->s_fwidth);
            putbyte(s->s_foff);
        }
        putword(s->s_value);
    }
    if (code < 0x18)
        putname(s->s_name);
    else
        putstring(s->s_name);

    t = s->s_type;
    if (t == 0) {
        switch (s->s_class) {                   /* jump table 0x00A282 */
        case 13: t = TY_STRUCT; break;          /* struct tag */
        case 14: t = TY_UNION;  break;          /* union tag  */
        case 15: t = TY_ENUM;   break;          /* enum tag   */
        case 8: case 18: t = 0; break;
        default: icerror2(316); break;
        }
    }
    if (!(variant[2] & 8)) {
        putbyte(0);
        putword(0);
        return;
    }
    for (tl = s->s_tlist; tl; tl = tl->t_next) {
        code = tlmapb[tl->t_kind];              /* DATA 0x00AB70 */
        if (code < 0)
            icerror2(329);
        putbyte(code);
        putword(dbgdim(t, (TAG *)s->s_x, tl));
    }
    code = typemapb[t];                         /* DATA 0x00AB5C */
    if (code < 0)
        icerror2(336);
    putbyte(code);
    putword(dbgdim(t, (TAG *)s->s_x, (TLIST *)0));
    if (code == 12 || code == 13 || code == 14) /* struct, union, enum */
        dbgbody(s);
}

/*
 * dbgbody - 0x001B48 [V]
 *
 * If the symbol is not itself a tag (i.e. it is an ordinary variable of
 * an aggregate type) and its tag symbol can be found, write a REFERENCE
 * to that tag - debug kind 0x13, a zero word and the tag's name - and
 * mark the tag referenced so dbgflush() will describe it later.  Only a
 * tag symbol gets the body: debug kind 0x12, the member count, then a
 * nested dbgsym1() per member.
 *
 * That is what stops a struct's layout being repeated at every variable
 * of that type, and it is also why cc3's reader sees 0x12 bodies nested
 * inside 0x12 bodies for a struct containing a struct.
 */
void dbgbody(SYM *s)
{
    TAG *t = (TAG *)s->s_x;
    SYM *ts;
    short i;

    if (t == 0)
        icerror2(355);
    if (!istagclass(s->s_class)) {
        ts = tagsymof(s);
        if (ts != 0) {
            ts->s_flags |= 4;
            putbyte(0x13);                      /* named tag reference */
            putword(0);
            putstring(ts->s_name);
            return;
        }
    }
    putbyte(0x12);                              /* struct/union body */
    putword(t->t_n);
    for (i = 0; i < t->t_n; i++)
        dbgsym1(t->t_item[i]);
}

/*
 * icerror2 - 0x001C08 [V]
 *
 * icerror("bad value in debug on line %d", line).  The five constants
 * passed are 283, 316, 329, 336 and 355 and they are LINE NUMBERS IN
 * cc0's OWN SOURCE - the only place in the binary where a fragment of
 * the original file's line numbering survives.  They put dbgsym1 at
 * about source lines 283-336 and dbgbody at about 355, in one file with
 * the rest of this section.
 */
void icerror2(int line)
{
    /* icerror() at 0x007D08 is variadic in the original (`icerror(fmt,
     * ...)'); the forward block above declares it `icerror(char *s)'.
     * Spelled icerrorf() here so both declarations can coexist while the
     * two passes are still editing this file. */
    icerrorf("bad value in debug on line %d", line);
}

/*
 * dbgdim - 0x001C22 [V]
 *
 * The size word that follows each debug type/derivation byte.  It is
 * tsize() with the diagnostics removed: multiply out the array layers,
 * 0 for a function, sizetab[TY_PTR] for a pointer, the tag block's size
 * for a struct or union, 0 for void and for an incomplete tag.  It has
 * no case for TL_FLEX, which is harmless because unflex() has already
 * turned every reachable kind-3 cell into a kind-0 one.
 *
 * 0x001C76 is the `muls.w $a7da, d0' that cc0-tables.md 1.2 points at as
 * proof that sizetab[7] is addressed as a scalar "the size of a pointer".
 */
short dbgdim(short type, TAG *t, TLIST *tl)
{
    short n = 1;

    while (tl && tl->t_kind == TL_ARRAY) {
        n *= tl->t_dim;
        tl = tl->t_next;
    }
    if (n == 0)
        return 0;
    if (tl && tl->t_kind == TL_FUNC)
        return 0;
    if (tl)
        return n * sizetab[TY_PTR];
    if (type == TY_VOID || type == 0)
        return 0;
    if (isincomplete(type))
        return 0;
    if (type == TY_STRUCT || type == TY_UNION)
        return n * t->t_size;
    if (type == TY_ENUM)
        type = t->t_size;
    return n * sizetab[type];
}

/* ==================================================================== *
 *                                                                      *
 *  PART R.  TEXT 0x00593C .. 0x007DA7  -  the tail of cc0              *
 *                                                                      *
 *  The last of the initialiser parser, the WHOLE lexer, the decimal ->
 *  PDP-11-`double' converter, the block-local declaration driver, the
 *  size wrappers, the WHOLE statement parser, the label and switch
 *  bookkeeping, THE RECORD-STREAM OUTPUT PRIMITIVES, and the diagnostic
 *  printer.
 *
 *  Function count: funcmap.txt has 48 rows in 0x00593C..0x007DA7 and the
 *  region is exactly tiled by them (each row's address + size equals the
 *  next row's address, with the last ending at 0x007DA8).
 *  scripts/prologue.py finds exactly 48 MWC prologues in the range and
 *  no others, and no DATA long outside the eight jump/search tables
 *  already documented points into it - so there are NO pointer-reached
 *  routines hiding here and the funcmap count is the true count.  cc0's
 *  own code ends at 0x007DA7; 0x007DA8 is libc's `sbrk'.
 *
 *  Sections are in ADDRESS order.  `setvariant' (0x007D42) is
 *  transcribed near the head of this file.  Companion documents:
 *      cc0-tables.md sections 20 and 21   (tables first decoded here)
 *      record-writer.md                   (the record stream, writer side)
 *
 *  Names follow the two earlier parts wherever they already chose one.
 * ==================================================================== */

/* ---- forward declarations for this part, K&R style ---------------- */
void   autoinit(SYM *s, TLIST *tl, int off, NODE *val);      /* 0x005A14 */
int    nextis(int c);                   /* 0x005F7C  one char, no space skip */
void   linedirective(int c);            /* 0x005BC0  gettoken's `#' arm      */
void   modulename(char *dst, char *path);             /* 0x0063D6           */
void   catof(double *dst, char *s);                   /* 0x00643C           */
int    bnshr(unsigned char *m, int carry);            /* 0x006828           */
int    bnshl(unsigned char *m);                       /* 0x00687C           */
int    bnadd(unsigned char *dst, unsigned char *src); /* 0x0068C8           */
void   bncopy(unsigned char *dst, unsigned char *src);/* 0x006912           */
void   bnclear(unsigned char *m);                     /* 0x00693E           */
void   fpack(double *dst, int neg, int exp, unsigned char *m); /* 0x0067BC  */
void   localdecls();    /* 0x006964  ()                                   */
NODE  *parenexpr();     /* 0x00774C  ()                                   */
void   gotolabel();     /* 0x0077FA  ()                                   */
void   addcase(int v);                  /* 0x00786C  = [I] `switchtab' above */
short  nextlabel();     /* 0x007A7A  ()  ++labelno                        */
void   report(char *fmt, char *ap, char *kind, int isfatal);  /* 0x007BCE */

/* ---- globals and BSS first identified in this part ---------------- */
/*
 * [V] BSS 0x00BCFE..0x00BD3D is the source file name, and `lexeme'
 * begins immediately after it at 0x00BD3E.  With the four frame words
 * at 0x00BCF6..0x00BCFD and `lsaves' at 0x00BCF2 (both named in PART P1)
 * that closes the whole "0x00BCF2-0x00BD3D 76 b, not identified" hole
 * the first pass left.  The cap is a literal `cmpa.l #$bd3d' at
 * 0x005BCC, so the buffer is 63 characters plus the NUL.
 */
char    srcfile[64];        /* 0x00BCFE  set only by a cpp `#' line;
                             * printed by report() and sent as tag 1     */
short   modulewritten;      /* 0x00BE4A  [V] 0 until the tag-24 module
                             * name has been written; set at 0x005C26    */

extern char chartok[128];   /* DATA 0x00B676, the lexer's character map  */

/*
 * The loop / switch context.  Three words, all zero outside any
 * construct, saved and restored around each one by statement().  [V]
 */
short   breaklab;           /* 0x00BF5E  target of `break',    0 = none  */
short   contlab;            /* 0x00BF60  target of `continue', 0 = none  */
short   curseg;             /* 0x00BA46  current output segment; main()
                             * sets it to -1 so the first setseg() emits */

/*
 * The switch-collection block: xalloc'd per `switch', grown 32 cases at
 * a time, free()d when the tag-17 record has been written.  [V] from
 * addcase() (0x00786C) and the tag-17 writer (0x00730A).
 *
 * NOTE the asymmetry: in memory a case is {label, value}; on the wire
 * the tag-17 record writes {value, label}.
 */
struct swcase {
    short c_label;              /* +0x00 */
    short c_value;              /* +0x02 */
};
struct swblock {
    short         w_ncase;      /* +0x00  cases collected so far         */
    short         w_deflab;     /* +0x02  0 until `default:' is seen     */
    struct swcase w_case[1];    /* +0x04                                 */
};
struct swblock *swp;        /* 0x00BF62  0 = not inside a switch         */

/* ==================================================================== *
 *  R1.  0x00593C .. 0x005A7F   the tail of the initialiser parser
 * ==================================================================== */

/*
 * trailcomma - 0x00593C [V]
 * Called after the ',' in an initialiser list.  MWC accepts a trailing
 * comma before the '}' and only warns about it.
 */
void trailcomma(void)
{
    gettoken();
    if (token == 0x6B)                          /* '}' */
        warning("trailing ',' in initialization list");
}

/*
 * isdynamic - 0x005962 [V]
 * "Does this symbol live in the frame or in a register?"  Exactly the
 * three classes auto(1), argument(19) and register(12).  This is the
 * test that decides HOW an initialiser is compiled - see initstore().
 */
int isdynamic(SYM *s)
{
    return s->s_class == 1 || s->s_class == 19 || s->s_class == 12;
}

/*
 * initstore - 0x005998 [V]  -  ONE INITIALISER, and the fork that
 *                              matters most for the record stream.
 *
 * `val' is the parsed initialiser expression, `off' its byte offset
 * inside the object, `s' the object's symbol, `tl' the SUB-OBJECT's
 * derivation list (the initialiser walkers hand down a different `tl'
 * for each array row and each member).
 *
 * A LOCAL initialiser becomes an ordinary ASSIGNMENT expression, written
 * as record tag 15 ("effect expression").  A static or extern one
 * becomes an `Init' node (op 0x47) written as record tag 18
 * ("initialization expression").
 *
 * So op 0x47 appears ONLY inside a tag-18 record.  That explains an
 * open item in ../operator-rules.md: cc1 has no pattern rules for
 * `Init' because cc1 never meets one in a code context.
 */
void initstore(NODE *val, short off, SYM *s, TLIST *tl)
{
    NODE *e;

    if (isdynamic(s)) {
        autoinit(s, tl, off, val);                  /* 0x0059C2 */
        return;
    }
    e = (NODE *)talloc(sizeof(NODE));               /* 0x0059D2 */
    e->e_op    = O_INIT;                            /* 0x47 */
    e->e_type  = s->s_type;
    e->e_tlist = tl;
    e->e_x     = s->s_x;
    e->e_left  = val;
    outrecord(18, 0, e);                            /* 0x005A02 */
}

/*
 * autoinit - 0x005A14 [V]
 *
 * `int i = e;' inside a block is compiled as the expression `i = e'.
 * The symbol's own derivation list is TEMPORARILY replaced by the
 * sub-object's so that symnode() builds a leaf of the right type, and
 * the sub-object's byte offset is folded straight into the leaf's
 * inline frame offset - except for a register variable, which has no
 * offset to fold.
 */
void autoinit(SYM *s, TLIST *tl, int off, NODE *val)
{
    TLIST *save;
    NODE  *lhs;

    save = s->s_tlist;
    s->s_tlist = tl;
    lhs = symnode(s);                               /* 0x005A32 */
    s->s_tlist = save;
    if (s->s_class != 12)                           /* not a register */
        *(short *)&lhs->e_left += off;               /* 0x005A4E */
    val = binop(O_ASSIGN, lhs, val);                /* 0x005A5A */
    outrecord(15, 0, val);                          /* 0x005A6E */
}

/* ==================================================================== *
 *  R2.  0x005A80 .. 0x00643B   THE LEXER
 * ==================================================================== */

/*
 * gettoken - 0x005A80 [V], 1 276 bytes, 73 callers.
 *
 * Reads one token, leaves it in the global `token' (0x00D2F8) and also
 * returns it.  Three things here are worth more than the code:
 *
 *  (a) THE TEN COMPOUND ASSIGNMENTS ARE ONE STATEMENT.  At the common
 *      tail (0x005F44) any token in 0x14..0x1D followed by '=' has TEN
 *      added to it, landing on 0x1E..0x27.  That single `token += 10' is
 *      the whole implementation of += -= *= /= %= &= |= ^= <<= >>=, and
 *      it is why opflags[] has them contiguous in exactly that order.
 *
 *  (b) COMMENTS NEST, with a warning.  0x005CBA keeps a depth counter;
 *      an inner comment opener warns "nested comments" and increments
 *      it.  So MWC 1.0.4 accepts nested comments - a deliberate
 *      extension, not an accident.
 *
 *  (c) A cpp `#' LINE IS THE ONLY THING THAT SETS `lineno', and it is
 *      also where three records are written - see linedirective().
 */
short gettoken(void)
{
    int c;

again:
    if ((c = getc(cc0in)) == EOF)                   /* 0x005A8E */
        return (token = -1);        /* 0x005A9E moveq #$ff sign-extends */
    token = chartok[c];                             /* 0x005AAC */
    switch (token) {            /* search table DATA 0x00A58A, 16 keys */

    case 0x68:                                      /* illegal char    */
        error("illegal character (%d decimal)", c);
        /* falls into the white-space arm */
    case 0x69:                                      /* white space     */
        if (c == '\n')
            lineno++;
        goto again;

    case 0x67:                                      /* a cpp `#' line  */
        do
            c = getc(cc0in);
        while (c == ' ' || c == '\t');
        if (chartok[c] != 0x71) {                   /* not a digit     */
            error("illegal # construct");
            do
                c = getc(cc0in);
            while (c != '\n' && c != EOF);
            ungetc(c, cc0in);
            goto again;
        }
        lineno = 0;                                 /* 0x005B5E */
        while (c != -1 && chartok[c] == 0x71) {
            lineno = lineno * 10 + (c - '0');
            c = getc(cc0in);
        }
        while (c == ' ' || c == '\t')
            c = getc(cc0in);
        linedirective(c);                           /* 0x005BC0 */
        goto again;

    case 0x72:                                      /* 'c' 0x005C6A    */
      { int n = 0;
        while ((c = escapechar('\'')) >= 0) {
            iconval = c;               /* NOTE: the LAST char wins     */
            n++;
        }
        if (n != 1)
            error("illegal character constant");
        token = 1;                                  /* an int literal  */
        goto tail; }

    case 0x17:                                      /* '/' 0x005CA6    */
        if (nextis('*')) {
            int depth = 1;
            while (depth) {                         /* 0x005CBA */
                if ((c = getc(cc0in)) == EOF)
                    break;
                if (c == '*' && nextis('/'))  { depth--; continue; }
                if (c == '/' && nextis('*'))
                    { warning("nested comments"); depth++; continue; }
                if (c == '\n')
                    lineno++;
            }
            if (c == EOF) {
                error("file ends within a comment");
                token = -1;
                goto tail;
            }
            goto again;
        }
        goto tail;                                  /* plain '/'       */

    case 0x14: if (nextis('+')) token = 0x39; goto tail;    /* ++ */
    case 0x15: if (nextis('-')) { token = 0x3A; goto tail; }/* -- */
               if (nextis('>')) token = 0x65;  goto tail;   /* -> */
    case 0x2D: if (nextis('=')) { token = 0x2C; goto tail; }/* <= */
               if (nextis('<')) token = 0x1C;  goto tail;   /* << */
    case 0x2A: if (nextis('=')) { token = 0x2B; goto tail; }/* >= */
               if (nextis('>')) token = 0x1D;  goto tail;   /* >> */
    case 0x45: if (nextis('=')) token = 0x28;  goto tail;   /* == */
    case 0x36: if (nextis('=')) token = 0x29;  goto tail;   /* != */
    case 0x19: if (nextis('&')) token = 0x3F;  goto tail;   /* && */
    case 0x1A: if (nextis('|')) token = 0x40;  goto tail;   /* || */

    case 0x64:                                      /* '.' 0x005E42    */
        c = getc(cc0in);
        if (c != -1 && chartok[c] == 0x71)
            return number(c, 1);                    /* ".5" is a float */
        ungetc(c, cc0in);
        goto tail;

    case 0x71:                                      /* a digit         */
        return number(c, 0);

    case 0x70:                                      /* identifier      */
      { char *p = lexeme;
        SYM  *s;

        hashval = 0;
        do {
            if (p < &lexeme[127]) {                 /* cap 0x00BDBD    */
                *p++ = c;
                hashval += c;
            }
            c = getc(cc0in);
        } while (c != -1 && (chartok[c] == 0x70 || chartok[c] == 0x71));
        ungetc(c, cc0in);
        *p = 0;
        hashval &= 0x3F;
        /* only KEYWORDS are resolved here; an ordinary identifier is
         * left as token 0x70 and the parser does its own lookup() */
        for (s = hashtab[hashval]; s; s = s->s_next)
            if (s->s_class == SC_KEYWORD && strcmp(lexeme, s->s_name) == 0)
                return (token = s->s_value);
        return token; }                             /* 0x70 */
    }
tail:
    /* 0x005F44 - the ten compound assignments, in one statement */
    if (token >= O_ADD && token <= O_RSH && nextis('='))
        token += 10;
    return token;
}

/*
 * linedirective - 0x005BC0 .. 0x005C66 [V]
 *
 * The tail of gettoken()'s `#' arm, written out separately because it is
 * the interesting half: cc0 learns the source file name only from cpp's
 * line-control lines, and the FIRST one it sees produces three records.
 */
void linedirective(int c)
{
    char *p = srcfile;
    char  mod[54];              /* -0x40(a6) in gettoken's frame */

    while (c != '\n') {                             /* 0x005BC6 */
        if (p < &srcfile[0x3F])                     /* cap 0x00BD3D */
            *p++ = c;
        c = getc(cc0in);
    }
    *p = 0;
    putbyte(13);  putword(lineno);                  /* tag 13 line number */
    putbyte(1);   putstring(srcfile);               /* tag  1 file name   */
    if (!modulewritten) {                           /* 0x005C1E */
        modulewritten = 1;
        modulename(mod, srcfile);                   /* 0x0063D6 */
        putbyte(24); putstring(mod);                /* tag 24 module name */
    }
    dbgfile(srcfile);                               /* 0x001528 */
}

/*
 * nextis - 0x005F7C [V], 15 callers, every one inside gettoken().
 * One character of lookahead, WITHOUT skipping white space.
 */
int nextis(int c)
{
    int d = getc(cc0in);

    if (d == c)
        return 1;
    ungetc(d, cc0in);
    return 0;
}

/*
 * peekch - 0x005FBA [V]
 * Look ahead one character AFTER skipping white space, counting any
 * newlines it skips into `lineno'.  The white space is consumed; the
 * character itself is always pushed back.  Used for exactly one
 * decision, taken at two sites: "is this identifier followed by a
 * colon, i.e. a label?" - the statement dispatcher (0x007646) and the
 * statement-level debug emitter (0x00161C).
 */
int peekch(int c)
{
    int d;

    for (;;) {
        if ((d = getc(cc0in)) == -1)
            return 0;
        if (chartok[d] == 0x69) {                   /* white space */
            if (d == '\n')
                lineno++;
            continue;
        }
        ungetc(d, cc0in);
        return d == c;
    }
}

/*
 * skipjunk - 0x00601A [V]
 * Error recovery.  If the current token is a string literal (0x73) its
 * body has not been read yet, so consume it; then advance.  Five
 * callers, all error paths, including `goto' with no label name.
 */
void skipjunk(void)
{
    if (token == 0x73)
        while (escapechar('"') >= 0)
            ;
    gettoken();
}

/*
 * escapechar - 0x006042 [V]
 *
 * One character of a string or character constant, with escapes.
 * Returns -1 at the terminator, and also at a newline or EOF after
 * diagnosing "nonterminated string or character constant" (pushing the
 * offending character back first, so the caller resynchronises).
 *
 * The escape set, from the 16-entry search table at DATA 0x00A5F0:
 *      \<newline>  line splice - lineno++, read again
 *      \a 7  \b 8  \f 12  \n 10  \r 13  \t 9  \v 11
 *      \0..\7      up to THREE octal digits
 *      anything else: the character itself
 * There is no \x and no \? - but `\a' already exists in 1986.
 */
int escapechar(int term)
{
    int c, v, n;

again:
    c = getc(cc0in);
    if (c == term)
        return -1;
    if (c == -1 || c == '\n') {
        ungetc(c, cc0in);
        error("nonterminated string or character constant");
        return -1;
    }
    if (c != '\\')
        return c;
    c = getc(cc0in);
    switch (c) {
    case '\n': lineno++; goto again;                /* 0x0060C6 */
    case 'a':  return 7;
    case 'b':  return 8;
    case 'f':  return 12;
    case 'n':  return 10;
    case 'r':  return 13;
    case 't':  return 9;
    case 'v':  return 11;
    case '0': case '1': case '2': case '3':
    case '4': case '5': case '6': case '7':
        v = 0;
        for (n = 1; n <= 3 && c >= '0' && c <= '7'; n++) {
            v = (v << 3) + (c - '0');
            c = getc(cc0in);
        }
        ungetc(c, cc0in);
        return v;
    default:
        return c;
    }
}

/*
 * number - 0x006144 [V], 658 bytes.  (The [I] stub above declared this
 * `void number(void)'; it takes two arguments and returns the token.)
 *
 * Scans an integer or floating literal.  `c' is the first character;
 * `isfloat' says the caller has already seen a '.' (the ".5" case).
 * The literal's text is also collected into a 38-byte buffer for
 * catof() and for the diagnostic; overflowing that buffer is "number
 * has too many digits".  Sets and returns `token': 1 = int (value in
 * iconval), 2 = long (lconval), 3 = double (dconval).
 *
 * TWO RESULTS WORTH KEEPING.
 *
 * 1. THE int/long DECISION IS RADIX DEPENDENT, and the two radices use
 *    DIFFERENT WIDTH TESTS.  At 0x006364..0x006398:
 *      - octal / hex: long iff `val & 0xFFFF0000' - i.e. an UNSIGNED
 *        16-bit range, so `0xFFFF' and `0177777' are `int' (-1) and
 *        only 0x10000 and up become long;
 *      - decimal: long unless `val & 0xFFFF8000' is 0 or 0xFFFF8000 -
 *        i.e. a SIGNED 16-bit range, so 32767 is `int' and 32768 is
 *        `long'.
 *    Hence `0x8000' is an int holding -32768 while `32768' is a long.
 *    Classic K&R, and it is decided here and nowhere else.
 *
 *    >> CORRECTION, recorded rather than overwritten.  A first reading
 *    >> of this pass reported a BUG here - that the decimal path jumps
 *    >> over its width test (`beq.b $6378' at 0x00636A does jump over
 *    >> the `andi.l #$ffff0000') and would therefore take `70000' as an
 *    >> int holding 4464.  That is WRONG, and the mistake is worth
 *    >> keeping because of its shape.  The decimal path's own test is
 *    >>        andi.w  #$8000, d0        / masks the LOW WORD only
 *    >>        move.l  d0, -$38(a6)
 *    >>        beq     isint
 *    >> and `andi.w' leaves d0's HIGH word untouched, while `move.l'
 *    >> SETS THE CONDITION CODES FROM THE FULL LONG.  So the `beq' is
 *    >> testing (val & 0xFFFF8000) == 0, not (val & 0x8000) == 0, and
 *    >> the range test is complete after all.  Reading the `beq' as
 *    >> belonging to the `andi.w' - the instruction that looks like it
 *    >> sets the flag - is exactly the "re-read your operands"
 *    >> transcription slip ../BRIEF.md's calibration section warns
 *    >> about, and it produced a plausible, specific, testable and
 *    >> entirely fictional bug.
 *
 * 2. An `l'/`L' suffix forces long and SKIPS the promotion warning; the
 *    warning "constant \"%s\" promoted to long" is gated by
 *    variant[0] & 0x40 (0x006398).  So the warning fires only for an
 *    UNSUFFIXED constant that had to be widened.
 */
short number(int c, int isfloat)
{
    char  buf[38];              /* -0x30(a6) .. -0x0A(a6) */
    char *p = buf;
    long  val = 0;
    int   base = 10, seenexp = 0, nosign = 1, toolong = 0;

    if (isfloat)
        *p++ = '.';
    if (!isfloat && c == '0') {                     /* 0x00617C */
        base = 8;
        c = getc(cc0in);
        if (c == 'x' || c == 'X')
            base = 16;
        else if (c != -1)
            ungetc(c, cc0in);
        c = '0';                        /* restart on a zero digit */
    }
    for (;;) {
        if (base != 16 && c == '.') {               /* 0x0061C4 */
            if (isfloat)
                break;                  /* a second '.' ends it */
            isfloat = 1;
            goto store;
        }
        if (c == '+' || c == '-') {                 /* 0x00627C */
            if (nosign)
                break;
            nosign = 1;
            goto store;
        }
        if (base != 16 && (c == 'e' || c == 'E')) {
            if (seenexp)
                break;
            seenexp = 1;
            nosign = 0;                 /* a sign may follow */
            goto store;
        }
        if (c >= '0' && c <= '9')
            goto store;
        if (base != 16)
            break;
        if ((c >= 'A' && c <= 'F') || (c >= 'a' && c <= 'f'))
            goto store;
        break;
    store:
        if (p < &buf[38])
            *p++ = c;
        else
            toolong = 1;
        if (base == 8)       val <<= 3;
        else if (base == 10) val = (val << 1) + (val << 3);
        else                 val <<= 4;
        if (c >= 'A' && c <= 'F')      c -= 0x37;
        else if (c >= 'a' && c <= 'f') c -= 0x57;
        else                           c -= '0';
        val += c;
        if ((c = getc(cc0in)) == -1)
            break;
    }
    *p = 0;
    if (isfloat || seenexp) {                       /* 0x0062F4 */
        ungetc(c, cc0in);
        if (toolong)
            error("number has too many digits");
        catof(&dconval, buf);                       /* 0x00643C */
        return (token = 3);
    }
    if (c == 'l' || c == 'L')
        goto tolong;                    /* no warning for an explicit L */
    ungetc(c, cc0in);
    if (base != 10 && (val & 0xFFFF0000L))          /* 0x00636C */
        goto promote;
    if (base == 10 && (val & 0xFFFF8000L) != 0
                   && (val & 0xFFFF8000L) != 0xFFFF8000L)   /* 0x006384 */
        goto promote;
    iconval = (short)val;                           /* 0x0063BA */
    return (token = 1);
promote:
    if (variant[0] & 0x40)
        warning("constant \"%s\" promoted to long", buf);
tolong:
    lconval = val;                                  /* 0x006348 */
    return (token = 2);
}

/*
 * modulename - 0x0063D6 [V]
 *
 * The module name for record tag 24: the last path component of the
 * `#'-line file name with any extension stripped.  FOUR separators are
 * recognised - ':' '/' ']' '\\' - which is Coherent, GEMDOS and VMS all
 * at once; one more piece of the portability residue ../GUIDE.md
 * section 5a describes.
 *
 * Note the quirk at 0x00641A: the backward scan for the '.' stops at
 * the start of the component, so a file name with NO extension yields
 * an EMPTY module name.  That is what the code says, not a
 * transcription artefact.
 */
void modulename(char *dst, char *path)
{
    char *start, *dot;

    for (start = path; *start; start++)
        ;
    dot = start;
    while (start > path && start[-1] != ':' && start[-1] != '/'
                        && start[-1] != ']' && start[-1] != '\\')
        start--;
    while (dot > start && *dot != '.')
        dot--;
    while (start < dot)
        *dst++ = *start++;
    *dst = 0;
}

/* ==================================================================== *
 *  R3.  0x00643C .. 0x006963   decimal -> PDP-11 `double'
 *
 *  CORRECTION.  The first pass's [I] list called
 *  "0x00643C 896 b, 0x006964 494 b - the segment / storage assignment
 *  machinery".  Neither is that.  0x00643C's only caller is 0x00632E
 *  inside number(), it takes (double *, char *), and everything it calls
 *  is 8-byte magnitude arithmetic: it is cc0's own `atof'.  0x006964 is
 *  the block-local DECLARATION driver (R4 below) - which is where the
 *  segment choice is made, in three lines.
 * ==================================================================== */

/*
 * The five magnitude primitives.  [V] all five.  The accumulator is
 * `unsigned char m[8]' with m[0] MOST significant.
 */

/* bnshr - 0x006828 - m >>= 1; `carry' becomes the new top bit; returns
 * the bit that fell off the bottom. */
int bnshr(unsigned char *m, int carry)
{
    int i, out;

    for (i = 0; i < 8; i++) {
        out = m[i] & 1;
        m[i] >>= 1;
        if (carry)
            m[i] |= 0x80;
        carry = out;
    }
    return carry;
}

/* bnshl - 0x00687C - m <<= 1; returns the bit shifted out of m[0]. */
int bnshl(unsigned char *m)
{
    int i, carry = 0, in;

    for (i = 7; i >= 0; i--) {
        in = carry;
        carry = (m[i] & 0x80) != 0;
        m[i] = (m[i] << 1) | in;
    }
    return carry;
}

/* bnadd - 0x0068C8 - dst += src; returns the carry out of m[0]. */
int bnadd(unsigned char *dst, unsigned char *src)
{
    int i, c = 0;

    for (i = 7; i >= 0; i--) {
        c += dst[i] + src[i];
        dst[i] = c;
        c = (c >> 8) & 0xFF;
    }
    return c;
}

/* bncopy - 0x006912 */
void bncopy(unsigned char *dst, unsigned char *src)
{
    int i;

    for (i = 0; i < 8; i++)
        dst[i] = src[i];
}

/* bnclear - 0x00693E */
void bnclear(unsigned char *m)
{
    int i;

    for (i = 0; i < 8; i++)
        m[i] = 0;
}

/*
 * fpack - 0x0067BC [V]  -  AND THIS IS WHY THE CLUSTER MATTERS
 *
 * Assemble the finished `double'.  The magnitude is shifted right NINE
 * bits to make room, then
 *      m[0]  = (exp >> 1) & 0x7F;
 *      m[1] |= (exp << 7) & 0x80;
 *      if (neg) m[0] |= 0x80;
 * i.e. the sign in bit 7 of byte 0, an EIGHT-bit exponent spanning bits
 * 6..0 of byte 0 plus bit 7 of byte 1, and 55 bits of fraction after
 * it - and the leading 1 of the normalised magnitude is DISCARDED,
 * because the shift lands it inside the exponent field which is then
 * overwritten.
 *
 * That is DEC `D_floating' exactly: sign(1) + exp(8) + hidden-bit
 * fraction(55).  The bias is visible at catof()'s tail (0x006794,
 * `addi.w #$81'), so the stored exponent is (binary exponent) + 129.
 *
 * ../FLOAT-ABI.md derived the same format from the shipped LIBRARY.
 * This is the CONSTANT PRODUCER agreeing with it, from the other end of
 * the toolchain, with no shared code.
 */
void fpack(double *dst, int neg, int exp, unsigned char *m)
{
    int i;

    for (i = 0; i < 9; i++)
        bnshr(m, 0);
    m[0] = (exp >> 1) & 0x7F;
    m[1] |= (exp << 7) & 0x80;
    if (neg)
        m[0] |= 0x80;
    bncopy((unsigned char *)dst, m);
}

/*
 * catof - 0x00643C [S], 896 bytes.  Structure verified, arithmetic
 * paraphrased.
 *
 * Sign; then a digit loop maintaining an 8-byte magnitude with
 * `m = m*10 + digit' spelled out as
 *      bnshl(m); bncopy(t, m); bnshl(m); bnshl(m); bnadd(m, t);
 *      bnclear(t); t[7] = digit; bnadd(m, t);
 * (2x, then 8x, then +2x, then the digit in the low byte); a binary
 * exponent initialised to 0x40 and bumped whenever the magnitude would
 * overflow; '.' and 'e'/'E' handling that accumulates a decimal
 * exponent; a scaling loop that multiplies or divides by ten as many
 * times as needed - the divide (0x0066E2) is the repeating binary
 * expansion of 1/10, a 32-iteration `bnshr; bnshr / bnshr; bnadd'; a
 * normalisation loop (0x006740) that shifts left until the top bit is
 * set, decrementing the exponent; a round-to-nearest half added at
 * 0x006754; and finally fpack(dst, negative, exponent + 0x81, m).
 */
/* catof   0x00643C  [S], described above */

/* ==================================================================== *
 *  R4.  0x006964 .. 0x006B51   block-local declarations
 * ==================================================================== */

/*
 * localdecls - 0x006964, 494 bytes.  [S] for the declspecs / declarator
 * / declcheck plumbing, [V] for every record it writes and for the
 * segment constants.
 *
 * Called at the head of every compound statement (0x006EB8) and from
 * funcbody (0x000D96).  Loops until declspecs() reports "nothing here".
 *
 * THE SEGMENT RULE FOR A FUNCTION-SCOPE `static' IS DECIDED HERE, and
 * it is a three-way choice on two source properties:
 *      readonly              -> segment 2  ("pure", cc3's .shrd)
 *      has an initialiser    -> segment 4  ("data", cc3's .prvd)
 *      neither               -> segment 5  ("bss",  cc3's .bssd)
 * cc0 then setseg()s back to 0 ("code").  So the data/bss split is a
 * FRONT-END decision and it is visible in the record stream as a pair
 * of tag-23 records bracketing the storage.
 */
void localdecls(void)
{
    SYM   *s;
    SYM   *decl;                /* -0x04  declarator()'s symbol      */
    TLIST *dtl;                 /* -0x0C  declarator()'s type chain  */
    TLIST *stl;                 /* -0x08  declspecs()' type chain    */
    long   x;                   /* -0x10  declspecs()' tag block     */
    short  class;               /* -0x16 */
    short  type;                /* -0x1A */
    short  quals;               /* -0x14 */
    short  seg;                 /* -0x12 */

    for (;;) {
        declspecs(&class, &type, &stl, &x, &quals);     /* 0x004480 */
        if (class == 0 && type == 0 && quals == 0)
            return;                                     /* 0x00699A */
        if (token == 0x66) { gettoken(); continue; }     /* a stray ';' */
        if (class == 0) class = 1;                       /* default auto */
        if (type  == 0) type  = TY_INT;                  /* default int  */
        for (;;) {
            if (!declarator(&decl, &dtl, stl, class, 0))
                goto nextsym;                           /* 0x0069DA */
            s = declcheck(decl, class, type, dtl, x, quals, 0, 0L);
            if (s->s_class == 2) {                      /* block static */
                seg = 2;                                /* pure */
                if (!(quals & 1))                       /* not readonly */
                    seg = (token == O_ASSIGN) ? 4 : 5;  /* data : bss  */
                setseg(seg);                            /* 0x006A4A */
                puteven();                              /* 0x0007AE */
                s->s_value = newlab();                  /* 0x0024E4 */
                s->s_seg   = seg;
                if (token == O_ASSIGN) {
                    gettoken();
                    putautos();                         /* 0x00048E */
                    initialiser(s, s->s_tlist, 0, 1);   /* 0x0054A2 */
                } else {
                    putbyte(6);                         /* tag 6 */
                    putword(symsize(s));
                }
                setseg(0);                              /* back to code */
            }
            if (s->s_class == 1 || s->s_class == 12) {  /* auto / reg */
                allocauto(s);                           /* 0x0001EC */
                if (token == O_ASSIGN) {
                    gettoken();
                    putautos();
                    initialiser(s, s->s_tlist, 0, 0);
                }
            }
        nextsym:
            dbgsym(s);                                  /* 0x0017C0 */
            if (token != O_COMMA)
                break;
            gettoken();
        }
        tagrelease(type, x);                            /* 0x000E58 */
        expect(0x66);                                   /* ';' */
    }
}

/* ==================================================================== *
 *  R5.  0x006B52 .. 0x006E4B   the size wrappers
 *
 *  tsize(), tsize1(), isincomplete(), sizeunknown() and sizeguess() are
 *  transcribed near the head of this file.  Re-read here instruction by
 *  instruction, with two CORRECTIONS:
 *
 *  (a) tsize()'s second parameter is the TAG BLOCK POINTER (a symbol's
 *      s_x, a node's e_x), not a `SYM *'.  The earlier text's
 *      `*(short *)((char *)sym + 4)' is numerically right - it is
 *      TAG.t_size - but the parameter's identity was wrong.  Verified
 *      from all three call sites, which push (s_type, s_x, s_tlist) or
 *      (e_type, e_x, e_tlist).
 *  (b) the pointer size is not `sizetab[TY_PTR]' computed at run time:
 *      0x006CE2 reads the fixed word at DATA 0x00A7DA as an absolute
 *      address, and 0x00A7CC + 7*2 = 0x00A7DA.  Same value, and an
 *      independent confirmation of sizetab[]'s base.
 *
 *  There are THREE wrappers, not one; symsize and symsize2 are already
 *  declared above by an earlier part and are written out here.
 * ==================================================================== */

/* symsize - 0x006B52 [V], 6 callers - sizeof a declared object.  The
 * only place cc0 guesses a size: an `extern' (class 5) whose size came
 * out zero gets sizeguess(name, 0). */
short symsize(SYM *s)
{
    short n = tsize(s->s_type, (SYM *)s->s_x, s->s_tlist);  /* 0x006B6E */

    if (n == 0 && s->s_class == 5)
        return sizeguess(s->s_name, 0);                     /* 0x006B8C */
    return n;
}

/* symsize2 - 0x006C02 [V], 2 callers, both in the initialiser parser.
 * As symsize() but with the derivation list overridden - that is how the
 * initialiser walker asks for the size of one array row. */
short symsize2(SYM *s, TLIST *tl)
{
    short n = tsize(s->s_type, (SYM *)s->s_x, tl);

    if (n == 0 && s->s_class == 5)
        return sizeguess(s->s_name, 0);
    return n;
}

/* ==================================================================== *
 *  R6.  0x006E4C .. 0x00769B   THE STATEMENT PARSER
 * ==================================================================== */

/*
 * statement - 0x006E4C, 2 128 bytes.  [V] for every record it writes
 * and for the control flow of all fifteen arms; [S] for the exact frame
 * slots of its locals.
 *
 * WHAT THIS FUNCTION ESTABLISHES - the most valuable thing in this range
 * after the output primitives:
 *
 *  *  ALL CONTROL FLOW IS ALREADY LABELS AND JUMPS by the time cc0 is
 *     done.  There is no `if' or `while' node anywhere in the tree; the
 *     tree only ever holds EXPRESSIONS, handed to outrecord() as tags
 *     14/15/16/18/21/22.  Everything else is tag 2 (define a label) and
 *     tag 11 (jump).  So structured control flow is ERASED HERE, in the
 *     front end, and cc1's instruction selector never sees it.
 *
 *  *  LOOP ROTATION IS A FRONT-END DECISION, and the three loops get
 *     three different shapes:
 *        while:  Lc: jf Lb,cond;  body;  jump Lc;  Lb:
 *        do:     Lt: body;  Lc: jt Lt,cond;  Lb:
 *        for:    [init];  jump Lt;  Lc: [incr];  Lt: jf Lb,cond;
 *                body;  jump Lc;  Lb:
 *     `for' emits its increment BEFORE the test and jumps over it on
 *     entry (0x00748E); `while' does not rotate at all.  Nothing
 *     downstream chooses this.
 *
 *  *  `break' AND `continue' ARE JUST LABEL NUMBERS in two globals
 *     (0x00BF5E, 0x00BF60), saved and restored around each construct.
 *     `switch' saves only the BREAK label - which is exactly why
 *     `continue' inside a `switch' inside a loop continues the loop.
 *
 *  *  A `return e' WHOSE CONVERSION IS A NO-OP IS RETYPED IN PLACE by
 *     settype() (0x007610) instead of being wrapped.  So `return'
 *     inserts a Conversion node only when the representation really
 *     changes, and a same-width signedness change is invisible.
 *
 *  *  `switch (p)' ON A POINTER GETS A CONVERSION NODE WITH A POINTER
 *     SCALE (0x007236), which fixtree() then lowers to a DIVIDE.  So
 *     switching on a pointer silently divides it by the pointee size.
 *     [V] on the instructions; the consequence is a prediction.
 *
 *  *  A `switch' with no `default:' uses the BREAK label as the default
 *     (0x0072FC), so the tag-17 record always names a real label.
 */
void statement(void)
{
    NODE  *e, *einit, *econd, *eincr;
    short  l1, l2, savebrk, savecont, t;
    struct swblock *saveswp;

again:
    dbgstmt(token, lineno);                             /* 0x006E60 */
    switch (token) {            /* table DATA 0x00A656, 15 real keys */

    case -1:                                            /* 0x006E8A */
        error("unexpected end of file");
        return;

    case 0x66:                                          /* ';' */
        gettoken();
        return;

    case 0x6A:                                          /* '{' 0x006EA6 */
        gettoken();
        savelocals();                                   /* 0x000160 */
        blevel++;
        localdecls();                                   /* 0x006964 */
        putautos();                                     /* 0x00048E */
        while (token != -1 && token != 0x6B)
            statement();
        expect(0x6B);                                   /* '}' */
        blevel--;
        popscope();                                     /* 0x000E8E */
        dbgstmt(0x6B, lineno);
        restlocals();                                   /* 0x00019C */
        return;

    case 0xB1:                                          /* break */
        gettoken();
        if (breaklab == 0)
            error("break not in a loop");
        putjump(breaklab);
        goto semi;

    case 0xAE:                                          /* continue */
        gettoken();
        if (contlab == 0)
            error("continue not in a loop");
        putjump(contlab);
        goto semi;

    case 0xB2:                                          /* case 0x006F66 */
        gettoken();
        treereset();
        stmtdepth++;                                    /* 0x00BDCE */
        t = constexpr();                                /* 0x003A0A */
        stmtdepth--;
        expect(O_COLON);
        if (swp == 0) {
            error("case not in a switch");
            goto again;
        }
        addcase(t);                                     /* 0x00786C */
        goto again;

    case 0xA6:                                          /* default 0x006FBE */
        gettoken();
        expect(O_COLON);
        if (swp == 0) {
            error("default label not in a switch");
            goto again;
        }
        if (swp->w_deflab)
            error("only one default label allowed");
        swp->w_deflab = newlab();                       /* 0x0024E4 */
        goto again;

    case 0xAA:                                          /* goto 0x00700E */
        gettoken();
        if (token != 0x70) {
            error("missing label name in goto");
            skipjunk();                                 /* 0x00601A */
            return;
        }
        gotolabel();                                    /* 0x0077FA */
        gettoken();
        goto semi;

    case 0xAB:                                          /* if 0x007046 */
        gettoken();
        e = parenexpr();                                /* 0x00774C */
        truthcheck(e);
        l1 = nextlabel();
        outrecord(22, l1, e);                           /* jump if false */
        statement();
        if (token == 0xA9) {                            /* else */
            l2 = nextlabel();
            putjump(l2);
            putlab(l1);
            gettoken();
            statement();
            putlab(l2);
        } else
            putlab(l1);
        return;

    case 0xA7:                                          /* do 0x0070BE */
        savebrk = breaklab;  savecont = contlab;
        breaklab = nextlabel();
        contlab  = nextlabel();
        l1 = newlab();                      /* allocate AND define here */
        gettoken();
        statement();
        putlab(contlab);
        dbgstmt(token, lineno);
        expect(0xB0);                                   /* while */
        e = parenexpr();
        truthcheck(e);
        outrecord(21, l1, e);                           /* jump if true */
        putlab(breaklab);
        expect(0x66);                                   /* ';' */
        contlab = savecont;  breaklab = savebrk;
        return;

    case 0xB0:                                          /* while 0x007178 */
        savebrk = breaklab;  savecont = contlab;
        breaklab = nextlabel();
        contlab  = newlab();                /* defined right here */
        gettoken();
        e = parenexpr();
        truthcheck(e);
        outrecord(22, breaklab, e);
        statement();
        putjump(contlab);
        putlab(breaklab);
        contlab = savecont;  breaklab = savebrk;
        return;

    case 0xAD:                                          /* switch 0x0071F0 */
        gettoken();
        e = parenexpr();
        t = etype(e);
        if (t > TY_UINT)
            error("switch of non integer");
        if (t != TY_INT) {
            NODE *scale = 0;
            if (t == TY_PTR)
                scale = mkicon(eltsize(e));             /* 0x007236 */
            e = mkconv(e, TY_INT, (TLIST *)0, 0L, scale);
        }
        outrecord(16, 0, e);                            /* switch expression */
        saveswp = swp;
        swp = (struct swblock *)xalloc(4);              /* 0x007284 */
        swp->w_deflab = 0;
        swp->w_ncase  = 0;
        savebrk = breaklab;
        breaklab = nextlabel();
        statement();
        putjump(breaklab);
        if (swp->w_deflab == 0 && swp->w_ncase == 0)
            warning("empty switch");
        if (swp->w_deflab == 0)
            swp->w_deflab = breaklab;
        putbyte(17);                                    /* 0x00730A */
        putword(swp->w_deflab);
        putword(swp->w_ncase);
        for (t = 0; t < swp->w_ncase; t++) {
            putword(swp->w_case[t].c_value);            /* 0x00735A */
            putword(swp->w_case[t].c_label);            /* 0x007376 */
        }
        putlab(breaklab);
        breaklab = savebrk;
        free((char *)swp);
        swp = saveswp;
        return;

    case 0xAF:                                          /* for 0x0073B8 */
        gettoken();
        expect(0x6E);                                   /* '(' */
        treereset();
        einit = 0;
        if (token != 0x66) einit = exprline();
        expect(0x66);
        econd = 0;
        if (token != 0x66) { econd = exprline(); truthcheck(econd); }
        expect(0x66);
        eincr = 0;
        if (token != 0x6F) eincr = exprline();
        expect(0x6F);                                   /* ')' */
        savebrk = breaklab;  savecont = contlab;
        breaklab = nextlabel();
        contlab  = nextlabel();
        if (einit)
            outrecord(15, 0, einit);
        l1 = 0;
        if (eincr) { l1 = nextlabel(); putjump(l1); }
        putlab(contlab);
        if (eincr) { outrecord(15, 0, eincr); putlab(l1); }
        if (econd)
            outrecord(22, breaklab, econd);
        statement();
        putjump(contlab);
        putlab(breaklab);
        contlab = savecont;  breaklab = savebrk;
        return;

    case 0xAC:                                          /* return 0x0074E0 */
        gettoken();
        if (token == 0x66)                              /* bare `return;' */
            goto retjump;
        treereset();
        e = exprline();
      { NODE *c = (NODE *)talloc(sizeof(NODE));         /* 0x007504 */
        c->e_op    = O_CONV;
        c->e_type  = curfunc->s_type;
        c->e_tlist = curfunc->s_tlist->t_next;    /* skip the FUNC cell */
        c->e_x     = curfunc->s_x;
        if (c->e_tlist == 0 && c->e_type == TY_VOID) {
            error("return(e) illegal in void function");
            goto semi;
        }
        if (etype(c) == TY_STRUCT || etype(e) == TY_STRUCT)
            if (c->e_type != e->e_type || c->e_tlist != e->e_tlist
                                       || c->e_x != e->e_x)
                error("return type/function type mismatch");
        if (cvtok(etype(e), etype(c)))
            settype(e, c->e_type, c->e_tlist, c->e_x);  /* in place */
        else {
            c->e_left = e;
            e = c;                                      /* wrap */
        }
        outrecord(14, 0, e); }                          /* 0x007630 */
    retjump:
        putjump(retlabel);                              /* 0x00BF6A */
        goto semi;

    case 0x70:                                          /* ident 0x007642 */
        if (peekch(':')) {                              /* a LABEL */
            label();                                    /* 0x007786 */
            gettoken();                     /* eat the identifier */
            gettoken();                     /* eat the ':'        */
            goto again;
        }
        /* falls through - an expression statement */
    default:                                            /* 0x007668 */
        treereset();
        e = exprline();
        outrecord(15, 0, e);                            /* effect expression */
    semi:
        expect(0x66);                                   /* ';' */
        return;
    }
}

/*
 * truthcheck - 0x00769C [V], 176 bytes, 6 callers.
 *
 * Purely diagnostic - it changes no node.  Two of its three warnings are
 * variant-gated, and THIS is where variant[0] bit 0x08 and variant[1]
 * bit 0x01 live.  (The variant map near the head of this file lists
 * 0x007702 as "[I] inside the diagnostic printer"; that is wrong - the
 * diagnostic printer is 0x007BCE and 0x007702 is here.)
 */
void truthcheck(NODE *e)
{
    short t  = etype(e);
    short op = e->e_op;

    if (t >= TY_STRUCT && t <= TY_UNIONF)               /* 13..16 */
        error("structure or union used in truth context");
    if (variant[1] & 0x01)                              /* 0x0076D4 */
        if (op == N_ICON || op == N_LCON || op == N_FCON)
            strictwarn("constant used in truth context");
    if (variant[0] & 0x08)                              /* 0x007702 */
        if ((t >= TY_PTR && t <= TY_DOUBLE)             /* 7..11 */
            || (op == O_EQ && e->e_left->e_type == TY_DOUBLE))
            strictwarn("risky type in truth context");
}

/* parenexpr - 0x00774C [V] - `( expr )'.  Rewinds the tree arena first,
 * and exprline() writes a tag-13 line-number record before parsing. */
NODE *parenexpr(void)
{
    NODE *e;

    expect(0x6E);                                       /* '(' */
    treereset();
    e = exprline();                                     /* 0x00252E */
    expect(0x6F);                                       /* ')' */
    return e;
}

/*
 * label - 0x007786 [V]  -  a label DEFINITION, `name:'
 *
 * Labels live in name space 2 at level 1, so a label is function scoped
 * however deeply nested - exactly what C requires, and it costs no
 * extra machinery.  This also pins two storage classes: class 8 is a
 * DEFINED label and class 9 is one that has only been jumped to.
 */
void label(void)
{
    SYM *s = install(2, 1);                             /* 0x001084 */

    if (s->s_class == 0 || s->s_class == 9) {
        if (s->s_class == 0)
            s->s_value = nextlabel();
        s->s_class = SC_LABEL;                          /* 8 */
        putlab(s->s_value);
        dbglabel(s);                                    /* 0x0016C0 */
    } else
        error("illegal label \"%s\"", s->s_name);
}

/* gotolabel - 0x0077FA [V] - the label REFERENCE in a `goto'. */
void gotolabel(void)
{
    SYM *s = install(2, 1);

    if (s->s_class == 0) {
        s->s_class = 9;                     /* used, not yet defined */
        s->s_value = nextlabel();
    } else if (s->s_class != 8 && s->s_class != 9)
        error("identifier \"%s\" is not a label", s->s_name);
    putjump(s->s_value);
    s->s_flags |= 4;                                    /* referenced */
}

/*
 * addcase - 0x00786C [V], 324 bytes  -  one `case' constant.
 *
 * The case list is a flat array grown 32 entries at a time (xalloc a
 * bigger block, copy, free the old one).  Each entry is four bytes,
 * LABEL FIRST then VALUE - the OPPOSITE of the order they are written
 * in (see the tag-17 writer in statement()); be careful of that when
 * decoding either side.
 *
 * The duplicate scan is linear over the whole list, so an n-case switch
 * costs O(n^2) here.  cc0 does NOT sort the cases: the order in the
 * tag-17 record is source order, and the choice between a jump table
 * and a linear search is made downstream from that.
 */
void addcase(int v)
{
    int i, n;
    struct swcase  *cp;
    struct swblock *old;

    n  = swp->w_ncase;
    cp = swp->w_case;
    for (i = n; --i >= 0; cp++)
        if (cp->c_value == v) {
            error("duplicated case constant");
            return;
        }
    n  = swp->w_ncase;
    cp = &swp->w_case[n];
    if (n % 32 == 0) {                                  /* 0x0078DE */
        old = swp;
        swp = (struct swblock *)xalloc((n + 32) * 4 + 4);
        swp->w_ncase  = old->w_ncase;
        swp->w_deflab = old->w_deflab;
        for (i = 0; i < old->w_ncase; i++)
            swp->w_case[i] = old->w_case[i];
        free((char *)old);
        cp = &swp->w_case[swp->w_ncase];
    }
    cp->c_value = v;
    cp->c_label = newlab();                 /* allocates AND emits tag 2 */
    swp->w_ncase++;
}

/* ==================================================================== *
 *  R7.  0x0079B0 .. 0x007B34   THE RECORD-STREAM PRIMITIVES
 *
 *  Everything cc0 puts in its output file goes through putbyte().  All
 *  54 of its call sites were enumerated; the complete tag inventory and
 *  each tag's exact payload are in record-writer.md.
 * ==================================================================== */

/*
 * putbyte - 0x0079B0 [V], 54 callers.  putc() with an error check.
 * Note the mask: the argument is a word and only its low byte reaches
 * the file, so putbyte(-1) and putbyte(255) are indistinguishable.
 */
void putbyte(int c)
{
    if (putc(c & 0xFF, cc0out) == EOF)                  /* libc 0x0086E4 */
        fatalerr("temporary file write error");
}

/*
 * putdouble - 0x0079F0 [V], one caller (0x004104, the `Dcon' leaf).
 * Eight bytes in memory order.  The count is a literal 8 in d7, so this
 * is not a general block writer - it exists only to write a `double'.
 */
void putdouble(char *p)
{
    int i;

    for (i = 8; i > 0; i--)
        putbyte(*p++);
}

/*
 * putword - 0x007A1A [V], 33 callers
 * putlong - 0x007A4A [V], 1 caller (the `Lcon' leaf)
 *
 * Both spill the value into a stack slot and then write its bytes in
 * MEMORY ORDER - 68000 big-endian, most significant byte first.
 *
 * SO THE cc0/cc1 RECORD STREAM IS PLAIN BIG ENDIAN, and it is the one
 * format in this toolchain that is NOT in the PDP-11 byte order
 * ../GUIDE.md section 2a describes.  cc0 contains no swapper at all.
 * That is consistent - this stream never leaves the machine, while
 * object files and archives do - but it is exactly the assumption that
 * would sink a decoder written from the guide alone.  It also confirms
 * cc3's reader, which byte-assembles big-endian.
 */
void putword(int v)
{
    short t = v;
    char *p = (char *)&t;
    int i;

    for (i = 2; i > 0; i--)
        putbyte(*p++);
}

void putlong(long v)
{
    long  t = v;
    char *p = (char *)&t;
    int i;

    for (i = 4; i > 0; i--)
        putbyte(*p++);
}

/*
 * nextlabel - 0x007A7A [V], 13 callers.  `return ++labelno;'
 * Label numbers start at 1, are per translation unit and are never
 * reset.  `newlabel()' (0x0024E4) is nextlabel() followed by putlab(),
 * i.e. allocate AND define; the sites that need to place the label
 * later call this one.
 */
short nextlabel(void)
{
    return ++labelno;                                   /* 0x00D2FA */
}

/*
 * setseg - 0x007A8E [V], 7 callers.  RECORD TAG 23.
 *
 * Sets the current output segment, emits a tag-23 record ONLY when it
 * actually changes, and returns the previous segment.  `curseg' is the
 * word at 0x00BA46 that main() sets to -1 - which guarantees the first
 * setseg() of a run always emits.
 *
 * The payload is ONE BYTE, written with putbyte, which agrees with
 * cc3's reader (`b segment') and with nothing word sized.
 */
short setseg(int seg)
{
    short old = curseg;                                 /* 0x00BA46 */

    curseg = seg;
    if (old != seg) {
        putbyte(23);
        putbyte(seg);
    }
    return old;
}

/*
 * putname - 0x007ACC [V], 4 callers: the tag-4/5 label records, the
 * tag-25 `.comm' record, and the `Gid' leaf of an expression.
 *
 * Writes the name AND APPENDS AN UNDERSCORE before the NUL.  That is
 * MWC's C-to-assembler name mangling (`main' -> `main_', as in
 * disk2/CRTS0.S's `jsr main_'), and it happens HERE, in the front end.
 * So every symbol name in the record stream already carries the
 * underscore and cc3's `Gid' dump prints it - something cc3's own
 * description of the stream does not mention.
 */
void putname(char *s)
{
    while (*s)
        putbyte(*s++);
    putbyte('_');
    putbyte(0);
}

/*
 * putstring - 0x007B0C [V], 5 callers.
 * A plain NUL-terminated string, no underscore.  Used for the file name
 * (tag 1), the module name (tag 24) and the debug records' names
 * (tag 27) - i.e. for things that are TEXT rather than linker symbols.
 * The loop writes the byte and then tests it, so the NUL is always in
 * the file.
 */
void putstring(char *s)
{
    int c;

    do {
        c = *s++;
        putbyte(c);
    } while (c);
}

/* ==================================================================== *
 *  R8.  0x007B36 .. 0x007D41   DIAGNOSTICS
 *
 *  Four thin wrappers over one formatter - Mark Williams' shared error
 *  module; cc3 has the same four entry points.
 *
 *  The original varargs convention is `&first_named_argument' passed as
 *  a `char *' that the formatter walks itself.  Rewritten with
 *  <stdarg.h> below so that it compiles; 1986 had no such header.
 * ==================================================================== */

/* error - 0x007B36 [V], 98 callers.  No prefix, and it counts. */
void error(char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    report(fmt, (char *)ap, (char *)0, 0);
    va_end(ap);
    errcount++;
}

/* warning - 0x007B5A [V], 7 callers. */
void warning(char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    report(fmt, (char *)ap, "Warning", 0);
    va_end(ap);
}

/* strictwarn - 0x007B7C [V], 9 callers; every one variant-gated. */
void strictwarn(char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    report(fmt, (char *)ap, "Strict", 0);
    va_end(ap);
}

/* fatalerr - 0x007B9E [V], 5 callers.  exit(2), not exit(1). */
void fatalerr(char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    report(fmt, (char *)ap, "Fatal error", 1);
    va_end(ap);
    exit(2);
}

/*
 * report - 0x007BCE [V], 314 bytes.  cc0's own printf.  Three facts
 * worth having:
 *
 *  1. IT WRITES TO STDOUT (the FILE * at 0x00BB44), not stderr.  Only
 *     usage() uses stderr (0x00BB5E).  So cc0's diagnostics land in the
 *     driver's OUTPUT stream.
 *  2. variant[1] & 0x40 SILENCES EVERY DIAGNOSTIC, fatal ones included
 *     (the message, not the exit).  cc3's variant byte 1 bit 0x40 does
 *     exactly the same job - one convention across the passes.
 *  3. It understands three conversions and nothing else: `%d' (a word),
 *     `%s' (a pointer) and `%p' (a long, printed with printf's "%lx").
 *     Any other letter after `%' prints itself, which is how "%%"
 *     works.  That is why every diagnostic in strings.txt uses only
 *     those three.
 *
 * The "In %s: " prefix appears only for a FATAL diagnostic and names
 * `progname' (0x00BA4A = "cc0"), so a fatal reads
 *      12: foo.c: In cc0: Fatal error: Out of space
 */
void report(char *fmt, char *argp, char *kind, int isfatal)
{
    int c;

    if (variant[1] & 0x40)                              /* 0x007BD6 */
        return;
    if (lineno)
        printf("%d: ", lineno);                         /* to stdout */
    if (srcfile[0])
        printf("%s: ", srcfile);
    if (isfatal && progname)
        printf("In %s: ", progname);
    if (kind)
        printf("%s: ", kind);
    while ((c = *fmt++) != 0) {
        if (c != '%') {
            putchar(c);
            continue;
        }
        switch (c = *fmt++) {           /* table DATA 0x00A6B6, 3 keys */
        case 'd':                                       /* 0x007CAC */
            printf("%d", *(short *)argp);   argp += 2;  break;
        case 's':                                       /* 0x007CC4 */
            printf("%s", *(char **)argp);   argp += 4;  break;
        case 'p':                                       /* 0x007CD8 */
            printf("%lx", *(long *)argp);   argp += 4;  break;
        default:
            putchar(c);                                 break;
        }
    }
    putchar('\n');
}

/*
 * icerror - 0x007D08 [V], 2 callers.  AND IT IS cc3's `ierror' EXACTLY.
 *
 * The body is
 *      move.l $8(a6), d0        / the caller's message pointer
 *      subi.l #$0, d0
 *      ext.l  d0                / KEEP ONLY THE LOW 16 BITS, sign-extended
 *      fatalerr("Internal compiler error: %p", d0)
 * so it takes a `char *' message, THROWS THE MESSAGE AWAY and prints
 * the low half of its ADDRESS in hex.  Its own callers are variadic on
 * top of that - icerror2() (0x001C08) calls it with a format string and
 * a line number, and the line number is never looked at.
 *
 * ../CC3/intermediate-format.md records the same behaviour in cc3
 * ("discards its caller's message and argument"), reached by reading
 * cc3.  Finding the identical routine in cc0 confirms it is not a
 * transcription slip in either pass but a shared, shipped bug in Mark
 * Williams' error module: every internal compiler error in this
 * toolchain reports a DATA address instead of a message.  So the
 * earlier prototype in the forward block above, `icerror(char *s)', is
 * right and needs no correction.
 */
void icerror(char *s)
{
    fatalerr("Internal compiler error: %p", (long)(short)(long)s);
}

/* fatal - 0x007D2C [V], 2 callers: talloc() and xalloc(). */
void fatal(char *unused)
{
    fatalerr("Out of space");
}

/*
 * ## PART R corrections to the first pass's "not reconstructed" list
 *
 *  - "0x00643C 896 b, 0x006964 494 b - the segment / storage assignment
 *    machinery": wrong on both counts.  See R3 and R4.
 *  - "0x0007AE (30 b) is not [transcribed]": it is puteven(), and PART
 *    P1 has it.
 *  - "0x005A80-0x00643B 2492 b the WHOLE lexer": transcribed (R2).
 *  - "0x006E4C-0x00769B 2128 b the WHOLE statement parser": R6.
 *  - "0x00769C-0x007D41 1702 b labels, switch tables, diagnostics": R6
 *    and R7/R8.
 *  - `fixtree' is called as fixtree(e, tag, -1), not fixtree(e, -1,
 *    tag): outrecord pushes -1 first, then the tag, then the node
 *    (0x004038).
 *  - variant[0] bit 0x08 is not "inside the diagnostic printer" - it
 *    gates "risky type in truth context" in truthcheck() (0x007702).
 *    variant[1] bit 0x01 gates "constant used in truth context"
 *    (0x0076D4), and variant[1] bit 0x40 silences report() (0x007BD6).
 *  - 0x00BA46 is `curseg', not unidentified; 0x00D2FA is `labelno';
 *    0x00BCFE..0x00BD3D is `srcfile'; 0x00BE4A is `modulewritten'.
 *
 * ## What is still not reconstructed in 0x00593C-0x007DA7
 *
 *   0x00643C-0x006827   catof()'s scaling, normalisation and rounding
 *                       loops are [S].  The five magnitude primitives
 *                       and fpack() are [V].
 *   0x006964-0x006B51   localdecls() is [S] for its declspecs /
 *                       declarator / declcheck plumbing; the record
 *                       emission and the segment constants are [V].
 *   0x006E4C-0x00769B   statement() is [V] for every record it writes
 *                       and for all fifteen arms' control flow; the
 *                       frame slots of its locals are [S].
 */

/* ================================================================== *
 *  P1-6.  Declaration legality               0x001CD0 .. 0x002381
 * ================================================================== */

/*
 * declcheck - 0x001CD0 [V]
 *
 * The routine the first pass named declcheck() and left as a stub, and
 * the one the C-part declares variadically as dclcheck().  It has EIGHT
 * parameters; callers outside the struct parser pass six (0x12 bytes) and
 * the struct parser passes eight (0x18 bytes at 0x004EEC).  That is
 * legitimate K&R: only the member path reads arguments 7 and 8, and the
 * member path is only reached when the class is a member class.
 *
 * What it does, in order:
 *
 *  1. FUNCTION declarators.  A function declared `auto', as a stack
 *     parameter, or `static' inside a block becomes class 5; an `extern'
 *     or plain external function becomes class 5 too if it is only a
 *     DECLARATION (the next token is `;' or `=').  So class 5 means "a
 *     function declared here, with no body and no storage", which is why
 *     extdef() emits nothing for it and dbgflush() describes it at end
 *     of file.
 *
 *     Then, if the function returns a plain scalar, THE RETURN TYPE IS
 *     PROMOTED through promote[] - unless the declaration is `alien'
 *     (quals & 2), except that `float' is promoted anyway.  That is the
 *     only semantic content `alien' has beyond the segment number: an
 *     alien function may return a char or a short as itself, a C
 *     function may not.
 *
 *     Finally a function declared inside a block is moved to file scope
 *     by globalize().
 *
 *  2. `void'.  Legal only as a function's return type: the test is
 *     endsinfunc(tl) (0x002382), which asks whether the LAST cell of the
 *     derivation list is TL_FUNC.  So `void x;' and - note - `void *p;'
 *     are both "illegal use of \"void\" type", while `void f();' and
 *     `void (*fp)();' are fine.  MWC 1.0.4 has no `void *'.
 *
 *  3. The derivation list is walked once (3-arm jump table at DATA
 *     0x00A2AE on t_kind, so only kinds 0..2 have checks and TL_FLEX is
 *     exempt) for "function cannot return an array", "function cannot
 *     return a function", "cannot declare array of functions" and
 *     "bad flexible array declaration".
 *
 *  4. Parameters.  A class-6 symbol is a parameter NAME collected by
 *     declarator() but not yet typed.  Typing it decays an array
 *     parameter to a pointer IN PLACE (t_kind 2 -> 0, dim 0), rejects a
 *     function parameter, and PROMOTES a scalar parameter's type - so
 *     `f(c) char c;' really does receive an int.  Declaring something
 *     that is not a parameter with class 19/20 is "identifier \"%s\" is
 *     not a parameter".
 *
 *  5. Redeclaration.  Every mismatch bumps a counter and the counter is
 *     reported once, at the end, as "identifier \"%s\" is being
 *     redeclared".  Two declarations with external linkage may differ
 *     only in that one of them is class 5, in which case the other
 *     class wins.
 *
 *  6. Commit.  Class, type, tlist and line are stored, the quals word is
 *     OR-ed into s_flags, `alien' forces s_seg = 8 and is only allowed
 *     on an external function, the old tag block is released and the new
 *     one referenced (t_ref++), and a tag class runs
 *     fixupincomplete().  An enum constant's value goes to s_value; a
 *     member's field width, byte offset and bit offset go to s_fwidth,
 *     s_value and s_foff, with "member \"%s\" is not addressable" when
 *     the byte offset exceeds 32767.
 */
/* K&R definition on purpose: callers pass six, seven or eight arguments
 * (0x004906 six, 0x005202 seven, 0x004EEC eight) and only the member
 * path reads the last two.  A prototype would make the six-argument
 * calls illegal in any modern compiler; the 1986 source cannot have had
 * one. */
SYM *declcheck(s, class, type, tl, x, quals, fwidth, bitoff)
SYM   *s;
short  class, type;
TLIST *tl;
long   x;
short  quals, fwidth;
long   bitoff;
{
    short nredecl = 0;                          /* -0x06 */
    short isarray = 0, isfunc = 0;              /* -0x02, -0x04 */
    short oldtype, oldclass;                    /* -0x0a, -0x08 */
    long  byteoff;                              /* -0x0e */
    TLIST *p, *nx;

    if (tl != 0 && tl->t_kind == TL_FUNC) {
        if (class == 1 || class == 19 || class == 2)
            class = 5;
        else if ((class == 4 || class == 3)
                 && (token == 0x66 || token == 0x3D))
            class = 5;
        if (tl->t_next == 0) {
            if (!(quals & 2) || type == TY_FLOAT)
                type = promote[type];
        }
        if (s->s_level > 0)
            s = globalize(s);
    }
    if (class != 11 && type == TY_VOID && !endsinfunc(tl)) {
        error("illegal use of \"void\" type");
        type = TY_INT;
    }
    for (p = tl; p; p = p->t_next) {
        switch (p->t_kind) {
        case TL_ARRAY:
            if (isarray)
                error("function cannot return an array");
            nx = p->t_next;
            if (nx && nx->t_kind == TL_ARRAY && nx->t_dim == 0)
                error("bad flexible array declaration");
            isfunc = 1;  isarray = 0;
            break;
        case TL_FUNC:
            if (isarray)
                error("function cannot return a function");
            else if (isfunc)
                error("cannot declare array of functions");
            isfunc = 0;  isarray = 1;
            break;
        case TL_PTR:
            isfunc = 0;  isarray = 0;
            break;
        default:                                /* TL_FLEX: no checks */
            break;
        }
    }
    if (isarray && !isaggregate(type))
        notkr();                                /* 0x00250A */

    oldtype  = s->s_type;
    oldclass = s->s_class;

    if (oldclass == 6) {                        /* a parameter name */
        if (tl == 0) {
            type = promote[type];
            if (isaggregate(type))
                notkr();
        } else if (tl->t_kind == TL_ARRAY) {
            tl->t_kind = TL_PTR;                /* decays in the DECLARATION */
            tl->t_dim  = 0;
        } else if (tl->t_kind != TL_PTR)
            error("functions cannot be parameters");
        goto commit;
    }
    if (class == 19 || class == 20) {
        error("identifier \"%s\" is not a parameter", s->s_name);
        class = 1;
        goto commit;
    }
    if ((class == 1 || class == 12)
        && tl && tl->t_kind == TL_ARRAY && tl->t_dim == 0)
        error("cannot declare flexible automatic array");

    if (oldtype != 0 && oldtype != type && !ismember(oldclass))
        nredecl++;
    else if (oldclass == 7) {                   /* implicitly declared fn */
        if (tl == 0 || tl->t_kind != TL_FUNC || quals != 0)
            nredecl++;
    } else if (oldclass == 18 && class == 18) {
        if (s->s_value != fwidth)
            nredecl++;
    } else if (ismember(oldclass) && ismember(class)) {
        byteoff = (unsigned long)bitoff >> 3;
        if (byteoff > 0x7FFFL)
            error("member \"%s\" is not addressable", s->s_name);
        if (fwidth != s->s_fwidth
            || byteoff != s->s_value
            || (bitoff & 7) != s->s_foff)
            nredecl++;
    } else if (isextclass(oldclass) && isextclass(class)) {
        if (oldclass == 5 || class == 5) {
            if (class == 5)
                class = oldclass;
        } else
            nredecl++;
    } else if (oldclass != 0)
        nredecl++;

commit:
    if (oldclass != 0 && (quals & s->s_flags) != quals)
        nredecl++;
    s->s_class = class;
    s->s_type  = type;
    tlfree(s->s_tlist);                         /* 0x0052D4 */
    s->s_tlist = tl;
    s->s_line  = lineno;
    s->s_flags |= quals;
    if (quals & 2) {                            /* alien */
        if (!(isextclass(class) && tl && tl->t_kind == TL_FUNC))
            error("inappropriate \"alien\" modifier");
        s->s_seg = 8;
    }
    if (istagclass(oldclass) || oldtype == TY_STRUCT
        || oldtype == TY_UNION || oldtype == TY_ENUM) {
        freetag((TAG *)s->s_x);
        s->s_x = 0;
    }
    if (istagclass(class) || type > TY_DOUBLE) {
        s->s_x = x;
        if (istagclass(class) || type == TY_STRUCT
            || type == TY_UNION || type == TY_ENUM)
            ((TAG *)x)->t_ref++;
    }
    if (istagclass(class))
        fixupincomplete(s);                     /* 0x002210 */
    if (class == 18)
        s->s_value = fwidth;                    /* enum constant value */
    if (ismember(class)) {
        s->s_fwidth = fwidth;
        s->s_value  = (unsigned long)bitoff >> 3;
        s->s_foff   = bitoff & 7;
    }
    if (nredecl)
        error("identifier \"%s\" is being redeclared", s->s_name);
    return s;
}

/*
 * fixupincomplete - 0x002210 [V]  ***why the type codes are paired***
 *
 * A struct/union/enum body has just been seen, so every symbol whose
 * type is the matching INCOMPLETE code and whose s_x is this tag SYMBOL
 * must be completed.  The completion is literally
 *
 *      s->s_type--;
 *
 * because 13/14, 15/16 and 17/18 are complete/incomplete PAIRS with the
 * complete member first.  That is the reason for the layout of type
 * codes 13..18, and it is the only arithmetic anywhere in cc0 that
 * depends on it.  The symbol is then swung from the tag symbol to the
 * tag block and the block's reference count goes up.
 */
void fixupincomplete(SYM *tagsym)
{
    SYM *s;
    short b, t;

    for (b = 0; b < 64; b++)
        for (s = hashtab[b]; s; s = s->s_next) {
            t = s->s_type;
            if (t != TY_STRUCTF && t != TY_UNIONF && t != TY_ENUMF)
                continue;
            if (s->s_x != (long)tagsym)
                continue;
            s->s_type--;                        /* 14->13, 16->15, 18->17 */
            s->s_x = tagsym->s_x;
            ((TAG *)s->s_x)->t_ref++;
        }
}

/* freetag - 0x00227E [V].  Tag blocks are reference counted, and this is
 * the only place one is freed. */
void freetag(TAG *t)
{
    if (t != 0 && --t->t_ref == 0)
        free(t);
}

/* The five class/type predicates, 0x0022A6 .. 0x002382.  Small, but they
 * are what pins the class numbering, so each is [V]. */

/* 0x0022A6 - "has external or static linkage" */
int isextclass(short c)
{
    return c == 2 || c == 3 || c == 4 || c == 5;
}

/* 0x0022DA - struct or union, complete or not (isaggregate() in the
 * C-part; reached independently here) */
int isaggrtype(short t)
{
    return t >= TY_STRUCT && t <= TY_UNIONF;
}

/* 0x0022F8 - a struct, union or enum TAG */
int istagclass(short c)
{
    return c == 13 || c == 14 || c == 15;
}

/* 0x002326 - the classes dbgflush() describes: the three tags plus
 * typedef */
int isdbgclass(short c)
{
    return c == 13 || c == 14 || c == 15 || c == 11;
}

/* 0x00235A - a struct member (16) or a union member / bit field (17) */
int ismember(short c)
{
    return c == 16 || c == 17;
}

/*
 * endsinfunc - 0x002382 [V]
 * "Is the innermost derivation a function?", i.e. is this type the
 * RETURN type of a function.  Note it does not stop at the first hit -
 * the flag is overwritten each iteration, so the answer is about the
 * LAST cell in the list.  That is what makes `void' legal in
 * `void f()' and `void (*fp)()' and illegal in `void *p'.
 */
int isfuncret(TLIST *tl)
{
    int r = 0;

    while (tl) {
        r = (tl->t_kind == TL_FUNC);
        tl = tl->t_next;
    }
    return r;
}

/* ================================================================== *
 *  P1-7.  Parser and output helpers          0x0023E8 .. 0x00256B
 * ================================================================== */

/*
 * expect - 0x0023E8 [V]
 *
 * Consume `tok' or complain.  Note that on failure the token is NOT
 * consumed, and that an unexpected `)' is reported as a missing `(' -
 * a deliberate special case ahead of the name table.  The name comes
 * from the 10-slot search switch at DATA 0x00A2BA, whose ninth key is
 * the keyword token 0xB0 (`while'), which is how the punctuation token
 * numbers were pinned in cc0-tables.md 5.1.
 */
void expect(int tok)
{
    char *name;

    if (token == tok) {
        gettoken();
        return;
    }
    if (token == 0x6F) {                        /* `)' */
        error("missing \"(\"");
        return;
    }
    switch (tok) {
    case 0x38: name = ":";       break;
    case 0x3D: name = ",";       break;
    case 0x66: name = ";";       break;
    case 0x6A: name = "{";       break;
    case 0x6B: name = "}";       break;
    case 0x6D: name = "]";       break;
    case 0x6E: name = "(";       break;
    case 0x6F: name = ")";       break;
    case 0xB0: name = "while";   break;
    default:   name = "{Something}"; break;
    }
    error("missing \"%s\"", name);
}

/* putlab - 0x0024A4 [V].  tag 2, "L<n>:". */
void putlab(short lab)
{
    putbyte(2);
    putword(lab);
}

/* putjump - 0x0024C4 [V].  tag 11, an unconditional jump.  So cc0 does
 * emit tag 11, which cc3 has no assembly path for - see funcbody(). */
void putjump(short lab)
{
    putbyte(11);
    putword(lab);
}

/* newlabel - 0x0024E4 [V].  Allocate a label number AND place it. */
short newlabel(void)
{
    short lab = nextlabel();                    /* 0x007A7A: ++labelno */

    putlab(lab);
    return lab;
}

/* notkr - 0x00250A [V].  The `-VK' strictness check. */
void knrwarn(void)
{
    if (variant[0] & 0x20)
        strictwarn("construction not in Kernighan and Ritchie");
}

/*
 * exprline (typedexpr) - 0x00252E [V]
 *
 * Emit a tag-13 line-number record, parse a full expression, and run it
 * through binop(O_TYPEOK) - which performs the decays and the whole
 * operand-legality check and then returns the operand unchanged.  So
 * EVERY statement-level and constant expression gets a line-number
 * record BEFORE it is parsed, i.e. the recorded line is where the
 * expression starts, not where it ends.
 */
NODE *typedexpr(void)
{
    NODE *e;

    putbyte(13);
    putword(lineno);
    e = expr(0);
    return binop(O_TYPEOK, e, (NODE *)0);
}

/* ================================================================== *
 *  P1-8.  expr - 0x00256C  1060 b  [V], in full
 * ==================================================================
 *
 * One function: the postfix chain and the precedence climb share a loop.
 * The loop head is the postfix dispatch (0x002594, 7-slot search switch
 * at DATA 0x00A2F6, six real keys), the precedence climb is its default
 * arm (0x002872), and every binary operator branches back to the head -
 * which is what makes `f(x).m[i]++' parse without a separate postfix
 * function.
 *
 *  ***  WHAT THIS FUNCTION ERASES  ***
 *
 *  - `a[i]' is built as `*(a + i)', with settype() pushing the element
 *    type down through the `+' node (0x002626).  There is no subscript
 *    operator anywhere in cc0's output, and nothing downstream can tell
 *    `a[i]' from `*(a+i)'.
 *  - `x.m' is built as `(&x)->m': the `.' inserts an O_ADDR node and
 *    then the two forms take the SAME path (0x002654).  `->' inserts an
 *    O_TYPEOK instead, which is a pure check and vanishes.  So the
 *    `.'/`->' distinction is erased too.
 *  - a member reference is `*(T *)(base + <int offset>)', built BY HAND
 *    rather than through binop() - which is exactly why no pointer
 *    scaling is applied to the offset.
 *  - `p++' is `p @++ 1' - the increment is an explicit int constant 1 in
 *    the tree, and pointer scaling is then applied to it by binop()'s
 *    cvttab path like any other pointer arithmetic (0x002848).
 *  - a `,' in argument context is retagged O_ARG (0x48); a `,' anywhere
 *    else is O_COMMA (0x3D).  Nothing else distinguishes an argument
 *    list from a comma expression.
 *
 * An ARRAY member is the reason TL_FLEX exists.  For `s.arr' the
 * derivation cell becomes kind 3 with the original dimension and NO
 * dereference node is added, so the node's value is the array's address
 * while its type still says "array of n".  unflex(), which runs on both
 * operands at the top of binop(), then rewrites kind 3 to kind 0 in
 * place.  So TL_FLEX is not only the `[]' extension: it is the internal
 * marker for "this pointer-valued node is really an array, do not
 * dereference it, and decay it when it is used".  settype() has a
 * matching TL_FLEX case for the same reason.
 */
NODE *expr(int minprec)
{
    NODE *left, *mid, *right, *p, *f;
    SYM  *m;
    TLIST *tl;
    short opf, prec, op;
    int arglist = 0;
    int isarray;

    if (minprec & 0x80) {                       /* 0x00257C */
        arglist = 1;
        minprec &= ~0x80;
    }
    left = unary();                             /* 0x00258C */

    for (;;) {                                  /* 0x002594: POSTFIX head */
        switch (token) {

        case 0x6E:                              /* `(' - a call  0x0025B4 */
            gettoken();
            right = 0;
            if (token != 0x6F)
                right = expr(0x80);             /* argument-list context */
            expect(0x6F);
            left = binop(O_CALL, left, right);
            continue;

        case 0x6C:                              /* `[' - index   0x0025F4 */
            gettoken();
            right = expr(0);
            left = binop(O_ADD, left, right);
            settype(left, left->e_type, left->e_tlist, left->e_x);
            left = binop(O_DEREF, left, (NODE *)0);
            expect(0x6D);                       /* `]' */
            continue;

        case 0x64:                              /* `.'           0x002654 */
        case 0x65:                              /* `->'                   */
            left = binop(token == 0x64 ? O_ADDR : O_TYPEOK,
                         left, (NODE *)0);
            if (gettoken() != 0x70) {
                error("missing member");
                continue;
            }
            if (!cvtok(etype(left), TY_PTR))
                error("left side of \"%s\" not usable",
                      token == 0x64 ? "." : "->");
            m = findmember(left);               /* 0x00117C */
            if (m == 0 || !ismember(m->s_class)) {
                error("member \"%s\" is not defined", lexeme);
                m = implicit(3);                /* member name space */
            } else if (variant[0] & 0x10)
                memberwarn(left, m);            /* 0x002990 */
            gettoken();

            /* base + offset, built directly so nothing scales it */
            p = (NODE *)talloc(sizeof(NODE));   /* 0x002742 */
            p->e_op    = O_ADD;
            p->e_left  = left;
            p->e_right = mkicon(m->s_value);
            left = p;

            isarray = 0;
            tl = m->s_tlist;
            if (tl != 0 && tl->t_kind == TL_ARRAY) {
                isarray = 1;
                tl = mktlist(tl->t_next, TL_FLEX, tl->t_dim);
            } else
                tl = mktlist(tl, TL_PTR, 0);
            settype(left, m->s_type, tl, m->s_x);
            if (!isarray)
                left = binop(O_DEREF, left, (NODE *)0);

            if (m->s_fwidth != 0) {             /* 0x002802: a bit field */
                f = (NODE *)talloc(sizeof(NODE));
                f->e_op   = O_FIELD;
                f->e_type = left->e_type;
                f->e_left = left;
                *((char *)f + 0x10) = m->s_fwidth;  /* e_right byte 0 */
                *((char *)f + 0x11) = m->s_foff;    /* e_right byte 1 */
                left = f;
            }
            continue;

        case 0x39:                              /* `++'          0x002848 */
        case 0x3A:                              /* `--'                   */
            op = token + 2;                     /* 0x39->0x3B, 0x3A->0x3C */
            gettoken();
            left = binop(op, left, mkicon(1));
            continue;

        default:
            break;
        }

        /* ---- the precedence climb, 0x002872 --------------------- */
        if (token == 0x3D && commastop && !arglist)
            break;                              /* `,' ends a const expr */
        if (token == O_COLON)
            break;                              /* `:' is never consumed  */
        if (token < 0x14 || token >= 0x50)
            break;
        opf  = opflags[token - 0x14];
        prec = opf & OF_PREC;
        if (prec == 0 || prec < minprec)
            break;
        if (!(opf & OF_RIGHTA) && prec == minprec)
            break;
        op = token;
        if (op == O_QUEST) {                    /* 0x00290E */
            gettoken();
            mid = expr(0);
            expect(O_COLON);
            right = expr(prec - 1);
            mid = binop(O_COLON, mid, right);
            left = binop(O_QUEST, left, mid);
            continue;
        }
        if (op == O_COMMA && arglist)           /* 0x00296A */
            op = O_ARG;
        gettoken();
        right = expr(prec);
        left = binop(op, left, right);
    }
    return left;
}

/* ================================================================== *
 *  P1-9.  memberwarn and unary               0x002990 .. 0x002E5F
 * ================================================================== */

/*
 * memberwarn - 0x002990 [V] - the `-VS' portability check (variant[0]
 * & 0x10), run on every `.'/`->' when it is on.
 *
 * First, unless the left operand really is a pointer to a struct or
 * union, "potentially nonportable structure access" - that is, the check
 * fires exactly on the K&R punning that findmember() permits.
 *
 * Then, for a complete struct or union whose member was declared inside
 * a named tag body (s_flags & 8), it verifies that the member is
 * actually in THIS tag's list, and if not names both:
 * "structure \"%s\" does not contain member \"%s\"", with "union" when
 * the tag symbol's class is 14.  That is a second, independent proof
 * that class 13 is a struct tag and 14 a union tag.
 */
void memberwarn(NODE *e, SYM *m)
{
    short t = e->e_type;
    TAG *tg;
    SYM *ts;
    short i;
    char *fmt;

    if (!(e->e_tlist != 0 && e->e_tlist->t_kind == TL_PTR
          && t >= TY_STRUCT && t <= TY_UNIONF)) {
        strictwarn("potentially nonportable structure access");
        return;
    }
    if (t != TY_STRUCT && t != TY_UNION)
        return;
    if (!(m->s_flags & 8))
        return;
    tg = (TAG *)e->e_x;
    if (tg == 0)
        return;
    for (i = 0; i < tg->t_n; i++)
        if (tg->t_item[i] == m)
            return;
    ts = findtag(tg);
    if (ts == 0)
        return;
    fmt = (ts->s_class == 14)
        ? "union \"%s\" does not contain member \"%s\""
        : "structure \"%s\" does not contain member \"%s\"";
    strictwarn(fmt, ts->s_name, m->s_name);
}

/*
 * unary - 0x002A92 [V] - 15-slot search switch at DATA 0x00A320,
 * fourteen real keys.
 *
 *  ***  WHAT THIS FUNCTION ERASES  ***
 *
 *  - `!x' IS EMITTED AS `x == 0' (0x002D94).  Operator 0x36 (`!@') has
 *    an opflags[] entry, a fold arm and a name in cc3's table, and cc0
 *    NEVER BUILDS ONE: this is the only place `!' is parsed, and it
 *    calls binop(O_EQ, x, mkicon(0)).  That is why ../operator-rules.md
 *    finds zero cc1 selection rules for `!@' - cc1 has nothing to select
 *    for, because the node never arrives.  (Checked: of the thirteen
 *    binop() call sites with a literal opcode plus the four with a
 *    computed one, none can produce 0x36.)
 *
 *  - `(float)e' IS TURNED INTO `(double)e' (0x002BE0).  cc0 has no
 *    single-precision arithmetic, so a cast to float is rewritten to a
 *    cast to double before the operand is even parsed.  The distinction
 *    is gone before the tree exists.
 *
 *  - A CAST THAT CHANGES NO REPRESENTATION IS NOT A NODE.  If
 *    cvtok(casttype, operandtype) then the cast's (type, tlist, x) is
 *    pushed onto the operand by settype() and the Cast node is thrown
 *    away; if the operand happened to be a Conversion it is relabelled
 *    Cast in place (0x002CFE).  That is the mechanism behind "a cast
 *    used as an lvalue" and it means a same-width cast leaves no trace
 *    at all.
 *
 *  - expr(0x7F) is the idiom for "parse a unary expression, no binary
 *    operators": 0x7F exceeds every binding power in opflags[] (the
 *    largest is 15), so the precedence loop's `prec < minprec' test
 *    always fires.  Every prefix operator uses it.
 *
 *  - `-' `*' `&' are RETAGGED from their binary codes to their unary
 *    ones (0x15->0x34, 0x16->0x32, 0x19->0x33) here; `~' (0x35) already
 *    is its unary code, which is why the character table maps `~'
 *    straight to 0x35.
 */
NODE *unary(void)
{
    NODE *left, *c;
    SYM  *s;
    TLIST *tl;
    short op, ct, et;

    switch (token) {

    case 1:                                     /* int literal   0x002ABE */
        left = mkicon(iconval);
        gettoken();
        return left;

    case 2:                                     /* long literal  0x002AD6 */
        left = (NODE *)talloc(sizeof(NODE));
        left->e_op   = N_LCON;
        left->e_type = TY_LONG;
        *(long *)&left->e_left = lconval;
        gettoken();
        return left;

    case 3:                                     /* float literal 0x002AF8 */
        left = (NODE *)talloc(sizeof(NODE));
        left->e_op   = N_FCON;
        left->e_type = TY_DOUBLE;
        bytecopy((char *)&left->e_left, (char *)&dconval, 8);
        gettoken();
        return left;

    case 0x73:                                  /* string        0x002B2A */
        left = strnode();                       /* 0x003C54 */
        gettoken();
        return left;

    case 0x70:                                  /* identifier    0x002B32 */
        s = lookup(0);
        if (s == 0) {
            if (peekch('(')) {
                /* the K&R implicit function declaration, and note the
                 * level: install(0, 0) puts it at FILE scope, so it is
                 * visible to the rest of the translation unit. */
                s = install(0, 0);
                tl = tlappendx((TLIST *)0, TL_FUNC, 0);   /* 0x00528C */
                s = declcheck(s, 7, TY_INT, tl, 0L, 0);
            }
            if (s == 0) {
                error("identifier \"%s\" is not defined", lexeme);
                s = implicit(0);
            }
        }
        left = symnode(s);
        gettoken();
        return left;

    case 0x6E:                                  /* `('           0x002BC4 */
        gettoken();
        c = castspec();                         /* 0x002E60 */
        if (c == 0) {                           /* just a parenthesis */
            left = expr(0);
            expect(0x6F);
            return left;
        }
        if (c->e_type == TY_FLOAT && c->e_tlist == 0)
            c->e_type = TY_DOUBLE;              /* (float) == (double) */
        c->e_left = binop(O_TYPEOK, expr(0x7F), (NODE *)0);
        ct = etype(c);
        et = etype(c->e_left);
        if (ct == TY_STRUCT)
            error("cannot cast to structure or union");
        if (et == TY_STRUCT)
            error("cannot cast structure or union");
        if (ct == TY_PTR && isfloat(et))
            error("cannot cast double to pointer");
        if (isfloat(ct) && et == TY_PTR)
            error("cannot cast pointer to double");
        if (cvtok(ct, et)) {
            left = c->e_left;
            settype(left, c->e_type, c->e_tlist, c->e_x);
            if (left->e_op == O_CONV)
                left->e_op = O_CAST;
        } else
            left = c;
        return left;

    case 0x44:                                  /* sizeof        0x002D32 */
        gettoken();
        if (token == 0x6E) {
            gettoken();
            left = castspec();
            if (left == 0) {
                left = expr(0);
                expect(0x6F);
            }
        } else
            left = expr(0x7F);
        left = binop(O_SIZEOF, left, (NODE *)0);
        return left;

    case 0x36:                                  /* `!'           0x002D94 */
        gettoken();
        left = binop(O_EQ, expr(0x7F), mkicon(0));
        return left;

    case 0x15:                                  /* `-'           0x002DB8 */
    case 0x16:                                  /* `*'                    */
    case 0x19:                                  /* `&'                    */
    case 0x35:                                  /* `~'                    */
        op = token;
        if (op == 0x15) op = O_NEG;
        if (op == 0x16) op = O_DEREF;
        if (op == 0x19) op = O_ADDR;
        gettoken();
        left = binop(op, expr(0x7F), (NODE *)0);
        return left;

    case 0x39:                                  /* `++'          0x002DF2 */
    case 0x3A:                                  /* `--'                   */
        op = token;
        gettoken();
        left = binop(op, expr(0x7F), mkicon(1));
        return left;

    default:                                    /* 0x002E0E */
        error("error in expression syntax");
        while (token != -1 && token != 0x66
               && token != 0x6A && token != 0x6B)
            skipjunk();                         /* 0x00601A */
        return mkicon(0);
    }
}
/*
 * Where the token advance happens, exactly [V].  0x002AB8 is a shared
 * tail (`move.l a5,d0; bra 0x002E56') and 0x002ACE is a second shared
 * tail that calls gettoken() FIRST.  The five leaf arms - the three
 * literals, the string and the identifier - go through 0x002ACE and so
 * consume their token; every operator arm branches straight to 0x002AB8
 * and does NOT, because the operator's own token was consumed on the way
 * in and the operand parse consumed the rest.  The `error in expression
 * syntax' arm returns mkicon(0) in d0 without going through either tail.
 */

/* ================================================================== *
 *  P1-10.  Corrections to earlier parts of this file, from this range
 * ==================================================================
 *
 * Recorded rather than applied where the function concerned lies in
 * another pass's range.
 *
 * (a) outrecord() (0x004028) called `fixtree(e, -1, tag)'.  The
 *     arguments are (tree, RECORD TAG, parent opcode); corrected in
 *     place, because getting them the wrong way round would defeat the
 *     `return' guard described in P1-2.
 *
 * (b) binop()'s arm at 0x0033BA is labelled `case O_COLON' above.  The
 *     23-arm jump table at DATA 0x00A37A has been read out entry by
 *     entry and 0x0033BA is the arm for op 0x37, `?'.  It checks that
 *     the RIGHT operand is a `:' node ("mismatched conditional") and
 *     then falls into 0x0033D4, which takes the whole result triple from
 *     the right operand.  0x0033D4 is also the arm for 0x3D (`,') and
 *     0x48 (argument comma) - so `?', `,' and the argument separator all
 *     take their type from their right operand, and `:' (0x38) has NO
 *     special arm: it goes through the cvttab lookup at 0x0034E4.  The
 *     `case O_COLON:' label above should read `case O_QUEST:'.
 *
 * (c) The [I] note "0x007F62 (8 callers, string helper)" is wrong:
 *     0x007F62 is free().  Read from three of its callers -
 *     restlocals() frees the block-save cell, popscope() frees a
 *     symbol, addlist() frees the old tag block.
 *
 * (d) SYM +0x12/+0x13 were `s_pad12[2]', marked [I].  They are
 *     s_fwidth (bit-field width in bits) and s_foff (bit offset within
 *     the byte); corrected in the struct above.
 *
 * (e) cc0-tables.md 6 lists the three byte tables at 0x00AB5C, 0x00AB70
 *     and 0x00AB74 as undecoded, and its transcription of the first is
 *     shifted two bytes (it starts at the `dbgline' word 0x00AB5A).  All
 *     three are decoded in section 20 of that file now.
 *
 * (f) BSS 0x00D2FA, cleared by main() and not identified, is the label
 *     counter; 0x00BA46, set to -1 by main() and not identified, is the
 *     current segment.  The 128-byte BSS hole 0x00BDCC..0x00BE4B is
 *     commastop, stmtdepth, nargs and argtab[30], with 0x00BE4A left
 *     over (a lexer flag, written at 0x005C28).
 */

/* ================================================================== *
 *  P1-11.  Status of this range, and name reconciliation
 * ==================================================================
 *
 *  0x000110..0x002E5F holds 64 funcmap entries and the region is FULLY
 *  TILED by them - checked mechanically: every entry's address plus its
 *  map size equals the next entry's address, with no gap and no overlap.
 *  With the DATA scan for TEXT pointers (see the head of PART P1) that
 *  makes 64 the exact function count for the range.
 *
 *  All 64 now have real bodies.  Eight were already transcribed by the
 *  first pass and are left where they are: samesize (0x000712),
 *  main (0x0007CC), usage (0x0008F2), lookup (0x001026),
 *  install (0x001084), initkw (0x0013B0), newsym (0x001490) and
 *  xalloc (0x0023B4).  Everything else is in P1-1 .. P1-9.
 *
 *  Confidence: [V] throughout, except
 *      extdef()   0x00091A - [V] on the class/segment logic and the
 *                 record sequence, [S] on the exact shape of the error
 *                 recovery loop;
 *      globalize() 0x001326 - [V] on the code, [S] on the reading that
 *                 the tail-append case preserves install()'s
 *                 descending-level bucket order;
 *      unary()    0x002A92 - [V] on all fourteen arms, [S] only on
 *                 where each arm's final gettoken() sits (see the note
 *                 after the function).
 *
 *  NAME RECONCILIATION.  This pass and the 0x002E60..0x00593B pass
 *  reached five of these functions independently and named them
 *  differently.  Both names appear in this file; they are the same
 *  address and the same code.
 *
 *      0x0004F2   bitalign      = alignfield
 *      0x000E58   tagrelease    = endtag
 *      0x0022DA   isaggregate   = isaggrtype
 *      0x002382   endsinfunc    = isfuncret
 *      0x00250A   notkr         = knrwarn
 *      0x00252E   exprline      = typedexpr
 *      0x0024E4   newlabel      = newlab
 *      0x001CD0   dclcheck      = declcheck  (this pass gives it a body)
 *  and 0x000E1E is putsymlabel here because the third pass uses the
 *  name putlabel for 0x0024A4's caller-visible wrapper.
 *  The definitions live under the first name of each pair where the
 *  other pass supplied one, so nothing is defined twice.
 * ================================================================== */
