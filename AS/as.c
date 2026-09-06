/*
 * as.c - reconstructed source for AS.PRG, the Mark Williams 68000 assembler
 *
 *      Mark Williams C for the Atari ST, Version 1.0.4
 *      Copyright 1984-1986, Mark Williams Co., Chicago.
 *
 * NOT the original source.  Reconstructed by disassembling AS.PRG (40702
 * bytes).  The GEMDOS symbol table is empty, so every identifier and comment
 * here is ours, except where the binary names something in a diagnostic
 * ("expr", "reg") or in its own predefined symbol table (the mnemonics, the
 * section directives .shri/.prvi/.bssi/.shrd/.prvd/.bssd/.strn/.symt).
 *
 * Build stamp surviving at DATA 0x00643E, in Coherent's
 * "#:-);-)8-)...#(-8(-;(-:" wrapper:
 *      /usr/src/c/m68000/st/as/as   1986/6/13   4/19
 *
 * Segments:  TEXT 0x000000-0x006274 (25204)   DATA 0x006274-0x00992C (14008)
 *            BSS  0x00992C-0x009E7C (1360)    no symbols, 1462 reloc bytes
 *
 *      0x000000-0x00010F   crt0
 *      0x000110-0x003DD7   as proper - 65 functions, all present below
 *      0x003DD8-0x006273   bundled libc (malloc, stdio, GEMDOS wrappers)
 *
 * funcmap.txt lists 131 call targets.  65 of them are below 0x003DD8: crt0
 * plus 64 functions of as itself.  One more function, eol() at 0x000B80,
 * exists but is called from nowhere, so 65 functions in all.  Every one of
 * them appears below, and ALL 65 now have real bodies - putbyte and
 * putlong were stubs in earlier passes and are now spelt out.
 *
 * Confidence markers, per claim:
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, code paraphrased
 *      [I] identified from strings/call graph, body NOT transcribed
 *
 * WHAT as IS.  A three-pass, single-file-at-a-time 68000 assembler that
 * writes the same object format cc2 writes directly.  The driver invokes it
 * as "as -gx -o <output> <input>"; cc3 produces its input.
 *
 * The one structural idea worth carrying away: **as has no opcode table.**
 * Mnemonics, size suffixes, directives, register names and the location
 * counter "." are all ordinary entries of the *symbol table*, statically
 * initialised in DATA and chained into the same 64-bucket hash as user
 * labels by initsym().  Recognising an opcode and looking up a label are
 * literally the same call.  A mnemonic's symbol value is its base 68000
 * instruction word; its s_type is the encoder group that knows how to
 * assemble it.  See as-tables.md section 1.
 *
 * The same idea is carried one step further: the location counter and the
 * current section are not separate variables at all.  They are the value
 * and area fields of symtab[0], the "." entry, at DATA 0x0066E2 and
 * 0x0066EA.  Assigning to "." and emitting a byte both write the same
 * long.  Throughout this file that is spelled DOT.s_value / DOT.s_area.
 *
 * The three passes (main's loop over `pass' = 0,1,2):
 *      pass 0  parse everything, create symbols, accumulate each area's
 *              length.  Sizes are final at the end of this pass because
 *              nothing is span-dependent (see below).
 *      pass 1  parse again with all symbols now defined, so forward
 *              references resolve; symbol values are rewritten.
 *      -----   between pass 1 and pass 2 main calls layout(), which assigns
 *              every area a base address in one flat space and folds those
 *              bases into every relocatable symbol and local label, then
 *              symout(), which writes the object symbol table.
 *      pass 2  parse a third time and actually emit code, relocation records
 *              and the listing, checking as it goes that every definition
 *              lands where pass 1 said it would ("phase error", letter 'p').
 *
 * There is NO span-dependent branch relaxation.  Handler 0x001342 assembles
 * a "bra"/"bcc" as a 16-bit displacement always, and a ".s" form as an 8-bit
 * displacement always, diagnosing out-of-range rather than growing the
 * instruction.  The three passes exist to resolve forward references and to
 * order the areas, not to shrink branches.  cc2 has a span-dependent pass;
 * as does not, so the assembler is not where the compiler's branch sizes
 * come from.
 *
 * Diagnostics, verbatim from DATA:
 *      Internal error, c=%d in expr.       Internal error, reg=%o in reg
 *      %s: cannot open.                    %s: cannot create.
 *      %s: I/O error.                      Out of space.
 *      Usage: as [-glx] [-o file] file [file ...]
 *      %d error / s / detected.
 *      Coherent assembler (%s), page %d    Motorola MC68000
 *
 * Error letters, printed as "%04d <letter>" with the line number:
 *      'a' bad addressing mode / operand      (aerr,  0x003C34, 38 sites)
 *      'q' syntax                             (qerr,  0x003C48 - longjmps)
 *      'r' illegal relocation                 (rerr,  0x003C20)
 *      'm' symbol redefined                   'o' unknown opcode
 *      'p' phase error                        's' data emitted into bss
 *      'u' undefined symbol / local label     '.' assignment to "."
 *
 * Addresses in comments refer to AS/text2.asm.
 */

#include <stdio.h>
#include <setjmp.h>

/* ------------------------------------------------------------------
 * Types.  Every offset below was read out of the code, not guessed.
 * ------------------------------------------------------------------ */

/*
 * struct sym - 36 bytes.  DATA holds 341 of these statically at 0x0066CA;
 * lookup() mallocs more.  [V] - offsets from lookup() 0x000938 and from
 * main()'s absolute writes to the "." record at 0x0066DE..0x0066EA.
 */
struct sym {
    struct sym *s_next;         /* +0x00 hash chain                       */
    char        s_name[16];     /* +0x04 NUL padded, NOT NUL terminated
                                 *       when exactly 16 characters long  */
    char        s_type;         /* +0x14 see the T_/I_ codes below        */
    char        s_flags;        /* +0x15 SF_*                             */
    short       s_seg;          /* +0x16 segment of the value (SEG_*)     */
    long        s_value;        /* +0x18 value; for an opcode, the base
                                 *       instruction word sits in the low
                                 *       half and is read at +0x1A [V]    */
    short       s_index;        /* +0x1C index in the object symbol table */
    short       s_hash;         /* +0x1E sum of the 16 name bytes         */
    struct area *s_area;        /* +0x20 defining area, when s_seg == 3   */
};

#define SF_GLOBAL   0x01        /* .globl, or made global by -g           */
#define SF_EQUATED  0x02        /* defined by "name = expr"               */
#define SF_REDEF    0x04        /* defined twice                          */
#define SF_LAST     0x08        /* terminates the static table [V]        */
#define SF_ALLOC    0x10        /* came from lookup(), so it may be
                                 * written to the object file             */

/* s_type / expression-segment codes ------------------------------- */

#define T_UNDEF     0           /* never defined                          */
#define T_DOT       1           /* "." and every user label               */
#define T_SECTION   2           /* a name made by newarea()               */
#define T_BYTE      4
#define T_WORD      5
#define T_ASCII     7
#define T_COMM      8
#define T_GLOBL     0x0A
#define T_PAGE      0x0B
#define T_TITLE     0x0C
#define T_BLK       0x0D        /* .blkb/.blkw/.blkl, value = elt size    */
#define T_REG       0x32
#define T_EVEN      0x51
#define T_ODD       0x52
#define T_LONG      0x53
/* 0x33..0x50 are the instruction groups; I_xx below */

#define SEG_ABS     0           /* absolute                               */
#define SEG_WORD    1           /* value carries a 16-bit s_area field    */
#define SEG_EXT     2           /* external reference, u.sym is the sym   */
#define SEG_REL     3           /* relocatable, u.sym is the area         */
#define SEG_REG     4           /* a register name                        */
#define SEG_5       5           /* seen only as an alias of SEG_EXT in
                                 * putbyte/putword/putlong; producer not
                                 * found [I]                              */

/*
 * struct expr - 10 bytes, the value an operand parse produces.  Field 0 is
 * the 68000 effective-address code and is written by getea() with
 * "move.b d6,(a5)" at 0x001C60.  [V]
 */
struct expr {
    char  e_ea;                 /* +0 6-bit ea code, 0x00..0x3C, or 0x3F  */
    char  e_seg;                /* +1 SEG_*                               */
    long  e_val;                /* +2                                     */
    union {                     /* +6                                     */
        struct sym  *u_sym;     /*    SEG_EXT: the symbol                 */
        struct area *u_area;    /*    SEG_REL: the area                   */
        short        u_reg;     /*    set to 1 by reglist(); revmask()
                                 *    tests it at 0x0007B4 [V]            */
        short        u_word;    /*    SEG_WORD: a bare 16-bit attribute
                                 *    word, stored in the FIRST two bytes
                                 *    of the field by "move.w d0,6(a5)"   */
    } e_u;
};

/*
 * struct area - 18 bytes, allocated by newarea() 0x0020F8.  [V]
 */
struct area {
    struct area *a_next;        /* +0x00 next area with the same segment  */
    short        a_seg;         /* +0x04 0..6, goes straight into the
                                 *       relocation type and the symbol
                                 *       type byte                        */
    long         a_len;         /* +0x06 location counter, then length    */
    long         a_base;        /* +0x0A assigned by layout()             */
    long         a_delta;       /* +0x0E saved copy of `phasedelta',
                                 *       which nothing ever reads         */
};

/*
 * struct llab - 16 bytes, one per digit 0..9, at BSS 0x009AAA.  Numeric
 * local labels ("1:", referenced as "1f"/"1b").  [V]
 */
struct lref {                   /* 12 bytes, malloc'd by statement()      */
    struct lref *l_next;
    struct area *l_area;
    long         l_val;
};
struct llab {
    struct lref *l_fwd;         /* +0x00 next definition, for "nf"        */
    struct lref *l_back;        /* +0x04 last definition, for "nb"        */
    struct lref *l_head;        /* +0x08 whole list, walked by layout()   */
    struct lref *l_tail;        /* +0x0C append point, pass 0 only        */
};

/* ------------------------------------------------------------------
 * Globals.  DATA/BSS addresses in comments; see as-tables.md section 13.
 * ------------------------------------------------------------------ */

char   pgmname[] = "as";                /* DATA 0x00647C                  */
char  *ofile     = "l.out";             /* DATA 0x006480, "-o"            */
char  *curfile;                         /* DATA 0x006484, shown in errors */
FILE  *infp;                            /* DATA 0x006488                  */

int    lineno;                          /* BSS 0x00992C                   */
int    inbss;                           /* BSS 0x00992E, curarea is bss   */
jmp_buf errjmp;                         /* BSS 0x009930 (12 bytes: a6,a7,
                                         * return address - setjmp is at
                                         * libc 0x003FF8) [V]             */
int    pageno;                          /* BSS 0x00993C                   */
int    pageline;                        /* BSS 0x00993E                   */
int    pass;                            /* BSS 0x009940                   */
int    lflag;                           /* BSS 0x009942, -l               */
int    xflag;                           /* BSS 0x009944, -x               */
int    gflag;                           /* BSS 0x009946, -g               */
                                        /* BSS 0x009948 unreferenced      */
long   lineaddr;                        /* BSS 0x00994A, dot at line start*/
long   phasedelta;                      /* BSS 0x00994E - written at four
                                         * sites, never read [V]          */
int    liststate;                       /* BSS 0x009952, listing format   */
char  *errp;                            /* BSS 0x009954                   */
char   errset[10];                      /* BSS 0x009958..0x009961         */
char  *inp;                             /* BSS 0x009962, into linebuf     */
char   linebuf[128];                    /* BSS 0x009966..0x0099E5         */
char  *listp;                           /* BSS 0x0099E6                   */
char   listbuf[128];                    /* BSS 0x0099EA..0x009A69         */
char   title[64];                       /* BSS 0x009A6A..0x009AA9, .title */
struct llab locals[10];                 /* BSS 0x009AAA..0x009B49         */
struct sym *hashtab[64];                /* BSS 0x009B4A..0x009C49         */
int    nsegs;                           /* BSS 0x009C4A, set to 9         */
int    errcount;                        /* BSS 0x009C4C                   */
struct area *arealist[9];               /* BSS 0x009C4E..0x009C71         */
struct area *textarea;                  /* BSS 0x009C72, the .shri area   */
FILE  *objfp;                           /* BSS 0x009C76                   */
short  idxword;                         /* BSS 0x009C7A, pending index-
                                         * register extension word        */
short  idxword2;                        /* BSS 0x009C7C, move's saved copy*/
long   bufbase;                         /* BSS 0x009C7E, dot when codebuf
                                         * started filling                */
long   relbase;                         /* BSS 0x009C82                   */
long   relpos;                          /* BSS 0x009C86, file offset of the
                                         * next relocation record         */

struct objhdr {                         /* BSS 0x009C8A, 48 bytes         */
    short h_magic;                      /* +0x00 0x0107                   */
    short h_flag;                       /* +0x02 0x0010                   */
    short h_mach;                       /* +0x04 0x000A                   */
    short h_hlen;                       /* +0x06 0x0030                   */
    long  h_seglen[9];                  /* +0x08 lengths 0..6, then symbol
                                         *       size and relocation size */
    long  h_entry;                      /* +0x2C never written            */
} hdr;

struct area *bufarea;                   /* BSS 0x009CBA                   */
char   codebuf[128];                    /* BSS 0x009CBE..0x009D3D         */
char   relbuf[128];                     /* BSS 0x009D3E..0x009DBD         */
char  *codep = codebuf;                 /* DATA 0x006672 [V]              */
char  *relp   = relbuf;                 /* DATA 0x006676 [V]              */

struct sym *dot;                        /* == &symtab[0], DATA 0x0066CA   */
#define DOT     (symtab[0])

/* ------------------------------------------------------------------
 * eatab - DATA 0x00668A, 64 bytes.  BYTE-IDENTICAL to cc2's eatab at
 * CC2 DATA 0x00753E; verified by direct comparison. [V]
 * ------------------------------------------------------------------ */

#define EA_D    0x01            /* data register direct                   */
#define EA_A    0x02            /* address register direct                */
#define EA_INC  0x04            /* (An)+                                  */
#define EA_DEC  0x08            /* -(An)                                  */
#define EA_DATA 0x10
#define EA_ALT  0x20
#define EA_CTL  0x40
#define EA_DALT 0x80

unsigned char eatab[64] = {
    0xB1,0xB1,0xB1,0xB1,0xB1,0xB1,0xB1,0xB1,    /* Dn        */
    0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,    /* An        */
    0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,    /* (An)      */
    0xB4,0xB4,0xB4,0xB4,0xB4,0xB4,0xB4,0xB4,    /* (An)+     */
    0xB8,0xB8,0xB8,0xB8,0xB8,0xB8,0xB8,0xB8,    /* -(An)     */
    0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,    /* d16(An)   */
    0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,0xF0,    /* d8(An,Xn) */
    0xF0,0xF0,                                  /* abs.w abs.l */
    0x50,0x50,                                  /* d16(PC) d8(PC,Xn) */
    0x10,                                       /* #imm      */
    0x00,0x00,0x00                              /* invalid   */
};

/* ------------------------------------------------------------------
 * ctype - DATA 0x00648C, 128 signed bytes.  [V]
 * ------------------------------------------------------------------ */

#define C_DIGIT   0
#define C_OP      1             /* one of  * + - ^ |                      */
#define C_PUNCT   2
#define C_CTRL    3
#define C_SPACE   4
#define C_ALPHA (-1)            /* letters, '_' and '.'                   */

signed char ctype[128] = {
     3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 3, 3, 4, 3, 3, 3,
     3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
     4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 2, 1,-1, 2,   /* sp!"#$%&'()*+,-./ */
     0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2,   /* 0-9:;<=>?         */
     2,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,   /* @A-O              */
    -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1, 2, 2, 2, 1,-1,   /* P-Z[\]^_          */
     2,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,   /* `a-o              */
    -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1, 2, 1, 2, 2, 2    /* p-z{|}~ DEL       */
};

/* ------------------------------------------------------------------
 * symtab - DATA 0x0066CA, 341 entries of 36 bytes, 0x0066CA..0x0096BD.
 *
 * The count is NOT a guess and NOT a scan: initsym() (0x003C9C) walks the
 * array from 0x0066CA in steps of 36 and stops on the entry whose s_flags
 * has bit 0x08 set (test at 0x003D10).  The only such entry is "unlk", at
 * 0x00969A.  (0x00969A - 0x0066CA)/36 + 1 = 341.  The arithmetic check:
 * 0x0066CA + 341*36 = 0x0096BE, exactly where the string "%04d %c" begins,
 * and 0x0066CA is exactly one past the last byte of eatab. [V]
 *
 * Fields below: name, s_type, s_flags, s_seg, s_value.  For an opcode the
 * value is the base 68000 instruction word; for a register it is the
 * register number (or, for the ".l" aliases, a ready-made index-register
 * extension word); for .blkb/.blkw/.blkl it is the element size.
 *
 * The instruction words are byte-identical to cc2's optab for 108 of the
 * 109 mnemonics the two have in common.  See as-tables.md section 12.
 * ------------------------------------------------------------------ */

#define I_ADDX  0x33            /* abcd sbcd addx subx                    */
#define I_ADD   0x34
#define I_ADDA  0x35
#define I_ADDI  0x36
#define I_ADDQ  0x37
#define I_AND   0x38
#define I_ANDI  0x39
#define I_SHIFT 0x3A
#define I_BCC   0x3B            /* 16-bit displacement                    */
#define I_BCCS  0x3C            /* 8-bit displacement                     */
#define I_BIT   0x3D
#define I_MULDIV 0x3E
#define I_ONEEA 0x3F            /* clr neg not tst nbcd Scc tas           */
#define I_CMP   0x40
#define I_CMPM  0x41
#define I_DBCC  0x42
#define I_EOR   0x43
#define I_EXG   0x44
#define I_EXT   0x45
#define I_JMP   0x46
#define I_LEA   0x47
#define I_LINK  0x48
#define I_MOVE  0x49
#define I_MOVEM 0x4A
#define I_MOVEP 0x4B
#define I_MOVEQ 0x4C
#define I_NONE  0x4D            /* no operands                            */
#define I_STOP  0x4E
#define I_TRAP  0x4F
#define I_UNLK  0x50

struct sym symtab[341] = {
    {0,".",        T_DOT,0,3,0}, {0,"usp",      T_REG,0,4,-3},
    {0,"ccr",      T_REG,0,4,-2}, {0,"sr",       T_REG,0,4,-1},
    {0,"d0",       T_REG,0,4,0}, {0,"d0.w",     T_REG,0,4,0},
    {0,"d1",       T_REG,0,4,1}, {0,"d1.w",     T_REG,0,4,1},
    {0,"d2",       T_REG,0,4,2}, {0,"d2.w",     T_REG,0,4,2},
    {0,"d3",       T_REG,0,4,3}, {0,"d3.w",     T_REG,0,4,3},
    {0,"d4",       T_REG,0,4,4}, {0,"d4.w",     T_REG,0,4,4},
    {0,"d5",       T_REG,0,4,5}, {0,"d5.w",     T_REG,0,4,5},
    {0,"d6",       T_REG,0,4,6}, {0,"d6.w",     T_REG,0,4,6},
    {0,"d7",       T_REG,0,4,7}, {0,"d7.w",     T_REG,0,4,7},
    {0,"a0",       T_REG,0,4,8}, {0,"a0.w",     T_REG,0,4,8},
    {0,"a1",       T_REG,0,4,9}, {0,"a1.w",     T_REG,0,4,9},
    {0,"a2",       T_REG,0,4,10}, {0,"a2.w",     T_REG,0,4,10},
    {0,"a3",       T_REG,0,4,11}, {0,"a3.w",     T_REG,0,4,11},
    {0,"a4",       T_REG,0,4,12}, {0,"a4.w",     T_REG,0,4,12},
    {0,"a5",       T_REG,0,4,13}, {0,"a5.w",     T_REG,0,4,13},
    {0,"a6",       T_REG,0,4,14}, {0,"a6.w",     T_REG,0,4,14},
    {0,"a7",       T_REG,0,4,15}, {0,"a7.w",     T_REG,0,4,15},
    {0,"sp",       T_REG,0,4,15}, {0,"sp.w",     T_REG,0,4,15},
    {0,"pc",       T_REG,0,4,16}, {0,"d0.l",     T_REG,0,4,2048},
    {0,"d1.l",     T_REG,0,4,6144}, {0,"d2.l",     T_REG,0,4,10240},
    {0,"d3.l",     T_REG,0,4,14336}, {0,"d4.l",     T_REG,0,4,18432},
    {0,"d5.l",     T_REG,0,4,22528}, {0,"d6.l",     T_REG,0,4,26624},
    {0,"d7.l",     T_REG,0,4,30720}, {0,"a0.l",     T_REG,0,4,-30720},
    {0,"a1.l",     T_REG,0,4,-26624}, {0,"a2.l",     T_REG,0,4,-22528},
    {0,"a3.l",     T_REG,0,4,-18432}, {0,"a4.l",     T_REG,0,4,-14336},
    {0,"a5.l",     T_REG,0,4,-10240}, {0,"a6.l",     T_REG,0,4,-6144},
    {0,"a7.l",     T_REG,0,4,-2048}, {0,"sp.l",     T_REG,0,4,-2048},
    {0,".byte",    T_BYTE,0,0,0x0000}, {0,".word",    T_WORD,0,0,0x0000},
    {0,".long",    T_LONG,0,0,0x0000}, {0,".ascii",   T_ASCII,0,0,0x0000},
    {0,".blkb",    T_BLK,0,0,0x0001}, {0,".blkw",    T_BLK,0,0,0x0002},
    {0,".blkl",    T_BLK,0,0,0x0004}, {0,".page",    T_PAGE,0,0,0x0000},
    {0,".title",   T_TITLE,0,0,0x0000}, {0,".globl",   T_GLOBL,0,0,0x0000},
    {0,".even",    T_EVEN,0,0,0x0000}, {0,".odd",     T_ODD,0,0,0x0000},
    {0,".comm",    T_COMM,0,0,0x0000}, {0,"abcd",     I_ADDX,0,0,0xC100},
    {0,"sbcd",     I_ADDX,0,0,0x8100}, {0,"addx.b",   I_ADDX,0,0,0xD100},
    {0,"subx.b",   I_ADDX,0,0,0x9100}, {0,"addx",     I_ADDX,0,0,0xD140},
    {0,"addx.w",   I_ADDX,0,0,0xD140}, {0,"subx",     I_ADDX,0,0,0x9140},
    {0,"subx.w",   I_ADDX,0,0,0x9140}, {0,"addx.l",   I_ADDX,0,0,0xD180},
    {0,"subx.l",   I_ADDX,0,0,0x9180}, {0,"add.b",    I_ADD,0,0,0xD000},
    {0,"sub.b",    I_ADD,0,0,0x9000}, {0,"add",      I_ADD,0,0,0xD040},
    {0,"add.w",    I_ADD,0,0,0xD040}, {0,"sub",      I_ADD,0,0,0x9040},
    {0,"sub.w",    I_ADD,0,0,0x9040}, {0,"add.l",    I_ADD,0,0,0xD080},
    {0,"sub.l",    I_ADD,0,0,0x9080}, {0,"adda",     I_ADDA,0,0,0xD0C0},
    {0,"adda.w",   I_ADDA,0,0,0xD0C0}, {0,"cmpa",     I_ADDA,0,0,0xB0C0},
    {0,"cmpa.w",   I_ADDA,0,0,0xB0C0}, {0,"movea",    I_ADDA,0,0,0x3040},
    {0,"movea.w",  I_ADDA,0,0,0x3040}, {0,"suba",     I_ADDA,0,0,0x90C0},
    {0,"suba.w",   I_ADDA,0,0,0x90C0}, {0,"adda.l",   I_ADDA,0,0,0xD1C0},
    {0,"cmpa.l",   I_ADDA,0,0,0xB1C0}, {0,"movea.l",  I_ADDA,0,0,0x2040},
    {0,"suba.l",   I_ADDA,0,0,0x91C0}, {0,"addi.b",   I_ADDI,0,0,0x0600},
    {0,"cmpi.b",   I_ADDI,0,0,0x0C00}, {0,"subi.b",   I_ADDI,0,0,0x0400},
    {0,"addi",     I_ADDI,0,0,0x0640}, {0,"addi.w",   I_ADDI,0,0,0x0640},
    {0,"cmpi",     I_ADDI,0,0,0x0C40}, {0,"cmpi.w",   I_ADDI,0,0,0x0C40},
    {0,"subi",     I_ADDI,0,0,0x0440}, {0,"subi.w",   I_ADDI,0,0,0x0440},
    {0,"addi.l",   I_ADDI,0,0,0x0680}, {0,"cmpi.l",   I_ADDI,0,0,0x0C80},
    {0,"subi.l",   I_ADDI,0,0,0x0480}, {0,"addq.b",   I_ADDQ,0,0,0x5000},
    {0,"subq.b",   I_ADDQ,0,0,0x5100}, {0,"addq",     I_ADDQ,0,0,0x5040},
    {0,"addq.w",   I_ADDQ,0,0,0x5040}, {0,"subq",     I_ADDQ,0,0,0x5140},
    {0,"subq.w",   I_ADDQ,0,0,0x5140}, {0,"addq.l",   I_ADDQ,0,0,0x5080},
    {0,"subq.l",   I_ADDQ,0,0,0x5180}, {0,"and.b",    I_AND,0,0,0xC000},
    {0,"or.b",     I_AND,0,0,0x8000}, {0,"and",      I_AND,0,0,0xC040},
    {0,"and.w",    I_AND,0,0,0xC040}, {0,"or",       I_AND,0,0,0x8040},
    {0,"or.w",     I_AND,0,0,0x8040}, {0,"and.l",    I_AND,0,0,0xC080},
    {0,"or.l",     I_AND,0,0,0x8080}, {0,"andi.b",   I_ANDI,0,0,0x0200},
    {0,"eori.b",   I_ANDI,0,0,0x0A00}, {0,"ori.b",    I_ANDI,0,0,0x0000},
    {0,"andi",     I_ANDI,0,0,0x0240}, {0,"andi.w",   I_ANDI,0,0,0x0240},
    {0,"eori",     I_ANDI,0,0,0x0A40}, {0,"eori.w",   I_ANDI,0,0,0x0A40},
    {0,"ori",      I_ANDI,0,0,0x0040}, {0,"ori.w",    I_ANDI,0,0,0x0040},
    {0,"andi.l",   I_ANDI,0,0,0x0280}, {0,"eori.l",   I_ANDI,0,0,0x0A80},
    {0,"ori.l",    I_ANDI,0,0,0x0080}, {0,"asl.b",    I_SHIFT,0,0,0xE100},
    {0,"asr.b",    I_SHIFT,0,0,0xE000}, {0,"lsl.b",    I_SHIFT,0,0,0xE108},
    {0,"lsr.b",    I_SHIFT,0,0,0xE008}, {0,"rol.b",    I_SHIFT,0,0,0xE118},
    {0,"ror.b",    I_SHIFT,0,0,0xE018}, {0,"roxl.b",   I_SHIFT,0,0,0xE110},
    {0,"roxr.b",   I_SHIFT,0,0,0xE010}, {0,"asl",      I_SHIFT,0,0,0xE140},
    {0,"asl.w",    I_SHIFT,0,0,0xE140}, {0,"asr",      I_SHIFT,0,0,0xE040},
    {0,"asr.w",    I_SHIFT,0,0,0xE040}, {0,"lsl",      I_SHIFT,0,0,0xE148},
    {0,"lsl.w",    I_SHIFT,0,0,0xE148}, {0,"lsr",      I_SHIFT,0,0,0xE048},
    {0,"lsr.w",    I_SHIFT,0,0,0xE048}, {0,"rol",      I_SHIFT,0,0,0xE158},
    {0,"rol.w",    I_SHIFT,0,0,0xE158}, {0,"ror",      I_SHIFT,0,0,0xE058},
    {0,"ror.w",    I_SHIFT,0,0,0xE058}, {0,"roxl",     I_SHIFT,0,0,0xE150},
    {0,"roxl.w",   I_SHIFT,0,0,0xE150}, {0,"roxr",     I_SHIFT,0,0,0xE050},
    {0,"roxr.w",   I_SHIFT,0,0,0xE050}, {0,"asl.l",    I_SHIFT,0,0,0xE180},
    {0,"asr.l",    I_SHIFT,0,0,0xE080}, {0,"lsl.l",    I_SHIFT,0,0,0xE188},
    {0,"lsr.l",    I_SHIFT,0,0,0xE088}, {0,"rol.l",    I_SHIFT,0,0,0xE198},
    {0,"ror.l",    I_SHIFT,0,0,0xE098}, {0,"roxl.l",   I_SHIFT,0,0,0xE190},
    {0,"roxr.l",   I_SHIFT,0,0,0xE090}, {0,"bcc",      I_BCC,0,0,0x6400},
    {0,"bcc.w",    I_BCC,0,0,0x6400}, {0,"bcs",      I_BCC,0,0,0x6500},
    {0,"bcs.w",    I_BCC,0,0,0x6500}, {0,"beq",      I_BCC,0,0,0x6700},
    {0,"beq.w",    I_BCC,0,0,0x6700}, {0,"bge",      I_BCC,0,0,0x6C00},
    {0,"bge.w",    I_BCC,0,0,0x6C00}, {0,"bgt",      I_BCC,0,0,0x6E00},
    {0,"bgt.w",    I_BCC,0,0,0x6E00}, {0,"bhi",      I_BCC,0,0,0x6200},
    {0,"bhi.w",    I_BCC,0,0,0x6200}, {0,"bhs",      I_BCC,0,0,0x6400},
    {0,"bhs.w",    I_BCC,0,0,0x6400}, {0,"ble",      I_BCC,0,0,0x6F00},
    {0,"ble.w",    I_BCC,0,0,0x6F00}, {0,"blo",      I_BCC,0,0,0x6500},
    {0,"blo.w",    I_BCC,0,0,0x6500}, {0,"bls",      I_BCC,0,0,0x6300},
    {0,"bls.w",    I_BCC,0,0,0x6300}, {0,"blt",      I_BCC,0,0,0x6D00},
    {0,"blt.w",    I_BCC,0,0,0x6D00}, {0,"bmi",      I_BCC,0,0,0x6B00},
    {0,"bmi.w",    I_BCC,0,0,0x6B00}, {0,"bne",      I_BCC,0,0,0x6600},
    {0,"bne.w",    I_BCC,0,0,0x6600}, {0,"bpl",      I_BCC,0,0,0x6A00},
    {0,"bpl.w",    I_BCC,0,0,0x6A00}, {0,"bra",      I_BCC,0,0,0x6000},
    {0,"bra.w",    I_BCC,0,0,0x6000}, {0,"bsr",      I_BCC,0,0,0x6100},
    {0,"bsr.w",    I_BCC,0,0,0x6100}, {0,"bvc",      I_BCC,0,0,0x6800},
    {0,"bvc.w",    I_BCC,0,0,0x6800}, {0,"bvs",      I_BCC,0,0,0x6900},
    {0,"bvs.w",    I_BCC,0,0,0x6900}, {0,"bcc.s",    I_BCCS,0,0,0x6400},
    {0,"bcs.s",    I_BCCS,0,0,0x6500}, {0,"beq.s",    I_BCCS,0,0,0x6700},
    {0,"bge.s",    I_BCCS,0,0,0x6C00}, {0,"bgt.s",    I_BCCS,0,0,0x6E00},
    {0,"bhi.s",    I_BCCS,0,0,0x6200}, {0,"bhs.s",    I_BCCS,0,0,0x6400},
    {0,"ble.s",    I_BCCS,0,0,0x6F00}, {0,"blo.s",    I_BCCS,0,0,0x6500},
    {0,"bls.s",    I_BCCS,0,0,0x6300}, {0,"blt.s",    I_BCCS,0,0,0x6D00},
    {0,"bmi.s",    I_BCCS,0,0,0x6B00}, {0,"bne.s",    I_BCCS,0,0,0x6600},
    {0,"bpl.s",    I_BCCS,0,0,0x6A00}, {0,"bra.s",    I_BCCS,0,0,0x6000},
    {0,"bsr.s",    I_BCCS,0,0,0x6100}, {0,"bvc.s",    I_BCCS,0,0,0x6800},
    {0,"bvs.s",    I_BCCS,0,0,0x6900}, {0,"bchg",     I_BIT,0,0,0x0140},
    {0,"bclr",     I_BIT,0,0,0x0180}, {0,"bset",     I_BIT,0,0,0x01C0},
    {0,"btst",     I_BIT,0,0,0x0100}, {0,"chk",      I_MULDIV,0,0,0x4180},
    {0,"chk.w",    I_MULDIV,0,0,0x4180}, {0,"divs",     I_MULDIV,0,0,0x81C0},
    {0,"divs.w",   I_MULDIV,0,0,0x81C0}, {0,"divu",     I_MULDIV,0,0,0x80C0},
    {0,"divu.w",   I_MULDIV,0,0,0x80C0}, {0,"muls",     I_MULDIV,0,0,0xC1C0},
    {0,"muls.w",   I_MULDIV,0,0,0xC1C0}, {0,"mulu",     I_MULDIV,0,0,0xC0C0},
    {0,"mulu.w",   I_MULDIV,0,0,0xC0C0}, {0,"clr.b",    I_ONEEA,0,0,0x4200},
    {0,"neg.b",    I_ONEEA,0,0,0x4400}, {0,"negx.b",   I_ONEEA,0,0,0x4000},
    {0,"not.b",    I_ONEEA,0,0,0x4600}, {0,"tst.b",    I_ONEEA,0,0,0x4A00},
    {0,"clr",      I_ONEEA,0,0,0x4240}, {0,"clr.w",    I_ONEEA,0,0,0x4240},
    {0,"nbcd",     I_ONEEA,0,0,0x4800}, {0,"neg",      I_ONEEA,0,0,0x4440},
    {0,"neg.w",    I_ONEEA,0,0,0x4440}, {0,"negx",     I_ONEEA,0,0,0x4040},
    {0,"negx.w",   I_ONEEA,0,0,0x4040}, {0,"not",      I_ONEEA,0,0,0x4640},
    {0,"not.w",    I_ONEEA,0,0,0x4640}, {0,"tst",      I_ONEEA,0,0,0x4A40},
    {0,"clr.l",    I_ONEEA,0,0,0x4280}, {0,"neg.l",    I_ONEEA,0,0,0x4480},
    {0,"negx.l",   I_ONEEA,0,0,0x4080}, {0,"not.l",    I_ONEEA,0,0,0x4680},
    {0,"tst.l",    I_ONEEA,0,0,0x4A80}, {0,"scc",      I_ONEEA,0,0,0x54C0},
    {0,"scs",      I_ONEEA,0,0,0x55C0}, {0,"seq",      I_ONEEA,0,0,0x57C0},
    {0,"sf",       I_ONEEA,0,0,0x51C0}, {0,"sge",      I_ONEEA,0,0,0x5CC0},
    {0,"sgt",      I_ONEEA,0,0,0x5EC0}, {0,"shi",      I_ONEEA,0,0,0x52C0},
    {0,"shs",      I_ONEEA,0,0,0x54C0}, {0,"sle",      I_ONEEA,0,0,0x5FC0},
    {0,"slo",      I_ONEEA,0,0,0x55C0}, {0,"sls",      I_ONEEA,0,0,0x53C0},
    {0,"slt",      I_ONEEA,0,0,0x5DC0}, {0,"smi",      I_ONEEA,0,0,0x5BC0},
    {0,"sne",      I_ONEEA,0,0,0x56C0}, {0,"spl",      I_ONEEA,0,0,0x5AC0},
    {0,"st",       I_ONEEA,0,0,0x50C0}, {0,"svc",      I_ONEEA,0,0,0x58C0},
    {0,"svs",      I_ONEEA,0,0,0x59C0}, {0,"tas",      I_ONEEA,0,0,0x4AC0},
    {0,"cmp.b",    I_CMP,0,0,0xB000}, {0,"cmp",      I_CMP,0,0,0xB040},
    {0,"cmp.w",    I_CMP,0,0,0xB040}, {0,"cmp.l",    I_CMP,0,0,0xB080},
    {0,"cmpm.b",   I_CMPM,0,0,0xB108}, {0,"cmpm",     I_CMPM,0,0,0xB148},
    {0,"cmpm.w",   I_CMPM,0,0,0xB148}, {0,"cmpm.l",   I_CMPM,0,0,0xB188},
    {0,"dbcc",     I_DBCC,0,0,0x54C8}, {0,"dbcs",     I_DBCC,0,0,0x55C8},
    {0,"dbeq",     I_DBCC,0,0,0x57C8}, {0,"dbf",      I_DBCC,0,0,0x51C8},
    {0,"dbge",     I_DBCC,0,0,0x5CC8}, {0,"dbgt",     I_DBCC,0,0,0x5EC8},
    {0,"dbhi",     I_DBCC,0,0,0x52C8}, {0,"dbhs",     I_DBCC,0,0,0x54C8},
    {0,"dble",     I_DBCC,0,0,0x5FC8}, {0,"dblo",     I_DBCC,0,0,0x55C8},
    {0,"dbls",     I_DBCC,0,0,0x53C8}, {0,"dblt",     I_DBCC,0,0,0x5DC8},
    {0,"dbmi",     I_DBCC,0,0,0x5BC8}, {0,"dbne",     I_DBCC,0,0,0x56C8},
    {0,"dbpl",     I_DBCC,0,0,0x5AC8}, {0,"dbra",     I_DBCC,0,0,0x51C8},
    {0,"dbt",      I_DBCC,0,0,0x50C8}, {0,"dbvc",     I_DBCC,0,0,0x58C8},
    {0,"dbvs",     I_DBCC,0,0,0x59C8}, {0,"eor.b",    I_EOR,0,0,0xB100},
    {0,"eor",      I_EOR,0,0,0xB140}, {0,"eor.w",    I_EOR,0,0,0xB140},
    {0,"eor.l",    I_EOR,0,0,0xB180}, {0,"exg",      I_EXG,0,0,0xC100},
    {0,"ext",      I_EXT,0,0,0x4880}, {0,"ext.w",    I_EXT,0,0,0x4880},
    {0,"ext.l",    I_EXT,0,0,0x48C0}, {0,"swap",     I_EXT,0,0,0x4840},
    {0,"jmp",      I_JMP,0,0,0x4EC0}, {0,"jsr",      I_JMP,0,0,0x4E80},
    {0,"pea",      I_JMP,0,0,0x4840}, {0,"lea",      I_LEA,0,0,0x41C0},
    {0,"link",     I_LINK,0,0,0x4E50}, {0,"move.b",   I_MOVE,0,0,0x1000},
    {0,"move",     I_MOVE,0,0,0x3000}, {0,"move.w",   I_MOVE,0,0,0x3000},
    {0,"move.l",   I_MOVE,0,0,0x2000}, {0,"movem",    I_MOVEM,0,0,0x4880},
    {0,"movem.w",  I_MOVEM,0,0,0x4880}, {0,"movem.l",  I_MOVEM,0,0,0x48C0},
    {0,"movep",    I_MOVEP,0,0,0x0108}, {0,"movep.w",  I_MOVEP,0,0,0x0108},
    {0,"movep.l",  I_MOVEP,0,0,0x0148}, {0,"moveq",    I_MOVEQ,0,0,0x7000},
    {0,"moveq.l",  I_MOVEQ,0,0,0x7000}, {0,"nop",      I_NONE,0,0,0x4E71},
    {0,"illegal",  I_NONE,0,0,0x4AFC}, {0,"reset",    I_NONE,0,0,0x4E70},
    {0,"rte",      I_NONE,0,0,0x4E73}, {0,"rtr",      I_NONE,0,0,0x4E77},
    {0,"rts",      I_NONE,0,0,0x4E75}, {0,"trapv",    I_NONE,0,0,0x4E76},
    {0,"stop",     I_STOP,0,0,0x4E72}, {0,"trap",     I_TRAP,0,0,0x4E40},
    {0,"unlk",     I_UNLK,SF_LAST,0,0x4E58}
};

/* ------------------------------------------------------------------
 * Static dispatch tables.  Each is reproduced as the switch the compiler
 * turned into it; the tables themselves are in as-tables.md.
 * ------------------------------------------------------------------ */

/* DATA 0x006360, 5 x 6 bytes, dispatched at 0x00223A - see main()      */
/* DATA 0x006274, 14 x 6 bytes, dispatched at 0x000B08 - see escchar()  */
/* DATA 0x00637E, 12 longs,     dispatched at 0x0028C8 - see statement()*/
/* DATA 0x0062C8, 33 longs,     dispatched at 0x000E3C - see opcode()   */
/* DATA 0x00634C,  5 longs,     dispatched at 0x001CC8 - see getreg()   */

/* ------------------------------------------------------------------
 * Forward declarations, each with the address of the function in TEXT.
 * ------------------------------------------------------------------ */

void  expr(struct expr *v, int prec);                   /* 0x000110 */
long  absexpr(void);                                    /* 0x00032E */
void  term(struct expr *v);                             /* 0x000354 */
int   digval(int c, int base);                          /* 0x00063C */
void  chkabs(struct expr *v);                           /* 0x00069A */
void  reglist(struct expr *v);                          /* 0x0006C0 */
void  revmask(struct expr *v);                          /* 0x0007A0 */
int   regnum(void);                                     /* 0x0007F0 */
void  getname(char *buf, int c);                        /* 0x00085E */
int   getline_(void);                                   /* 0x0008EA */
struct sym *lookup(char *name, int create);             /* 0x000938 */
int   nameeq(char *a, char *b);                         /* 0x000A0E */
int   getch(void);                                      /* 0x000A40 */
int   getc1(void);                                      /* 0x000A74 */
int   peekis(int c);                                    /* 0x000A9C */
void  ungetch(int c);                                   /* 0x000AC2 */
int   escchar(int term);                                /* 0x000AD6 */
int   eol(void);                                        /* 0x000B80 */
void  listline(void);                                   /* 0x000BBA */
void  puthex(char *p, int n, int pad);                  /* 0x000D02 */
void  newpage(void);                                    /* 0x000D94 */
void  opcode(struct sym *s);                            /* 0x000E08 */
int   getea(struct expr *e);                            /* 0x001AB6 */
int   getreg(int kind);                                 /* 0x001C6E */
void  expect(int c);                                    /* 0x001D28 */
void  putea(int ea, struct expr *e);                    /* 0x001D42 */
void  emit1(int word, struct expr *e);                  /* 0x001DD8 */
void  emitmv(int word, struct expr *e);                 /* 0x001E10 */
void  emitsz(int word, struct expr *e);                 /* 0x001E7A */
void  emitimm(int w, struct expr *s, struct expr *d);   /* 0x001EDE */
void  emitmove(int w, struct expr *s, struct expr *d);  /* 0x001F48 */
void  emitdisp(int w, struct expr *e, struct expr *d);  /* 0x002002 */
void  initsegs(void);                                   /* 0x002054 */
struct area *newarea(char *name, int seg);              /* 0x0020F8 */
int   statement(void);                                  /* 0x0025B4 */
int   dotok(struct expr *v);                            /* 0x002AC8 */
void  skipbytes(long n);                                /* 0x002B12 */
void  usage(void);                                      /* 0x002B32 */
void  ckphase(struct area *a, long v);                  /* 0x002B5A */
void  setarea(struct area *a);                          /* 0x002B86 */
void  clearareas(void);                                 /* 0x002BFC */
void  layout(void);                                     /* 0x002C3E */
void  setbss(void);                                     /* 0x002D26 */
void  outb(int b);                                      /* 0x002D5A */
void  outw(int w);                                      /* 0x002DC6 */
void  outl(long l);                                     /* 0x002E7A */
void  putbyte(struct expr *e, int pcrel);               /* 0x002FD2 */
void  putword(struct expr *e, int pcrel);               /* 0x00316C */
void  putlong(struct expr *e, int pcrel);               /* 0x00335C */
void  flushbuf(int nc, int nr);                         /* 0x00362E */
void  putreloc(int type, long addr);                    /* 0x00375C */
void  symout(void);                                     /* 0x0037EA */
void  finish(void);                                     /* 0x0039B2 */
void  wrobj(char *p, int size, int count);              /* 0x003AC6 */
void  error(int c);                                     /* 0x003B18 */
void  undefsym(char *name);                             /* 0x003BA6 */
void  rerr(void);                                       /* 0x003C20 */
void  aerr(void);                                       /* 0x003C34 */
void  qerr(void);                                       /* 0x003C48 */
void  noteerr(int c);                                   /* 0x003C5C */
void  initsym(void);                                    /* 0x003C9C */
void  markglobals(void);                                /* 0x003D2C */
char *alloc(int n);                                     /* 0x003D70 */
void  copy16(char *dst, char *src);                     /* 0x003DB6 */

long swabl(long v);  short swab(int v);

/* ------------------------------------------------------------------
 * Lexer.  The whole assembler reads one line at a time into linebuf and
 * walks it with the single pointer `inp'.  There is no push-back buffer;
 * ungetch() just decrements the pointer.  [V]
 * ------------------------------------------------------------------ */

/* 0x000A40 [V] */
int getch()
{
    int c;

    for (;;) {
        c = *inp;
        if (c)
            inp++;
        if (c != ' ' && c != '\t')
            return c;
    }
}

/* 0x000A74 [V] */
int getc1()
{
    int c;

    c = *inp;
    if (c)
        inp++;
    return c;
}

/* 0x000A9C [V] */
int peekis(int c)
{
    if (*inp == c) {
        inp++;
        return 1;
    }
    return 0;
}

/* 0x000AC2 [V] - note it takes the character only to test it for NUL */
void ungetch(int c)
{
    if (c)
        inp--;
}

/* 0x0008EA [V].  Reads one line, without its newline, into linebuf.
 * Returns 0 only at end of file.  Silently truncates at 127 characters. */
int getline_()
{
    char *p;
    int c;

    p = linebuf;
    for (;;) {
        c = getc(infp);
        if (c == EOF || c == '\n')
            break;
        if (p < &linebuf[127])
            *p++ = c;
    }
    *p = '\0';
    return c != EOF;
}

/* 0x00085E [V].  Collect an identifier into a 16-byte field, NUL padded,
 * never NUL terminated if it is exactly 16 long.  A negative `c' means
 * "skip blanks and fetch the first character yourself". */
void getname(char *buf, int c)
{
    char *end;

    if (c < 0) {
        do
            c = getc1();
        while (c == ' ' || c == '\t');
        if (ctype[c] >= 0)
            qerr();
    }
    end = buf + 16;
    while (buf < end) {
        *buf++ = c;
        c = getc1();
        if (ctype[c] > 0)               /* not alpha (-1) and not digit (0) */
            break;
    }
    ungetch(c);
    while (buf < end)
        *buf++ = '\0';
}

/* 0x00063C [V] */
int digval(int c, int base)
{
    if (base == 16) {
        if (c >= 'A' && c <= 'F')
            return c - ('A' - 10);
        if (c >= 'a' && c <= 'f')
            return c - ('a' - 10);
    }
    if (c >= '0' && c <= '9')
        return c - '0';
    return -1;
}

/* 0x000AD6 [V].  One character of a string or character constant.
 * Returns -1 when `term' is seen.  The escape switch is the 14-entry
 * table at DATA 0x006274. */
int escchar(int term)
{
    int c, n, i;

    c = getc1();
    if (c == 0)
        qerr();
    if (c == term)
        return -1;
    if (c != '\\')
        return c;
    c = getc1();
    switch (c) {
    case '0': case '1': case '2': case '3':
    case '4': case '5': case '6': case '7':
        n = 0;
        for (i = 1; i <= 3 && c >= '0' && c <= '7'; i++) {
            n = n * 8 + (c - '0');
            c = getc1();
        }
        ungetch(c);
        return n;
    case 'b': return '\b';
    case 'f': return '\f';
    case 'n': return '\n';
    case 'r': return '\r';
    case 't': return '\t';
    }
    return c;
}

/*
 * 0x000B80.  A complete function with its own link/unlk that nothing in
 * TEXT calls - no bsr or jsr anywhere targets 0x000B80 [V].  Dead code the
 * linker kept.  Reproduced because its shape says what the assembler
 * considers "end of statement": NUL, '/' (comment) or ';'.
 */
int eol()
{
    int c;

    c = getch();
    ungetch(c);
    return !(c == 0 || c == '/' || c == ';');
}

/* ------------------------------------------------------------------
 * Symbol table.  Hash = the plain sum of all 16 name bytes; the full sum
 * is kept in s_hash as a cheap pre-compare, and its low 6 bits select the
 * bucket.  [V]
 * ------------------------------------------------------------------ */

/* 0x000A0E [V] - 16-byte name compare, no early NUL stop */
int nameeq(char *a, char *b)
{
    int i;

    for (i = 0; i < 16; i++)
        if (*a++ != *b++)
            return 0;
    return 1;
}

/* 0x003DB6 [V] */
void copy16(char *dst, char *src)
{
    int i;

    for (i = 0; i < 16; i++)
        *dst++ = *src++;
}

/* 0x000938 [V] */
struct sym *lookup(char *name, int create)
{
    struct sym *s;
    int h, i;

    h = 0;
    for (i = 0; i < 16; i++)
        h += name[i];
    for (s = hashtab[h & 0x3f]; s; s = s->s_next)
        if (s->s_hash == h && nameeq(name, s->s_name))
            return s;
    if (!create)
        return (struct sym *)0;
    s = (struct sym *)alloc(sizeof(struct sym));    /* 36 */
    s->s_hash = h;
    h &= 0x3f;
    s->s_next = hashtab[h];
    hashtab[h] = s;
    s->s_type = T_UNDEF;
    s->s_seg = 0;
    s->s_flags = SF_ALLOC;
    s->s_value = 0;
    copy16(s->s_name, name);
    return s;
}

/*
 * 0x003C9C [V].  Clear the hash, then chain in every static entry.  The
 * loop terminates on SF_LAST, which is how the 341 is established.
 */
void initsym()
{
    struct sym *s;
    int h, i;

    for (i = 0; i < 64; i++)
        hashtab[i] = (struct sym *)0;
    for (s = symtab; ; s++) {
        h = 0;
        for (i = 0; i < 16; i++)
            h += s->s_name[i];
        s->s_hash = h;
        s->s_next = hashtab[h & 0x3f];
        hashtab[h & 0x3f] = s;
        if (s->s_flags & SF_LAST)
            break;
    }
}

/*
 * 0x003D2C [V].  "-g": at the start of pass 1, every name still undefined
 * becomes global, i.e. an external reference.  Together with term()'s
 * lookup(name, gflag) this is the whole of what -g does.
 */
void markglobals()
{
    struct sym *s;
    int i;

    for (i = 0; i < 64; i++)
        for (s = hashtab[i]; s; s = s->s_next)
            if (s->s_type == T_UNDEF)
                s->s_flags |= SF_GLOBAL;
}

/* 0x003D70 [V] */
char *alloc(int n)
{
    char *p;

    if ((p = malloc(n)) == 0) {
        fprintf(stderr, "Out of space.\n");
        exit(1);
    }
    return p;
}

/* ------------------------------------------------------------------
 * Expressions.
 *
 * Precedence climbing with exactly three levels, and they are numbered the
 * other way round from what you would expect: bigger binds tighter.
 *      '|'                     10
 *      '*'                      9
 *      '^' '+' '-'              8
 * term() recurses with 100, which is how unary minus and ~ stop before any
 * binary operator.  [V]
 *
 * '^' is Mark Williams' "take the relocation attribute of the right
 * operand": it replaces the left value's segment and relocation base with
 * the right operand's and keeps the left value.  [V]
 * ------------------------------------------------------------------ */

/* 0x000110 [V] */
void expr(struct expr *v, int prec)
{
    struct expr r;
    int c, pr, lseg, rseg;
    long lval, rval;

    term(v);
    while (ctype[c = getch()] == C_OP) {
        pr = (c == '|') ? 10 : (c == '*') ? 9 : 8;
        if (pr <= prec)
            break;
        expr(&r, pr);
        lseg = v->e_seg;  lval = v->e_val;
        rseg = r.e_seg;   rval = r.e_val;

        switch (c) {
        case '|':
            /*
             * NOT a bitwise or.  "a|b" yields b's value, and stashes the
             * low 16 bits of a in the auxiliary word field, tagging the
             * result SEG_WORD (or SEG_5 if a was external).  The word
             * round-trips through a symbol definition and back out
             * through term(), but nothing in the object writer ever
             * consumes it: putbyte/putword/putlong fold SEG_WORD to
             * SEG_ABS and SEG_5 to SEG_EXT before looking. [V] for the
             * code, [I] for what the feature was for.
             */
            if (rseg)
                aerr();
            if (lseg == SEG_ABS) {
                v->e_seg = SEG_WORD;
                v->e_u.u_word = (short)lval;
            } else if (lseg == SEG_EXT)
                v->e_seg = SEG_5;
            else
                aerr();
            v->e_val = rval;
            break;

        case '^':
            v->e_seg = rseg;
            if (rseg == SEG_REL || rseg == SEG_EXT || rseg == SEG_5)
                v->e_u.u_sym = r.e_u.u_sym;
            else if (rseg == SEG_WORD)
                v->e_u.u_reg = r.e_u.u_reg;
            break;

        case '+':
            if (lseg == SEG_ABS) {
                v->e_seg = rseg;
                if (rseg == SEG_WORD)
                    v->e_u.u_reg = r.e_u.u_reg;
                else if (rseg == SEG_REL || rseg == SEG_EXT || rseg == SEG_5)
                    v->e_u.u_sym = r.e_u.u_sym;
            } else if (rseg != SEG_ABS)
                rerr();
            v->e_val += rval;
            break;

        case '-':
            if (lseg == SEG_ABS) {
                if (rseg != SEG_ABS)
                    rerr();
            } else if (rseg != SEG_ABS) {
                /* relocatable minus relocatable is absolute, but only
                 * within one area; either way the result becomes SEG_ABS */
                if (lseg != SEG_REL || rseg != SEG_REL ||
                    v->e_u.u_area != r.e_u.u_area)
                    rerr();
                v->e_seg = SEG_ABS;
            }
            v->e_val -= rval;
            break;

        case '*':
            if (lseg || rseg)
                aerr();
            v->e_val = lval * rval;
            break;

        default:
            fprintf(stderr, "Internal error, c=%d in expr.\n", c);
            exit(1);
        }
    }
    ungetch(c);
}

/* 0x00069A [V] */
void chkabs(struct expr *v)
{
    if (v->e_seg) {
        rerr();
        v->e_seg = SEG_ABS;
    }
}

/* 0x00032E [V] */
long absexpr()
{
    struct expr v;

    expr(&v, 0);
    chkabs(&v);
    return v.e_val;
}

/* 0x000354 [V] */
void term(struct expr *v)
{
    struct lref *p;
    char buf[16];
    struct sym *s;
    long n;
    int c, base, d;

    c = getch();
    if (c == '[') {                     /* [ ] are the grouping brackets */
        expr(v, 0);
        if (getch() != ']')
            qerr();
        return;
    }
    if (c == '-') {
        expr(v, 100);
        chkabs(v);
        v->e_val = -v->e_val;
        return;
    }
    if (c == '~') {
        expr(v, 100);
        chkabs(v);
        v->e_val = ~v->e_val;
        return;
    }
    if (c == '\'') {                    /* character constant */
        v->e_seg = SEG_ABS;
        v->e_val = escchar(-1);         /* -1 == no terminator */
        return;
    }
    v->e_seg = SEG_ABS;
    v->e_val = 0;
    v->e_u.u_reg = 0;

    if (c == '{') {                     /* movem register list */
        reglist(v);
        if (getch() != '}')
            qerr();
        return;
    }

    if (ctype[c] == C_DIGIT) {
        base = 10;
        if (c == '0') {
            base = 8;
            c = getc1();
            if (c == 'x') {
                base = 16;
                c = getc1();
            }
        }
        n = 0;
        while ((d = digval(c, base)) >= 0) {
            n = n * base + d;
            c = getc1();
        }
        if (c == 'f' || c == 'b') {     /* numeric local label reference */
            if (n < 10) {
                p = (c == 'f') ? locals[n].l_fwd : locals[n].l_back;
                if (p) {
                    v->e_seg = SEG_REL;
                    v->e_u.u_area = p->l_area;
                    v->e_val = p->l_val;
                    return;
                }
            }
            error('u');
            return;
        }
        ungetch(c);
        v->e_val = n;
        return;
    }

    if (ctype[c] != C_ALPHA) {
        qerr();
        return;
    }
    getname(buf, c);
    /*
     * The create flag is gflag.  With -g an unknown name is created here
     * and markglobals() will turn it into an external at the start of
     * pass 1; without -g lookup returns 0 and we diagnose it.  [V]
     */
    if ((s = lookup(buf, gflag)) == 0) {
        undefsym(buf);
        return;
    }
    if (s->s_type == T_UNDEF) {
        if (s->s_flags & SF_GLOBAL) {
            v->e_seg = SEG_EXT;
            v->e_u.u_sym = s;
        } else
            undefsym(buf);
        return;
    }
    v->e_seg = s->s_seg;
    v->e_val = s->s_value;
    if (s->s_seg == SEG_WORD)
        v->e_u.u_word = *(short *)&s->s_area;   /* first 2 bytes only [V] */
    else if (s->s_seg == SEG_REL || s->s_seg == SEG_EXT || s->s_seg == SEG_5)
        v->e_u.u_area = s->s_area;
}

/* ------------------------------------------------------------------
 * Register lists and register names.
 * ------------------------------------------------------------------ */

/* 0x0007F0 [V].  d0..d7 -> 0..7, a0..a7 -> 8..15, else -1 (nothing
 * consumed) or -2 (a bad digit after d/a). */
int regnum()
{
    int c, base;

    c = getch();
    if (c == 'd')
        base = 0;
    else if (c == 'a')
        base = 8;
    else {
        ungetch(c);
        return -1;
    }
    c = getch();
    if (c < '0' || c > '7') {
        ungetch(c);
        ungetch(c);                     /* yes, twice - as written [V] */
        return -2;
    }
    return c - '0' + base;
}

/*
 * 0x0006C0 [V].  "{d0-d3,a5}" -> a 16-bit mask.  ',' adds one register,
 * '-' opens a range which may run either way round.  The mask is built in
 * movem's control order (d0..d7,a0..a7 = bits 0..15); revmask() flips it
 * for the -(An) form.
 */
void reglist(struct expr *v)
{
    int mask, lo, hi, down, c;

    mask = 0;
    if ((lo = regnum()) < 0) {
        aerr();
        return;
    }
    c = getch();
    for (;;) {
        if (c == ',')
            down = 0;
        else if (c == '-')
            down = 1;
        else
            break;
        if ((hi = regnum()) < 0) {
            aerr();
            return;
        }
        if (!down)
            mask |= 1 << lo;
        else if (hi < lo)
            while (hi < lo)
                mask |= 1 << lo--;
        else
            while (hi > lo)
                mask |= 1 << lo++;
        lo = hi;
        c = getch();
    }
    ungetch(c);
    mask |= 1 << lo;
    v->e_val = mask;
    v->e_u.u_reg = 1;                   /* marks "this is a register list" */
}

/* 0x0007A0 [V].  Reverse the 16 bits of a mask, for the -(An) form of
 * movem.  Only touched when e_u.u_reg says the operand came from
 * reglist(). */
void revmask(struct expr *v)
{
    int in, out, hi, lo, i;

    if (v->e_u.u_reg == 0)
        return;
    in = *((short *)&v->e_val + 1);     /* low half of e_val [V] */
    out = 0;
    hi = 0x8000;
    lo = 1;
    for (i = 0; i < 16; i++) {
        if (in & lo)
            out |= hi;
        hi >>= 1;
        lo <<= 1;
    }
    v->e_val = out & 0xffff;
}

/*
 * 0x001C6E [V].  Read a register name and check it against `kind'.
 * The five kinds are the 5-entry table at DATA 0x00634C.
 */
int getreg(int kind)
{
    char buf[16];
    struct sym *s;
    int r;

    getname(buf, -1);
    if ((s = lookup(buf, 0)) == 0 || s->s_type != T_REG) {
        aerr();
        return 0;
    }
    r = (short)s->s_value;
    switch (kind) {
    case 0:                             /* Dn */
        if (r > 7) aerr();
        break;
    case 1:                             /* An */
        if (r < 8 || r > 15) aerr();
        break;
    case 2:                             /* any */
        if (r > 15) aerr();
        break;
    case 3:                             /* An or pc */
        if (r < 8 || r > 16) aerr();
        break;
    case 4:                             /* index register */
        if (r == 16)
            aerr();
        else if (r < 16)
            r <<= 12;                   /* d3 -> 0x3000, a3 -> 0xB000  */
        break;                          /* d3.l is already 0x3800      */
    default:
        fprintf(stderr, "Internal error, reg=%o in reg\n", r);
        r = 0;
    }
    return r;
}

/* ------------------------------------------------------------------
 * Operand parsing.
 *
 * getea() returns the 6-bit 68000 effective-address code and stores it in
 * the operand's e_ea.  Three codes come out that the 68000 does not have:
 * a bare "sr" is 0x3F, "ccr" is 0x3E and "usp" is 0x3D, because those three
 * register symbols carry the values -1, -2 and -3, and the register arm
 * masks the value with 0x3F.  The encoder tests for them explicitly.  [V]
 * ------------------------------------------------------------------ */

/* 0x001AB6 [V] */
int getea(struct expr *e)
{
    int c, r, ea;

    c = getch();
    if (c == '#') {                     /* #imm */
        expr(e, 0);
        ea = 0x3C;
        goto done;
    }
    if (c == '(') {                     /* (An) or (An)+ */
        r = getreg(1) & 7;
        expect(')');
        c = getch();
        if (c == '+')
            ea = 0x18 + r;
        else {
            ungetch(c);
            ea = 0x10 + r;
        }
        goto done;
    }
    if (c == '-' && peekis('(')) {      /* -(An) */
        r = getreg(1) & 7;
        expect(')');
        ea = 0x20 + r;
        goto done;
    }
    ungetch(c);
    expr(e, 0);
    if (e->e_seg == SEG_REG) {          /* Dn, An, and the sr/ccr/usp trio */
        if ((short)e->e_val >= 0x10) {
            rerr();
            ea = 0;
            goto done;
        }
        ea = (int)(e->e_val & 0x3f);
        goto done;
    }
    c = getch();
    if (c == '(') {                     /* d(An), d(An,Xn), d(PC), d(PC,Xn) */
        r = getreg(3);
        if (peekis(',')) {
            idxword = getreg(4);
            ea = (r == 16) ? 0x3B : (0x30 | (r & 7));
        } else
            ea = (r == 16) ? 0x3A : (0x28 | (r & 7));
        expect(')');
        goto done;
    }
    if (c == ':' && peekis('s')) {      /* "expr:s" forces abs.w */
        ea = 0x38;
        goto done;
    }
    ungetch(c);
    ea = 0x39;                          /* abs.l */
done:
    e->e_ea = ea;
    return ea;
}

/* 0x001D28 [V] */
void expect(int c)
{
    if (getch() != c)
        qerr();
}

/* ------------------------------------------------------------------
 * Instruction emission.
 * ------------------------------------------------------------------ */

/* 0x001D42 [V].  Emit whatever extension words an ea needs. */
void putea(int ea, struct expr *e)
{
    int pcrel;

    pcrel = (ea == 0x3A);
    if (pcrel || (ea > 0x27 && ea < 0x30) || ea == 0x38) {
        putword(e, pcrel);              /* d16(An), abs.w, d16(PC) */
    } else if (ea == 0x39) {
        putlong(e, 0);                  /* abs.l */
    } else if ((ea > 0x2F && ea < 0x38) || ea == 0x3B) {
        pcrel = (ea == 0x3B);
        outb(idxword >> 8);             /* D/A|reg|W/L, raw */
        putbyte(e, pcrel);              /* the 8-bit displacement */
    }
}

/* 0x001DD8 [V].  <ea> in the low six bits; no immediate allowed. */
void emit1(int word, struct expr *e)
{
    int ea = e->e_ea;

    outw(word | ea);
    putea(ea, e);
}

/* 0x001E10 [V].  As emit1, but the immediate size comes from the MOVE
 * encoding: 0x1000 move.b (word), 0x2000 move.l (long), 0x3000 move.w. */
void emitmv(int word, struct expr *e)
{
    int ea = e->e_ea;

    outw(word | ea);
    if (ea != 0x3C)
        putea(ea, e);
    else if (!(word & 0x1000) || (word & 0x100))
        putlong(e, 0);
    else
        putword(e, 0);
}

/* 0x001E7A [V].  Immediate size from the ordinary size field, bits 6-7. */
void emitsz(int word, struct expr *e)
{
    int ea = e->e_ea;

    outw(word | ea);
    if (ea != 0x3C)
        putea(ea, e);
    else if ((word & 0xC0) == 0x80)
        putlong(e, 0);
    else
        putword(e, 0);
}

/* 0x001EDE [V].  ADDI/CMPI/SUBI/ANDI/EORI/ORI: immediate first, then the
 * destination's extension words.  A destination of 0x3F (sr) is written as
 * ea 0x3C, which is exactly the "andi #x,sr" encoding. */
void emitimm(int word, struct expr *src, struct expr *dst)
{
    int ea = dst->e_ea;

    if (ea == 0x3F)
        ea = 0x3C;
    outw(word | ea);
    if ((word & 0xC0) == 0x80)
        putlong(src, 0);
    else
        putword(src, 0);
    putea(ea, dst);
}

/* 0x001F48 [V].  MOVE: destination in bits 6-11, source in bits 0-5.
 * Both operands can need an index extension word, so the source's is
 * parked in idxword2 by the MOVE handler and swapped back here. */
void emitmove(int word, struct expr *src, struct expr *dst)
{
    int longimm, save;

    longimm = (word == 0x2000 && src->e_ea == 0x3C);
    word |= ((dst->e_ea & 0x38) << 3) | ((dst->e_ea & 7) << 9) | src->e_ea;
    outw(word);
    save = idxword;
    idxword = idxword2;
    if (longimm)
        putlong(src, 0);
    else if (src->e_ea == 0x3C)
        putword(src, 0);
    else
        putea(src->e_ea, src);
    idxword = save;
    putea(dst->e_ea, dst);
}

/* 0x002002 [V].  One word of immediate/displacement, then an optional
 * destination ea:  DBcc, LINK, MOVEM, BTST #n, CHK #n, STOP. */
void emitdisp(int word, struct expr *e, struct expr *dst)
{
    if (dst)
        word |= dst->e_ea;
    outw(word);
    putword(e, 0);
    if (dst)
        putea(dst->e_ea, dst);
}

/* ------------------------------------------------------------------
 * opcode() - 0x000E08.  The instruction assembler.  One arm per s_type
 * from 0x33 to 0x53, reached through the 33-entry table at DATA 0x0062C8.
 * The base instruction word comes straight out of the symbol's value.
 * [V] for every arm: each was read from its table entry to its outw().
 * ------------------------------------------------------------------ */

void opcode(struct sym *s)
{
    struct expr e1, e2;
    int op, ea1, ea2, r, d;

    op = (short)s->s_value;             /* read at +0x1A [V] */

    switch (s->s_type) {

    case I_ADDX:                        /* 0x000EE4 abcd sbcd addx subx  */
        ea1 = getea(&e1);
        expect(',');
        if (eatab[ea1] & EA_D) {
            r = getreg(0);              /* Dy,Dx */
        } else if (eatab[ea1] & EA_DEC) {
            op |= 8;                    /* -(Ay),-(Ax) */
            ea2 = getea(&e2);
            if (!(eatab[ea2] & EA_DEC))
                aerr();
            ea1 &= 7;
            r = ea2 & 7;
        } else {
            aerr();
            r = 0;
        }
        outw(op | (r << 9) | ea1);
        break;

    case I_ADD:                         /* 0x000F82 add sub              */
    case I_AND:                         /* 0x0011D4 and or               */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if (s->s_type == I_ADD && (op & 0xC0) == 0 &&
            ((eatab[ea1] & EA_A) || (eatab[ea2] & EA_A)))
            aerr();                     /* no byte operations on An      */
        if (eatab[ea2] & EA_D) {        /* <ea>,Dn                       */
            if (s->s_type == I_AND && !(eatab[ea1] & EA_DATA))
                aerr();
            emitsz(op | (ea2 << 9), &e1);
        } else {                        /* Dn,<ea>                       */
            if (!(eatab[ea1] & EA_D) || ea2 <= 0x0F || ea2 >= 0x3A)
                aerr();
            emit1(op | (ea1 << 9) | 0x100, &e2);
        }
        break;

    case I_ADDA:                        /* 0x001046 adda cmpa movea suba */
        ea1 = getea(&e1);
        expect(',');
        if (ea1 == 0x3D) {              /* "move usp,An" spelt as movea  */
            if ((op & 0xD000) == 0xD000)
                aerr();
            ea2 = getea(&e2);
            if (!(eatab[ea2] & EA_A))
                aerr();
            outw(0x4E68 | (ea2 & 7));
            break;
        }
        r = getreg(1);
        emitmv(op | ((r & 7) << 9), &e1);
        break;

    case I_ADDI:                        /* 0x0010DA addi cmpi subi       */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if (ea1 != 0x3C || !(eatab[ea2] & EA_DALT))
            aerr();
        emitimm(op, &e1, &e2);
        break;

    case I_ANDI:                        /* 0x00122E andi eori ori        */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if (ea1 != 0x3C || (!(eatab[ea2] & EA_DALT) && ea2 != 0x3F))
            aerr();                     /* ea2 == 0x3F is "...,sr"       */
        emitimm(op, &e1, &e2);
        break;

    case I_ADDQ:                        /* 0x001138 addq subq            */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if ((op & 0xC0) == 0 &&
            ((eatab[ea1] & EA_A) || (eatab[ea2] & EA_A)))
            aerr();
        if (ea1 != 0x3C || !(eatab[ea2] & EA_ALT) ||
            e1.e_val < 1 || e1.e_val > 8)
            aerr();
        emit1(op | ((((int)e1.e_val) & 7) << 9), &e2);
        break;

    case I_SHIFT:                       /* 0x00127E asl asr lsl ... roxr */
        ea1 = getea(&e1);
        if (peekis(',')) {              /* register form: count,Dn       */
            op |= getreg(0);
            if (eatab[ea1] & EA_D)
                outw(op | (ea1 << 9) | 0x20);   /* Dx,Dy - set the i/r bit */
            else if (ea1 == 0x3C) {
                if (e1.e_val < 1 || e1.e_val > 8)
                    aerr();
                outw(op | ((((int)e1.e_val) & 7) << 9));
            } else {
                aerr();
                outw(op);
            }
        } else {                        /* memory form: one word only    */
            if (ea1 <= 0x0F || ea1 >= 0x3A || (op & 0xC0) != 0x40)
                aerr();
            op = (op & 0xF900) | ((op & 0x18) << 6) | 0xC0;
            emit1(op, &e1);
        }
        break;

    case I_BCC:                         /* 0x001342 Bcc / Bcc.w          */
    case I_BCCS:                        /* the .s spelling               */
        expr(&e1, 0);
        if (e1.e_seg == SEG_EXT) {      /* an external branch target is
                                         * always a pc-relative word     */
            outw(op);
            putword(&e1, 1);
            break;
        }
        if (e1.e_seg != SEG_REL || e1.e_u.u_area != DOT.s_area)
            aerr();
        d = (int)(e1.e_val - DOT.s_value - 2);
        if (s->s_type == I_BCCS) {
            if (d < -128 || d > 127)
                aerr();                 /* NO relaxation: diagnose it    */
            outw(op | (d & 0xff));
        } else {
            if ((long)d != e1.e_val - DOT.s_value - 2)
                aerr();
            outw(op);
            outw(d);
        }
        break;

    case I_BIT:                         /* 0x0013FA bchg bclr bset btst  */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if (!(eatab[ea2] & EA_DALT))
            aerr();
        if (ea1 == 0x3C)
            emitdisp(op ^ 0x900, &e1, &e2);     /* static bit number     */
        else {
            if (!(eatab[ea1] & EA_D))
                aerr();
            emit1(op | (ea1 << 9), &e2);
        }
        break;

    case I_MULDIV:                      /* 0x001476 chk divs divu muls mulu */
        ea1 = getea(&e1);
        expect(',');
        op |= getreg(0) << 9;
        if (!(eatab[ea1] & EA_DATA))
            aerr();
        if (ea1 != 0x3C)
            emitsz(op, &e1);
        else
            emitdisp(op | 0x3C, &e1, (struct expr *)0);
        break;

    case I_ONEEA:                       /* 0x0014D4 clr neg not tst Scc  */
        ea1 = getea(&e1);
        if (!(eatab[ea1] & EA_DALT))
            aerr();
        emit1(op, &e1);
        break;

    case I_CMP:                         /* 0x001500 cmp                  */
        ea1 = getea(&e1);
        expect(',');
        op |= getreg(0) << 9;
        if ((op & 0xC0) == 0 && (eatab[ea1] & EA_A))
            aerr();
        emitsz(op, &e1);
        break;

    case I_CMPM:                        /* 0x001554 cmpm                 */
        ea1 = getea(&e1);
        expect(',');
        ea2 = getea(&e2);
        if (!(eatab[ea1] & EA_INC) || !(eatab[ea2] & EA_INC))
            aerr();
        outw(op | (ea1 & 7) | ((ea2 & 7) << 9));
        break;

    case I_DBCC:                        /* 0x0015BA DBcc                 */
        op |= getreg(0);
        expect(',');
        expr(&e2, 0);
        if (e2.e_seg != SEG_REL || e2.e_u.u_area != DOT.s_area)
            aerr();
        d = (int)(e2.e_val - DOT.s_value - 2);
        if ((long)d != e2.e_val - DOT.s_value - 2)
            aerr();
        outw(op);
        outw(d);
        break;

    case I_EOR:                         /* 0x001618 eor                  */
        op |= getreg(0) << 9;
        expect(',');
        ea2 = getea(&e2);
        if (!(eatab[ea2] & EA_DALT))
            aerr();
        emit1(op, &e2);
        break;

    case I_EXG:                         /* 0x001662 exg                  */
        r = getreg(2);
        expect(',');
        ea2 = getreg(2);
        /* eatab is reused here purely as an "is this a data register"
         * test, since eatab[0..7] has bit 0 set and eatab[8..15] does not */
        if (eatab[r] & EA_D) {
            op |= (r << 9) | ea2;
            op |= (eatab[ea2] & EA_D) ? 0x40 : 0x80;
        } else {
            op |= ((ea2 & 7) << 9) | r;
            op |= (eatab[ea2] & EA_D) ? 0x80 : 0x40;
        }
        outw(op);
        break;

    case I_EXT:                         /* 0x0016EC ext swap             */
        outw(op | getreg(0));
        break;

    case I_JMP:                         /* 0x0016FC jmp jsr pea          */
        ea1 = getea(&e1);
        if (!(eatab[ea1] & EA_CTL))
            aerr();
        emit1(op, &e1);
        break;

    case I_LEA:                         /* 0x00171E lea                  */
        ea1 = getea(&e1);
        expect(',');
        op |= (getreg(1) & 7) << 9;
        if (!(eatab[ea1] & EA_CTL))
            aerr();
        emit1(op, &e1);
        break;

    case I_LINK:                        /* 0x001752 link                 */
        op |= getreg(1) & 7;
        expect(',');
        ea2 = getea(&e2);
        if (ea2 != 0x3C)
            aerr();
        emitdisp(op, &e2, (struct expr *)0);
        break;

    case I_MOVE:                        /* 0x001796 move                 */
        ea1 = getea(&e1);
        expect(',');
        idxword2 = idxword;             /* park the source's index word  */
        ea2 = getea(&e2);
        if (eatab[ea2] & EA_DALT) {
            if (ea1 == 0x3F) {          /* move sr,<ea>                  */
                emit1(0x40C0, &e2);
                break;
            }
            if ((eatab[ea1] & EA_A) && op == 0x1000)
                aerr();                 /* move.b An,... does not exist  */
            emitmove(op, &e1, &e2);
        } else if (eatab[ea1] & EA_DATA) {
            if (ea2 == 0x3F)            /* move <ea>,sr                  */
                emit1(0x46C0, &e1);
            else if (ea2 == 0x3E)       /* move <ea>,ccr                 */
                emit1(0x44C0, &e1);
            else {
                aerr();
                emit1(op, &e1);
            }
        } else if ((eatab[ea1] & EA_A) && ea2 == 0x3D) {
            outw(0x4E60 | (ea1 & 7));   /* move An,usp                   */
        } else if (ea1 == 0x3D && (eatab[ea2] & EA_A)) {
            outw(0x4E68 | (ea2 & 7));   /* move usp,An                   */
        } else {
            aerr();
            outw(op);
        }
        break;

    case I_MOVEM:                       /* 0x001890 movem                */
        ea1 = getea(&e1);
        expect(',');
        if (ea1 != 0x3C) {              /* <ea>,{list} - memory to regs  */
            if (!(eatab[ea1] & (EA_CTL | EA_INC)))
                aerr();
            op |= 0x400;
            e2 = e1;                    /* the binary copies 11 bytes    */
            ea1 = getea(&e1);
        } else {                        /* {list},<ea> - regs to memory  */
            ea2 = getea(&e2);
            if (!(eatab[ea2] & (EA_CTL | EA_DEC)))
                aerr();
            if (eatab[ea2] & EA_DEC)
                revmask(&e1);           /* predecrement order            */
        }
        if (ea1 != 0x3C)
            aerr();
        emitdisp(op, &e1, &e2);
        break;

    case I_MOVEP:                       /* 0x001970 movep                */
        ea1 = getea(&e1);
        expect(',');
        if (eatab[ea1] & EA_D) {        /* Dn,d(An)                      */
            op |= (ea1 << 9) | 0x80;
            ea1 = getea(&e1);
        } else                          /* d(An),Dn                      */
            op |= getreg(0) << 9;
        if (ea1 <= 0x27 || ea1 >= 0x30)
            aerr();                     /* only d16(An) is legal         */
        emit1(op, &e1);
        break;

    case I_MOVEQ:                       /* 0x0019DE moveq                */
        ea1 = getea(&e1);
        expect(',');
        op |= getreg(0) << 9;
        if (ea1 != 0x3C || e1.e_val < -128 || e1.e_val > 127)
            aerr();
        outw(op | (((int)e1.e_val) & 0xff));
        break;

    case I_NONE:                        /* 0x000F76 nop rts rte ...      */
        outw(op);
        break;

    case I_STOP:                        /* 0x001A38 stop                 */
        ea1 = getea(&e1);
        if (ea1 != 0x3C)
            aerr();
        emitdisp(op, &e1, (struct expr *)0);
        break;

    case I_TRAP:                        /* 0x001A58 trap                 */
        ea1 = getea(&e1);
        if (ea1 != 0x3C || e1.e_val > 15)
            aerr();
        outw(op | (((int)e1.e_val) & 0xf));
        break;

    case I_UNLK:                        /* 0x001A8A unlk                 */
        outw(op | (getreg(1) & 7));
        break;

    case T_EVEN:                        /* 0x000E42 .even                */
        if (DOT.s_value & 1) {
            if (inbss)
                DOT.s_value++;
            else
                outb(0);
        }
        liststate = 2;
        break;

    case T_ODD:                         /* 0x000E6E .odd                 */
        if (!(DOT.s_value & 1)) {
            if (inbss)
                DOT.s_value++;
            else
                outb(0);
        }
        liststate = 2;
        break;

    case T_LONG:                        /* 0x000E8C .long                */
        do {
            r = getch();
            if (r != '$')               /* a leading '$' is skipped [V]  */
                ungetch(r);
            expr(&e1, 0);
            putlong(&e1, 0);
            r = getch();
        } while (r == ',');
        ungetch(r);
        liststate = 4;
        break;

    default:                            /* 0x001AA0                      */
        error('o');
        break;
    }
}

/* ------------------------------------------------------------------
 * statement() - 0x0025B4.  One source line.  Returns nothing useful; it
 * sets liststate, which selects the listing format for the line:
 *      0 nothing to list        1 no address, source only
 *      2 address, no data       3 byte-wise hex        4 word-wise hex
 * ------------------------------------------------------------------ */

/* 0x002AC8 [V].  Legality of "." = expr. */
int dotok(struct expr *v)
{
    if (v->e_seg != SEG_REL || v->e_u.u_area != DOT.s_area) {
        rerr();
        return 0;
    }
    if (v->e_val < DOT.s_value) {       /* "." may only move forward */
        aerr();
        return 0;
    }
    return 1;
}

/* 0x002B12 [V] */
void skipbytes(long n)
{
    while (n-- > 0)
        outb(0);
}

/* 0x002B5A [V].  Pass 2's check that a definition lands where pass 1 said. */
void ckphase(struct area *a, long v)
{
    if (DOT.s_area != a || DOT.s_value != v)
        error('p');
}

/* 0x0025B4 [S] - structure and every branch target verified; the long
 * arms are paraphrased rather than transliterated. */
int statement()
{
    struct expr v;
    struct lref *p;
    struct llab *ll;
    struct sym *s;
    char buf[16];
    char *t;
    long n;
    int c;

    lineaddr = DOT.s_value;
    liststate = 1;

    for (;;) {
        c = getch();
        if (c == ';')
            continue;
        if (c == 0 || c == '/')         /* end of line, or a comment */
            return 0;

        /* ---- a numeric local label, "1:" ------------------------- */
        if (ctype[c] == C_DIGIT) {
            if (getc1() != ':')
                qerr();
            ll = &locals[c - '0'];
            if (pass == 0) {
                p = (struct lref *)alloc(sizeof(struct lref));
                p->l_next = 0;
                p->l_area = DOT.s_area;
                p->l_val  = DOT.s_value;
                if (ll->l_head == 0)
                    ll->l_head = p;
                else
                    ll->l_tail->l_next = p;
                ll->l_tail = p;
            } else {
                p = ll->l_fwd;
                if (pass == 1) {
                    phasedelta = p->l_val - DOT.s_value;
                    p->l_area = DOT.s_area;
                    p->l_val  = DOT.s_value;
                } else
                    ckphase(p->l_area, p->l_val);
            }
            ll->l_back = p;
            ll->l_fwd  = p->l_next;
            continue;
        }

        if (ctype[c] != C_ALPHA)
            qerr();
        getname(buf, c);
        c = getch();

        /* ---- "name:" -------------------------------------------- */
        if (c == ':') {
            s = lookup(buf, 1);
            if (s == &DOT)
                error('.');
            if (pass == 0 && s->s_seg != 0 && !(s->s_flags & SF_EQUATED))
                s->s_flags |= SF_REDEF;
            if (pass != 2) {
                phasedelta = s->s_value - DOT.s_value;
                s->s_type  = T_DOT;
                s->s_seg   = SEG_REL;
                s->s_area  = DOT.s_area;
                s->s_value = DOT.s_value;
            } else {
                if (s->s_flags & SF_REDEF)
                    error('m');
                ckphase(s->s_area, s->s_value);
            }
            liststate = 2;
            continue;
        }

        /* ---- "name = expr", and the special case ". = expr" ------ */
        if (c == '=') {
            expr(&v, 0);
            s = lookup(buf, 1);
            if (s == &DOT) {
                if (dotok(&v)) {
                    if (!inbss)
                        skipbytes(v.e_val - DOT.s_value);
                    else
                        DOT.s_value = v.e_val;
                }
            } else {
                if (s->s_seg != 0 && !(s->s_flags & SF_EQUATED))
                    error('m');
                s->s_type = T_DOT;
                s->s_seg  = v.e_seg;
                if (v.e_seg == SEG_WORD)
                    *(short *)&s->s_area = v.e_u.u_word;
                else if (v.e_seg == SEG_REL || v.e_seg == SEG_EXT ||
                         v.e_seg == SEG_5)
                    s->s_area = v.e_u.u_area;
                s->s_value = v.e_val;
                s->s_flags |= SF_EQUATED;
            }
            lineaddr = v.e_val;
            liststate = 2;
            continue;
        }

        /* ---- an opcode or a directive ---------------------------- */
        ungetch(c);
        liststate = 4;
        if ((s = lookup(buf, 0)) == 0) {
            error('o');
            return 0;
        }

        switch (s->s_type) {

        case T_SECTION:                 /* 0x002AA0 .shri, .prvd, ...    */
            setarea((struct area *)s->s_value);
            continue;

        case T_BYTE:                    /* 0x0028D8 .byte and .word      */
        case T_WORD:
            do {
                expr(&v, 0);
                if (s->s_type == T_BYTE)
                    putbyte(&v, 0);
                else
                    putword(&v, 0);
                c = getch();
            } while (c == ',');
            ungetch(c);
            liststate = (s->s_type == T_BYTE) ? 3 : 4;
            continue;

        case T_ASCII:                   /* 0x002936 .ascii               */
            c = getch();
            if (c == 0)
                qerr();
            for (;;) {
                n = escchar(c);
                if (n < 0)
                    break;
                outb((int)n);
            }
            liststate = 3;
            continue;

        case T_BLK:                     /* 0x002964 .blkb .blkw .blkl    */
            n = absexpr() * s->s_value; /* the binary calls lmul(v,&sv)  */
            if (!inbss)
                skipbytes(n);
            else
                DOT.s_value += n;
            liststate = 2;
            continue;

        case T_GLOBL:                   /* 0x0029F4 .globl               */
            do {
                getname(buf, -1);
                lookup(buf, 1)->s_flags |= SF_GLOBAL;
                c = getch();
            } while (c == ',');
            ungetch(c);
            liststate = 1;
            continue;

        case T_COMM:                    /* 0x002A38 .comm name,size      */
            getname(buf, -1);
            if (getch() != ',')
                qerr();
            n = (absexpr() + 1) & ~1L;
            s = lookup(buf, 1);
            if (s->s_type)
                continue;               /* already defined: ignore       */
            s->s_flags |= SF_GLOBAL;
            if (n > s->s_value)
                s->s_value = n;
            continue;

        case T_TITLE:                   /* 0x0029A2 .title <rest of line>*/
            t = title;
            while ((c = getc1()) != 0) {
                if (t < &title[63])
                    *t++ = c;
            }
            *t = '\0';
            ungetch(c);
            /* fall through */
        case T_PAGE:                    /* 0x0029E2 .page                */
            pageline = 60;              /* force a header on the next line */
            liststate = 0;
            continue;

        default:                        /* everything 0x33..0x53         */
            opcode(s);
            continue;
        }
    }
}

/* ------------------------------------------------------------------
 * Areas and segments.
 * ------------------------------------------------------------------ */

/* 0x0020F8 [V] */
struct area *newarea(char *name, int seg)
{
    struct area *a, *last, *p;
    struct sym *s;
    char buf[16];
    char *q;
    int c;

    a = (struct area *)alloc(18);
    a->a_seg   = seg;
    a->a_next  = 0;
    a->a_delta = 0;
    a->a_len   = 0;
    a->a_base  = 0;

    last = 0;
    for (p = arealist[seg]; p; p = p->a_next)
        last = p;
    if (last)
        last->a_next = a;
    else
        arealist[seg] = a;

    q = buf;
    while ((c = *name++) != 0)
        if (q < &buf[16])
            *q++ = c;
    while (q < &buf[16])
        *q++ = '\0';

    s = lookup(buf, 1);
    s->s_type  = T_SECTION;
    s->s_flags = 0;
    s->s_value = (long)a;
    return a;
}

/*
 * 0x002054 [V].  Eight areas over seven segment numbers - .strn shares
 * segment 4 with .prvd.  nsegs is set to 9 because the header's length
 * array has nine slots, two of which are reused for the symbol-table and
 * relocation sizes.
 */
void initsegs()
{
    textarea = newarea(".shri", 0);     /* shared instruction  = text  */
                newarea(".prvi", 1);    /* private instruction         */
                newarea(".bssi", 2);    /* bss instruction             */
                newarea(".shrd", 3);    /* shared data                 */
                newarea(".prvd", 4);    /* private data                */
                newarea(".bssd", 5);    /* bss data                    */
                newarea(".strn", 4);    /* strings - segment 4 as well */
                newarea(".symt", 6);    /* symbol / debug              */
    nsegs = 9;
}

/* 0x002D26 [V].  Segments 2 and 5 are the bss segments. */
void setbss()
{
    inbss = (DOT.s_area->a_seg == 2 || DOT.s_area->a_seg == 5);
}

/* 0x002B86 [V].  Switch to another area, saving the old one's counter. */
void setarea(struct area *a)
{
    struct area *cur;

    cur = DOT.s_area;
    if (cur) {
        cur->a_delta = phasedelta;
        cur->a_len   = DOT.s_value - cur->a_base;
    }
    if (a) {
        DOT.s_area  = a;
        DOT.s_value = a->a_len + a->a_base;
        phasedelta  = a->a_delta;
    }
    setbss();
    if (pass == 2)
        flushbuf(1000, 1000);           /* force the buffers out */
}

/* 0x002BFC [V].  Start of every pass. */
void clearareas()
{
    struct area *a;
    int i;

    for (i = 0; i < nsegs; i++)
        for (a = arealist[i]; a; a = a->a_next) {
            a->a_delta = 0;
            a->a_len   = 0;
        }
}

/*
 * 0x002C3E [V].  Run once, between pass 1 and pass 2: give every area a
 * base in one flat address space, in segment order, each area rounded up
 * to an even length; then fold those bases into every local label and
 * every relocatable symbol.  After this, a symbol's value is its final
 * address and the relocation records can be emitted.
 */
void layout()
{
    struct area *a;
    struct lref *p;
    struct sym *s;
    long addr;
    int i;

    addr = 0;
    for (i = 0; i < nsegs; i++)
        for (a = arealist[i]; a; a = a->a_next) {
            a->a_base = addr;
            addr += (a->a_len + 1) & ~1L;
        }
    for (i = 0; i < 10; i++)
        for (p = locals[i].l_head; p; p = p->l_next)
            if (p->l_area)
                p->l_val += p->l_area->a_base;
    for (i = 0; i < 64; i++)
        for (s = hashtab[i]; s; s = s->s_next)
            if (s->s_type == T_DOT && s->s_seg == SEG_REL && s->s_area)
                s->s_value += s->s_area->a_base;
}

/* ------------------------------------------------------------------
 * Output.  Two 128-byte buffers, one for the code image and one for the
 * relocation stream, flushed by flushbuf() with an explicit seek because
 * the two live in different parts of the file.
 * ------------------------------------------------------------------ */

/* 0x002D5A [V].  One raw byte. */
void outb(int b)
{
    if (pass == 2) {
        if (inbss)
            error('s');
        else {
            if (listp < &listbuf[128])
                *listp++ = b;
            flushbuf(1, 0);
            *codep++ = b;
        }
    }
    DOT.s_value++;
}

/* 0x002DC6 [V].  One raw word, big-endian. */
void outw(int w)
{
    if (pass == 2) {
        if (inbss)
            error('s');
        else {
            if (listp < &listbuf[128]) *listp++ = w >> 8;
            if (listp < &listbuf[128]) *listp++ = w;
            flushbuf(2, 0);
            *codep++ = w >> 8;
            *codep++ = w;
        }
    }
    DOT.s_value += 2;
}

/* 0x002E7A [V].  One raw long, big-endian. */
void outl(long l)
{
    if (pass == 2) {
        if (inbss)
            error('s');
        else {
            if (listp < &listbuf[128]) *listp++ = l >> 24;
            if (listp < &listbuf[128]) *listp++ = l >> 16;
            if (listp < &listbuf[128]) *listp++ = l >> 8;
            if (listp < &listbuf[128]) *listp++ = l;
            flushbuf(4, 0);
            *codep++ = l >> 24;
            *codep++ = l >> 16;
            *codep++ = l >> 8;
            *codep++ = l;
        }
    }
    DOT.s_value += 4;
}

/*
 * putbyte / putword / putlong - 0x002FD2 / 0x00316C / 0x00335C.
 *
 * These three are the same 100-line function three times over, once per
 * width, and they are where relocation happens.  All three are now spelt
 * out, [V], read instruction by instruction.  They differ in exactly five
 * places:
 *
 *              putbyte     putword     putlong
 *   size       1           2           4
 *   pc bias    DOT + 1     DOT + 0     DOT + 2      <-- see the note
 *   size bits  0x00        0x20        0x40
 *   abs+pcrel  0x19        0x39        0x59
 *   emitter    0x002D5A    0x002DC6    0x002E7A     (outb / outw / outl)
 *
 *   >> CORRECTION.  An earlier version of this comment gave the biases as
 *   >> "1, 2 and 2 respectively", and putword's body below subtracted
 *   >> DOT.s_value + 2.  Both were wrong: putword subtracts DOT.s_value
 *   >> with NO addend (0x0031D2 is a bare `sub.l $66e2.l, d7`, where
 *   >> putbyte has `move.l $66e2,d0 / addq.l #$1,d0 / sub.l d0,d7` and
 *   >> putlong the same with addq.l #$2).  The biases are 1, 0, 2.
 *   >> That is consistent with the 68000: a pc-relative displacement is
 *   >> measured from the extension word, which is where DOT already points
 *   >> when putword runs.
 */
void putword(struct expr *e, int pcrel)
{
    int seg, type;
    long v;

    if (pass != 2) {
        DOT.s_value += 2;
        return;
    }
    if (inbss) {
        error('s');
        DOT.s_value += 2;
        return;
    }
    seg = e->e_seg;
    if (seg == SEG_REG || seg == SEG_WORD)      /* both behave as absolute */
        seg = SEG_ABS;
    if (seg == SEG_5)
        seg = SEG_EXT;

    v = e->e_val;
    if (pcrel) {
        v -= DOT.s_value;                       /* CORRECTED: bias 0, not 2 */
        if (seg != SEG_EXT) {
            outw((int)v);                       /* resolved here and now   */
            return;
        }
    }
    if (listp < &listbuf[128]) *listp++ = v >> 8;
    if (listp < &listbuf[128]) *listp++ = v;

    if (seg == SEG_ABS) {
        flushbuf(2, pcrel ? 5 : 0);
        *codep++ = v >> 8;
        *codep++ = v;
        if (pcrel)
            putreloc(0x39, DOT.s_value);        /* 0x20 | 0x19 */
    } else {
        flushbuf(2, (seg == SEG_EXT) ? 7 : 5);
        *codep++ = v >> 8;
        *codep++ = v;
        type = 0x20;                            /* 0x00 byte, 0x40 long */
        if (pcrel)
            type |= 0x10;
        if (seg == SEG_EXT)
            type |= 7;
        else
            type |= e->e_u.u_area->a_seg;
        putreloc(type, DOT.s_value);
        if (seg == SEG_EXT) {                   /* symbol index, LE */
            *relp++ = e->e_u.u_sym->s_index;
            *relp++ = e->e_u.u_sym->s_index >> 8;
        }
    }
    DOT.s_value += 2;
}

/* putbyte - 0x002FD2, 410 bytes, 2 callers (0x001DC6, 0x0028F4)     [V] */
void putbyte(struct expr *e, int pcrel)
{
    int seg, type;
    long v;

    if (pass != 2) {
        DOT.s_value += 1;
        return;
    }
    if (inbss) {
        error('s');
        DOT.s_value += 1;
        return;
    }
    seg = e->e_seg;
    if (seg == SEG_REG || seg == SEG_WORD)
        seg = SEG_ABS;
    if (seg == SEG_5)
        seg = SEG_EXT;

    v = e->e_val;
    if (pcrel) {
        v -= DOT.s_value + 1;                   /* 0x00303E: addq.l #1    */
        if (seg != SEG_EXT) {
            outb((int)v);                       /* 0x002D5A               */
            return;
        }
    }
    if (listp < &listbuf[128]) *listp++ = v;

    if (seg == SEG_ABS) {
        flushbuf(1, pcrel ? 5 : 0);
        *codep++ = v;
        if (pcrel)
            putreloc(0x19, DOT.s_value);        /* 0x00 | 0x19            */
    } else {
        flushbuf(1, (seg == SEG_EXT) ? 7 : 5);
        *codep++ = v;
        type = 0x00;                            /* byte: no size bits     */
        if (pcrel)
            type |= 0x10;
        if (seg == SEG_EXT)
            type |= 7;
        else
            type |= e->e_u.u_area->a_seg;
        putreloc(type, DOT.s_value);
        if (seg == SEG_EXT) {
            *relp++ = e->e_u.u_sym->s_index;
            *relp++ = e->e_u.u_sym->s_index >> 8;
        }
    }
    DOT.s_value += 1;                           /* 0x00315C: addq.l #1    */
}

/* putlong - 0x00335C, 722 bytes, 6 callers                          [V] */
void putlong(struct expr *e, int pcrel)
{
    int seg, type;
    long v;

    if (pass != 2) {
        DOT.s_value += 4;
        return;
    }
    if (inbss) {
        error('s');
        DOT.s_value += 4;
        return;
    }
    seg = e->e_seg;
    if (seg == SEG_REG || seg == SEG_WORD)
        seg = SEG_ABS;
    if (seg == SEG_5)
        seg = SEG_EXT;

    v = e->e_val;
    if (pcrel) {
        v -= DOT.s_value + 2;                   /* 0x0033C8: addq.l #2    */
        if (seg != SEG_EXT) {
            outl(v);                            /* 0x002E7A, takes a long */
            return;
        }
    }
    if (listp < &listbuf[128]) *listp++ = v >> 24;
    if (listp < &listbuf[128]) *listp++ = v >> 16;
    if (listp < &listbuf[128]) *listp++ = v >> 8;
    if (listp < &listbuf[128]) *listp++ = v;

    if (seg == SEG_ABS) {
        flushbuf(4, pcrel ? 5 : 0);
        *codep++ = v >> 24;
        *codep++ = v >> 16;
        *codep++ = v >> 8;
        *codep++ = v;
        if (pcrel)
            putreloc(0x59, DOT.s_value);        /* 0x40 | 0x19            */
    } else {
        flushbuf(4, (seg == SEG_EXT) ? 7 : 5);
        *codep++ = v >> 24;
        *codep++ = v >> 16;
        *codep++ = v >> 8;
        *codep++ = v;
        type = 0x40;                            /* 0x0035AE: moveq #$40   */
        if (pcrel)
            type |= 0x10;
        if (seg == SEG_EXT)
            type |= 7;
        else
            type |= e->e_u.u_area->a_seg;
        putreloc(type, DOT.s_value);
        if (seg == SEG_EXT) {
            *relp++ = e->e_u.u_sym->s_index;
            *relp++ = e->e_u.u_sym->s_index >> 8;
        }
    }
    DOT.s_value += 4;
}

/*
 * 0x00375C [V].  A relocation record: one type BYTE, then the address in
 * the 16-bit-machine long order BB AA DD CC.  For an external reference
 * the caller appends a little-endian symbol index, making 7 bytes.
 * cc2 (CC2 0x003D3C / 0x0040C6 / 0x00405C) writes exactly the same shape.
 */
void putreloc(int type, long addr)
{
    *relp++ = type;
    *relp++ = addr >> 16;
    *relp++ = addr >> 24;
    *relp++ = addr;
    *relp++ = addr >> 8;
}

/*
 * 0x00362E [V].  Make room for `nc' code bytes and `nr' relocation bytes,
 * flushing both buffers if there is not enough.  Called with (1000,1000)
 * to force a flush.
 *
 * The seek arithmetic is the whole of how a flat address becomes a file
 * offset: header, plus the address, minus the two bss segments' lengths
 * once the address is past them.
 */
void flushbuf(int nc, int nr)
{
    long pos;
    int n, seg;

    if (codep + nc <= &codebuf[128] && relp + nr <= &relbuf[128])
        goto note;                      /* not a return - see below [V] */
    if ((n = codep - codebuf) != 0) {
        pos = bufbase + 0x30;
        seg = bufarea->a_seg;
        if (seg > 2)
            pos -= hdr.h_seglen[2];     /* .bssi occupies no file space */
        if (seg > 5)
            pos -= hdr.h_seglen[5];     /* nor .bssd                    */
        fseek(objfp, pos, 0);
        wrobj(codebuf, 1, n);
        if ((n = relp - relbuf) != 0) {
            fseek(objfp, relpos, 0);
            wrobj(relbuf, 1, n);
            relpos += n;
            relp = relbuf;
        }
        codep = codebuf;
    }
note:
    if (codep == codebuf) {             /* remember where the next byte
                                         * in the buffer will live       */
        bufbase = DOT.s_value;
        bufarea = DOT.s_area;
    }
}

/* 0x003AC6 [V] */
void wrobj(char *p, int size, int count)
{
    if (fwrite(p, size, count, objfp) != count) {
        fprintf(stderr, "%s: I/O error.\n", ofile);
        exit(1);
    }
}

/* ------------------------------------------------------------------
 * The object file.
 * ------------------------------------------------------------------ */

/*
 * 0x0037EA [V].  Run once, at the start of pass 2, after layout().
 * Fills the header's length array, seeks past the segment images, and
 * writes the 22-byte symbol records.
 */
void symout()
{
    struct sym *s;
    struct area *a;
    struct { char r_name[16]; short r_type; long r_value; } rec;
    long off, len, symbytes;
    int i, b, type, index;

    hdr.h_magic = 0x0107;
    hdr.h_flag  = 0x0010;
    hdr.h_mach  = 0x000A;
    hdr.h_hlen  = 0x0030;
    hdr.h_entry = 0;

    off = 0x30;
    for (i = 0; i < nsegs; i++) {
        len = 0;
        for (a = arealist[i]; a; a = a->a_next)
            len += (a->a_len + 1) & ~1L;
        hdr.h_seglen[i] = len;
        if (i != 2 && i != 5)           /* the bss segments are not in
                                         * the file at all              */
            off += len;
    }
    fseek(objfp, off, 0);

    symbytes = 0;
    index = 0;
    for (b = 0; b < 64; b++)
        for (s = hashtab[b]; s; s = s->s_next) {
            if (!(s->s_flags & SF_ALLOC))
                continue;               /* the 341 static entries never
                                         * reach the object file        */
            if (xflag && !(s->s_flags & SF_GLOBAL) && s->s_name[0] == 'L')
                continue;               /* -x strips compiler labels    */
            s->s_index = index++;
            copy16(rec.r_name, s->s_name);
            if (s->s_type == T_UNDEF)
                type = 0x0A;            /* undefined external          */
            else if (s->s_seg != SEG_REL)
                type = 0x09;            /* absolute                    */
            else
                type = s->s_area->a_seg;
            if (s->s_flags & SF_GLOBAL)
                type |= 0x10;
            rec.r_type  = swab(type);
            rec.r_value = swabl(s->s_value);
            wrobj((char *)&rec, 22, 1);
            symbytes += 22;
        }
    hdr.h_seglen[7] = symbytes;         /* slot 7 doubles as symtab size */
    relpos = symbytes + off;
    relbase = relpos;
}

/*
 * 0x0039B2 [V].  Byte-swap the header and write it at offset 0.  Slot 8
 * of the length array doubles as the relocation size.
 */
void finish()
{
    int i;

    hdr.h_seglen[8] = relpos - relbase;
    hdr.h_magic = swab(hdr.h_magic);
    hdr.h_flag  = swab(hdr.h_flag);
    hdr.h_mach  = swab(hdr.h_mach);
    hdr.h_hlen  = swab(hdr.h_hlen);
    hdr.h_entry = swabl(hdr.h_entry);
    for (i = 0; i < 9; i++)
        hdr.h_seglen[i] = swabl(hdr.h_seglen[i]);
    fseek(objfp, 0L, 0);
    wrobj((char *)&hdr, 0x30, 1);
    fseek(objfp, 0L, 2);
    fclose(objfp);
}

/* ------------------------------------------------------------------
 * Diagnostics and the listing.
 * ------------------------------------------------------------------ */

/* 0x003C5C [V].  Remember one error letter for this line, once. */
void noteerr(int c)
{
    char *p;

    for (p = errset; p < errp; p++)
        if (*p == c)
            return;
    if (errp < &errset[10])
        *errp++ = c;
}

/*
 * 0x003B18 [V].  Errors are only counted and reported in pass 2 - the
 * earlier passes see the same text and would report everything twice.
 * A syntax error ('q') abandons the line by longjmp.
 */
void error(int c)
{
    if (pass == 2) {
        errcount++;
        if (lflag)
            noteerr(c);
        else {
            printf("%04d %c", lineno, c);
            if (curfile)
                printf(" %s", curfile);
            putc('\n', stdout);
        }
    }
    if (c == 'q')
        longjmp(errjmp, 1);
}

/* 0x003BA6 [V].  Same, with the offending 16-byte name. */
void undefsym(char *name)
{
    if (pass == 2) {
        errcount++;
        if (lflag)
            noteerr('u');
        else {
            printf("%04d u %.*s", lineno, 16, name);
            if (curfile)
                printf(" %s", curfile);
            putc('\n', stdout);
        }
    }
}

void rerr(void) { error('r'); }             /* 0x003C20 illegal relocation  */
void aerr(void) { error('a'); }             /* 0x003C34 bad operand         */
void qerr(void) { error('q'); }             /* 0x003C48 syntax - longjmps   */

/* 0x000D94 [V] */
void newpage()
{
    if (pageline++ < 60)
        return;
    if (pageno)
        putc('\f', stdout);
    pageno++;
    printf("Coherent assembler (%s), page %d", "Motorola MC68000", pageno);
    printf("%s", title);
    pageline = 4;
}

/* 0x000D02 [V].  Up to eight bytes of the line's code image. */
void puthex(char *p, int n, int pad)
{
    int i, v;

    if (n > 8)
        n = 8;
    for (i = 0; i < n; ) {
        v = *p++ & 0xff;
        if (liststate == 3) {
            printf(" %02x", v);
            i++;
        } else {
            v = (v << 8) | (*p++ & 0xff);
            printf("  %04x", v);
            i += 2;
        }
    }
    if (pad)
        while (i++ < 8)
            printf("   ");
}

/* 0x000BBA [V] */
void listline()
{
    char *p;
    int n;

    if (!lflag || liststate == 0)
        return;
    newpage();
    while (errp < &errset[10])
        *errp++ = ' ';
    printf("%.10s", errset);
    if (liststate == 1) {
        printf("%31s %5d %s\n", "", lineno, linebuf);
        return;
    }
    printf("   %04X", (int)lineaddr);
    if (liststate == 2) {
        printf("%24s %5d %s\n", "", lineno, linebuf);
        return;
    }
    p = listbuf;
    n = listp - listbuf;
    puthex(p, n, 1);
    printf(" %5d %s\n", lineno, linebuf);
    while ((n -= 8) > 0) {
        p += 8;
        newpage();
        printf("%17s", "");
        puthex(p, n, 0);
        putc('\n', stdout);
    }
}

/* 0x002B32 [V] */
void usage()
{
    fprintf(stderr, "Usage: as [-glx] [-o file] file [file ...]\n");
    exit(1);
}

/* ------------------------------------------------------------------
 * main - 0x0021E8 [V]
 * ------------------------------------------------------------------ */

int main(int argc, char **argv)
{
    char *p, *fname;
    int nfiles, i, c, argi;

    nfiles = argc - 1;
    for (i = 1; i < argc; i++) {
        p = argv[i];
        if (*p != '-')
            continue;
        argv[i] = 0;
        nfiles--;
        p++;
        while ((c = *p++) != 0) {
            switch (c) {                /* DATA 0x006360 */
            case 'g':  gflag++; break;
            case 'l':  lflag++; break;
            case 'x':  xflag++; break;
            case 'o':
                if (++i >= argc)
                    usage();
                ofile = argv[i];
                argv[i] = 0;
                nfiles--;
                break;
            default:
                usage();
            }
        }
    }
    if (nfiles == 0)
        usage();

    if ((objfp = fopen(ofile, "wrb")) == 0) {
        fprintf(stderr, "%s: cannot create.\n", ofile);
        exit(1);
    }
    initsym();
    initsegs();

    for (pass = 0; pass < 3; pass++) {
        if (pass == 1 && gflag)
            markglobals();              /* -g: undefined becomes external */
        if (pass == 2) {
            layout();                   /* assign area bases, fold them in */
            symout();                   /* write the object symbol table   */
        }
        argi = 1;
        pageno = 0;
        pageline = 60;
        if (infp) {                     /* re-read the same file          */
            fseek(infp, 0L, 0);
            lineno = 0;
        }
        clearareas();
        phasedelta = 0;
        DOT.s_type  = T_DOT;
        DOT.s_seg   = SEG_REL;
        DOT.s_value = textarea->a_len;
        DOT.s_area  = textarea;
        setbss();
        if (pass) {
            for (i = 0; i < 10; i++) {
                locals[i].l_back = 0;
                locals[i].l_fwd  = locals[i].l_head;
            }
        }
        for (;;) {
            if (infp == 0) {            /* open the next input file      */
                fname = 0;
                while (argi < argc && (fname = argv[argi++]) == 0)
                    ;
                if (fname == 0)
                    break;
                if ((infp = fopen(fname, "r")) == 0) {
                    fprintf(stderr, "%s: cannot open.\n", fname);
                    exit(1);
                }
                if (nfiles != 1)
                    curfile = fname;    /* name the file in diagnostics  */
                lineno = 0;
                pageline = 60;
            }
            if (!getline_()) {          /* end of this file              */
                if (nfiles == 1)
                    break;
                fclose(infp);
                infp = 0;
                continue;
            }
            lineno++;
            listp = listbuf;
            errp  = errset;
            inp   = linebuf;
            if (setjmp(errjmp) == 0)
                statement();
            if (pass == 2)
                listline();
        }
        setarea((struct area *)0);      /* close out the current area    */
    }

    finish();
    if (errcount) {
        if (lflag) {
            printf("%d error", errcount);
            if (errcount != 1)
                putc('s', stdout);
            printf(" detected.\n");
        }
        exit(1);
    }
    exit(0);
    return 0;
}

/* ------------------------------------------------------------------
 * The bundled library, 0x003DD8-0x006273 (9372 bytes).  Landmarks, all
 * [I] - identified from call sites and strings, bodies not transcribed:
 *
 *   0x003DD8  malloc arena growth (calls sbrk at 0x005376)
 *   0x003E7E  malloc/free block splitter   ("Out of space." is as's)
 *   0x003F7A  malloc(short)                0x003F92  free
 *             ("Bad pointer in free." at DATA 0x0096F4)
 *   0x003FF8  setjmp   - saves a6, a7 and the return address, 12 bytes
 *   0x004006  longjmp
 *   0x004016  printf   (to stdout, DATA 0x00977A)
 *   0x004030  fprintf  (stderr is DATA 0x009794)
 *   0x004084  _doprnt, 876 bytes, conversion table at DATA 0x0063B6.
 *             Note "%D" is Mark Williams' long conversion, not gcc's.
 *   0x0044D0  getc                        0x004516  putc
 *   0x00456C  fopen                       0x0045C0  fwrite
 *   0x00465A  fseek                       0x0046C8  the seek flushbuf uses
 *   0x004B66  fclose                      0x004F68  exit
 *   0x004FBE  panic wrapper on GEMDOS 0x4C
 *   0x004FD6  swabl - swap / ror.w #8 / swap / rol.w #8.  Identical
 *             instruction for instruction to cc2's 0x005C2E.
 *   0x004FE4  swab  - ror.w #8
 *   0x0058B4  GEMDOS trap trampoline      0x0058D4  lmul(long, long *)
 *   0x005376 onward: sbrk, GEMDOS file primitives, ctime/localtime
 *
 *  The FILE layout was not modelled; it does not affect the object format.
 * ------------------------------------------------------------------ */

/* ------------------------------------------------------------------
 * ## What is not reconstructed
 *
 * TEXT below the libc boundary, by address:
 *
 *   0x000000-0x00010F  272  crt0.  Reads the GEMDOS basepage at 4(a7),
 *                           scans the environment for "ARGV=", builds
 *                           argv in place, Mshrink (GEMDOS 0x4A), then
 *                           calls main at 0x0021E8 and exit at 0x004F68.
 *                           If there was no ARGV it re-opens fds 2 and 0.
 *                           [S] - read, not transcribed: it is boilerplate
 *                           shared with every other pass of this compiler.
 *   0x000B80-0x000BB9   58  eol().  A complete function nothing calls;
 *                           transcribed above with the evidence. [V]
 *
 * Everything below 0x003DD8 now has a real body above: all 65 functions,
 * plus crt0 which is not a C function at all.
 *
 *   >> putbyte (0x002FD2, 410 bytes) and putlong (0x00335C, 722 bytes)
 *   >> used to be listed here as deliberate stubs.  They are transcribed
 *   >> now.  Writing them out turned up an error in putword, the one
 *   >> member of the family that HAD been spelt out: its pc-relative bias
 *   >> is 0, not 2.  See the CORRECTION in the putbyte/putword/putlong
 *   >> header.  Stubbing two of three siblings hid a bug in the third,
 *   >> because there was nothing to compare it against.
 *
 * DATA and BSS not accounted for: see as-tables.md's own
 * "What is not decoded" table.  In summary:
 *      DATA 0x0063B6  90    _doprnt's conversion dispatch (libc)
 *      DATA 0x006420  24    six libc stdio helper addresses
 *      DATA 0x0096BE  ~1000 libc strings, timezone and ctime data
 *      BSS  0x009DBE  191   libc
 *      BSS  0x00994E  4     `phasedelta': written at four sites, saved
 *                           into and restored from area->a_delta, and
 *                           never read for any decision.  Verified by
 *                           listing every reference to 0x00994E in TEXT.
 *
 * Two things deliberately left as observations rather than conclusions:
 *
 *  - SEG_WORD (1) and SEG_5 (5).  Their producer is the '|' operator in
 *    expr(); they round-trip through a symbol definition and back out
 *    through term(); and every output path folds them to SEG_ABS and
 *    SEG_EXT before looking at them.  So the feature is inert in this
 *    build.  What it was for is [I].
 *  - s_flags bit 0x08.  It appears on exactly one entry, the last, and
 *    the only code that reads it is initsym()'s loop terminator.  Whether
 *    the original source spelled it as a sentinel or as something with a
 *    name is unknown.
 * ------------------------------------------------------------------ */
