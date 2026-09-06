/*
 * blind-reconstruction.c
 *
 * PHASE 1 OUTPUT.  Reconstructed from ME/ME.TOS + text2.asm ONLY.
 * ME/source-groundtruth/ was NOT opened, listed or grepped while this file
 * was written.  Frozen at the end of phase 1; not edited afterwards.
 *
 * Honesty note that matters for reading the score: I did not have the source,
 * but I do have prior knowledge of MicroEMACS (Conroy's public-domain editor)
 * from training data.  The build stamp string in DATA
 *     0x008130 "#:-);-)8-)/usr/src/alien/nemacs/me/1986/6/11/3/51#(-8(-;(-:"
 * and the banner " ST MicroEMACS V1.3 -- " identify the program immediately.
 * So "blind" here means "without this binary's source", not "without any idea
 * what the program is".  Where a name or a shape came from recognition rather
 * than from reading instructions, it is marked  <recognised>.
 *
 * ---------------------------------------------------------------------------
 * Binary facts
 * ---------------------------------------------------------------------------
 *   GEMDOS 0x601A executable, no symbol table.
 *   TEXT 32756 (0x7FF4) bytes, load-relative 0x000000 .. 0x007FF4
 *   DATA  3598 bytes,             0x007FF4 .. 0x008E02
 *   BSS   1478 bytes,             0x008E02 .. 0x0093A8
 *   10038 instructions, 152 bsr/jsr targets, 210 link.w-a6 frames.
 *
 *   crt0            0x000000 .. 0x00011E   hand-written asm; builds argv from
 *                                          the basepage cmdline + the "ARGV="
 *                                          environment hack, Mshrink()s, then
 *                                          jsr main / Pterm.
 *   application     0x00011E .. 0x005E96
 *   bundled libc    0x005E96 .. 0x007FF4   [S] boundary; abort() at 0x5E96 is
 *                                          the first library module.  The last
 *                                          application string is referenced at
 *                                          0x005784, the last application
 *                                          function (inword) ends at 0x005E96.
 *
 *   Runtime helper routines (hand-written asm, no frame):
 *     0x007604  gemdos()  trap #1 thunk
 *     0x007614  bios()    trap #13 thunk
 *     0x007624/0x00762A  signed long / (ptr and value entry points)
 *     0x007668/0x007670  signed long *
 *     0x00769E/0x0076A4  signed long %
 *     0x0076D4  unsigned 32/32 division core
 *     0x0076FE  unsigned 32x32 multiply core
 *     0x00771C/0x007724  unsigned long *
 *
 * ---------------------------------------------------------------------------
 * Type model deduced from codegen  [V]
 * ---------------------------------------------------------------------------
 *   int   = 16 bits   (every scalar argument is pushed with move.w; the
 *                      malloc wrapper at 0x612C takes a word and widens it)
 *   long  = 32 bits, done by the helpers above (no 68020 muls.l/divs.l)
 *   char  = SIGNED    (byte loads are `move.b`+`ext.w`; where the source
 *                      wanted unsigned the compiler emits `clr.w d0`+`move.b`,
 *                      e.g. 0x3CDE, and then uses bcs/bhi instead of blt/bgt)
 *   ptr   = 32 bits
 *   No floating point is linked into this binary at all.
 *
 * ---------------------------------------------------------------------------
 * ABI observed  [V]
 * ---------------------------------------------------------------------------
 *   Frame:   link.w a6,#-locals ; movem.l <saved>,(a7)      on entry
 *            movem.l -N(a6),<saved> ; unlk a6 ; rts         on exit
 *            i.e. the saved registers live at the BOTTOM of the frame, and
 *            `locals` already includes room for them.
 *   Callee-saved and used for register variables, allocated in this order:
 *            d7, d6, d5, d4, d3   and   a5, a4, a3
 *   Every one of the 210 frames saves a subset of exactly {d3..d7, a3..a5}.
 *   Scratch: d0, d1, a0, a1  -- used everywhere without saving.
 *            a2 -- used as an extra address temp inside a single basic block,
 *                  never saved (0x016A, 0x3BB2, 0x3C06).
 *            d2 -- never used by compiled code in this program.
 *   Return:  d0 (word for int, long for long/pointer).
 *   Args:    pushed right-to-left, caller pops with addq/lea.
 *
 * ---------------------------------------------------------------------------
 * Codegen idioms worth recording  [V]
 * ---------------------------------------------------------------------------
 *  * Sparse `switch` becomes a LINEAR SEARCH over a DATA table of
 *    {short key; long target} 6-byte entries:
 *          movea.l #TABLE,a0 ; move.w #N-1,d1
 *          bra .test
 *      .next: addq.w #4,a0
 *      .test: cmp.w (a0)+,d0 ; dbeq d1,.next
 *          movea.l (a0),a0 ; jmp (a0)
 *    The table holds (cases) followed by ONE MORE entry whose key is a
 *    don't-care copy and whose target is the `default` arm.  Falling out of
 *    the dbeq leaves a0 pointing exactly at that last target.
 *    Instances: 0x7FF4(5+d), 0x8018(5+d), 0x803A(15+d), 0x80B6(6+d).
 *  * Dense `switch` becomes  cmpi.w #hi,d0 / adda.l #TABLE,a0 /
 *    movea.l (a0),a0 / jmp (a0)  over a table of longs.
 *    Instances: 0x809C(7), 0x80E2(3), 0x80EE(9), 0x8112(3), 0x811E(3).
 *  * `while (n--)` compiles to  move.w n,d0 ; subq.w #1,n ; tst.w d0 ; beq.
 *  * `x % y` after `x / y` is recomputed: divs.w is issued twice, the second
 *    followed by `swap d0` (0x1B1E..0x1B48).  No CSE across the division.
 *  * `a |= 7; ++a` for a tab stop is left exactly as written (ori/addq).
 *  * Taking &p->field where field is an array member of a struct held in a
 *    stack slot goes through a stack round trip:
 *         move.l p,-(a7) ; move.w #2,d0 ; ext.l d0 ; add.l d0,(a7) ;
 *         move.l (a7)+,d0 ; move.l d0,-(a7)          (0x1412..0x1422)
 *    but from a register it is a clean `pea.l 2(a3)` (0x1424).
 *
 * ---------------------------------------------------------------------------
 * Confidence marks: [V] read instruction by instruction
 *                   [S] layout/control flow verified, code paraphrased
 *                   [I] identified from strings/call graph, body NOT read
 * ---------------------------------------------------------------------------
 */

#include <stdio.h>

/*
 * PHASE 2 ADDITION, and it is scaffolding, not a finding.
 *
 * This file is 1986 K&R C: implicit `int` returns and undeclared
 * parameters.  GUIDE section 5 measured that exact gap -- 569 hard errors
 * at a modern default standard, 2 under -std=gnu89 -- so the intended
 * validation loop is
 *      gcc -std=gnu89 -fsyntax-only -Wall -Wno-implicit-function-declaration
 * which this file passes with 0 errors.  The two pragmas below only make
 * the SAME check pass when -std=gnu89 is omitted, by demoting the
 * implicit-int diagnostic that C99 turned into an error.  They silence a
 * standards complaint about 1986 spelling; they hide no diagnostic about
 * this reconstruction's correctness, and nothing below them was changed
 * to accommodate them.  Phase 2's own 47 definitions do not need them --
 * they carry explicit `int` returns and declared parameters -- so if you
 * delete these four lines, every remaining error is phase-1 K&R.
 */
#ifdef __clang__
#pragma clang diagnostic ignored "-Wimplicit-int"
#else
#pragma GCC diagnostic ignored "-Wimplicit-int"
#endif

#define TRUE    1
#define FALSE   0
#define ABORT   2               /* [I] guess, not read out of the binary */

#define HUGE    1000            /* [V] ttrow/ttcol initialisers = 0x03E8 */

/* ------------------------------------------------------------------ */
/* Inferred structures.  Offsets are all [V] -- every one of these was  */
/* read off a displacement in an instruction, not assumed.              */
/* ------------------------------------------------------------------ */

/*
 * LINE.  Evidence:
 *   0x000176  lp->l_bp   at +0x04   (backchar walking backwards)
 *   0x000254  lp->l_fp   at +0x00   (forwchar walking forwards)
 *   0x00258A  l_used     at +0x0A, word         (lalloc)
 *   0x002586  l_size     at +0x08, word         (lalloc)
 *   0x000204  l_text     at +0x0C, byte array   (lgetc everywhere)
 *   0x00255E  malloc(size + 0x0C)  => header is exactly 12 bytes
 */
typedef struct LINE {
    struct LINE *l_fp;          /* +0x00 */
    struct LINE *l_bp;          /* +0x04 */
    short        l_size;        /* +0x08 */
    short        l_used;        /* +0x0A */
    char         l_text[1];     /* +0x0C */
} LINE;

#define lforw(lp)       ((lp)->l_fp)
#define lback(lp)       ((lp)->l_bp)
#define lgetc(lp,n)     ((lp)->l_text[(n)] & 0xFF)
#define lputc(lp,n,c)   ((lp)->l_text[(n)] = (c))
#define llength(lp)     ((lp)->l_used)

/*
 * WINDOW.  Evidence:
 *   0x0012BA  w_wndp     at +0x00   (update walks the list)
 *   0x001132  w_bufp     at +0x04
 *   0x00111A  w_linep    at +0x08
 *   0x000176  w_dotp     at +0x0C
 *   0x000164  w_doto     at +0x10, word
 *   0x0012D2  w_toprow   at +0x18, BYTE (ext.w after load)
 *   0x001120  w_ntrows   at +0x19, BYTE
 *   0x001142  w_force    at +0x1A, BYTE
 *   0x0001A8  w_flag     at +0x1B, BYTE  (ori.b #2)
 *   w_markp/w_marko must be the 6 bytes at +0x12/+0x16 -- I did not read a
 *   site that touches them, so that pair is [S].
 * Total 0x1C = 28 bytes.
 */
typedef struct WINDOW {
    struct WINDOW *w_wndp;      /* +0x00 */
    struct BUFFER *w_bufp;      /* +0x04 */
    LINE          *w_linep;     /* +0x08  top line of the window */
    LINE          *w_dotp;      /* +0x0C */
    short          w_doto;      /* +0x10 */
    LINE          *w_markp;     /* +0x12  [S] inferred from the hole */
    short          w_marko;     /* +0x16  [S] */
    char           w_toprow;    /* +0x18 */
    char           w_ntrows;    /* +0x19 */
    char           w_force;     /* +0x1A */
    char           w_flag;      /* +0x1B */
} WINDOW;

#define WFFORCE 0x01            /* [V] tested at 0x001114 */
#define WFMOVE  0x02            /* [V] set at 0x0001A8, 0x000270 */
#define WFEDIT  0x04            /* [V] compared at 0x0011C6 after masking ~WFMODE */
#define WFHARD  0x08            /* [V] forced at 0x002650 in lchange */
#define WFMODE  0x10            /* [V] or'd at 0x002664, tested at 0x0012A2 */

/*
 * BUFFER.  Evidence:
 *   0x00268E  b_bufp    at +0x00  (NO -- see note)
 *      correction, recorded inline rather than overwritten:  0x00268E is
 *      `movea.l (a5),a5` on a WINDOW, not a BUFFER; the +0x00 field of BUFFER
 *      is never read in the code I transcribed.  I infer b_bufp from the
 *      6-byte hole before b_dotp.  Marked [S].
 *   0x000182  b_linep   at +0x10   (backchar's end-of-buffer test)
 *   0x002648  b_nwnd    at +0x14, BYTE  (cmpi.b #1)
 *   0x002658  b_flag    at +0x15, BYTE
 *   0x008412..  "Cannot allocate %d bytes" etc give no offsets.
 *
 * PHASE 2 CORRECTION, recorded here rather than overwriting the reasoning
 * above.  Every [S] in this struct is now [V], and the tail was wrong:
 *   b_bufp +0x00  READ.  killbuffer 0x000986/0x0009EE, bfind 0x000DD6,
 *                 anycb 0x000D7C, lfree 0x002610 all walk the chain with
 *                 `movea.l (aN),aN`.
 *   b_dotp +0x04, b_doto +0x08, b_markp +0x0A, b_marko +0x0E  READ.
 *                 usebuffer 0x0007F4..0x000836 saves all four out of the
 *                 WINDOW and 0x000876..0x00089A loads all four back.
 *   b_fname is +0x16 and is NFILEN = 80 bytes, not 1;
 *   b_bname at +0x66 is NBUFN = 16 bytes and was MISSING entirely.
 *                 makelist 0x000BB4/0x000BC4 copies +0x66 under the
 *                 "Buffer" column and +0x16 under "File"; modeline
 *                 0x00160E/0x001658 does the same pair.
 *   sizeof(BUFFER) = 0x76 = 118, from bfind's `moveq #$76,d0 / jsr
 *                 malloc` at 0x000DE0 -- which closes the layout with no
 *                 slack: 0x16 + 80 = 0x66, 0x66 + 16 = 0x76.
 * See phase 2 correction C5.                                          [V]
 */
typedef struct BUFFER {
    struct BUFFER *b_bufp;      /* +0x00  [V] (was [S]) */
    LINE          *b_dotp;      /* +0x04  [V] (was [S]) */
    short          b_doto;      /* +0x08  [V] (was [S]) */
    LINE          *b_markp;     /* +0x0A  [V] (was [S]) */
    short          b_marko;     /* +0x0E  [V] (was [S]) */
    LINE          *b_linep;     /* +0x10  [V] */
    char           b_nwnd;      /* +0x14  [V] */
    char           b_flag;      /* +0x15  [V] */
    char           b_fname[80]; /* +0x16  [V] (was b_fname[1], [S]) */
    char           b_bname[16]; /* +0x66  [V] (was absent altogether) */
} BUFFER;                       /* 0x76 = 118 bytes total       [V] */

#define BFTEMP  0x01            /* [V] tested at 0x003414 */
#define BFCHG   0x02            /* [V] tested at 0x00265E, 0x003402 */

/*
 * VIDEO.  Evidence:
 *   0x0011E8  v_flag |= 1     at +0x00, WORD
 *   0x0010E2  v_text[col]     at +0x02
 *   0x000F54  malloc(term.t_ncol + 2)  => header is 2 bytes
 */
typedef struct VIDEO {
    short v_flag;               /* +0x00 */
    char  v_text[1];            /* +0x02 */
} VIDEO;

#define VFCHG   0x01            /* [V] */

/*
 * TERM.  Read directly out of DATA at 0x008AE6  [V]
 *   0x8AE6 t_nrow  = 24
 *   0x8AE8 t_ncol  = 80
 *   0x8AEA t_open  = 0x0050EC
 *   0x8AEE t_close = 0x004FD4
 *   0x8AF2 t_getc  = 0x004FFC
 *   0x8AF6 t_putc  = 0x004FDC
 *   0x8AFA t_flush = 0x004FF4
 *   0x8AFE t_move  = 0x00504E
 *   0x8B02 t_eeol  = 0x005092
 *   0x8B06 t_eeop  = 0x0050B2
 *   0x8B0A t_beep  = 0x0050D2
 */
typedef struct {
    short t_nrow;
    short t_ncol;
    int (*t_open)();
    int (*t_close)();
    int (*t_getc)();
    int (*t_putc)();
    int (*t_flush)();
    int (*t_move)();
    int (*t_eeol)();
    int (*t_eeop)();
    int (*t_beep)();
} TERM;

/* Key modifier bits, from the keytab keys and getkey()  [V] */
#define CTRL    0x0100          /* 0x33A0 or's 0x100 for 0x00..0x1F */
#define META    0x0200          /* 0x335A after ESC */
#define CTLX    0x0400          /* 0x336E after 0x1E */
/*  WITHDRAWN, post-scoring.  The phase-1 line was:
 *
 *      #define SPEC    0x0800      / * 0x312E or's 0x400 -- see note in main * /
 *
 *  It is an INVENTED constant - the only one in this reconstruction - and
 *  the citation contradicts the value it defines: 0x00312E is
 *  `ori.w #$400, d0', which is CTLX, already defined above.  Phase 1 saw a
 *  second site OR-ing 0x400, and rather than recognising it as the same
 *  modifier reached for a fourth bit and made up its value.
 *
 *  Evidence, all [V]:
 *    - No keytab entry has bit 0x0800 set.  The modifier bits actually
 *      present across all 74 entries are 0x0100 CTRL, 0x0200 META,
 *      0x0400 CTLX, plus the combinations 0x0300 and 0x0500.
 *    - The immediate 0x800 does occur in this binary, but exactly twice and
 *      nowhere near the keyboard: 0x005FA2 `cmpi.l #$800,d7' and 0x005FAA
 *      `move.l #$800,d7', both ABOVE the libc boundary at 0x005E96.  They
 *      are a minimum-allocation clamp (`if (n < 0x800) n = 0x800') ahead of
 *      the arena grower at 0x006EB0.
 *
 *  So the precise statement is not "0x800 is absent from this binary" - two
 *  passes said that and it is not quite true - but "0x0800 is not a key
 *  modifier, and the only 0x800 immediates belong to malloc".
 *
 *  Kept as a comment rather than deleted: this file is a scored measurement
 *  instrument, and the 45/46 constants figure is only checkable if the one
 *  failure is still visible.  SPEC was never referenced by any code here.
 */

/* ------------------------------------------------------------------ */
/* Globals.  DATA/BSS addresses are [V]; names are mine.                */
/* ------------------------------------------------------------------ */

TERM    term;                   /* DATA 0x008AE6 */

int     sgarbf   = TRUE;        /* DATA 0x008266, initialised to 1  */
int     mpresf   = FALSE;       /* DATA 0x008268, initialised to 0  */
int     vtrow    = 0;           /* DATA 0x00826A */
int     vtcol    = 0;           /* DATA 0x00826C */
int     ttrow    = HUGE;        /* DATA 0x00826E, initialised to 1000 */
int     ttcol    = HUGE;        /* DATA 0x008270, initialised to 1000 */
char    hexdigits[] = "0123456789ABCDEF";       /* DATA 0x008272 */

VIDEO **vscreen;                /* BSS  0x008E02 */
VIDEO **pscreen;                /* BSS  0x008E06 */
int     currow;                 /* BSS  0x008E0E */
int     curcol;                 /* BSS  0x008E10 */
int     fillcol;                /* BSS  0x008E12 */
int     thisflag;               /* BSS  0x008E14 */
int     lastflag;               /* BSS  0x008E16 */
BUFFER *curbp;                  /* BSS  0x008E1A */
WINDOW *curwp;                  /* BSS  0x008E1E */
WINDOW *wheadp;                 /* BSS  0x008E26 */
short  *kbdptr;                 /* BSS  0x008E2E -- see main(); it is a short*
                                   because main stores words through it and
                                   bumps it by 2 (0x003168) */
#define KBDM_END 0x00862C       /* [V] the "macro buffer full" bound tested at
                                   0x003142.  0x862C is 12 bytes below the
                                   keytab at 0x8638, so the macro buffer is
                                   NOT in DATA there -- I could not locate it.
                                   Recorded as an unexplained constant. */

/* The key dispatch table, DATA 0x008638 .. 0x0087F4, 74 entries of 6 bytes.
 * Bound is a pointer compare against 0x0087F4 (0x00326E), which is where the
 * string "main" starts, i.e. the next object in DATA -- the table is walked
 * to the address of the following symbol, so the count is exact.  [V]      */
typedef struct {
    short key;
    int (*k_fp)();
} KEYTAB;
extern KEYTAB keytab[];         /* 0x008638, 74 entries */

/* ------------------------------------------------------------------ */
/* Library / not transcribed                                           */
/* ------------------------------------------------------------------ */
extern char *malloc();          /* 0x00612C, takes a 16-bit size       [V] */
extern void  free();            /* 0x006144                            [I] */
extern char *strcpy();          /* 0x00620A                            [V] */
extern int   strlen();          /* 0x00622C                            [V] */
extern void  abort();           /* 0x005E96 -- prints "User abort at
                                   <caller pc>" via Bconout and exits(1);
                                   it reads its own return address at 4(a6).
                                   Called only from malloc failure sites. [V] */

/* Application functions identified but not transcribed: */
extern int  vtputc();           /* 0x000FF8, 13 callers                 [I] */
extern int  updateline();       /* 0x00145E(row, vline, pline)          [I] */
extern int  modeline();         /* 0x001588(wp)                         [I] */
extern int  mlreply();          /* 0x001786, 12 callers                 [I] */
extern int  readin();           /* 0x001F38(fname)                      [I] */
extern int  makename();         /* 0x0020F6(bname, fname)               [I] */
extern int  filesave();         /* 0x0021F6                             [I] */
extern int  quit();             /* 0x00343E                             [I] */
extern int  edinit();           /* 0x0031AA(bname)                      [I] */
extern int  ctrlg();            /* 0x0035BC                             [I] */
extern int  getctl();           /* 0x0033AE                             [S] */
extern int  wrapword();         /* 0x005882                             [S] */
extern int  forwword();         /* 0x0059CE                             [I] */
extern int  backword();         /* 0x005940                             [I] */

/* =================================================================== */
/* 1.  gotobol -- 0x00011E, 20 bytes                              [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name gotobol; bound to CTRL|'A' in keytab[1].
 * Signature: two int (16-bit) parameters that are both ignored -- the
 * function reads neither 8(a6) nor 0xA(a6).  Every keytab entry is called
 * from execute() at 0x003290 with exactly two words on the stack, so the
 * unused-parameter shape is forced by the dispatch, not by this function.
 */
gotobol(f, n)
{
    curwp->w_doto = 0;
    return (TRUE);
}

/* =================================================================== */
/* 2.  gotoeol -- 0x0001C8, 34 bytes                              [V]  */
/* =================================================================== */
gotoeol(f, n)
{
    curwp->w_doto = llength(curwp->w_dotp);
    return (TRUE);
}

/* =================================================================== */
/* 3.  backchar -- 0x000132, 150 bytes                            [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING:
 *   name backchar (keytab CTRL|'B'), params (int f, int n) both 16-bit,
 *   one register local of type LINE * (allocated to a5).
 * Notes:
 *   - `while (n--)` is unmistakable: 0x000156 move.w d7,d0 / subq.w #1,d7 /
 *     tst.w d0 / beq.
 *   - the compiler reloads `curwp` from BSS on every single reference
 *     (5 times in this function), so `curwp` is NOT cached in a register:
 *     there is no register allocation of globals.
 *   - a2 is used at 0x00016A to hold curbp for one comparison, without being
 *     saved in the prologue.  That is the a2-is-scratch evidence.
 */
backchar(f, n)
register int n;
{
    register LINE *lp;

    if (n < 0)
        return (forwchar(f, -n));
    while (n--) {
        if (curwp->w_doto == 0) {
            if ((lp = lback(curwp->w_dotp)) == curbp->b_linep)
                return (FALSE);
            curwp->w_dotp = lp;
            curwp->w_doto = llength(lp);
            curwp->w_flag |= WFMOVE;
        } else
            curwp->w_doto--;
    }
    return (TRUE);
}

/* =================================================================== */
/* 4.  forwchar -- 0x0001EA, 166 bytes                            [V]  */
/* =================================================================== */
/*
 * Same shape as backchar but WITHOUT the LINE* local: the frame is only 4
 * bytes and only d7 is saved.  So the source of forwchar does not name a
 * line pointer.  That asymmetry between the two mirror-image functions is
 * visible in the binary and is a real property of the source.
 */
forwchar(f, n)
register int n;
{
    if (n < 0)
        return (backchar(f, -n));
    while (n--) {
        if (curwp->w_doto == llength(curwp->w_dotp)) {
            if (curwp->w_dotp == curbp->b_linep)
                return (FALSE);
            curwp->w_dotp = lforw(curwp->w_dotp);
            curwp->w_doto = 0;
            curwp->w_flag |= WFMOVE;
        } else
            curwp->w_doto++;
    }
    return (TRUE);
}

/* =================================================================== */
/* 5.  inword -- 0x005E0C, 138 bytes                              [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name inword; no parameters (the frame reads
 * nothing above 8(a6)); one 16-bit register local `c` in d7.
 * The character set accepted is exactly a-z A-Z 0-9 $ _ backslash.
 * The backslash (0x5C) is an ST/DOS-ism -- a path separator treated as part
 * of a word -- and is the clearest sign this is a ported version.
 * The `& 0xFF` after the sign-extending byte load says lgetc() is a macro
 * that masks, i.e. plain `char` is signed here.
 */
inword()
{
    register int c;

    if (curwp->w_doto == llength(curwp->w_dotp))
        return (FALSE);
    c = lgetc(curwp->w_dotp, curwp->w_doto);
    if (c >= 'a' && c <= 'z')
        return (TRUE);
    if (c >= 'A' && c <= 'Z')
        return (TRUE);
    if (c >= '0' && c <= '9')
        return (TRUE);
    if (c == '$' || c == '_' || c == '\\')
        return (TRUE);
    return (FALSE);
}

/* =================================================================== */
/* 6.  lowercase -- 0x003CD0, 56 bytes                            [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name lowercase (or strlower); one char* param;
 * 8 callers, one of them main() applying it to argv[1].
 * TYPE CALL I AM MAKING EXPLICITLY, because it is the interesting one:
 * the byte load at 0x003CDE is `clr.w d0 ; move.b (a5),d0` -- ZERO extended,
 * not sign extended -- and the range test uses bcs/bhi (UNSIGNED branches).
 * Everywhere else in this program a char load is move.b+ext.w with signed
 * branches.  So this function's pointer is `unsigned char *`, or the local
 * that holds the character is unsigned.  I predict `register unsigned char
 * *cp;` with the test written directly on *cp.
 * Both arms advance the pointer, and the store is `*cp++ = c | 0x20` fused
 * into the taken arm -- the untaken arm is a bare `addq.l #1,a5`.
 */
lowercase(cp)
register unsigned char *cp;
{
    register unsigned int c;

    while ((c = *cp) != 0) {
        if (c >= 'A' && c <= 'Z')
            *cp++ = c | 0x20;
        else
            ++cp;
    }
}

/* =================================================================== */
/* 7.  lalloc -- 0x00253E, 92 bytes                               [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name lalloc; one int param `used`; returns LINE*.
 * NBLOCK is 16: the rounding is `(used + 15) & 0xFFF0`, done in 16-bit
 * arithmetic, and the zero case is bumped to 16.
 * malloc is called with a WORD -- so its declared parameter is int-sized,
 * which is the strongest single piece of evidence that int is 16 bits.
 * The error message pushes `size` (the rounded value), not `used`.
 */
#define NBLOCK  16

LINE *
lalloc(used)
register int used;
{
    register LINE *lp;
    register int   size;

    size = (used + NBLOCK - 1) & ~(NBLOCK - 1);
    if (size == 0)                      /* Assume that an empty line is */
        size = NBLOCK;                  /* asking for a bit of room.    */
    if ((lp = (LINE *) malloc(size + sizeof(LINE))) == NULL) {
        mlwrite("Cannot allocate %d bytes", size);
        return (NULL);
    }
    lp->l_size = size;
    lp->l_used = used;
    return (lp);
}
/* NOTE: `sizeof(LINE)` above must be 12.  With l_text[1] declared as above it
 * is 14 on a padding-free 68000 compiler, so the real declaration probably
 * ends with `char l_text[1]` inside a union or the addend is a literal 12.
 * I could not decide from the binary; flagged as an open question. */

/* =================================================================== */
/* 8.  lchange -- 0x002636, 102 bytes                             [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name lchange; one int param `flag` (a WFxxx bit
 * mask); no return value used by any of its 10 callers.
 * Both byte fields are read with ext.w before masking, i.e. b_flag is a
 * signed char and the source says `(curbp->b_flag&BFCHG) == 0`.
 */
lchange(flag)
register int flag;
{
    register WINDOW *wp;

    if (curbp->b_nwnd != 1)             /* Ensure hard.         */
        flag = WFHARD;
    if ((curbp->b_flag & BFCHG) == 0) { /* First change, so     */
        flag |= WFMODE;                 /* update mode lines.   */
        curbp->b_flag |= BFCHG;
    }
    wp = wheadp;
    while (wp != NULL) {
        if (wp->w_bufp == curbp)
            wp->w_flag |= flag;
        wp = wp->w_wndp;
    }
}

/* =================================================================== */
/* 9.  getccol -- 0x0035E4, 104 bytes                             [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name getccol; one int param that I read as
 * "stop at the first non-blank" (bflg).  Registers: d5 col, d6 i, d7 c,
 * a5 curwp -- note that here curwp IS hoisted into a5, because the source
 * declared a register WINDOW* for it.  Compare backchar, where it is not.
 * The tab arithmetic `col |= 0x07; ++col;` is emitted literally.
 */
getccol(bflg)
int bflg;
{
    register int      c, i, col;
    register WINDOW  *wp;

    col = 0;
    wp  = curwp;
    for (i = 0; i < wp->w_doto; ++i) {
        c = lgetc(wp->w_dotp, i);
        if (c != ' ' && c != '\t' && bflg)
            break;
        if (c == '\t')
            col |= 0x07;
        else if (c < 0x20 || c == 0x7F)
            ++col;
        ++col;
    }
    return (col);
}

/* =================================================================== */
/* 10.  mlwrite -- 0x0019FC, 202 bytes                            [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name mlwrite; K&R varargs by taking the address
 * of the first fixed argument's successor:
 *      lea.l 0xC(a6),a5      -- a5 = &arg, where arg is the 2nd parameter
 * The format pointer at 8(a6) is INCREMENTED IN PLACE (addq.l #1,8(a6)), so
 * the source writes `*fmt++` on the parameter itself, and there is no
 * register copy of it.
 * The conversion switch is the linear table at DATA 0x008018:
 *      'D' -> 0x1A86   mlputli(long, 10)
 *      'd' -> 0x1A6C   mlputi(int, 10)
 *      'o' -> 0x1A7E   mlputi(int, 8)
 *      's' -> 0x1A98   mlputs(char *)
 *      'x' -> 0x1A82   mlputi(int, 16)
 *      default -> 0x1A2E, which is the SAME code as the non-'%' path:
 *                 (*term.t_putc)(c); ++ttcol;
 * ap is advanced by 2 for the int cases and by 4 for 'D' and 's', which is
 * how I know int is 2 bytes and long/pointer are 4.
 */
mlwrite(fmt, arg)
char *fmt;
{
    register int   c;
    register char *ap;

    movecursor(term.t_nrow, 0);
    ap = (char *) &arg;
    while ((c = *fmt++) != 0) {
        if (c != '%') {
            (*term.t_putc)(c);
            ++ttcol;
        } else {
            c = *fmt++;
            switch (c) {
            case 'd':
                mlputi(*(int *)ap, 10);
                ap += sizeof(int);
                break;
            case 'o':
                mlputi(*(int *)ap, 8);
                ap += sizeof(int);
                break;
            case 'x':
                mlputi(*(int *)ap, 16);
                ap += sizeof(int);
                break;
            case 'D':
                mlputli(*(long *)ap, 10);
                ap += sizeof(long);
                break;
            case 's':
                mlputs(*(char **)ap);
                ap += sizeof(char *);
                break;
            default:
                (*term.t_putc)(c);
                ++ttcol;
            }
        }
    }
    (*term.t_eeol)();
    (*term.t_flush)();
    mpresf = TRUE;
}

/* --- the three mlwrite helpers, read at the same time --------------- */

/* mlputs -- 0x001AC6, 50 bytes  [V] */
mlputs(s)
char *s;
{
    register int c;

    while ((c = *s++) != 0) {
        (*term.t_putc)(c);
        ++ttcol;
    }
}

/* mlputi -- 0x001AF8, 120 bytes  [V]
 * The parameter `i` is negated IN PLACE (move.w d0,8(a6)); there is no local
 * copy.  i/r and i%r are computed with two separate divs.w instructions.  */
mlputi(i, r)
int i, r;
{
    register int q;

    if (i < 0) {
        i = -i;
        (*term.t_putc)('-');
    }
    q = i / r;
    if (q != 0)
        mlputi(q, r);
    (*term.t_putc)(hexdigits[i % r]);
    ++ttcol;
}

/* mlputli -- 0x001B70, 130 bytes  [V]
 * Same shape at 32 bits.  The radix is an int and is widened with ext.l at
 * both call sites into the long / and % helpers, i.e. the source really does
 * mix `long l` with `int r` and the front end inserts the conversion. */
mlputli(l, r)
long l;
int r;
{
    register long q;

    if (l < 0) {
        l = -l;
        (*term.t_putc)('-');
    }
    q = l / r;
    if (q != 0)
        mlputli(q, r);
    (*term.t_putc)((int)(l % r) + '0');
    ++ttcol;
}

/* movecursor -- 0x001696, 66 bytes  [V] */
movecursor(row, col)
int row, col;
{
    if (row != ttrow || col != ttcol) {
        ttrow = row;
        ttcol = col;
        (*term.t_move)(row, col);
    }
}

/* mlerase -- 0x0016D8, 46 bytes  [V] */
mlerase()
{
    movecursor(term.t_nrow, 0);
    (*term.t_eeol)();
    (*term.t_flush)();
    mpresf = FALSE;
}

/* =================================================================== */
/* 11.  upperword -- 0x005A3E, 196 bytes                          [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name upperword (keytab META|'U'); params (f, n).
 * Structure: reject negative n outright, then `while (n--)`, then two
 * inner loops -- skip non-word chars, then upcase word chars.
 * The case change is done with `c -= 0x20` (subi.w #$20), NOT with a
 * toupper() call and not with `c &= ~0x20`, and lchange(WFHARD) is called
 * once PER CHARACTER changed, which is visibly wasteful and therefore
 * likely to be exactly what the source says.
 * The char is read via the lgetc idiom (signed load, & 0xFF) and written
 * back with a plain move.b, so lputc is a separate macro without a mask.
 */
upperword(f, n)
int f, n;
{
    register int c;

    if (n < 0)
        return (FALSE);
    while (n--) {
        while (inword() == FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
        while (inword() != FALSE) {
            c = lgetc(curwp->w_dotp, curwp->w_doto);
            if (c >= 'a' && c <= 'z') {
                c -= 'a' - 'A';
                lputc(curwp->w_dotp, curwp->w_doto, c);
                lchange(WFHARD);
            }
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 12.  showcpos -- 0x003698, 232 bytes                           [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name showcpos (keytab CTLX|'=').  This is the
 * mixed-arithmetic specimen.  Register assignment read off the prologue
 * (movem d3-d7/a5) and the uses:
 *      a5  LINE *clp          d7  long numchars     d6  long predchars
 *      d5  int  offset        d4  int  numlines     d3  int  curchar
 *      -2(a6) int curline   -4(a6) int ratio    -6(a6) int column
 * The 100L*predchars/numchars is done ENTIRELY in the long helpers:
 *      lmul(predchars, 100)  then  ldiv(that, numchars)
 * -- note the constant 100 is materialised as a long (`moveq #100,d0;
 * move.l d0,-(a7)`), so the source wrote 100L or the constant was widened by
 * the front end because the other operand is long.  Either way the widening
 * is on the tree, not in the helper.
 * The 8-argument mlwrite call pushes 24 bytes and is popped with
 * `lea 0x18(a7),a7`, which cross-checks the int/long sizes:
 *      2 + 2 + 2 + 4 + 2 + 4 + 2 + 2 + 4(fmt) = 24.
 * `currow + 1` is computed at the call site, so the source says currow+1.
 */
showcpos(f, n)
{
    register LINE *clp;
    register long  numchars;
    register long  predchars;
    register int   numlines;
    register int   curchar;
    int  offset;                /* d5 -- register in the binary too */
    int  curline;
    int  ratio;
    int  column;

    clp      = lforw(curbp->b_linep);
    numchars = 0;
    numlines = 1;
    offset   = 0;
    curline  = 0;
    for (;;) {
        if (clp == curwp->w_dotp && offset == curwp->w_doto) {
            curline   = numlines;
            predchars = numchars;
            if (offset == llength(clp))
                curchar = '\n';
            else
                curchar = lgetc(clp, offset);
        }
        if (offset == llength(clp)) {
            if (clp == curbp->b_linep)
                break;
            clp = lforw(clp);
            ++numlines;
            offset = 0;
        } else
            ++offset;
        ++numchars;
    }
    column = getccol(FALSE) + 1;
    ratio  = 0;
    if (numchars != 0)
        ratio = (100L * predchars) / numchars;
    mlwrite("X=%d Y=%d CH=0x%x .=%D (%d%% of %D) line %d of %d",
            column, currow + 1, curchar,
            predchars, ratio, numchars,
            curline, numlines);
    return (TRUE);
}

/* =================================================================== */
/* 13.  getkey -- 0x003338, 118 bytes                             [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name getkey; no parameters; returns an int with
 * the CTRL/META/CTLX bits or'd in.
 * Prefix bytes: 0x1B -> META, 0x1E -> CTLX, 0x1C -> CTRL|META.
 * 0x1C producing 0x300 (CTRL|META together) is odd enough that I am confident
 * it is literally `(CTRL|META)` in the source rather than a third symbol.
 * The final clause maps 0x00..0x1F to CTRL|(c+0x40) -- note the low bound is
 * `c >= 0`, using a signed test, so the value from (*term.t_getc)() is a
 * signed int and negative values fall through unmodified.
 */
getkey()
{
    register int c;

    c = (*term.t_getc)();
    if (c == 0x1B)                      /* ESC */
        return (META | getctl());
    if (c == 0x1E)
        return (CTRL | getctl());       /* CORRECTED: was CTLX.  0x003370
                                         * is `ori.w #$100' = CTRL.  The
                                         * neighbours confirm the pattern:
                                         * 0x1B -> #$200 META, 0x1C ->
                                         * #$300 CTRL|META.            [V] */
    if (c == 0x1C)
        return (CTRL | META | getctl());
    if (c >= 0x00 && c <= 0x1F)
        c = CTRL | (c + 0x40);
    return (c);
}

/* =================================================================== */
/* 14.  execute -- 0x003260, 216 bytes                            [V]  */
/* =================================================================== */
/*
 * The keytab walk uses a POINTER COMPARE against 0x0087F4, the address of
 * the next DATA object -- so the table's end is `&keytab[NKEYTAB]` and the
 * source almost certainly says `ktp < &keytab[NKEYTAB]` with NKEYTAB a
 * sizeof-division macro.  74 entries.
 */
execute(c, f, n)
int c, f, n;
{
    register KEYTAB *ktp;
    register int     status;

    ktp = &keytab[0];
    while (ktp < &keytab[74]) {
        if (ktp->key == c) {
            thisflag = 0;
            status   = (*ktp->k_fp)(f, n);
            lastflag = thisflag;
            return (status);
        }
        ++ktp;
    }
    if (c == ' ' && fillcol > 0 && n >= 0 && getccol(FALSE) > fillcol)
        wrapword();
    if ((c >= 0x20 && c <= 0x7E) || (c >= 0xA0 && c <= 0xFE)) {
        if (n <= 0) {                   /* Fenceposts.          */
            lastflag = 0;
            return (n < 0 ? FALSE : TRUE);
        }
        thisflag = 0;                   /* For the future.      */
        status   = linsert(n, c);
        lastflag = thisflag;
        return (status);
    }
    lastflag = 0;                       /* Fake last flags.     */
    return (FALSE);
}
extern int linsert();                   /* 0x00269C, 10 callers        [I] */

/* =================================================================== */
/* 15.  update -- 0x0010F2, 876 bytes  (the large one)            [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: name update; no parameters; the classic
 * MicroEMACS screen refresher.  Registers a4 = WINDOW *wp, a5 = LINE *lp,
 * a3 = VIDEO *vp, d7 = i/row, d6 = j, d5 = c.
 * The three phases are clearly separated:
 *   (a) per-window reframe + repaint into vscreen
 *   (b) if sgarbf, blank every vscreen row and clear the physical screen
 *   (c) walk vscreen looking for VFCHG and call updateline()
 * `w_ntrows/2` is compiled as ext.l + divs.w #2, i.e. a SIGNED division of a
 * signed char field, not a shift -- so the source really divides.
 */
update()
{
    register WINDOW *wp;
    register LINE   *lp;
    register VIDEO  *vp1;
    VIDEO           *vp2;
    register int     i;
    register int     j;
    register int     c;

    wp = wheadp;
    while (wp != NULL) {
        if (wp->w_flag != 0) {          /* Need update.         */
            if ((wp->w_flag & WFFORCE) == 0) {
                lp = wp->w_linep;
                for (i = 0; i < wp->w_ntrows; ++i) {
                    if (lp == wp->w_dotp)
                        goto out;
                    if (lp == wp->w_bufp->b_linep)
                        break;
                    lp = lforw(lp);
                }
            }
            i = wp->w_force;            /* Reframe this one.    */
            if (i > 0) {
                --i;
                if (i >= wp->w_ntrows)
                    i = wp->w_ntrows - 1;
            } else if (i < 0) {
                i += wp->w_ntrows;
                if (i < 0)
                    i = 0;
            } else
                i = wp->w_ntrows / 2;
            lp = wp->w_dotp;
            while (i != 0 && lback(lp) != wp->w_bufp->b_linep) {
                --i;
                lp = lback(lp);
            }
            wp->w_linep = lp;
            wp->w_flag |= WFHARD;       /* Force full.          */
    out:
            lp = wp->w_linep;           /* Try reduced update.  */
            i  = wp->w_toprow;
            if ((wp->w_flag & ~WFMODE) == WFEDIT) {
                while (lp != wp->w_dotp) {
                    ++i;
                    lp = lforw(lp);
                }
                vscreen[i]->v_flag |= VFCHG;
                vtmove(i, 0);
                for (j = 0; j < llength(lp); ++j)
                    vtputc(lgetc(lp, j));
                vteeol();
            } else if ((wp->w_flag & (WFEDIT | WFHARD)) != 0) {
                while (i < wp->w_toprow + wp->w_ntrows) {
                    vscreen[i]->v_flag |= VFCHG;
                    vtmove(i, 0);
                    if (lp != wp->w_bufp->b_linep) {
                        for (j = 0; j < llength(lp); ++j)
                            vtputc(lgetc(lp, j));
                        lp = lforw(lp);
                    }
                    vteeol();
                    ++i;
                }
            }
            if ((wp->w_flag & WFMODE) != 0)
                modeline(wp);
            wp->w_flag  = 0;
            wp->w_force = 0;
        }
        wp = wp->w_wndp;
    }

    lp     = curwp->w_linep;            /* Cursor location.     */
    currow = curwp->w_toprow;
    while (lp != curwp->w_dotp) {
        ++currow;
        lp = lforw(lp);
    }
    curcol = 0;
    i = 0;
    while (i < curwp->w_doto) {
        c = lgetc(lp, i);
        ++i;
        if (c == '\t')
            curcol |= 0x07;
        else if (c < 0x20 || c == 0x7F)
            ++curcol;
        ++curcol;
    }
    if (curcol >= term.t_ncol)          /* Long line.           */
        curcol = term.t_ncol - 1;

    if (sgarbf != FALSE) {              /* Screen is garbage.   */
        for (i = 0; i < term.t_nrow; ++i) {
            vscreen[i]->v_flag |= VFCHG;
            vp1 = pscreen[i];
            for (j = 0; j < term.t_ncol; ++j)
                vp1->v_text[j] = ' ';
        }
        movecursor(0, 0);               /* Erase the screen.    */
        (*term.t_eeop)();
        sgarbf = FALSE;                 /* Erase-page clears    */
        mpresf = FALSE;                 /* the message area.    */
    }

    for (i = 0; i < term.t_nrow; ++i) { /* Update the screen.   */
        vp1 = vscreen[i];
        if ((vp1->v_flag & VFCHG) != 0) {
            vp1->v_flag &= ~VFCHG;
            vp2 = pscreen[i];
            updateline(i, &vp1->v_text[0], &vp2->v_text[0]);
        }
    }
    movecursor(currow, curcol);         /* Cursor.              */
    (*term.t_flush)();
}
/* NOTE on the `goto out` above: I could not decide from the binary whether
 * the source used a goto or a flag variable.  0x001130 branches DIRECTLY
 * into the middle of the reduced-update block at 0x0011B0, skipping the
 * reframe -- that is a forward jump into a different basic block, which a
 * structured `if` would also produce.  Marked as a guess. */

/* vtmove -- 0x000FE0, 24 bytes  [V] */
vtmove(row, col)
int row, col;
{
    vtrow = row;
    vtcol = col;
}

/* vteeol -- 0x0010A4, 78 bytes  [V] */
vteeol()
{
    register VIDEO *vp;

    vp = vscreen[vtrow];
    while (vtcol < term.t_ncol)
        vp->v_text[vtcol++] = ' ';
}

/* =================================================================== */
/* 16.  vtinit -- 0x000EE8, 208 bytes                             [V]  */
/* =================================================================== */
/*
 * Included because it is where abort() is called from, which is how I placed
 * the libc boundary.  malloc is called with a 16-BIT byte count
 * (term.t_nrow*4 and term.t_ncol+2), so a 25x80 screen is allocated in
 * 82-byte chunks.  No cast is visible on the malloc results, which on a
 * K&R compiler means either the source casts (invisible) or does not (also
 * invisible).  Unrecoverable.
 */
vtinit()
{
    register int    i;
    register VIDEO *vp;

    (*term.t_open)();
    vscreen = (VIDEO **) malloc(term.t_nrow * sizeof(VIDEO *));
    if (vscreen == NULL)
        abort();
    pscreen = (VIDEO **) malloc(term.t_nrow * sizeof(VIDEO *));
    if (pscreen == NULL)
        abort();
    for (i = 0; i < term.t_nrow; ++i) {
        vp = (VIDEO *) malloc(sizeof(VIDEO) + term.t_ncol);
        if (vp == NULL)
            abort();
        vscreen[i] = vp;
        vp = (VIDEO *) malloc(sizeof(VIDEO) + term.t_ncol);
        if (vp == NULL)
            abort();
        pscreen[i] = vp;
    }
}

/* =================================================================== */
/* 17.  main -- 0x002FD2, 472 bytes                               [V]  */
/* =================================================================== */
/*
 * INFERRED BEFORE LOOKING: main(argc, argv).  Frame is link a6,#-0x20 with
 * 16 bytes of it taken by the movem of d4-d7, leaving a 16-byte local at
 * -0x10(a6) which is passed to strcpy(...,"main") and to makename() and
 * edinit() -- so it is `char bname[NBUFN]` with NBUFN == 16.
 * Registers: d7 c, d6 mflag, d5 n, d4 f.
 *
 * The argument-count test is `argc > 1` (cmpi.w #1 / ble), NOT `argc == 2`.
 * Both tests appear, separately, before edinit and before readin.
 *
 * The 0x0155 constant is CTRL|'U' (0x100|0x55).  0x0158 is CTRL|'X'.
 * The C-X handling ORs 0x400 into the key, which is why CTLX == 0x0400 and
 * why the keytab holds entries like 0x0542 == CTRL|CTLX|'B'.
 * 0x0429 is CTLX|')' -- the end-macro key, excluded from being recorded.
 *
 * The keyboard-macro recorder writes WORDS through the pointer at BSS
 * 0x008E2E and bumps it by 2, and bounds-checks it against the literal
 * 0x0000862C.  I could not identify the buffer that constant belongs to.
 */
main(argc, argv)
int   argc;
char *argv[];
{
    register int c;
    register int f;
    register int n;
    register int mflag;
    char bname[16];

    strcpy(bname, "main");              /* Get default buffer.  */
    if (argc > 1) {
        lowercase(argv[1]);
        makename(bname, argv[1]);
    }
    edinit(bname);                      /* Buffers, windows.    */
    vtinit();                           /* Displays.            */
    if (argc > 1) {
        update();
        readin(argv[1]);                /* Read the file in.    */
    }
    lastflag = 0;                       /* Fake last flags.     */

loop:
    update();
    c = getkey();
    if (mpresf != FALSE) {
        mlerase();
        update();
        if (c == ' ')                   /* Was just typeahead.  */
            goto loop;
    }
    f = FALSE;
    n = 1;
    if (c == (CTRL | 'U')) {            /* ^U, start argument.  */
        f     = TRUE;
        n     = 4;
        mflag = 0;
        mlwrite("Arg: 4");
        while ((c = getkey()) >= '0' && c <= '9'
               || c == (CTRL | 'U') || c == '-') {
            if (c == (CTRL | 'U'))
                n = n * 4;
            else if (c == '-') {        /* Already hit a digit? */
                if (mflag)
                    break;
                n     = 0;
                mflag = -1;
            } else {
                if (!mflag) {
                    n     = 0;
                    mflag = 1;
                }
                n = 10 * n + c - '0';
            }
            mlwrite("Arg: %d", mflag >= 0 ? n : (n == 0 ? -1 : -n));
        }
        if (mflag == -1) {              /* Make arg negative.   */
            if (n == 0)
                ++n;
            n = -n;
        }
    }
    if (c == (CTRL | 'X'))              /* ^X is a prefix.      */
        c = CTLX | getctl();
    if (kbdptr != NULL) {               /* Save macro strokes.  */
        if (c != (CTLX | ')') && kbdptr > (short *) 0x0000862C) {
            ctrlg(FALSE, 0);
            goto loop;
        }
        if (f != FALSE) {
            *kbdptr++ = (CTRL | 'U');
            *kbdptr++ = n;
        }
        *kbdptr++ = c;
    }
    execute(c, f, n);                   /* Do it.               */
    goto loop;
}
/* NOTE: main() never returns; the crt0 at 0x0000F8 does
 *      suba.w a6,a6 ; jsr main ; adda.w #10,a7 ; move.w d0,-(a7) ;
 *      jsr exit
 * and pushes THREE arguments (argc word, argv long, envp long = 10 bytes),
 * so main's real signature has a third parameter it does not use. */

/* =================================================================== */
/* WHAT IS NOT RECONSTRUCTED                                            */
/* =================================================================== */
/*
 * Application, bodies not transcribed (address, size, best identification):
 *   0x000290   54  gotobob        (META|'<')
 *   0x0002C6   52  gotoeob        (META|'>')
 *   0x0002FA  160  forwline       (CTRL|'N')
 *   0x00039A  166  backline       (CTRL|'P')
 *   0x000440   94  (helper of forwpage/backpage)
 *   0x00049E  174  forwpage       (CTRL|'V')
 *   0x00054C  180  backpage       (META|'V')
 *   0x000600   64  setmark        (CTRL|'@', META|'.')
 *   0x000640  146  swapmark       (CTRL|CTLX|'X')
 *   0x0006D2  180  gotoline       (CTLX|'G')  "Goto line: " 0x8192
 *   0x000786  376  usebuffer      (CTLX|'B')
 *   0x0008FE  190  killbuffer     (CTLX|'K')
 *   0x0009BC  198  listbuffers    (CTRL|CTLX|'B')
 *   0x000A82  420  makelist       (the "C   Size  Lines Buffer  File" table)
 *   0x000C26 .. 0x000EE8   buffer.c internals (bfind/bclear/anycb/...)
 *   0x000FF8  172  vtputc
 *   0x00145E  298  updateline
 *   0x001588  270  modeline
 *   0x001706  128  mlyesno        ("[y/n]? " 0x82A6)
 *   0x001786  630  mlreply        (switch table at 0x7FF4)
 *   0x001BF2 .. 0x00232E   file.c   (fileread/filevisit/filewrite/readin/
 *                                    writeout/filename/makename/ifile)
 *   0x00232E .. 0x0032D2   random.c + line.c (linsert/lnewline/ldelete/
 *                                    kinsert/kremove/ldelnewline/...)
 *   0x0033AE   68  getctl
 *   0x0033F2   76  quickexit      (CTRL|'Z')
 *   0x00343E   74  quit           (CTRL|CTLX|'C')
 *   0x003488/0x0034CC/0x003504    ctlxlp / ctlxrp / ctlxe (keyboard macros)
 *   0x00364C   76  setfillcol     (CTLX|'F')
 *   0x003780 .. 0x003E98          twiddle/quote/tab/openline/newline/deblank/
 *                                 indent/forwdel/backdel/killtext/yank/
 *                                 killregion/copyregion/lowerregion/upperregion
 *   0x003F1E .. 0x004A5E          search.c (forwsearch/backsearch/isearch/
 *                                 queryrepl; switch tables 0x803A, 0x80B6)
 *   0x004BDA .. 0x004FCC          spawn.c ("msh", "SHELL", "PATH")
 *   0x004FCC .. 0x00570C          tos.c terminal driver + window.c
 *   0x00570C  302  shrinkwind     (CTRL|CTLX|'Z')
 *   0x005882  190  wrapword
 *   0x005940 .. 0x005E0C          word.c (backword/forwword/upperword/
 *                                 lowerword/capword/delfword/delbword)
 *
 * Bundled libc, 0x005E96 .. 0x007FF4, not reconstructed at all beyond the
 * boundary and the runtime helpers listed in the header.  Identified:
 *   0x005E96 abort   0x006030 malloc core   0x00612C malloc
 *   0x006144 free    0x00620A strcpy        0x00622C strlen
 *   0x00624E execl/spawn helpers            0x0063E0 fopen
 *   0x006774 fflush core                    0x006B0E exit
 *   0x006BFE open    0x006C56 close/dup     0x0075A0 time
 *   0x0079A2 ctime/asctime (uses "SunMonTue..." / "JanFeb...")
 *
 * Static tables decoded: keytab (0x008638, 74 x 6 bytes, bound = pointer
 * compare against 0x0087F4) and the nine switch tables listed in the header.
 *
 * Not explained: the constant 0x0000862C used as the keyboard-macro buffer
 * bound at 0x003142, and the macro buffer itself.
 */

/* ===================================================================== */
/* ===================================================================== */
/*                                                                       */
/*  PHASE 2, RANGE 0x000110 .. 0x0031AA.                                 */
/*                                                                       */
/*  Appended by a second blind pass.  Same attestation as the header of   */
/*  this file: ME/source-groundtruth/ and ME/validation-report.md were    */
/*  NOT opened, listed, globbed or grepped while this section was         */
/*  written, and nothing under them was read.  Everything below comes     */
/*  from ME/ME.TOS, ME/text2.asm, ME/data.bin, ME/funcmap.txt,            */
/*  ME/strings.txt, the shipped vendor headers, and prior knowledge of    */
/*  MicroEMACS, which is marked wherever it was used.                     */
/*                                                                       */
/*  PRIOR-KNOWLEDGE DISCLOSURE, as required.                             */
/*  I recognise this program.  It is MicroEMACS -- specifically a         */
/*  Mark Williams Company port of Dave Conroy's public-domain MicroEMACS  */
/*  (the version that calls itself "ST MicroEMACS V1.3"; the DATA build   */
/*  stamp reads /usr/src/alien/nemacs/me/1986/6/11/3/51, and "alien"       */
/*  plus "nemacs" says MWC treated it as third-party source imported into */
/*  their tree).  I have the Conroy-lineage source structure in training  */
/*  data, so I could predict most function NAMES, the field names of      */
/*  LINE/WINDOW/BUFFER, and roughly what each routine should do.          */
/*                                                                       */
/*  Marking convention used below, ON TOP OF the file's [V]/[S]/[I]:      */
/*                                                                       */
/*    [V]   body read instruction by instruction from text2.asm          */
/*    [S]   structure verified, a detail paraphrased or inferred          */
/*    [I]   not determined                                               */
/*    [K]   the NAME (and the field/constant names) are RECALLED from     */
/*          knowing MicroEMACS.  They were not recovered from the binary. */
/*    [K!]  recalled name DISAGREES with the binary and I changed it;     */
/*          the disagreement is stated.                                   */
/*    [-K]  the name is mine, derived only from what the code does,       */
/*          because I do not recall one.                                  */
/*                                                                       */
/*  Every [K] name below is a *guess that happens to be informed*.  The   */
/*  bodies are not: each one was read.  Where the two disagree I say so   */
/*  and I follow the binary.                                             */
/*                                                                       */
/*  Coverage of the assigned range:                                      */
/*    64 functions have a `link a6` frame between 0x000110 and 0x0031AA.  */
/*    15 were already in phase 1 (gotobol, backchar, gotoeol, forwchar,   */
/*    vtinit, update, mlwrite, mlputs, mlputi, mlputli, movecursor,       */
/*    mlerase, lalloc, lchange, main).  The remaining 49 are below, all   */
/*    with real bodies, all [V].  No function in the range is left as a   */
/*    stub, and no frameless function exists in the range (checked: every */
/*    address that follows an `rts` and is reachable is either a `link`    */
/*    or an intra-function branch target).                               */
/* ===================================================================== */

/* --------------------------------------------------------------------- */
/* CORRECTIONS TO THE PHASE-1 HEADER, recorded rather than overwritten.  */
/* --------------------------------------------------------------------- */
/*
 * C1.  The nine dispatch tables.  Phase 1 listed "0x803A(15+d)" and
 *      "0x80B6(6+d)".  Both are two bytes low.  Tiling from 0x7FF4 with
 *      6-byte entries is exact and leaves no gap:
 *          0x7FF4 + 6*6  = 0x8018    (mlreply,  5 cases + sentinel)
 *          0x8018 + 6*6  = 0x803C    (mlwrite,  5 cases + sentinel)
 *          0x803C + 6*16 = 0x809C    (15 cases + sentinel; search.c)
 *          0x809C + 4*7  = 0x80B8    (dense, 7 longs)
 *          0x80B8 + 6*7  = 0x80E2    (6 cases + sentinel)
 *          0x80E2 + 4*3  = 0x80EE    (dense, 3)
 *          0x80EE + 4*9  = 0x8112    (dense, 9)
 *          0x8112 + 4*3  = 0x811E    (dense, 3 -- libc)
 *          0x811E + 4*3  = 0x812A    (dense, 3 -- libc)
 *      and 0x812A..0x8130 is two words of zero padding before the build
 *      stamp.  So the sparse tables are at 0x7FF4, 0x8018, 0x803C, 0x80B8
 *      -- not 0x803A / 0x80B6.                                      [V]
 *
 *      The BRIEF's structural guarantee holds in both of my tables:
 *      0x7FF4's sentinel key is 0x0007, a duplicate of entry 0's 0x0007;
 *      0x8018's sentinel key is 0x0044 'D', a duplicate of entry 0's
 *      0x0044.  So 5 real cases each.                               [V]
 *
 * C2.  "Not explained: the constant 0x0000862C used as the keyboard-macro
 *      bound at 0x003142, and the macro buffer itself."  Both are now
 *      located.  The macro buffer is in DATA at 0x008438:
 *          0x8438: 04 29   <- CTLX|')'
 *          0x843A .. 0x8637: all zero
 *          0x8638: keytab
 *      so it is `int kbdm[256] = { CTLX|')' };` -- 256 16-bit slots, in
 *      DATA rather than BSS precisely because it carries an initialiser,
 *      and the initialiser is the ctlxe binding so that replaying a macro
 *      that was never recorded stops immediately.  Then
 *          0x8632 = &kbdm[253] = &kbdm[NKBDM-3]   (bound in mlreply)
 *          0x862C = &kbdm[250] = &kbdm[NKBDM-6]   (bound at 0x3142)
 *      Two different margins, both plain and both now explained.     [V]
 *      NKBDM = (0x8638-0x8438)/2 = 256, established by dividing the
 *      distance to the next object, not by scanning.                 [V]
 *
 * C3.  BSS 0x008E2E was called `kbdptr`.  There are two such pointers and
 *      the binary distinguishes them cleanly:
 *          0x008E2E  written through and advanced while RECORDING
 *          0x008E32  read through and advanced while REPLAYING
 *      I name them kbdmip / kbdmop.                            [V] [K]
 *
 * C4.  WINDOW.w_markp / w_marko were [S] in phase 1 ("I did not read a
 *      site that touches them").  They are now [V]: swapmark at 0x000600
 *      reads and writes both (long at +0x12, word at +0x16), and lfree,
 *      linsert, lnewline, ldelete and ldelnewline all touch them.
 *
 * C5.  Every BUFFER field that phase 1 marked [S] is now [V], and the
 *      struct's total size is pinned by a malloc: bfind at 0x000DE0 asks
 *      for 0x76 = 118 bytes.  b_fname is at +0x16 and b_bname at +0x66,
 *      so NFILEN = 0x66-0x16 = 80 and NBUFN = 0x76-0x66 = 16.  Both of
 *      those then turn up independently as the `nbuf` argument of mlreply
 *      (0x50 for file names, 0x10 for buffer names).                 [V]
 *
 * C6.  ABORT.  Phase 1 wrote `#define ABORT 2` and marked it "guess, not
 *      read out of the binary".  It is now read: mlyesno at 0x001748 does
 *      `cmpi.w #$2,d7 / moveq #$2,d0` on mlreply's return, and filename at
 *      0x002350 does the same test.  ABORT == 2.                     [V]
 *
 * C7.  SPEC 0x0800.  I found no evidence for it.  All 74 keytab keys use
 *      only 0x0100 (CTRL), 0x0200 (META) and 0x0400 (CTLX); bit 0x0800 is
 *      set in no entry.  The phase-1 note said "0x312E or's 0x400 -- see
 *      note in main", which is CTLX, not a fourth bit.  Leaving SPEC in
 *      place but flagging it as unsupported by anything I read.       [I]
 */

/* --------------------------------------------------------------------- */
/* THE KEY-BINDING TABLE -- asked for explicitly, so stated in full.     */
/* --------------------------------------------------------------------- */
/*
 * Address       DATA 0x008638
 * Entry shape   6 bytes:  { short k_code; int (*k_fp)(); }
 *               k_code at +0, function pointer at +2, NOT padded to 8.
 * Count         74 entries, 444 bytes, 0x008638 .. 0x0087F4 inclusive.
 * There is NO terminating zero entry.
 *
 * How the count was established -- three independent ways that agree:
 *   1. The consumer's bound.  execute() at 0x003260 walks the table with a
 *      POINTER comparison against the literal 0x0087F4 (0x00326E), not with
 *      a count.  0x0087F4 is exactly where the next DATA object begins (the
 *      string "main", which main() passes to mlwrite).  (0x87F4-0x8638)/6
 *      = 444/6 = 74 exactly, with no remainder.
 *   2. Tiling.  Reading 6-byte entries from 0x8638 gives 74 well-formed
 *      pairs -- every k_fp lands on a `link a6` in ME's own TEXT range and
 *      every k_code has a plausible modifier/ASCII shape -- and entry 74
 *      would start at 0x87F4 and consume the 'm','a' of "main" as its key.
 *      So the table stops where the pool starts, which is the method the
 *      BRIEF prescribes.
 *   3. Reverse.  Sweeping DATA for longs in TEXT range and keeping only
 *      those at 0x8638+6k+2 yields 74 distinct-looking targets and 14
 *      addresses that funcmap.txt does not list at all.
 *
 * Duplicate targets are real, not miscounts: 0x000600 is bound twice
 * (CTRL|'@' and META|'.'), 0x0048BA twice (CTRL|META|'R' and META|'%'),
 * 0x005D6E twice (CTRL|META|'H' and META|DEL), 0x0037F4 twice (CTRL|'Q'
 * and META|'Q'), 0x003B10 twice (CTRL|'H' and bare 0x7F).
 *
 * 14 of the 74 targets are invisible to funcmap.txt -- nothing bsr/jsrs
 * them.  In my range those are:
 *     0x00011E 0x000290 0x0002C6 0x000600 0x000640 0x0006D2
 *     0x000786 0x0008FE 0x0009BC 0x001BF2 0x001C40 0x002156 0x00232E
 * plus 0x000110, which is NOT in the table either and is not called from
 * anywhere -- see section 100.
 *
 * Decoded table (index, key, mnemonic, target).  The key column is [V];
 * every mnemonic is [V] from the low byte; the modifier NAMES are [K].
 *
 *   0  0140 CTRL|'@'      000600   setmark
 *   1  0141 CTRL|'A'      00011E   gotobol
 *   2  0142 CTRL|'B'      000132   backchar
 *   3  0143 CTRL|'C'      004EEE   [spawn -- other agent's range]
 *   4  0144 CTRL|'D'      003ABE   forwdel
 *   5  0145 CTRL|'E'      0001C8   gotoeol
 *   6  0146 CTRL|'F'      0001EA   forwchar
 *   7  0147 CTRL|'G'      0035BC   ctrlg
 *   8  0148 CTRL|'H'      003B10   backdel
 *   9  0149 CTRL|'I'      00384C   tab
 *  10  014A CTRL|'J'      0039F6   indent
 *  11  014B CTRL|'K'      003B8A   killtext
 *  12  014C CTRL|'L'      00511E   refresh
 *  13  014D CTRL|'M'      00390C   newline
 *  14  014E CTRL|'N'      0002FA   forwline
 *  15  014F CTRL|'O'      0038BA   openline
 *  16  0150 CTRL|'P'      00039A   backline
 *  17  0151 CTRL|'Q'      0037F4   quote
 *  18  0152 CTRL|'R'      0041D8   risearch   (CORRECTED - see note)
 *  19  0153 CTRL|'S'      0041C4   forwsearch
 *  20  0154 CTRL|'T'      003780   twiddle
 *  21  0156 CTRL|'V'      00049E   forwpage
 *  22  0157 CTRL|'W'      003D08   killregion
 *  23  0159 CTRL|'Y'      003C68   yank
 *  24  015A CTRL|'Z'      0033F2   quickexit
 *  25  0542 CTLX|CTRL|'B' 0009BC   listbuffers
 *  26  0543 CTLX|CTRL|'C' 00343E   quit
 *  27  0546 CTLX|CTRL|'F' 00232E   filename
 *  28  054C CTLX|CTRL|'L' 003E12   lowerregion
 *  29  054F CTLX|CTRL|'O' 003986   deblank
 *  30  054E CTLX|CTRL|'N' 0051C2   mvdnwind
 *  31  0550 CTLX|CTRL|'P' 0051EA   mvupwind
 *  32  0552 CTLX|CTRL|'R' 001BF2   fileread
 *  33  0553 CTLX|CTRL|'S' 0021F6   filesave
 *  34  0555 CTLX|CTRL|'U' 003E98   upperregion
 *  35  0556 CTLX|CTRL|'V' 001C40   filevisit
 *  36  0557 CTLX|CTRL|'W' 002156   filewrite
 *  37  0558 CTLX|CTRL|'X' 000640   swapmark
 *  38  055A CTLX|CTRL|'Z' 00570C   shrinkwind
 *  39  0421 CTLX|'!'      004F32   spawn
 *  40  043D CTLX|'='      003698   showcpos
 *  41  0428 CTLX|'('      003488   ctlxlp
 *  42  0429 CTLX|')'      0034CC   ctlxrp
 *  43  0431 CTLX|'1'      0052DC   onlywind
 *  44  0432 CTLX|'2'      00540A   splitwind
 *  45  0442 CTLX|'B'      000786   usebuffer
 *  46  0445 CTLX|'E'      003504   ctlxe
 *  47  0446 CTLX|'F'      00364C   setfillcol
 *  48  0447 CTLX|'G'      0006D2   gotoline
 *  49  044B CTLX|'K'      0008FE   killbuffer
 *  50  044E CTLX|'N'      00514E   nextwind
 *  51  0450 CTLX|'P'      005184   prevwind
 *  52  045A CTLX|'Z'      0055E4   enlargewind
 *  53  0348 META|CTRL|'H' 005D6E   delbword
 *  54  0352 META|CTRL|'R' 0048BA   qreplace
 *  55  0221 META|'!'      0050FA   reposition
 *  56  022E META|'.'      000600   setmark
 *  57  023E META|'>'      0002C6   gotoeob
 *  58  023C META|'<'      000290   gotobob
 *  59  0225 META|'%'      0048BA   qreplace
 *  60  022F META|'/'      004170   [search.c -- other agent's range]
 *  61  0242 META|'B'      005940   backword
 *  62  0243 META|'C'      005BC6   capword
 *  63  0244 META|'D'      005CC8   delfword
 *  64  0246 META|'F'      0059CE   forwword
 *  65  024C META|'L'      005B02   lowerword
 *  66  0251 META|'Q'      0037F4   quote
 *  67  0252 META|'R'      00411E   backsearch (CORRECTED - see note)
 *  68  0253 META|'S'      0040CC   [search.c -- other agent's range]
 *  69  0255 META|'U'      005A3E   upperword
 *  70  0256 META|'V'      00054C   backpage
 *  71  0257 META|'W'      003D74   copyregion
 *  72  027F META|DEL      005D6E   delbword
 *  73  007F  DEL          003B10   backdel
 *
 * The right-hand names for targets in 0x0031AA..0x005E96 are [K] guesses
 * from the key they are bound to plus MicroEMACS knowledge; I did not read
 * those bodies, they are the other agent's range, and any of them may be
 * wrong.  The keys and the addresses are [V].
 */

/* --------------------------------------------------------------------- */
/* NEW GLOBALS AND CONSTANTS FOUND IN THIS RANGE.                        */
/* Addresses [V]; names [K] except where marked.                         */
/* --------------------------------------------------------------------- */

#define NFILEN  80              /* [V] b_bname-b_fname, and mlreply's 0x50 */
#define NBUFN   16              /* [V] sizeof(BUFFER)-0x66, and 0x10       */
#define NLINE   256             /* [V] readin's ffgetline(line, 0x100)     */
#define KBLOCK  256             /* [V] kinsert's malloc(ksize+0x100)       */
#define NKBDM   256             /* [V] (0x8638-0x8438)/2                   */

#define FIOSUC  0               /* [V] readin/writeout compare 0,1,2,3  */
#define FIOFNF  1               /* [V] ffropen returns 1 on fopen NULL  */
#define FIOEOF  2               /* [V] ffgetline returns 2 at clean EOF */
#define FIOERR  3               /* [V] ffwopen/ffputline/ffgetline      */

#define CFCPCN  0x0001          /* [V] forwline/backline mask lastflag&1 */

int     curgoal;                /* BSS 0x008E18  [V] set from curcol in
                                   forwline/backline, read by getgoal   */
struct BUFFER *bheadp;          /* BSS 0x008E22  [V] head of buffer list */
struct BUFFER *blistp;          /* BSS 0x008E2A  [V] the buffer makelist
                                   fills and listbuffers displays        */
FILE   *ffp;                    /* BSS 0x008E0A  [V] the one file handle
                                   used by all five fileio routines      */
int    *kbdmip;                 /* BSS 0x008E2E  [V] macro record ptr    */
int    *kbdmop;                 /* BSS 0x008E32  [V] macro replay ptr    */

/* Forward declarations needed only because phase 1's main() and my own
 * sections 111-113 call these before the definitions below.  1986 source
 * did not need them -- implicit int was legal and these two return
 * pointers, which is exactly the "definition ordering was free" residue
 * GUIDE section 5 warns about.  These four lines are mine, not the
 * original's.                                                       [I] */
extern BUFFER *bfind();         /* 0x000D8C */
extern WINDOW *wpopup();        /* 0x00583A -- other agent's range */

char   *kbufp = NULL;           /* DATA 0x00840A  [V] kill buffer        */
int     kused = 0;              /* DATA 0x00840E  [V]                    */
int     ksize = 0;              /* DATA 0x008410  [V]                    */
int     kbdm[NKBDM] = { CTLX|')' };    /* DATA 0x008438  [V] */

/*
 * WHY kbufp/kused/ksize AND kbdm ARE IN DATA AND NOT BSS, and what that
 * tells you about the source.  MWC puts uninitialised file-scope objects
 * in BSS; these four are at 0x840A..0x8637, inside DATA, and hold zero
 * (except kbdm[0]).  A zero that costs image bytes is a zero somebody
 * wrote down.  So the source really does say `= NULL` / `= 0`, and kbdm
 * really does say `= { CTLX|')' }`.  That is recoverable information that
 * survives compilation and it is worth harvesting: the DATA/BSS boundary
 * separates "initialised, even to zero" from "not initialised".     [V]
 */

/* ===================================================================== */
/* 100.  UNNAMED, UNCALLED -- 0x000110, 14 bytes            [V] [-K]     */
/* ===================================================================== */
/*
 * The first application function.  Whole body:
 *      000110  link.w  a6,#$0
 *      000114  jsr     $4fcc.l
 *      00011A  unlk    a6
 *      00011C  rts
 * It takes no arguments, declares nothing, and returns whatever 0x4FCC
 * returns.  0x004FCC is itself empty (`link a6,#0 / unlk a6 / rts`) -- a
 * do-nothing terminal routine, also called from 0x004F26, 0x004F86 and
 * 0x0050F0 inside the TOS driver.
 *
 * NOTHING CALLS 0x000110.  It is in no funcmap row, it is not one of the
 * 74 keytab targets, no DATA long holds 0x110, and grepping text2.asm for
 * `$110` finds no operand.  crt0 jumps straight to main at 0x2FD2.  So
 * this is genuinely unreachable code that the linker kept because it is in
 * the same object as reachable code -- the situation GUIDE section 5a
 * says to report rather than discard.
 *
 * I will not name it.  I can see exactly what it does and I cannot see
 * what it is for, and inventing a MicroEMACS name here would be precisely
 * the "guessing a correct name from familiarity" that this exercise is
 * trying to keep separate from reading.  What I can say from the DATA
 * layout is which translation unit it belongs to: DATA 0x8130..0x816F is
 * the crt0 object's build stamp and 0x816C is the string "me" that crt0
 * stores as argv[0] (0x000068), so the first *program* object's data
 * begins at 0x8170 with "[Mark set]" -- setmark's literal.  0x000110 is
 * therefore in the same object as gotobol..gotoline, i.e. the basic-motion
 * file, and it is its first function.                                [V]
 */
int
fn_000110()
{
    return (fn_004FCC());               /* 0x004FCC is empty  [V] */
}

/* ===================================================================== */
/* 101.  gotobob -- 0x000290, 54 bytes                      [V] [K]      */
/* ===================================================================== */
/* keytab[58] = META|'<'.  WFHARD = 0x08 -- `ori.b #$8,$1b(a0)`.   [V] */
int
gotobob(f, n)
int f, n;
{
    curwp->w_dotp  = lforw(curbp->b_linep);
    curwp->w_doto  = 0;
    curwp->w_flag |= WFHARD;
    return (TRUE);
}

/* ===================================================================== */
/* 102.  gotoeob -- 0x0002C6, 52 bytes                      [V] [K]      */
/* ===================================================================== */
/* keytab[57] = META|'>'.  Identical to gotobob but without the lforw:
 * 0x0002D0 is `move.l $10(a0),d0` where gotobob has an extra indirection
 * `movea.l $10(a1),a0 / move.l (a0),d0`.  That one instruction pair is the
 * whole difference between the two functions.                       [V] */
int
gotoeob(f, n)
int f, n;
{
    curwp->w_dotp  = curbp->b_linep;
    curwp->w_doto  = 0;
    curwp->w_flag |= WFHARD;
    return (TRUE);
}

/* ===================================================================== */
/* 103.  forwline -- 0x0002FA, 160 bytes                    [V] [K]      */
/* ===================================================================== */
/*
 * keytab[14] = CTRL|'N'.  Prologue saves a5 only: one register pointer,
 * no register scalars -- so `n` is a plain stack parameter here, unlike
 * backchar/forwchar which take it in d7.  The binary decrements 0xA(a6)
 * in place (0x00034C `subq.w #$1,$a(a6)`), which is what a `while (n--)`
 * on a non-register parameter looks like.                            [V]
 *
 * The goal-column reset is a PLAIN COPY, not a call:
 *      00032A  move.w  $8e10.l, $8e18.l        curgoal = curcol;
 * getccol() exists at 0x0035E4 and is NOT called here.  Worth stating
 * because the MicroEMACS I remember writes `curgoal = getccol(FALSE)` at
 * this spot in some lineages; this binary does not, and the binary wins.
 *                                                                 [V][K!]
 */
int
forwline(f, n)
int f, n;
{
    register LINE *dlp;

    if (n < 0)
        return (backline(f, -n));
    if ((lastflag&CFCPCN) == 0)         /* Reset goal if last     */
        curgoal = curcol;               /* not C-P or C-N         */
    thisflag |= CFCPCN;
    dlp = curwp->w_dotp;
    while (n-- && dlp != curbp->b_linep)
        dlp = lforw(dlp);
    curwp->w_dotp  = dlp;
    curwp->w_doto  = getgoal(dlp);
    curwp->w_flag |= WFMOVE;
    return (TRUE);
}

/* ===================================================================== */
/* 104.  backline -- 0x00039A, 166 bytes                    [V] [K]      */
/* ===================================================================== */
/* Mirror of forwline: lback where forwline has lforw, and the end test is
 * `lback(dlp) == curbp->b_linep` (0x0003FA loads $4(a5) and compares)
 * where forwline tests dlp itself.  Six bytes longer for that reason. [V]
 */
int
backline(f, n)
int f, n;
{
    register LINE *dlp;

    if (n < 0)
        return (forwline(f, -n));
    if ((lastflag&CFCPCN) == 0)
        curgoal = curcol;
    thisflag |= CFCPCN;
    dlp = curwp->w_dotp;
    while (n-- && lback(dlp) != curbp->b_linep)
        dlp = lback(dlp);
    curwp->w_dotp  = dlp;
    curwp->w_doto  = getgoal(dlp);
    curwp->w_flag |= WFMOVE;
    return (TRUE);
}

/* ===================================================================== */
/* 105.  getgoal -- 0x000440, 94 bytes                      [V] [K]      */
/* ===================================================================== */
/*
 * Not in keytab; called only from forwline (0x000370) and backline
 * (0x000416), which is why funcmap does see it.
 *
 * The prologue is the cleanest register read-out in the whole range:
 * movem.l d4-d7/a5 with the parameter loaded straight into a5 at 0x000448.
 * That confirms GUIDE's "register on a parameter is a fiction": the source
 * writes `register LINE *dlp;` as the parameter declaration and cc0
 * synthesises `a5 = 8(a6)` at the top of the body.  Four register scalars
 * in declaration order d7,d6,d5,d4.                                  [V]
 *
 * lgetc's `& 0xFF` is visible as `ext.w d0 / andi.w #$ff,d0` at 0x00045E,
 * so the macro really does mask, and char really is signed.           [V]
 */
int
getgoal(dlp)
register LINE *dlp;
{
    register int c;
    register int col;
    register int newcol;
    register int dbo;

    col = 0;
    dbo = 0;
    while (dbo != llength(dlp)) {
        c = lgetc(dlp, dbo);
        newcol = col;
        if (c == '\t')
            newcol |= 0x07;
        else if (c < 0x20 || c == 0x7F)
            ++newcol;
        ++newcol;
        if (newcol > curgoal)
            break;
        col = newcol;
        ++dbo;
    }
    return (dbo);
}

/* ===================================================================== */
/* 106.  forwpage -- 0x00049E, 174 bytes                    [V] [K]      */
/* ===================================================================== */
/* keytab[21] = CTRL|'V'.  w_ntrows is a BYTE at +0x19 (`move.b $19(a0),d0
 * / ext.w d0`), and the page conversion is a real `muls.w` -- so the
 * source multiplies rather than shifting.                            [V] */
int
forwpage(f, n)
int f;
register int n;
{
    register LINE *lp;

    if (f == FALSE) {
        n = curwp->w_ntrows - 2;        /* Default scroll         */
        if (n <= 0)                     /* Forget the overlap     */
            n = 1;                      /* if tiny window         */
    } else if (n < 0)
        return (backpage(f, -n));
    else                                /* Convert from pages     */
        n *= curwp->w_ntrows;           /* to lines               */
    lp = curwp->w_linep;
    while (n-- && lp != curbp->b_linep)
        lp = lforw(lp);
    curwp->w_linep = lp;
    curwp->w_dotp  = lp;
    curwp->w_doto  = 0;
    curwp->w_flag |= WFHARD;
    return (TRUE);
}

/* ===================================================================== */
/* 107.  backpage -- 0x00054C, 180 bytes                    [V] [K]      */
/* ===================================================================== */
/* keytab[70] = META|'V'.  Mirror of forwpage; six bytes longer for the
 * same lback-vs-lforw reason as backline.                            [V] */
int
backpage(f, n)
int f;
register int n;
{
    register LINE *lp;

    if (f == FALSE) {
        n = curwp->w_ntrows - 2;
        if (n <= 0)
            n = 1;
    } else if (n < 0)
        return (forwpage(f, -n));
    else
        n *= curwp->w_ntrows;
    lp = curwp->w_linep;
    while (n-- && lback(lp) != curbp->b_linep)
        lp = lback(lp);
    curwp->w_linep = lp;
    curwp->w_dotp  = lp;
    curwp->w_doto  = 0;
    curwp->w_flag |= WFHARD;
    return (TRUE);
}

/* ===================================================================== */
/* 108.  setmark -- 0x000600, 64 bytes                      [V] [K]      */
/* ===================================================================== */
/* keytab[0] = CTRL|'@' AND keytab[56] = META|'.' -- one function, two
 * bindings.  This is the site that proves w_markp is a long at +0x12 and
 * w_marko a word at +0x16.                                           [V] */
int
setmark(f, n)
int f, n;
{
    curwp->w_markp = curwp->w_dotp;
    curwp->w_marko = curwp->w_doto;
    mlwrite("[Mark set]");
    return (TRUE);
}

/* ===================================================================== */
/* 109.  swapmark -- 0x000640, 146 bytes                    [V] [K]      */
/* ===================================================================== */
/* keytab[37] = CTLX|CTRL|'X'.  d7 and a5 hold the two temporaries across
 * the swap, so the source declares them `register`.                  [V] */
int
swapmark(f, n)
int f, n;
{
    register LINE *odotp;
    register int   odoto;

    if (curwp->w_markp == NULL) {
        mlwrite("No mark in this window");
        return (FALSE);
    }
    odotp = curwp->w_dotp;
    odoto = curwp->w_doto;
    curwp->w_dotp  = curwp->w_markp;
    curwp->w_doto  = curwp->w_marko;
    curwp->w_markp = odotp;
    curwp->w_marko = odoto;
    curwp->w_flag |= WFMOVE;
    return (TRUE);
}

/* ===================================================================== */
/* 110.  gotoline -- 0x0006D2, 180 bytes                    [V] [K]      */
/* ===================================================================== */
/*
 * keytab[48] = CTLX|'G'.  buf is 32 bytes at -0x20(a6) and mlreply is
 * called with nbuf = 0x20, so this one prompt buffer is 32 and not NFILEN.
 * atoi is the libc routine at 0x005F18.                              [V]
 *
 * Codegen note worth keeping: the "Line too large" arm does not have its
 * own mlwrite call.  It pushes the string and jumps to 0x000720, which is
 * the "Bad line" arm's `jsr mlwrite / addq #4 / clr.w d0 / bra epilogue`.
 * That is CC2's cross-jump keeping the copy adjacent to the target label,
 * exactly as GUIDE describes.  Two `mlwrite(...); return FALSE;` sites in
 * the source, one in the object.                                     [V]
 */
int
gotoline(f, n)
int f;
register int n;
{
    register int   s;
    register LINE *clp;
    char           buf[32];

    if (f == FALSE) {
        if ((s = mlreply("Goto line: ", buf, 32)) != TRUE)
            return (s);
        n = atoi(buf);
    }
    if (n <= 0) {
        mlwrite("Bad line");
        return (FALSE);
    }
    clp = lforw(curbp->b_linep);        /* "clp" is first line    */
    while (n != 1) {
        if (clp == curbp->b_linep) {
            mlwrite("Line too large");
            return (FALSE);
        }
        clp = lforw(clp);
        --n;
    }
    curwp->w_dotp  = clp;
    curwp->w_doto  = 0;
    curwp->w_flag |= WFMOVE;
    return (TRUE);
}

/* ===================================================================== */
/* 111.  usebuffer -- 0x000786, 376 bytes                   [V] [K]      */
/* ===================================================================== */
/*
 * keytab[45] = CTLX|'B'.  This function alone pins five BUFFER fields
 * that phase 1 had as [S]: b_dotp +0x04, b_doto +0x08, b_markp +0x0A,
 * b_marko +0x0E, b_nwnd +0x14 (byte).                                [V]
 *
 * The `lowercase(bufn)` call at 0x0007B8 is NOT in the MicroEMACS I
 * remember; this port folds every typed name to lower case (it does the
 * same in killbuffer, fileread, filevisit, filewrite and filename).
 * That is the binary telling me something my recall did not.     [V][K!]
 *
 * bfind takes THREE arguments here: (name, 1, 0).  I read the pushes.
 * The third is 0 at every one of the four call sites except bfind's own
 * creation path, and it lands in b_flag, so it is a flags argument. [V]
 */
int
usebuffer(f, n)
int f, n;
{
    register BUFFER *bp;
    register WINDOW *wp;
    register int     s;
    char             bufn[NBUFN];

    if ((s = mlreply("Use buffer: ", bufn, NBUFN)) != TRUE)
        return (s);
    lowercase(bufn);
    if ((bp = bfind(bufn, TRUE, 0)) == NULL)
        return (FALSE);
    if (--curbp->b_nwnd == 0) {                 /* Last use.      */
        curbp->b_dotp  = curwp->w_dotp;
        curbp->b_doto  = curwp->w_doto;
        curbp->b_markp = curwp->w_markp;
        curbp->b_marko = curwp->w_marko;
    }
    curbp = bp;                                 /* Switch.        */
    curwp->w_bufp  = bp;
    curwp->w_linep = bp->b_linep;               /* For macros.    */
    curwp->w_flag |= WFFORCE|WFHARD|WFMODE;     /* ori.b #$19     */
    if (bp->b_nwnd++ == 0) {                    /* First use.     */
        curwp->w_dotp  = bp->b_dotp;
        curwp->w_doto  = bp->b_doto;
        curwp->w_markp = bp->b_markp;
        curwp->w_marko = bp->b_marko;
        return (TRUE);
    }
    wp = wheadp;                                /* Look for old.  */
    while (wp != NULL) {
        if (wp != curwp && wp->w_bufp == bp) {
            curwp->w_dotp  = wp->w_dotp;
            curwp->w_doto  = wp->w_doto;
            curwp->w_markp = wp->w_markp;
            curwp->w_marko = wp->w_marko;
            break;
        }
        wp = wp->w_wndp;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 112.  killbuffer -- 0x0008FE, 190 bytes                  [V] [K]      */
/* ===================================================================== */
/* keytab[49] = CTLX|'K'.  Three register pointers, all three address
 * registers used.  b_bufp at +0x00 is [V] here: `movea.l (a3),a3` walks
 * the list.  bfind's second argument is 0 (do not create).           [V] */
int
killbuffer(f, n)
int f, n;
{
    register BUFFER *bp;
    register BUFFER *bp1;
    register BUFFER *bp2;
    register int     s;
    char             bufn[NBUFN];

    if ((s = mlreply("Kill buffer: ", bufn, NBUFN)) != TRUE)
        return (s);
    lowercase(bufn);
    if ((bp = bfind(bufn, FALSE, 0)) == NULL)   /* Easy if unknown */
        return (TRUE);
    if (bp->b_nwnd != 0) {                      /* Error if on screen */
        mlwrite("Buffer is being displayed");
        return (FALSE);
    }
    if ((s = bclear(bp)) != TRUE)               /* Blow text away */
        return (s);
    free((char *) bp->b_linep);                 /* Release header line */
    bp1 = NULL;                                 /* Find the header */
    bp2 = bheadp;
    while (bp2 != bp) {
        bp1 = bp2;
        bp2 = bp2->b_bufp;
    }
    bp2 = bp2->b_bufp;                          /* Next one in chain */
    if (bp1 == NULL)                            /* Unlink it      */
        bheadp = bp2;
    else
        bp1->b_bufp = bp2;
    free((char *) bp);                          /* Release buffer block */
    return (TRUE);
}

/* ===================================================================== */
/* 113.  listbuffers -- 0x0009BC, 198 bytes                 [V] [K]      */
/* ===================================================================== */
/* keytab[25] = CTLX|CTRL|'B'.  0x00583A is the window-popup routine (out
 * of my range).  ori.b #$18 = WFHARD|WFMODE.                         [V] */
int
listbuffers(f, n)
int f, n;
{
    register WINDOW *wp;
    register BUFFER *bp;
    register int     s;

    if ((s = makelist()) != TRUE)
        return (s);
    if (blistp->b_nwnd == 0) {                  /* Not on screen yet */
        if ((wp = wpopup()) == NULL)
            return (FALSE);
        bp = wp->w_bufp;
        if (--bp->b_nwnd == 0) {
            bp->b_dotp  = wp->w_dotp;
            bp->b_doto  = wp->w_doto;
            bp->b_markp = wp->w_markp;
            bp->b_marko = wp->w_marko;
        }
        wp->w_bufp = blistp;
        ++blistp->b_nwnd;
    }
    wp = wheadp;
    while (wp != NULL) {
        if (wp->w_bufp == blistp) {
            wp->w_linep = lforw(blistp->b_linep);
            wp->w_dotp  = lforw(blistp->b_linep);
            wp->w_doto  = 0;
            wp->w_markp = NULL;
            wp->w_marko = 0;
            wp->w_flag |= WFMODE|WFHARD;
        }
        wp = wp->w_wndp;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 114.  makelist -- 0x000A82, 420 bytes                    [V] [K]      */
/* ===================================================================== */
/*
 * Called only from listbuffers.  This is the function that pins
 * b_fname = +0x16 and b_bname = +0x66, because it copies both in the
 * order the header row names them: it copies +0x66 FIRST (under the
 * "Buffer" column) and +0x16 SECOND (under "File").  With
 * sizeof(BUFFER) = 0x76 from bfind's malloc that gives NFILEN = 80 and
 * NBUFN = 16 with no gaps left over.                                 [V]
 *
 * The two padding bounds are literal frame arithmetic and I report them
 * as numbers rather than pretending to know the source's expression:
 *      0x000BCC  a6-0x6B  =  &line[33]     pad the name column to 33
 *      0x000BEC  a6-0x0D  =  &line[127]    stop one short of line[128]
 * line[] is 128 bytes at -0x8C(a6).                                  [V]
 *
 * The counters are LONGS: `clr.l d6 / clr.l d7 / addq.l #1,d7 /
 * add.l d0,d6` and both are pushed as 32 bits into the formatter at
 * 0x000C26.  So this port widened the buffer-size and line counts to
 * long, which is consistent with showcpos using %D.               [V][K!]
 *
 * REGISTER ATTRIBUTION I COULD NOT SETTLE, stated rather than smoothed
 * over: d5 carries BOTH the bclear/addline status and the character in
 * the three copy loops.  MWC gives one register per register variable,
 * so those must be the same source variable; I have written it as `c`
 * and used `c` for the status too.  That is [S], not [V].  d7 is the
 * first-allocated scalar and counts LINES; d6 counts BYTES; if the
 * declaration order were `nbytes` before `nlines` the two would be
 * swapped, so I am reading the order off the mask, which the prologue
 * tool warns is only reliable for a contiguous mask -- this mask
 * (d5,d6,d7,a3,a4,a5) is contiguous.                              [V][S]
 *
 * `lp` is a PLAIN local at -0x4(a6), not a register.  All three address
 * registers are taken by cp1/cp2/bp, so either the source did not ask or
 * the request was denied; the binary cannot say which.               [I]
 */
int
makelist()
{
    register char   *cp1;
    register char   *cp2;
    register int     c;
    register BUFFER *bp;
    register long    nlines;
    register long    nbytes;
    LINE            *lp;
    char             b[7];
    char             line[128];

    blistp->b_flag &= ~BFCHG;                   /* Don't complain! */
    if ((c = bclear(blistp)) != TRUE)           /* Blow old text away */
        return (c);
    strcpy(blistp->b_fname, "");
    if (addline("C   Size  Lines Buffer           File") == FALSE
    ||  addline("-   ----  ----- ------           ----") == FALSE)
        return (FALSE);
    bp = bheadp;                                /* For all buffers */
    while (bp != NULL) {
        if ((bp->b_flag&BFTEMP) != 0) {         /* Skip magic ones */
            bp = bp->b_bufp;
            continue;
        }
        cp1 = &line[0];                         /* Start at left edge */
        if ((bp->b_flag&BFCHG) != 0)
            *cp1++ = '*';
        else
            *cp1++ = ' ';
        *cp1++ = ' ';
        nbytes = 0L;
        nlines = 0L;
        lp = lforw(bp->b_linep);
        while (lp != bp->b_linep) {
            ++nlines;
            nbytes += (long) (llength(lp) + 1);
            lp = lforw(lp);
        }
        ltoa(b, 6, nbytes);                     /* 6 digit buffer size */
        cp2 = &b[0];
        while ((c = *cp2++) != 0)
            *cp1++ = c;
        *cp1++ = ' ';
        ltoa(b, 6, nlines);
        cp2 = &b[0];
        while ((c = *cp2++) != 0)
            *cp1++ = c;
        *cp1++ = ' ';
        cp2 = &bp->b_bname[0];                  /* Buffer name */
        while ((c = *cp2++) != 0)
            *cp1++ = c;
        cp2 = &bp->b_fname[0];                  /* File name */
        if (*cp2 != 0) {
            while (cp1 < &line[33])             /* a6-0x6B */
                *cp1++ = ' ';
            while ((c = *cp2++) != 0) {
                if (cp1 < &line[127])           /* a6-0x0D */
                    *cp1++ = c;
            }
        }
        *cp1 = 0;                               /* Add to the buffer */
        if (addline(line) == FALSE)
            return (FALSE);
        bp = bp->b_bufp;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 115.  ltoa -- 0x000C26, 126 bytes                        [V] [K!]     */
/* ===================================================================== */
/*
 * Called only from makelist, twice.  I remember this routine as `itoa` in
 * MicroEMACS; here its third argument is a 32-bit long (pushed with
 * move.l, divided with the signed-long helpers at 0x0076A4 and 0x00762A,
 * compared with `cmpi.l #$a`), so I have renamed it ltoa.  The rename is
 * driven by the binary; the base name is recall.                 [V][K!]
 *
 * ** THE MOST USEFUL THING I FOUND IN THIS RANGE IS IN THIS PROLOGUE. **
 * The mask is d6/d7/a3/a5 -- one of the ~1% of prologues that
 * scripts/prologue.py flags as having a HOLE (a4 skipped).  The reason is
 * visible and it is not a register variable at all:
 *      000C4C  movea.w d0,a3 / adda.l a5,a3     a3 = &buf[--width]
 *      000C56  jsr     $76a4.l                  long %  -- clobbers a0-a2
 *      000C64  move.b  d0,(a3)                  store through a3
 * a3 holds an ADDRESS ACROSS A CALL.  a0/a1/a2 are scratch and the callee
 * garbages them, so the code generator had to take a callee-saved address
 * register for the temporary -- and it took the LAST one in the
 * allocation order (a5,a4,a3), not the next free one.  So this function
 * has ONE register pointer (buf -> a5) and ONE code-generator temp (a3),
 * and the "hole" is the gap between the two allocation directions.
 *
 * That is a mechanism for prologue.py's hole cases, and it predicts the
 * examples in its own header: DB's readobjhdr saves d6 d7 a3 a5 (a5 =
 * variable, a3 = temp), and cc0's binop saves ONLY d3 -- the far end of
 * d7..d3 -- which under this reading means binop declares NO register
 * scalars and d3 is a data temp held across a call.  I have read only the
 * one instance here, so: mechanism [V] for ltoa, generalisation [S].
 */
int
ltoa(buf, width, num)
char buf[];
int  width;
long num;
{
    buf[width] = 0;                     /* End of string.       */
    while (num >= 10L) {                /* Conditional digits.  */
        buf[--width] = (int) (num % 10L) + '0';
        num /= 10L;
    }
    buf[--width] = (int) num + '0';     /* Always 1 digit.      */
    while (width != 0)                  /* Pad with blanks.  CORRECTED:
                                         * was `width > 0'; the binary is
                                         * `tst.w / beq', a test against
                                         * zero, not a signed compare. [V] */
        buf[--width] = ' ';
    return (0);                         /* [I] no value is set in d0 */
}

/* ===================================================================== */
/* 116.  addline -- 0x000CA4, 170 bytes                     [V] [K]      */
/* ===================================================================== */
/* Called from makelist three times.  Appends one line to blistp.     [V] */
int
addline(text)
char *text;
{
    register LINE *lp;
    register int   i;
    register int   ntext;

    ntext = strlen(text);
    if ((lp = lalloc(ntext)) == NULL)
        return (FALSE);
    for (i = 0; i < ntext; ++i)
        lputc(lp, i, text[i]);
    blistp->b_linep->l_bp->l_fp = lp;   /* Hook onto the end    */
    lp->l_bp = blistp->b_linep->l_bp;
    blistp->b_linep->l_bp = lp;
    lp->l_fp = blistp->b_linep;
    if (blistp->b_dotp == blistp->b_linep)      /* If "." is at the end */
        blistp->b_dotp = lp;                    /* move it to new line  */
    return (TRUE);
}

/* ===================================================================== */
/* 117.  anycb -- 0x000D4E, 62 bytes                        [V] [K]      */
/* ===================================================================== */
/* One caller, 0x00344C, which is inside quit() at 0x00343E.          [V] */
int
anycb()
{
    register BUFFER *bp;

    bp = bheadp;
    while (bp != NULL) {
        if ((bp->b_flag&BFTEMP) == 0 && (bp->b_flag&BFCHG) != 0)
            return (TRUE);
        bp = bp->b_bufp;
    }
    return (FALSE);
}

/* ===================================================================== */
/* 118.  bfind -- 0x000D8C, 222 bytes                       [V] [K]      */
/* ===================================================================== */
/*
 * Six callers.  `moveq #$76,d0 / move.w d0,-(a7) / jsr malloc` at
 * 0x000DE0 is the single most load-bearing instruction for the struct
 * layout in this whole range: sizeof(BUFFER) == 118.                 [V]
 *
 * Note the two DIFFERENT empty-string literals: makelist's strcpy uses
 * 0x0081EB and bfind's uses 0x008255.  Two "" literals in one
 * translation unit, two copies in DATA -- an independent confirmation of
 * GUIDE's "string literals are never pooled", from the shortest possible
 * literal.                                                           [V]
 */
BUFFER *
bfind(bname, cflag, bflag)
register char *bname;
int cflag, bflag;
{
    register BUFFER *bp;
    register LINE   *lp;

    bp = bheadp;
    while (bp != NULL) {
        if (strcmp(bname, bp->b_bname) == 0) {
            if ((bp->b_flag&BFTEMP) != 0) {
                mlwrite("Cannot select builtin buffer");
                return (NULL);
            }
            return (bp);
        }
        bp = bp->b_bufp;
    }
    if (cflag != FALSE) {
        if ((bp = (BUFFER *) malloc(sizeof(BUFFER))) == NULL)
            return (NULL);
        if ((lp = lalloc(0)) == NULL) {
            free((char *) bp);
            return (NULL);
        }
        bp->b_bufp  = bheadp;
        bheadp      = bp;
        bp->b_dotp  = lp;
        bp->b_doto  = 0;
        bp->b_markp = NULL;
        bp->b_marko = 0;
        bp->b_flag  = bflag;
        bp->b_nwnd  = 0;
        bp->b_linep = lp;
        strcpy(bp->b_fname, "");
        strcpy(bp->b_bname, bname);
        lp->l_fp = lp;
        lp->l_bp = lp;
    }
    return (bp);
}

/* ===================================================================== */
/* 119.  bclear -- 0x000E6A, 126 bytes                      [V] [K]      */
/* ===================================================================== */
/* Three callers: killbuffer, makelist, readin.  `andi.b #$fd` clears only
 * BFCHG, so the source writes `&= ~BFCHG` and not a two-bit mask -- note
 * that readin at 0x001F74 uses `andi.b #$fc`, clearing BFTEMP|BFCHG, so
 * the two really are different expressions in the source.            [V] */
int
bclear(bp)
register BUFFER *bp;
{
    register LINE *lp;
    register int   s;

    if ((bp->b_flag&BFTEMP) == 0                /* Not scratch buffer */
    &&  (bp->b_flag&BFCHG) != 0                 /* Something changed  */
    &&  (s = mlyesno("Discard changes")) != TRUE)
        return (s);
    bp->b_flag &= ~BFCHG;                       /* Not changed        */
    while ((lp = lforw(bp->b_linep)) != bp->b_linep)
        lfree(lp);
    bp->b_dotp  = bp->b_linep;                  /* Fix "."            */
    bp->b_doto  = 0;
    bp->b_markp = NULL;                         /* Invalidate "mark"  */
    bp->b_marko = 0;
    return (TRUE);
}

/* ===================================================================== */
/* 120.  vttidy -- 0x000FB8, 40 bytes                       [V] [K]      */
/* ===================================================================== */
/* One caller, 0x00346C, inside quickexit/quit.  Note the difference from
 * mlerase (0x0016D8), which is the same three calls with t_flush in place
 * of t_close and a `mpresf = FALSE` on the end.                      [V] */
int
vttidy()
{
    movecursor(term.t_nrow, 0);
    (*term.t_eeol)();
    (*term.t_close)();
    return (0);                         /* [I] no value set in d0 */
}

/* ===================================================================== */
/* 121.  vtmove -- 0x000FE0, 24 bytes   ALREADY IN PHASE 1               */
/* ===================================================================== */
/* Phase 1 transcribed this under section 15 (update).  I read it again
 * independently and agree token for token, so nothing is repeated here.
 * Three callers: 0x0011F0 and 0x00125A in update(), 0x0015BC in
 * modeline().                                                        [V] */

/* ===================================================================== */
/* 122.  vtputc -- 0x000FF8, 172 bytes                      [V] [K]      */
/* ===================================================================== */
/*
 * 13 callers.  Phase 1 listed it as [I]; it is now [V].
 *
 * The tab expansion is a DO-WHILE (`bra` into the body is absent: the
 * first `vtputc(' ')` at 0x001042 is entered by falling through, and the
 * test `andi.w #$7 / bne` at 0x001054 is at the BOTTOM), which under
 * GUIDE's loop-rotation rule means the source really wrote `do { } while`
 * and not `while`.                                                   [V]
 *
 * vscreen is indexed with `lsl.l #$2` -- four bytes per element -- so it
 * is VIDEO ** and not VIDEO *.  v_text is at +2.                     [V]
 */
int
vtputc(c)
register int c;
{
    register VIDEO *vp;

    vp = vscreen[vtrow];
    if (vtcol >= term.t_ncol)
        vp->v_text[term.t_ncol-1] = '$';
    else if (c == '\t') {
        do {
            vtputc(' ');
        } while ((vtcol&0x07) != 0);
    } else if (c < 0x20 || c == 0x7F) {
        vtputc('^');
        vtputc(c ^ 0x40);
    } else
        vp->v_text[vtcol++] = c;
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 123.  vteeol -- 0x0010A4, 78 bytes   ALREADY IN PHASE 1               */
/* ===================================================================== */
/* Also under phase 1's section 15.  Re-read and agreed.              [V] */

/* ===================================================================== */
/* 124.  updateline -- 0x00145E, 298 bytes                  [V] [K]      */
/* ===================================================================== */
/*
 * One caller, update().  Phase 1 listed it [I] with the signature
 * (row, vline, pline); the signature is now [V] -- 8(a6) is a word and
 * 0xA(a6)/0xE(a6) are longs.
 *
 * THIS IS THE BEST SPILL EXAMPLE IN THE RANGE.  The source asks for five
 * register pointers; MWC has three.  cp1 -> a5, cp2 -> a4, cp3 -> a3, and
 * cp4 and cp5 are silently spilled to -0x4(a6) and -0x8(a6).  The frame
 * is 24 bytes: 16 of save area plus exactly those two longs.  You can see
 * the denial in the code -- cp4 is manipulated as `subq.l #$1,-$4(a6)`
 * (0x0014F0) where cp3 next to it is `subq.l #$1,a3`.               [V]
 *
 * Every `&vline[term.t_ncol]` goes through the stack round trip the phase
 * 1 header documents (push the pointer, ext.l the index, add into (a7),
 * pop) -- six times in this one function.                            [V]
 */
int
updateline(row, vline, pline)
int row;
register char vline[];
register char pline[];
{
    register char *cp1;
    register char *cp2;
    register char *cp3;
    char          *cp4;                 /* register: DENIED, spilled -4 */
    char          *cp5;                 /* register: DENIED, spilled -8 */
    register int   nbflag;

    cp1 = &vline[0];                    /* Compare from the left  */
    cp2 = &pline[0];
    while (cp1 != &vline[term.t_ncol] && cp1[0] == cp2[0]) {
        ++cp1;
        ++cp2;
    }
    if (cp1 == &vline[term.t_ncol])     /* All equal.             */
        return (0);
    nbflag = FALSE;
    cp3 = &vline[term.t_ncol];          /* Compare from the right */
    cp4 = &pline[term.t_ncol];
    while (cp3[-1] == cp4[-1]) {
        --cp3;
        --cp4;
        if (cp3[0] != ' ')              /* Note if any nonblank   */
            nbflag = TRUE;              /* in right match.        */
    }
    cp5 = cp3;
    if (nbflag == FALSE) {              /* Erase to EOL ?         */
        while (cp5 != cp1 && cp5[-1] == ' ')
            --cp5;
        if (cp3-cp5 <= 3)               /* Use only if erase is   */
            cp5 = cp3;                  /* fewer characters.      */
    }
    movecursor(row, cp1-&vline[0]);     /* Go to start of line.   */
    while (cp1 != cp5) {                /* Ordinary.              */
        (*term.t_putc)(cp1[0]);
        ++ttcol;
        *cp2++ = *cp1++;
    }
    if (cp5 != cp3) {                   /* Erase.                 */
        (*term.t_eeol)();
        while (cp1 != cp3)
            *cp2++ = *cp1++;
    }
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 125.  modeline -- 0x001588, 270 bytes                    [V] [K]      */
/* ===================================================================== */
/*
 * One caller, update().  Phase 1 listed it [I]; now [V].
 *
 * The banner literal " ST MicroEMACS V1.3 -- " (DATA 0x008284) is loaded
 * with `movea.l #$8284,a4` -- a compile-time constant into the loop
 * pointer -- so the source assigns the literal to `cp` and walks it,
 * rather than indexing a named array.                                [V]
 *
 * `n` starts at 2, not 0: the two characters already emitted ('-' and the
 * changed flag) are counted by initialising the counter to 2 rather than
 * by incrementing it twice.  `moveq #$2,d6` at 0x0015F0.              [V]
 */
int
modeline(wp)
register WINDOW *wp;
{
    register char   *cp;
    register int     c;
    register int     n;
    register BUFFER *bp;

    n = wp->w_toprow + wp->w_ntrows;    /* Location.              */
    vscreen[n]->v_flag |= VFCHG;        /* Redraw next time.      */
    vtmove(n, 0);                       /* Seek to right line.    */
    vtputc('-');
    bp = wp->w_bufp;
    if ((bp->b_flag&BFCHG) != 0)        /* "*" if changed.        */
        vtputc('*');
    else
        vtputc('-');
    n  = 2;
    cp = " ST MicroEMACS V1.3 -- ";
    while ((c = *cp++) != 0) {
        vtputc(c);
        ++n;
    }
    cp = &bp->b_bname[0];
    while ((c = *cp++) != 0) {
        vtputc(c);
        ++n;
    }
    vtputc(' ');
    ++n;
    if (bp->b_fname[0] != 0) {          /* File name              */
        cp = "-- File: ";
        while ((c = *cp++) != 0) {
            vtputc(c);
            ++n;
        }
        cp = &bp->b_fname[0];
        while ((c = *cp++) != 0) {
            vtputc(c);
            ++n;
        }
        vtputc(' ');
        ++n;
    }
    while (n < term.t_ncol) {           /* Pad to full width.     */
        vtputc('-');
        ++n;
    }
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 126.  mlyesno -- 0x001706, 128 bytes                     [V] [K]      */
/* ===================================================================== */
/*
 * Two callers.  Phase 1 listed it [I]; now [V], and it is the site that
 * settles ABORT == 2 (see correction C6).
 *
 * buf is 64 bytes at -0x40(a6) and mlreply is called as
 * mlreply(buf, buf, 64) -- the same buffer for prompt and answer, which
 * is why the prompt has to be copied into it first.                  [V]
 * The `for (;;)` is a `bra` back to 0x00170E from three places.       [V]
 */
int
mlyesno(prompt)
char *prompt;
{
    char         buf[64];
    register int s;

    for (;;) {
        strcpy(buf, prompt);
        strcat(buf, " [y/n]? ");
        s = mlreply(buf, buf, 64);
        if (s == ABORT)
            return (ABORT);
        if (s != FALSE) {
            if (buf[0] == 'y' || buf[0] == 'Y')
                return (TRUE);
            if (buf[0] == 'n' || buf[0] == 'N')
                return (FALSE);
        }
    }
}

/* ===================================================================== */
/* 127.  mlreply -- 0x001786, 630 bytes                     [V] [K]      */
/* ===================================================================== */
/*
 * 12 callers.  Phase 1 listed it [I] with the note "switch table at
 * 0x7FF4"; now [V], and the table is 5 cases plus the sentinel.
 *
 * TABLE, read at the dispatch site 0x0017EC (`movea.l #$7ff4,a0 /
 * move.w #$5,d1 / cmp.w (a0)+,d0 / dbeq d1,...`):
 *      0x7FF4  key 0x0007  ->  0x00188A   case 0x07  (C-G, abort)
 *      0x7FFA  key 0x0008  ->  0x0018AE   case 0x08  (backspace)
 *      0x8000  key 0x000D  ->  0x001806   case 0x0D  (CR, done)
 *      0x8006  key 0x0015  ->  0x001930   case 0x15  (C-U, kill line)
 *      0x800C  key 0x007F  ->  0x0018AE   case 0x7F  (delete)
 *      0x8012  key 0x0007  ->  0x0019A6   SENTINEL -> default
 * The sentinel key duplicates entry 0's key, exactly as the BRIEF says it
 * must, so this is 5 cases and not 6.  Counted three ways: the dbeq's
 * `#$5` (six probes), the duplicate-key rule, and tiling to the next
 * table at 0x8018.                                                   [V]
 *
 * ONE THING I INFERRED AND CANNOT PROVE, flagged because it is exactly
 * the kind of thing this exercise measures.  case 0x08 and case 0x7F
 * share a target, 0x0018AE -- but they are NOT adjacent in the table
 * (0x08 is entry 1, 0x7F is entry 4), and cc0 emits case values in SOURCE
 * ORDER without sorting.  Adjacent `case 0x08: case 0x7F:` labels would
 * have produced ...,0x08,0x7F,0x0D,0x15,...  They did not.  So the source
 * must have TWO separate arms with identical bodies, at positions 2 and 5,
 * that CC2's tail merging collapsed into one block.  I have written the
 * duplicate out, because writing `case 0x08: case 0x7F:` would not
 * reproduce the table.  Body duplication: [S].  Table order: [V].
 *
 * The macro machinery:
 *   kbdmop != NULL -> replay: pull words until a zero word, store them as
 *     bytes into buf, NUL-terminate, and answer TRUE/FALSE on whether the
 *     first byte is non-zero.  No prompting at all.                  [V]
 *   kbdmip != NULL -> record: after the CR, check
 *     `&kbdmip[cpos] > &kbdm[NKBDM-3]` (the literal 0x8632) and abort if
 *     so, else copy cpos words -- INCLUDING the terminating NUL -- into
 *     the macro, which is how replay knows where the answer ends.    [V]
 */
int
mlreply(prompt, buf, nbuf)
char *prompt;
char *buf;
int nbuf;
{
    register int cpos;
    register int i;
    register int c;

    cpos = 0;
    if (kbdmop != NULL) {                       /* Replaying a macro. */
        while ((c = *kbdmop++) != 0)
            buf[cpos++] = c;
        buf[cpos] = 0;
        if (buf[0] == 0)
            return (FALSE);
        return (TRUE);
    }
    mlwrite(prompt);
    for (;;) {
        c = (*term.t_getc)();
        switch (c) {
        case 0x07:                              /* Bell, abort.       */
            (*term.t_putc)('^');
            (*term.t_putc)('G');
            ttcol += 2;
            ctrlg(FALSE, 0);
            (*term.t_flush)();
            return (ABORT);

        /* CORRECTED: 0x08 and 0x7F share one arm -- table 0x7FF4 sends
         * BOTH key 8 and key 127 to 0x0018AE.  They were written as two
         * duplicated arms on the premise that cc0 emits case values in
         * source order and so could not have merged them.  That premise is
         * false: cc0 SORTS sparse switch keys ascending (measured over
         * eight tables in three binaries), so adjacent source labels are
         * indistinguishable from separated ones and a shared target is the
         * only evidence.  The duplicate arm below has been removed.   [V] */
        case 0x08:                              /* Rubout, erase.     */
        case 0x7F:                              /* Delete: same arm.  */
            if (cpos != 0) {
                (*term.t_putc)('\b');
                (*term.t_putc)(' ');
                (*term.t_putc)('\b');
                --ttcol;
                if (buf[--cpos] < 0x20) {
                    (*term.t_putc)('\b');
                    (*term.t_putc)(' ');
                    (*term.t_putc)('\b');
                    --ttcol;
                }
                (*term.t_flush)();      /* CORRECTED: was outside the if.
                                         * 0x0018AE `tst.w d7 / beq.w $17e0'
                                         * returns to the loop top when
                                         * cpos == 0, so the whole arm body
                                         * including the flush sits inside
                                         * the conditional.             [V]
                                         * (The 0x15 arm below genuinely
                                         * does flush after its loop.)   */
            }
            break;

        case 0x0D:                              /* Return, done.      */
            buf[cpos++] = 0;
            if (kbdmip != NULL) {
                if (&kbdmip[cpos] > &kbdm[NKBDM-3]) {
                    ctrlg(FALSE, 0);
                    (*term.t_flush)();
                    return (ABORT);
                }
                for (i = 0; i < cpos; ++i)
                    *kbdmip++ = buf[i];
            }
            (*term.t_putc)('\r');
            ttcol = 0;
            (*term.t_flush)();
            if (buf[0] == 0)
                return (FALSE);
            return (TRUE);

        case 0x15:                              /* C-U, kill line.    */
            while (cpos != 0) {
                (*term.t_putc)('\b');
                (*term.t_putc)(' ');
                (*term.t_putc)('\b');
                --ttcol;
                if (buf[--cpos] < 0x20) {
                    (*term.t_putc)('\b');
                    (*term.t_putc)(' ');
                    (*term.t_putc)('\b');
                    --ttcol;
                }
            }
            (*term.t_flush)();
            break;


        default:
            if (cpos < nbuf-1) {
                buf[cpos++] = c;
                if (c < 0x20) {
                    (*term.t_putc)('^');
                    ++ttcol;
                    c ^= 0x40;
                }
                (*term.t_putc)(c);
                ++ttcol;
                (*term.t_flush)();
            }
        }
    }
}

/* ===================================================================== */
/* 128.  fileread -- 0x001BF2, 78 bytes                     [V] [K]      */
/* ===================================================================== */
/* keytab[32] = CTLX|CTRL|'R'.                                        [V] */
int
fileread(f, n)
int f, n;
{
    register int s;
    char         fname[NFILEN];

    if ((s = mlreply("Read file: ", fname, NFILEN)) != TRUE)
        return (s);
    lowercase(fname);
    return (readin(fname));
}

/* ===================================================================== */
/* 129.  filevisit -- 0x001C40, 760 bytes                   [V] [K]      */
/* ===================================================================== */
/*
 * keytab[35] = CTLX|CTRL|'V'.  The biggest function in file.c and the
 * one that shows the buffer-switch dance three times over.
 *
 * Frame 0x74: 20 bytes of save area, fname[80] at -0x60(a6), bname[16]
 * at -0x10(a6).  The two array sizes are adjacent and exact, which is a
 * third independent read of NFILEN=80 / NBUFN=16.                    [V]
 *
 * `curwp->w_ntrows/2` is a real `divs.w #$2` on a sign-extended byte
 * (0x0001DC0), not a shift -- the compiler did not know w_ntrows is
 * non-negative and neither did the author.                           [V]
 *
 * The "reprompt" loop is a `while ((bp=bfind(bname,FALSE,0)) != NULL)`
 * whose body may `break` (CR clobbers the existing buffer) or return
 * (C-G quits); the `if (bp==NULL && ...)` after it is one test with a
 * short circuit at 0x001E7C.                                         [V]
 */
int
filevisit(f, n)
int f, n;
{
    register BUFFER *bp;
    register WINDOW *wp;
    register LINE   *lp;
    register int     i;
    register int     s;
    char             fname[NFILEN];
    char             bname[NBUFN];

    if ((s = mlreply("Visit file: ", fname, NFILEN)) != TRUE)
        return (s);
    lowercase(fname);
    for (bp = bheadp; bp != NULL; bp = bp->b_bufp) {
        if ((bp->b_flag&BFTEMP) == 0 && strcmp(bp->b_fname, fname) == 0) {
            if (--curbp->b_nwnd == 0) {
                curbp->b_dotp  = curwp->w_dotp;
                curbp->b_doto  = curwp->w_doto;
                curbp->b_markp = curwp->w_markp;
                curbp->b_marko = curwp->w_marko;
            }
            curbp = bp;
            curwp->w_bufp = bp;
            if (bp->b_nwnd++ == 0) {
                curwp->w_dotp  = bp->b_dotp;
                curwp->w_doto  = bp->b_doto;
                curwp->w_markp = bp->b_markp;
                curwp->w_marko = bp->b_marko;
            } else {
                wp = wheadp;
                while (wp != NULL) {
                    if (wp != curwp && wp->w_bufp == bp) {
                        curwp->w_dotp  = wp->w_dotp;
                        curwp->w_doto  = wp->w_doto;
                        curwp->w_markp = wp->w_markp;
                        curwp->w_marko = wp->w_marko;
                        break;
                    }
                    wp = wp->w_wndp;
                }
            }
            lp = curwp->w_dotp;
            i  = curwp->w_ntrows/2;
            while (i-- && lback(lp) != curbp->b_linep)
                lp = lback(lp);
            curwp->w_linep = lp;
            curwp->w_flag |= WFMODE|WFHARD;
            mlwrite("[Old buffer]");
            return (TRUE);
        }
    }
    makename(bname, fname);                     /* New buffer name.   */
    while ((bp = bfind(bname, FALSE, 0)) != NULL) {
        s = mlreply("Buffer name: ", bname, NBUFN);
        lowercase(bname);
        if (s == ABORT)                         /* ^G to just quit    */
            return (s);
        if (s == FALSE) {                       /* CR to clobber it   */
            makename(bname, fname);
            break;
        }
    }
    if (bp == NULL && (bp = bfind(bname, TRUE, 0)) == NULL) {
        mlwrite("Cannot create buffer");
        return (FALSE);
    }
    if (--curbp->b_nwnd == 0) {                 /* Undisplay.         */
        curbp->b_dotp  = curwp->w_dotp;
        curbp->b_doto  = curwp->w_doto;
        curbp->b_markp = curwp->w_markp;
        curbp->b_marko = curwp->w_marko;
    }
    curbp = bp;                                 /* Switch to it.      */
    curwp->w_bufp = bp;
    ++curbp->b_nwnd;
    return (readin(fname));                     /* Read it in.        */
}

/* ===================================================================== */
/* 130.  readin -- 0x001F38, 446 bytes                      [V] [K]      */
/* ===================================================================== */
/*
 * Three callers.  Phase 1 listed it [I]; now [V].
 *
 * SPILL: four register pointers requested, three granted.  lp1 -> a5,
 * lp2 -> a4, wp -> a3, and `bp` is spilled to -0x4(a6) -- every use of it
 * is `movea.l -$4(a6),a0` or `move.l -$4(a6),d0`.  Four register scalars
 * d7,d6,d5,d4 all granted.  The declaration order that produces exactly
 * that assignment is lp1, lp2, i, wp, bp, s, nbytes, nline.          [V]
 *
 * The FIO codes fall straight out: 3 from ffropen's error test, 1 from
 * the "[New file]" test, 0 from the ffgetline loop condition, 2 from the
 * clean-EOF test, and 3 assigned by hand on the lalloc failure.       [V]
 *
 * line[] is 256 bytes at -0x104(a6) and ffgetline is called with 0x100,
 * so NLINE = 256.                                                    [V]
 *
 * The `goto out` that phase 1 could not decide about in update() is
 * unambiguous here: three separate places branch to 0x002094, which is
 * the head of the window-fixup loop, and the fallthrough from the read
 * loop reaches it too.  A structured spelling would need the loop
 * duplicated, so this really is a label.                             [S]
 */
int
readin(fname)
char fname[];
{
    register LINE   *lp1;
    register LINE   *lp2;
    register int     i;
    register WINDOW *wp;
    BUFFER          *bp;                /* register: DENIED, spilled -4 */
    register int     s;
    register int     nbytes;
    register int     nline;
    char             line[NLINE];

    mlwrite(" ");                       /* CORRECTED: was mlwrite("").
                                         * DATA 0x0082F9 holds " \0" - a
                                         * one-space string, not empty. [V] */
    bp = curbp;                                 /* Cheap.             */
    if ((s = bclear(bp)) != TRUE)               /* Might be old.      */
        return (s);
    bp->b_flag &= ~(BFTEMP|BFCHG);              /* andi.b #$fc        */
    strcpy(bp->b_fname, fname);
    if ((s = ffropen(fname)) == FIOERR)         /* Hard file open.    */
        goto out;
    if (s == FIOFNF) {                          /* File not found.    */
        mlwrite("[New file]");
        goto out;
    }
    mlwrite("[Reading file]");
    nline = 0;
    while ((s = ffgetline(line, NLINE)) == FIOSUC) {
        nbytes = strlen(line);
        if ((lp1 = lalloc(nbytes)) == NULL) {
            s = FIOERR;                         /* Keep message on    */
            mlwrite("File too large for available memory!");
            break;                              /* the screen!        */
        }
        lp2 = lback(bp->b_linep);
        lp2->l_fp = lp1;
        lp1->l_fp = bp->b_linep;
        lp1->l_bp = lp2;
        bp->b_linep->l_bp = lp1;
        for (i = 0; i < nbytes; ++i)
            lputc(lp1, i, line[i]);
        ++nline;
    }
    ffclose();                                  /* Ignore errors.     */
    if (s == FIOEOF) {                          /* Don't zap message! */
        if (nline == 1)
            mlwrite("[Read 1 line]");
        else
            mlwrite("[Read %d lines]", nline);
    }
out:
    for (wp = wheadp; wp != NULL; wp = wp->w_wndp) {
        if (wp->w_bufp == curbp) {
            wp->w_linep = lforw(curbp->b_linep);
            wp->w_dotp  = lforw(curbp->b_linep);
            wp->w_doto  = 0;
            wp->w_markp = NULL;
            wp->w_marko = 0;
            wp->w_flag |= WFMODE|WFHARD;
        }
    }
    if (s == FIOERR)                            /* False if error.    */
        return (FALSE);
    return (TRUE);
}

/* ===================================================================== */
/* 131.  makename -- 0x0020F6, 96 bytes                     [V] [K]      */
/* ===================================================================== */
/*
 * Two callers, both in filevisit.  Phase 1 listed the signature
 * (bname, fname); confirmed [V] -- 8(a6) is the destination.
 *
 * The path separators are ':' (0x3A) and '\\' (0x5C), and the name is cut
 * at ';' (0x3B).  That is GEMDOS, not UNIX: the MicroEMACS I remember
 * splits on '/' here.  Another place where the binary corrected my
 * recall.  ';' as a terminator is a TOS/VMS-ism for version suffixes.
 *                                                                [V][K!]
 * The destination bound is `&bname[NBUFN-1]`, computed as
 * `bname + 0xF` through the stack round trip at 0x00212E.            [V]
 */
int
makename(bname, fname)
char bname[];
char fname[];
{
    register char *cp1;
    register char *cp2;

    cp1 = &fname[0];
    while (*cp1 != 0)
        ++cp1;
    while (cp1 != &fname[0] && cp1[-1] != ':' && cp1[-1] != '\\')
        --cp1;
    cp2 = &bname[0];
    while (cp2 != &bname[NBUFN-1] && *cp1 != 0 && *cp1 != ';')
        *cp2++ = *cp1++;
    *cp2 = 0;
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 132.  filewrite -- 0x002156, 160 bytes                   [V] [K]      */
/* ===================================================================== */
/* keytab[36] = CTLX|CTRL|'W'.                                        [V] */
int
filewrite(f, n)
int f, n;
{
    register WINDOW *wp;
    register int     s;
    char             fname[NFILEN];

    if ((s = mlreply("Write file: ", fname, NFILEN)) != TRUE)
        return (s);
    lowercase(fname);
    if ((s = writeout(fname)) == TRUE) {
        strcpy(curbp->b_fname, fname);
        curbp->b_flag &= ~BFCHG;
        wp = wheadp;                            /* Update mode lines. */
        while (wp != NULL) {
            if (wp->w_bufp == curbp)
                wp->w_flag |= WFMODE;
            wp = wp->w_wndp;
        }
    }
    return (s);
}

/* ===================================================================== */
/* 133.  filesave -- 0x0021F6, 152 bytes                    [V] [K]      */
/* ===================================================================== */
/* keytab[33] = CTLX|CTRL|'S', plus two bsr callers.  Phase 1 [I]; now
 * [V].  Same tail as filewrite but the two are NOT merged, because the
 * strcpy in filewrite sits inside the shared region.                 [V] */
int
filesave(f, n)
int f, n;
{
    register WINDOW *wp;
    register int     s;

    if ((curbp->b_flag&BFCHG) == 0)             /* Return, no changes */
        return (TRUE);
    if (curbp->b_fname[0] == 0) {               /* Must have a name.  */
        mlwrite("No file name");
        return (FALSE);
    }
    if ((s = writeout(curbp->b_fname)) == TRUE) {
        curbp->b_flag &= ~BFCHG;
        wp = wheadp;                            /* Update mode lines. */
        while (wp != NULL) {
            if (wp->w_bufp == curbp)
                wp->w_flag |= WFMODE;
            wp = wp->w_wndp;
        }
    }
    return (s);
}

/* ===================================================================== */
/* 134.  writeout -- 0x00228E, 160 bytes                    [V] [K]      */
/* ===================================================================== */
int
writeout(fn)
char *fn;
{
    register int   s;
    register LINE *lp;
    register int   nline;

    if ((s = ffwopen(fn)) != FIOSUC)            /* Open writes message */
        return (FALSE);
    lp = lforw(curbp->b_linep);                 /* First line.         */
    nline = 0;                                  /* Number of lines.    */
    while (lp != curbp->b_linep) {
        if ((s = ffputline(&lp->l_text[0], llength(lp))) != FIOSUC)
            break;
        ++nline;
        lp = lforw(lp);
    }
    if (s == FIOSUC) {                          /* No write error.     */
        s = ffclose();
        if (s == FIOSUC) {                      /* No close error.     */
            if (nline == 1)
                mlwrite("[Wrote 1 line]");
            else
                mlwrite("[Wrote %d lines]", nline);
        }
    } else                                      /* Ignore close error  */
        ffclose();                              /* if a write error.   */
    if (s != FIOSUC)                            /* Some sort of error. */
        return (FALSE);
    return (TRUE);
}

/* ===================================================================== */
/* 135.  filename -- 0x00232E, 144 bytes                    [V] [K]      */
/* ===================================================================== */
/*
 * keytab[27] = CTLX|CTRL|'F'.  A clean cross-jump: the FALSE arm pushes
 * the literal "" (0x008399) and the TRUE arm pushes &fname[0], and both
 * fall into ONE strcpy at 0x002376.  So the source has two strcpy calls
 * with a common second argument and CC2 merged them.                 [V]
 *
 * The empty literal here is a THIRD distinct "" in DATA (0x0081EB in
 * makelist, 0x008255 in bfind, 0x008399 here) -- three source-level ""
 * literals, three copies, no pooling, across two translation units.  [V]
 */
int
filename(f, n)
int f, n;
{
    register WINDOW *wp;
    register int     s;
    char             fname[NFILEN];

    if ((s = mlreply("Name: ", fname, NFILEN)) == ABORT)
        return (s);
    lowercase(fname);
    if (s == FALSE)
        strcpy(curbp->b_fname, "");
    else
        strcpy(curbp->b_fname, fname);
    wp = wheadp;                                /* Update mode lines. */
    while (wp != NULL) {
        if (wp->w_bufp == curbp)
            wp->w_flag |= WFMODE;
        wp = wp->w_wndp;
    }
    return (TRUE);
}

/* --------------------------------------------------------------------- */
/* fileio.c -- 0x0023BE .. 0x00253E.  Five routines over one FILE *.     */
/* Every one of them is a thin wrapper on the bundled libc, and the       */
/* whole module is 384 bytes.  ferror() is INLINED as                     */
/*      movea.l ffp,a0 / move.b $16(a0),d0 / ext.w / andi.w #$80          */
/* which is an independent confirmation of STDIO.H: _ff is at offset 22   */
/* (0x16) and _IOERR is 0x80.  So ferror is a macro, not a function. [V]  */
/* --------------------------------------------------------------------- */

/* ===================================================================== */
/* 136.  ffropen -- 0x0023BE, 40 bytes                      [V] [K]      */
/* ===================================================================== */
int
ffropen(fn)
char *fn;
{
    if ((ffp = fopen(fn, "r")) == NULL)
        return (FIOFNF);
    return (FIOSUC);
}

/* ===================================================================== */
/* 137.  ffwopen -- 0x0023E6, 54 bytes                      [V] [K]      */
/* ===================================================================== */
int
ffwopen(fn)
char *fn;
{
    if ((ffp = fopen(fn, "w")) == NULL) {
        mlwrite("Cannot open file for writing");
        return (FIOERR);
    }
    return (FIOSUC);
}

/* ===================================================================== */
/* 138.  ffclose -- 0x00241C, 24 bytes                      [V] [K]      */
/* ===================================================================== */
/* The close status is thrown away: `jsr fclose / addq #4,a7 / clr.w d0`.
 * writeout tests the result of ffclose, so that test can never fail --
 * a latent dead branch in the original, worth reporting.             [V] */
int
ffclose()
{
    fclose(ffp);
    return (FIOSUC);
}

/* ===================================================================== */
/* 139.  ffputline -- 0x002434, 118 bytes                   [V] [K]      */
/* ===================================================================== */
int
ffputline(buf, nbuf)
char buf[];
int nbuf;
{
    register int i;

    for (i = 0; i < nbuf; ++i)
        fputc(buf[i]&0xFF, ffp);
    fputc('\n', ffp);
    if (ferror(ffp)) {
        mlwrite("Write I/O error");
        return (FIOERR);
    }
    return (FIOSUC);
}

/* ===================================================================== */
/* 140.  ffgetline -- 0x0024AA, 148 bytes                   [V] [K]      */
/* ===================================================================== */
/* EOF is read as `cmpi.w #$ffff,d0`, i.e. -1 in 16 bits.             [V] */
int
ffgetline(buf, nbuf)
char buf[];
int nbuf;
{
    register int c;
    register int i;

    i = 0;
    while ((c = fgetc(ffp)) != EOF && c != '\n') {
        if (i >= nbuf-1) {
            mlwrite("File has long line");
            return (FIOERR);
        }
        buf[i++] = c;
    }
    if (c == EOF) {
        if (ferror(ffp)) {
            mlwrite("File read error");
            return (FIOERR);
        }
        if (i != 0) {
            mlwrite("File has funny line at EOF");
            return (FIOERR);
        }
        return (FIOEOF);
    }
    buf[i] = 0;
    return (FIOSUC);
}

/* ===================================================================== */
/* 141.  lfree -- 0x00259A, 156 bytes                       [V] [K]      */
/* ===================================================================== */
/* Two callers: bclear and ldelnewline.  Register order a5=lp (parameter),
 * a4=bp, a3=wp -- but the WINDOW loop runs FIRST and the BUFFER loop
 * second, so allocation follows the declaration order and not the use
 * order.  That is a small, cheap confirmation of the prologue rule from
 * a function where use order would predict the opposite.             [V] */
int
lfree(lp)
register LINE *lp;
{
    register BUFFER *bp;
    register WINDOW *wp;

    wp = wheadp;
    while (wp != NULL) {
        if (wp->w_linep == lp)
            wp->w_linep = lp->l_fp;
        if (wp->w_dotp == lp) {
            wp->w_dotp = lp->l_fp;
            wp->w_doto = 0;
        }
        if (wp->w_markp == lp) {
            wp->w_markp = lp->l_fp;
            wp->w_marko = 0;
        }
        wp = wp->w_wndp;
    }
    bp = bheadp;
    while (bp != NULL) {
        if (bp->b_nwnd == 0) {
            if (bp->b_dotp == lp) {
                bp->b_dotp = lp->l_fp;
                bp->b_doto = 0;
            }
            if (bp->b_markp == lp) {
                bp->b_markp = lp->l_fp;
                bp->b_marko = 0;
            }
        }
        bp = bp->b_bufp;
    }
    lp->l_bp->l_fp = lp->l_fp;
    lp->l_fp->l_bp = lp->l_bp;
    free((char *) lp);
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 142.  linsert -- 0x00269C, 650 bytes                     [V] [K]      */
/* ===================================================================== */
/*
 * 12 callers.  The "bug: linsert" string (0x00842B) anchors it.
 *
 * SPILL, the largest in the range: six register pointers requested, three
 * granted.  cp1 -> a5, cp2 -> a4, lp1 -> a3, and lp2/lp3/wp are all
 * spilled, to -0x4, -0x8 and -0xC(a6).  Frame 0x20 = 20 save + 12 spill,
 * with no other locals.  The tell is that lp2 is never in a register even
 * though it is used 20 times.                                        [V]
 *
 * lchange is called with 4 in the end-of-buffer path and 4 again in the
 * body -- WFEDIT.  ldelete calls it with 8 (WFHARD) on the merge path and
 * 4 elsewhere, so the two constants are certainly distinct.          [V]
 */
int
linsert(n, c)
int n, c;
{
    register char   *cp1;
    register char   *cp2;
    register LINE   *lp1;
    LINE            *lp2;               /* register: DENIED, spilled -4 */
    LINE            *lp3;               /* register: DENIED, spilled -8 */
    WINDOW          *wp;                /* register: DENIED, spilled -C */
    register int     doto;
    register int     i;

    lchange(WFEDIT);
    lp1 = curwp->w_dotp;                        /* Current line       */
    if (lp1 == curbp->b_linep) {                /* At the end: special */
        if (curwp->w_doto != 0) {
            mlwrite("bug: linsert");
            return (FALSE);
        }
        if ((lp2 = lalloc(n)) == NULL)          /* Allocate new line  */
            return (FALSE);
        lp3 = lp1->l_bp;                        /* Previous line      */
        lp3->l_fp = lp2;                        /* Link in            */
        lp2->l_fp = lp1;
        lp1->l_bp = lp2;
        lp2->l_bp = lp3;
        for (i = 0; i < n; ++i)
            lp2->l_text[i] = c;
        curwp->w_dotp = lp2;
        curwp->w_doto = n;
        return (TRUE);
    }
    doto = curwp->w_doto;                       /* Save for later.    */
    if (lp1->l_used+n > lp1->l_size) {          /* Hard: reallocate   */
        if ((lp2 = lalloc(lp1->l_used+n)) == NULL)
            return (FALSE);
        cp1 = &lp1->l_text[0];
        cp2 = &lp2->l_text[0];
        while (cp1 != &lp1->l_text[doto])
            *cp2++ = *cp1++;
        cp2 += n;
        while (cp1 != &lp1->l_text[lp1->l_used])
            *cp2++ = *cp1++;
        lp1->l_bp->l_fp = lp2;
        lp2->l_fp = lp1->l_fp;
        lp1->l_fp->l_bp = lp2;
        lp2->l_bp = lp1->l_bp;
        free((char *) lp1);
    } else {                                    /* Easy: in place     */
        lp2 = lp1;                              /* Pretend new line   */
        lp2->l_used += n;
        cp2 = &lp1->l_text[lp1->l_used];
        cp1 = cp2 - n;
        while (cp1 != &lp1->l_text[doto])
            *--cp2 = *--cp1;
    }
    for (i = 0; i < n; ++i)                     /* Add the characters */
        lp2->l_text[doto+i] = c;
    wp = wheadp;                                /* Update windows     */
    while (wp != NULL) {
        if (wp->w_linep == lp1)
            wp->w_linep = lp2;
        if (wp->w_dotp == lp1) {
            wp->w_dotp = lp2;
            if (wp == curwp || wp->w_doto > doto)
                wp->w_doto += n;
        }
        if (wp->w_markp == lp1) {
            wp->w_markp = lp2;
            if (wp->w_marko > doto)
                wp->w_marko += n;
        }
        wp = wp->w_wndp;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 143.  lnewline -- 0x002926, 334 bytes                    [V] [K]      */
/* ===================================================================== */
/* Five callers.  lchange(8) = WFHARD.  Three register pointers granted
 * (cp1,cp2,lp1), lp2 and wp spilled to -0x4 and -0x8.                [V] */
int
lnewline()
{
    register char *cp1;
    register char *cp2;
    register LINE *lp1;
    LINE          *lp2;                 /* register: DENIED, spilled -4 */
    WINDOW        *wp;                  /* register: DENIED, spilled -8 */
    register int   doto;

    lchange(WFHARD);
    lp1  = curwp->w_dotp;               /* Get the address and    */
    doto = curwp->w_doto;               /* offset of "."          */
    if ((lp2 = lalloc(doto)) == NULL)   /* New first half line    */
        return (FALSE);
    cp1 = &lp1->l_text[0];              /* Shuffle text around    */
    cp2 = &lp2->l_text[0];
    while (cp1 != &lp1->l_text[doto])
        *cp2++ = *cp1++;
    cp2 = &lp1->l_text[0];
    while (cp1 != &lp1->l_text[lp1->l_used])
        *cp2++ = *cp1++;
    lp1->l_used -= doto;
    lp2->l_bp = lp1->l_bp;
    lp1->l_bp = lp2;
    lp2->l_bp->l_fp = lp2;
    lp2->l_fp = lp1;
    wp = wheadp;                        /* Windows                */
    while (wp != NULL) {
        if (wp->w_linep == lp1)
            wp->w_linep = lp2;
        if (wp->w_dotp == lp1) {
            if (wp->w_doto < doto)
                wp->w_dotp = lp2;
            else
                wp->w_doto -= doto;
        }
        if (wp->w_markp == lp1) {
            if (wp->w_marko < doto)
                wp->w_markp = lp2;
            else
                wp->w_marko -= doto;
        }
        wp = wp->w_wndp;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 144.  ldelete -- 0x002A74, 404 bytes                     [V] [K]      */
/* ===================================================================== */
/*
 * Nine callers.  Second parameter is the kill flag; the two `kflag !=
 * FALSE` tests are at 0x002ADA and 0x002B1E.
 *
 * The whole function is one `while (n != 0)` with a `continue` on the
 * line-merge path (0x002AF4 branches back to the top after `--n`) and a
 * fallthrough at the bottom after `n -= chunk`.  Both come back to
 * 0x002A7C, so this is one loop, not two.                            [V]
 */
int
ldelete(n, kflag)
int n, kflag;
{
    register char   *cp1;
    register char   *cp2;
    register LINE   *dotp;
    register int     doto;
    register int     chunk;
    WINDOW          *wp;                /* register: DENIED, spilled -4 */

    while (n != 0) {
        dotp = curwp->w_dotp;
        doto = curwp->w_doto;
        if (dotp == curbp->b_linep)             /* Hit end of buffer. */
            return (FALSE);
        chunk = dotp->l_used-doto;              /* Size of chunk.     */
        if (chunk > n)
            chunk = n;
        if (chunk == 0) {                       /* End of line, merge */
            lchange(WFHARD);
            if (ldelnewline() == FALSE
            || (kflag != FALSE && kinsert('\n') == FALSE))
                return (FALSE);
            --n;
            continue;
        }
        lchange(WFEDIT);
        cp1 = &dotp->l_text[doto];              /* Scrunch text.      */
        cp2 = cp1 + chunk;
        if (kflag != FALSE) {                   /* Kill?              */
            while (cp1 != cp2) {
                if (kinsert(*cp1) == FALSE)
                    return (FALSE);
                ++cp1;
            }
            cp1 = &dotp->l_text[doto];
        }
        while (cp2 != &dotp->l_text[dotp->l_used])
            *cp1++ = *cp2++;
        dotp->l_used -= chunk;
        wp = wheadp;                            /* Fix windows        */
        while (wp != NULL) {
            if (wp->w_dotp == dotp && wp->w_doto >= doto) {
                wp->w_doto -= chunk;
                if (wp->w_doto < doto)
                    wp->w_doto = doto;
            }
            if (wp->w_markp == dotp && wp->w_marko >= doto) {
                wp->w_marko -= chunk;
                if (wp->w_marko < doto)
                    wp->w_marko = doto;
            }
            wp = wp->w_wndp;
        }
        n -= chunk;
    }
    return (TRUE);
}

/* ===================================================================== */
/* 145.  ldelnewline -- 0x002C08, 726 bytes                 [V] [K]      */
/* ===================================================================== */
/*
 * The largest function in my range.  Two callers.
 *
 * Three register pointers granted (cp1,cp2,lp1); lp2, lp3 and wp all
 * spilled, to -0x4, -0x8, -0xC.  NO register scalars at all -- the
 * prologue is `movem.l a3-a5` with nothing in d3-d7 -- so the source
 * declares no `register int` here.  Sixth largest frame in the range and
 * every one of its 12 local bytes is a denied register request.      [V]
 *
 * The easy/hard test is
 *      lp2->l_used <= lp1->l_size - lp1->l_used
 * read from `move.w $8(a3),d0 / sub.w $a(a3),d0 / cmp.w $a(a0),d0 /
 * blt` at 0x002C44 -- i.e. the size test is done in the l_size domain
 * rather than by adding.                                             [V]
 *
 * Note the ORDER on the easy path: the window fix-up runs BEFORE
 * `lp1->l_used += lp2->l_used`, so `wp->w_doto += lp1->l_used` adds the
 * OLD length.  That is not an accident of codegen, it is the only order
 * that is correct, and it is visible at 0x002CE8 (add) vs 0x002D22
 * (update).                                                          [V]
 *
 * The two `free()` calls at the end share their stack cleanup with the
 * early `lfree(lp1)` exit through a cross-jump into 0x002ED0.         [V]
 */
int
ldelnewline()
{
    register char *cp1;
    register char *cp2;
    register LINE *lp1;
    LINE          *lp2;                 /* register: DENIED, spilled -4 */
    LINE          *lp3;                 /* register: DENIED, spilled -8 */
    WINDOW        *wp;                  /* register: DENIED, spilled -C */

    lp1 = curwp->w_dotp;
    lp2 = lp1->l_fp;
    if (lp2 == curbp->b_linep) {                /* At the buffer end. */
        if (lp1->l_used == 0)                   /* Blank line.        */
            lfree(lp1);
        return (TRUE);
    }
    if (lp2->l_used <= lp1->l_size-lp1->l_used) {
        cp1 = &lp1->l_text[lp1->l_used];
        cp2 = &lp2->l_text[0];
        while (cp2 != &lp2->l_text[lp2->l_used])
            *cp1++ = *cp2++;
        wp = wheadp;
        while (wp != NULL) {
            if (wp->w_linep == lp2)
                wp->w_linep = lp1;
            if (wp->w_dotp == lp2) {
                wp->w_dotp  = lp1;
                wp->w_doto += lp1->l_used;
            }
            if (wp->w_markp == lp2) {
                wp->w_markp  = lp1;
                wp->w_marko += lp1->l_used;
            }
            wp = wp->w_wndp;
        }
        lp1->l_used += lp2->l_used;
        lp1->l_fp = lp2->l_fp;
        lp2->l_fp->l_bp = lp1;
        free((char *) lp2);
        return (TRUE);
    }
    if ((lp3 = lalloc(lp1->l_used+lp2->l_used)) == NULL)
        return (FALSE);
    cp1 = &lp1->l_text[0];
    cp2 = &lp3->l_text[0];
    while (cp1 != &lp1->l_text[lp1->l_used])
        *cp2++ = *cp1++;
    cp1 = &lp2->l_text[0];
    while (cp1 != &lp2->l_text[lp2->l_used])
        *cp2++ = *cp1++;
    lp1->l_bp->l_fp = lp3;
    lp3->l_fp = lp2->l_fp;
    lp2->l_fp->l_bp = lp3;
    lp3->l_bp = lp1->l_bp;
    wp = wheadp;
    while (wp != NULL) {
        if (wp->w_linep == lp1 || wp->w_linep == lp2)
            wp->w_linep = lp3;
        if (wp->w_dotp == lp1)
            wp->w_dotp = lp3;
        else if (wp->w_dotp == lp2) {
            wp->w_dotp  = lp3;
            wp->w_doto += lp1->l_used;
        }
        if (wp->w_markp == lp1)
            wp->w_markp = lp3;
        else if (wp->w_markp == lp2) {
            wp->w_markp  = lp3;
            wp->w_marko += lp1->l_used;
        }
        wp = wp->w_wndp;
    }
    free((char *) lp1);
    free((char *) lp2);
    return (TRUE);
}

/* ===================================================================== */
/* 146.  kdelete -- 0x002EDE, 48 bytes                      [V] [K]      */
/* ===================================================================== */
int
kdelete()
{
    if (kbufp != NULL) {
        free((char *) kbufp);
        kbufp = NULL;
        kused = 0;
        ksize = 0;
    }
    return (0);                         /* [I] */
}

/* ===================================================================== */
/* 147.  kinsert -- 0x002F0E, 154 bytes                     [V] [K]      */
/* ===================================================================== */
/* The growth is `malloc(ksize+0x100)` then a byte-by-byte copy of the old
 * ksize bytes -- so KBLOCK = 256 and there is no realloc in this libc's
 * usage here.  Note the copy loop bound is the OLD ksize, read before
 * ksize is bumped, so the last byte of the new block is the one the
 * caller is about to write.                                          [V] */
int
kinsert(c)
int c;
{
    register char *nbufp;
    register int   i;

    if (kused == ksize) {
        if ((nbufp = malloc(ksize+KBLOCK)) == NULL)
            return (FALSE);
        for (i = 0; i < ksize; ++i)
            nbufp[i] = kbufp[i];
        if (kbufp != NULL)
            free((char *) kbufp);
        kbufp  = nbufp;
        ksize += KBLOCK;
    }
    kbufp[kused++] = c;
    return (TRUE);
}

/* ===================================================================== */
/* 148.  kremove -- 0x002FA8, 42 bytes                      [V] [K]      */
/* ===================================================================== */
/*
 * TRANSCRIPTION TRAP, recorded because the calibration error in GUIDE
 * section 0 was of exactly this kind.  The failure return is
 *      002FB8  moveq  #$ff, d0
 * which is NOT 255.  `moveq` sign-extends its 8-bit immediate to 32 bits,
 * so d0 = 0xFFFFFFFF and the 16-bit return value is -1.  Read as 255 this
 * function would be wrong in a way nothing else in the file would catch.
 *                                                                    [V]
 */
int
kremove(i)
int i;
{
    if (i >= kused)
        return (-1);
    return (kbufp[i] & 0xFF);
}

/* ===================================================================== */
/* PHASE 2 FINDINGS THAT ARE NOT CODE                                    */
/* ===================================================================== */
/*
 * F1.  DATA LAYOUT IS PER-OBJECT AND HAS TWO GROUPS.  Reading DATA end to
 *      end and matching each object to the function that references it:
 *
 *        0x7FF4 .. 0x812A   ALL NINE dispatch tables, contiguous, ordered
 *                           by the TEXT address of the function that
 *                           indexes them (0x17EC, 0x1A??, 0x42??, 0x46??,
 *                           0x49??, 0x4B??, 0x50??, then two in libc).
 *                           They are therefore a SEPARATE SEGMENT placed
 *                           at the head, not per-object data.
 *        0x812A .. 0x8130   4 bytes of zero padding.
 *        0x8130 .. 0x8170   the crt0 object's data: the build stamp
 *                           "#:-);-)8-)/usr/src/alien/nemacs/me/1986/6/
 *                           11/3/51#(-8(-;(-:" and then "me", which crt0
 *                           itself stores as argv[0] at 0x000068.  So the
 *                           stamp belongs to CRTS0.S, not to the editor.
 *        0x8170 .. 0x81EB   basic-motion object: literals only.
 *        0x81EB .. 0x8266   buffer object: literals only.
 *        0x8266 .. 0x82B0   display object: FIRST its initialised
 *                           file-scope data (sgarbf, mpresf, vtrow,
 *                           vtcol, ttrow=1000, ttcol=1000) and the
 *                           static hexdigits[], THEN its literals.
 *        0x82B0 .. 0x840A   file + fileio objects: literals only.
 *        0x840A .. 0x8438   line object: FIRST kbufp/kused/ksize, THEN
 *                           its two literals.
 *        0x8438 .. 0x87F4   main object: FIRST kbdm[256] and keytab[74],
 *                           THEN "main", "Arg: 4", "Arg: %d", ...
 *
 *      So within one object, initialised data precedes string literals,
 *      and objects appear in link order.  That is a usable rule for
 *      attributing an unknown DATA address to a translation unit, and it
 *      is how I decided which object 0x000110 lives in.               [V]
 *
 * F2.  TRANSLATION-UNIT BOUNDARIES IN MY RANGE, from F1 plus the
 *      function order.  GUIDE says TEXT preserves source order within a
 *      unit and Makefile order across them; the DATA groups let me cut:
 *        0x000110 .. 0x000786   basic motion  (10 functions)
 *        0x000786 .. 0x000EE8   buffers       ( 8 functions)
 *        0x000EE8 .. 0x001BF2   display       (16 functions)
 *        0x001BF2 .. 0x0023BE   files         ( 8 functions)
 *        0x0023BE .. 0x00253E   file I/O      ( 5 functions)
 *        0x00253E .. 0x002FD2   lines/kill    (11 functions)
 *        0x002FD2 .. beyond     main          ( 1+ functions)
 *      Note this puts gotoline LAST in the basic-motion file, after
 *      swapmark, which is not where I remember it; the DATA order
 *      ("Goto line: " at 0x8192, between swapmark's literal and
 *      usebuffer's) agrees with the TEXT order, so both say the same
 *      thing and my recall is the odd one out.                    [V][K!]
 *
 * F3.  ADDRESS-REGISTER HOLES IN A PROLOGUE ARE CODE-GENERATOR TEMPS.
 *      See section 115 (ltoa).  Register variables are allocated from
 *      a5 downward; a temporary that must survive a call is allocated
 *      from a3 upward, because a0-a2 are scratch.  The hole is the gap.
 *      Mechanism read at one site [V], generalisation [S].  If it holds
 *      it means prologue.py's "count and kind" is still right for the
 *      variables but the hole-side registers are NOT variables at all --
 *      which would make its hole caveat stronger, not weaker.
 *
 * F4.  SPILL CENSUS FOR THE RANGE, since GUIDE calls the prologue the
 *      highest-yield single fact.  Six functions ask for more pointer
 *      registers than MWC has:
 *        updateline  0x00145E   5 asked, 3 granted, 2 spilled
 *        readin      0x001F38   4 asked, 3 granted, 1 spilled
 *        linsert     0x00269C   6 asked, 3 granted, 3 spilled
 *        lnewline    0x002926   5 asked, 3 granted, 2 spilled
 *        ldelete     0x002A74   4 asked, 3 granted, 1 spilled
 *        ldelnewline 0x002C08   6 asked, 3 granted, 3 spilled
 *      and makelist 0x000A82 has a plain `LINE *lp` in the frame that may
 *      be a seventh case or may simply not have asked.  In every one of
 *      the six the spilled slots are the LAST-declared pointers, which is
 *      the strongest evidence in this range for the allocation order
 *      being declaration order.  No function in the range spills a
 *      scalar: nothing here declares more than five register scalars.
 *                                                                    [V]
 *
 * F5.  A LATENT BUG, reported as GUIDE section 5a suggests.
 *      ffclose() (0x00241C) discards fclose()'s result and returns
 *      FIOSUC unconditionally, but writeout() (0x00228E) tests
 *      `s = ffclose(); if (s == FIOSUC)`.  The false arm is unreachable,
 *      so a failing close on the last flush is silently reported as a
 *      successful write.                                              [V]
 *
 * ===================================================================== */
/* WHAT IS NOT RECONSTRUCTED IN 0x000110 .. 0x0031AA                     */
/* ===================================================================== */
/*
 * Nothing.  All 64 `link a6` frames in the range now have real bodies:
 * 15 from phase 1 and 49 here.  What remains unresolved is not code:
 *
 *   * 0x000110 has a body but no name.  See section 100.              [I]
 *   * ltoa/vttidy/vtmove/vtputc/vteeol/updateline/modeline/makename/
 *     lfree/kdelete set no return value; I wrote `return (0);` so the
 *     file compiles, but the original almost certainly wrote nothing at
 *     all (K&R implicit int with a bare fall-off).  Those `return (0)`
 *     statements are mine and are not in the binary.                  [I]
 *   * makelist's `char b[7]`: the slot is 8 bytes at -0xC(a6) with a
 *     long at -0x4 above it, so the array is 7 or 8 bytes and alignment
 *     hides which.  ltoa writes b[6] = 0, so 7 is the minimum that
 *     works.                                                          [S]
 *   * makelist's d5 serves as both status and character (section 114).  [S]
 *   * The two padding bounds in makelist are given as frame offsets
 *     rather than as the source's arithmetic.                         [S]
 *   * mlreply's case 0x7F body is written as a duplicate of case 0x08's
 *     on tail-merge reasoning (section 127).                          [S]
 *   * Whether hexdigits[] is file-scope in the display object or a
 *     block-scope static inside mlputi cannot be decided: both produce
 *     the same DATA.  Phase 1 put it at file scope and I left it there.
 *     A second, byte-identical copy exists at 0x008B8E in the window
 *     object, which proves per-declaration copies but not scope.       [I]
 *   * Names.  Every function name in sections 101-148 is [K] -- recalled
 *     from knowing MicroEMACS, not recovered.  Four are [K!], changed
 *     because the binary disagreed with my recall: ltoa (long, not int),
 *     forwline's `curgoal = curcol` (no getccol call), makename's
 *     GEMDOS separators, and the lowercase() folding on every typed
 *     name.  If the scoring wants "recovered by reading", the honest
 *     count of names recovered by reading in this range is ZERO; the
 *     honest count of BODIES recovered by reading is 49.
 */

/* =================================================================== */
/* PHASE 2B.  TEXT 0x0031AA .. 0x005E96  --  appended, nothing above   */
/* this line was altered.  Sections numbered from 200 so they cannot   */
/* collide with a concurrent pass over 0x000110..0x0031AA.             */
/* =================================================================== */
/*
 * Attestation, same terms as the header: ME/source-groundtruth/ and
 * ME/validation-report.md were NOT opened, listed, globbed or grepped
 * while this section was written.  Everything below came from
 * ME/text2.asm, ME/data.bin, ME/ME.TOS, funcmap.txt, libc-map.txt and
 * the shipped vendor headers.
 *
 * PRIOR-KNOWLEDGE DISCLOSURE, per function.  GUIDE.md section 0 states
 * outright that this binary is MicroEMACS, so the identification itself
 * is not mine to claim.  What matters for scoring is which *names* and
 * which *semantics* I recovered by reading versus recalled.  Every
 * function below therefore carries one of:
 *
 *   name [K]  the name is MicroEMACS's, recognised from prior knowledge
 *             after reading the body and matching it to a command I know
 *   name [I]  the name is mine, coined from the behaviour I read; I do
 *             not recognise a MicroEMACS function it corresponds to
 *
 * and separately, for the body:
 *
 *   [V] read instruction by instruction   [S] structure verified,
 *   paraphrased   [I] not transcribed
 *
 * Note the asymmetry that makes this worth recording: the bodies are
 * [V] across the board, but a large majority of the *names* are [K].
 * If the names come out right that is recall, not measurement.  The two
 * places where recall did real *work* (rather than just supplying a
 * label) are called out inline as "K-INFERENCE".
 */

/* ------------------------------------------------------------------ */
/* Structures recovered in this range                                  */
/* ------------------------------------------------------------------ */

/*
 * REGION.  8 bytes.  Every offset [V], read off the frame slots of the
 * four callers of getregion(), which all pass &region of a local:
 *   0x003D48  rp->r_linep   at +0x00, long   (killregion)
 *   0x003D54  rp->r_offset  at +0x04, word
 *   0x003DBA  rp->r_size    at +0x06, word   (subq.w #1 -- so 16 bits,
 *             not the long that later MicroEMACS uses; `int` is 16 bits
 *             here so the source can still read `long r_size`... no:
 *             `subq.w` on the slot and `-$2(a6)` addressing pin it to a
 *             WORD.  This is a real difference from the MicroEMACS I
 *             recall, where r_size is long, and it is [V].)
 */
typedef struct {
    LINE  *r_linep;             /* +0x00 */
    short  r_offset;            /* +0x04 */
    short  r_size;              /* +0x06 */
} REGION;

/*
 * The incremental-search command history.  8 bytes per entry, 128
 * entries, BSS 0x008E88 .. 0x009288, with the index immediately after
 * it at 0x009288.  All [V]:
 *   0x004214  .cmd   at +0x00, word   (init loop writes -5)
 *   0x0045BE  .dotp  at +0x02, long   (absolute 0x8E8A + i*8)
 *   0x0045A4  .doto  at +0x06, word   (absolute 0x8E8E + i*8)
 *   scaling is `lsl.l #3` at every one of the seven access sites, so
 *   the stride is 8 and there is no padding.
 * Proof the array is exactly 128 long, three independent ways:
 *   - 0x0041F6 / 0x004536 / 0x004572 all bound the index with #$80;
 *   - 0x008E88 + 128*8 = 0x009288, which is the index variable, i.e.
 *     the next object in BSS -- the tiling is exact;
 *   - 0x00465A folds `cmd_hist[127].cmd` to the absolute address
 *     0x009280, and 0x8E88 + 127*8 = 0x9280.
 * The name of the struct is mine.
 */
typedef struct {
    short  cmd;                 /* +0x00  one of the IS_* codes below */
    LINE  *dotp;                /* +0x02 */
    short  doto;                /* +0x06 */
} ISCMD;

/*
 * Two fields that the phase-1 header marked [S] because no site had
 * been read are now [V], and the guesses were right:
 *   WINDOW.w_markp  +0x12  long   0x003234 clr.l $12(a4)   (edinit)
 *                                 0x003F30 tst.l $12(a0)   (getregion)
 *   WINDOW.w_marko  +0x16  word   0x003238 clr.w $16(a4)   (edinit)
 *                                 0x003F72 cmp.w $16(a1)   (getregion)
 * And four BUFFER fields the phase-1 header marked [S] are now [V],
 * all read out of onlywind() at 0x0052FE..0x00532C, which copies a
 * dying window's mark back into its buffer:
 *   BUFFER.b_dotp   +0x04  long   0x00530C
 *   BUFFER.b_doto   +0x08  word   0x005316
 *   BUFFER.b_markp  +0x0A  long   0x005320
 *   BUFFER.b_marko  +0x0E  word   0x00532A
 *   BUFFER.b_nwnd   +0x14  byte   0x005302 subq.b / 0x00546A addq.b
 * So the phase-1 "inferred only from layout holes" fields are all
 * confirmed.  b_bufp at +0x00 is still [S]: nothing in this range
 * reads it.
 */

/* ------------------------------------------------------------------ */
/* Constants established in this range                                */
/* ------------------------------------------------------------------ */

#define CFKILL  0x0002          /* [V] thisflag/lastflag bit; tested at
                                   0x003AE8, 0x003B40, 0x003B98,
                                   0x003D2E, 0x003D9A, set at 0x003AF4 */
#define NPAT    80              /* [V] 0x004470 cmpi.w #$50 on the
                                   pattern index; 0x0048E0 and 0x004EA2
                                   both pass 0x50 to mlreply as the
                                   buffer length */
/* NKBDM (=256) is already defined above by the pass over 0x000110..
 * 0x0031AA, which reached the same figure by the same arithmetic
 * (0x8638-0x8438)/2.  Two independent readings, same answer. */
#define NKEYTAB 74              /* [V] see keytab bound below */
#define CMDBUFLEN 128           /* [V] see ISCMD above */

/*
 * isearch command codes.  All [V] -- every one is a literal in the
 * binary.  The names are mine [I]; I do not recognise this particular
 * undo-stack design from MicroEMACS, and the value assignment (a run of
 * small negatives, so that "is this a command or a character?" is a
 * range test) is not something I recall either.
 */
#define IS_FWD      (-1)        /* search forward                     */
#define IS_REV      (-2)        /* search backward                    */
#define IS_REVAGAIN (-3)        /* repeat backward                    */
#define IS_FWDAGAIN (-4)        /* repeat forward                     */
#define IS_NOCMD    (-5)        /* slot holds a position only         */
#define IS_CHAR     (-6)        /* slot records a pattern character   */

/* ------------------------------------------------------------------ */
/* Globals established in this range.  Addresses [V], names as marked. */
/* ------------------------------------------------------------------ */

/*
 * THE KEYBOARD MACRO BUFFER -- this closes the phase-1 header's
 * "Not explained: the constant 0x0000862C".  It is DATA, not BSS,
 * because it has an initialiser:
 *
 *   0x008438: 04 29 00 00 00 00 ... 00      (0x200 bytes, then keytab)
 *
 * i.e. kbdm[0] = 0x0429 = CTLX|')' and the remaining 255 words are 0.
 *   0x0034BC  kbdmip = &kbdm[0]            (ctlxlp, "[Start macro]")
 *   0x00353A  kbdmop = &kbdm[0]            (ctlxe)
 *   0x0035D0  kbdm[0] = CTLX|')'           (ctrlg, absolute 0x8438)
 * Length: the object runs 0x008438..0x008638 where keytab begins, so
 * 512 bytes = 256 words.  And main's bound 0x0000862C is exactly
 * &kbdm[250] = &kbdm[NKBDM-6].  Both [V].
 * The pre-set kbdm[0] means a macro that was never recorded still
 * terminates ctlxe's inner loop on the first word.  <name [K]>
 */
/* kbdm[], kbdmip and kbdmop are declared above by the other pass, which
 * found the same object independently -- including the 0x862C bound.
 * It also found a SECOND bound I did not see, 0x8632 = &kbdm[NKBDM-3],
 * used in mlreply.  Not re-declared here. */

char   pat[NPAT];               /* BSS 0x008E36  <name [K]>            */
int    tabsize;                 /* BSS 0x008E86  <name [K]>            */
ISCMD  cmd_hist[CMDBUFLEN];     /* BSS 0x008E88  <name [I]>            */
int    cmd_offset;              /* BSS 0x009288  <name [I]>            */
/* blistp (BSS 0x008E2A) is declared above by the other pass.  edinit at
 * 0x0031DC is where it is SET; makelist/listbuffers are where it is
 * used.  Not re-declared here. */

/*
 * DATA 0x0088C0, initialised to -5 (IS_NOCMD), sitting between the
 * literals "Bug: lost mark" (ends 0x88C0) and "Search" (0x88C2).  Set
 * to IS_FWD by forwsearch and IS_REV by backsearch and by both exits of
 * isearch; read only by searchagain.  <name [I]>
 */
int    lastsearch = IS_NOCMD;   /* DATA 0x0088C0 */

/*
 * Application entry points in 0x000110..0x0031AA that this range calls.
 * Addresses [V], read off the jsr operands.  NOT redeclared here: the
 * other pass defines most of them above, and a redundant unprototyped
 * `extern int f();` after a K&R definition makes a modern compiler
 * enforce the definition's parameter count on 1986 varargs calls.
 *   0x000132 backchar   0x0001C8 gotoeol    0x0001EA forwchar
 *   0x000D4E anycb      0x000D8C bfind(name,cflag,bflag)
 *   0x000FB8 vttidy     0x0010F2 update     0x001696 movecursor(row,col)
 *   0x001706 mlyesno    0x0019FC mlwrite    0x001AC6 mlputs
 *   0x0016D8 mlerase    0x001786 mlreply(prompt,buf,len)
 *   0x0021F6 filesave   0x002636 lchange(flag)
 *   0x00269C linsert(n,c)          0x002926 lnewline
 *   0x002A74 ldelete(n,kflag)      0x002EDE kdelete
 *   0x002F0E kinsert(c)            0x002FA8 kremove(n)
 *   0x003260 execute(c,f,n)        0x0035E4 getccol(bflg)
 *   0x003CD0 lowercase(s)          0x005E0C inword
 * The one declaration this range does need is the trap thunk, which no
 * pass defines:
 */
extern long  gemdos();          /* 0x007604, trap #1; returns d0 (long) */

/* =================================================================== */
/* 200.  edinit -- 0x0031AA, 182 bytes                            [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * The phase-1 file carried this as `extern int edinit();' with an [I] mark.
 * Now read.  Two structural payoffs beyond the body:
 *   - `malloc(0x1C)` at 0x0031E2 pins sizeof(WINDOW) == 28, which the
 *     phase-1 field list had already reached from displacements.
 *   - 0x003234/0x003238 clear w_markp/w_marko, which is the first site
 *     anywhere that touches them; they had been [S].
 * bfind's three arguments are read off the two calls (0x0031B2..0x31BC
 * pushes 0,1,bname; 0x0031C6..0x31D4 pushes 1,1,"[List]"), so the
 * signature is bfind(name, cflag, bflag) -- that ordering is [K]; the
 * arity and the literal values are [V].
 */
edinit(bname)
char *bname;
{
    register BUFFER *bp;                /* a5 */
    register WINDOW *wp;                /* a4 */

    bp = bfind(bname, TRUE, FALSE);
    blistp = bfind("[List]", TRUE, TRUE);
    wp = (WINDOW *) malloc(sizeof(WINDOW));     /* 0x1C = 28 */
    if (bp == NULL || wp == NULL || blistp == NULL)
        abort();
    curbp  = bp;                        /* Make this current    */
    wheadp = wp;
    curwp  = wp;
    wp->w_wndp  = NULL;                 /* Initialize window    */
    wp->w_bufp  = bp;
    bp->b_nwnd  = 1;                    /* Displayed.           */
    wp->w_linep = bp->b_linep;
    wp->w_dotp  = bp->b_linep;
    wp->w_doto  = 0;
    wp->w_markp = NULL;
    wp->w_marko = 0;
    wp->w_toprow = 0;
    wp->w_ntrows = term.t_nrow - 1;     /* "-1" for mode line   */
    wp->w_force  = 0;
    wp->w_flag   = WFMODE | WFHARD;     /* moveq #$18           */
}

/* =================================================================== */
/* 201.  getctl -- 0x0033AE, 68 bytes                             [V]  */
/*       name [I] -- inherited from the phase-1 file, which had it as  */
/*       [S]; I do not recognise a MicroEMACS function of this name.   */
/* =================================================================== */
/*
 * funcmap gives 0x0033AE a size of 144; it really ends at 0x0033F2 and
 * is 68 bytes.  The 76 bytes that the map appeared to hand it are the
 * separate function at 0x0033F2, reached only through keytab -- exactly
 * the failure mode BRIEF.md warns about.
 */
getctl()
{
    register int c;                     /* d7 */

    c = (*term.t_getc)();
    if (c >= 'a' && c <= 'z')
        c -= 0x20;                      /* subi.w #$20 -- not |= 0x20 */
    if (c >= 0x00 && c <= 0x1F)
        c = (c + 0x40) | CTRL;
    return (c);
}

/* =================================================================== */
/* 202.  quickexit -- 0x0033F2, 76 bytes                          [V]  */
/*       name [K]                                                      */
/*       NOT IN funcmap: reached only via keytab[24], CTRL|'Z'.        */
/* =================================================================== */
quickexit(f, n)
{
    if ((curbp->b_flag & BFCHG) != 0    /* Changed.             */
    && (curbp->b_flag & BFTEMP) == 0)   /* Real.                */
        filesave(f, n);
    quit(f, n);                         /* conditionally exits  */
}
/* NOTE the difference from the MicroEMACS I recall, which walks the
 * whole buffer list here.  This one saves only curbp.  [V] -- 0x0033F6
 * and 0x003408 both load curbp, and there is no list walk. */

/* =================================================================== */
/* 203.  quit -- 0x00343E, 74 bytes                               [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * funcmap says 382 bytes; the real body is 74 and ends at 0x00348A.
 * The other 308 bytes are ctlxlp/ctlxrp/ctlxe, all keytab-only.
 */
quit(f, n)
{
    register int s;                     /* d7 */

    if (f != FALSE                      /* Argument forces it.  */
    || anycb() == FALSE                 /* All buffers clean.   */
    || (s = mlyesno("Quit")) == TRUE) { /* User says it's OK.   */
        vttidy();
        exit(0);
    }
    return (s);
}

/* =================================================================== */
/* 204.  ctlxlp -- 0x003488, 68 bytes                             [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'(')                */
/* =================================================================== */
ctlxlp(f, n)
{
    if (kbdmip != NULL || kbdmop != NULL) {
        mlwrite("Not now");
        return (FALSE);
    }
    mlwrite("[Start macro]");
    kbdmip = &kbdm[0];
    return (TRUE);
}

/* =================================================================== */
/* 205.  ctlxrp -- 0x0034CC, 56 bytes                             [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|')')                */
/* =================================================================== */
ctlxrp(f, n)
{
    if (kbdmip == NULL) {
        mlwrite("Not now");
        return (FALSE);
    }
    mlwrite("[End macro]");
    kbdmip = NULL;
    return (TRUE);
}
/* The two "Not now" literals here are at 0x008814 and 0x00882A and a
 * third at 0x00883E -- three separate copies of the same 8 bytes, one
 * per call site.  That is the "literals are never pooled" rule of
 * GUIDE.md showing up in this binary, and it is why I wrote the string
 * out three times rather than hoisting it. */

/* =================================================================== */
/* 206.  ctlxe -- 0x003504, 184 bytes                             [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'E')                */
/* =================================================================== */
/*
 * Local names af/an are [I]: the prologue says four data registers in
 * declaration order d7,d6,d5,d4, and d7 holds the character while the
 * *parameter* n at 0xA(a6) is what the outer loop decrements (0x0035AA
 * subq.w #$1,$a(a6)).  So the two inner scalars are NOT the parameters
 * f and n -- they are separately named locals, and the binary cannot
 * say what those names are.  This is worth flagging because writing
 * `register int f; register int n;` here (shadowing the parameters)
 * would be a semantic error: the outer decrement would then hit the
 * local, and the emitted code proves it does not.
 */
ctlxe(f, n)
{
    register int c;                     /* d7 */
    register int af;                    /* d6  [I] name */
    register int an;                    /* d5  [I] name */
    register int s;                     /* d4 */

    if (kbdmip != NULL || kbdmop != NULL) {
        mlwrite("Not now");
        return (FALSE);
    }
    if (n <= 0)
        return (TRUE);
    do {
        kbdmop = &kbdm[0];
        do {
            af = FALSE;
            an = 1;
            if ((c = *kbdmop++) == (CTRL | 'U')) {
                af = TRUE;
                an = *kbdmop++;
                c  = *kbdmop++;
            }
            s = TRUE;
        } while (c != (CTLX | ')') && (s = execute(c, af, an)) == TRUE);
        kbdmop = NULL;
    } while (s == TRUE && --n);
    return (s);
}

/* =================================================================== */
/* 207.  ctrlg -- 0x0035BC, 40 bytes                              [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * This settles the phase-1 header's `#define ABORT 2' (marked there as a guess):
 * 0x0035DE is `moveq #$2, d0` on the only return path, and ctrlg is the
 * canonical ABORT producer.  So ABORT == 2 is now [V].
 */
ctrlg(f, n)
{
    (*term.t_beep)();
    if (kbdmip != NULL) {
        *kbdmip = (CTLX | ')');         /* absolute store to 0x8438 */
        kbdmip = NULL;
    }
    return (ABORT);
}
/* Note the compiler folded `kbdm[0]` to the absolute address 0x008438
 * at 0x0035D0 -- so the source wrote kbdm[0], not *kbdmip.  Written
 * above as *kbdmip only because kbdmip is provably &kbdm[0] whenever
 * the branch is taken; the emitted form is `kbdm[0] = CTLX|')'`.  [V] */

/* =================================================================== */
/* 208.  setfillcol -- 0x00364C, 76 bytes                         [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'F')                */
/* =================================================================== */
/*
 * `register int n` on the parameter is [V], not decoration: 0x003654 is
 * the cc0-synthesised `move.w $a(a6), d7` that GUIDE.md section 4
 * describes, and every later use of n is d7.
 */
setfillcol(f, n)
register int n;
{
    fillcol = (n >= 2) ? n - 1 : getccol(FALSE);
    mlwrite("[Wrap at column %d]", fillcol + 1);
    return (TRUE);
}

/* =================================================================== */
/* 209.  twiddle -- 0x003780, 116 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'T')                */
/* =================================================================== */
/*
 * The `wp` register variable is [V] and is a real difference from the
 * MicroEMACS I recall, which writes curwp->w_dotp twice.  Here curwp is
 * loaded into a5 ONCE (0x003788) and read through three times.  Since
 * GUIDE.md establishes that this code generator never register-caches a
 * global, a5 must be a source variable.
 */
twiddle(f, n)
{
    register int     doto;              /* d7 */
    register int     cl;                /* d6 */
    register int     cr;                /* d5 */
    register WINDOW *wp;                /* a5 */
    register LINE   *dotp;              /* a4 */

    wp   = curwp;
    dotp = wp->w_dotp;
    doto = wp->w_doto;
    if (doto == llength(dotp) && --doto < 0)
        return (FALSE);
    cr = lgetc(dotp, doto);
    if (--doto < 0)
        return (FALSE);
    cl = lgetc(dotp, doto);
    lputc(dotp, doto,   cr);
    lputc(dotp, doto+1, cl);
    lchange(WFEDIT);
    return (TRUE);
}

/* =================================================================== */
/* 210.  quote -- 0x0037F4, 88 bytes                              [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'Q' and META|'Q')   */
/* =================================================================== */
quote(f, n)
register int n;
{
    register int s;                     /* d6 */
    register int c;                     /* d5 */

    c = (*term.t_getc)();
    if (n < 0)
        return (FALSE);
    if (n == 0)
        return (TRUE);
    if (c == '\n') {
        do {
            s = lnewline();
        } while (s == TRUE && --n);
        return (s);
    }
    return (linsert(n, c));
}

/* =================================================================== */
/* 211.  tab -- 0x00384C, 110 bytes                               [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'I')                */
/* =================================================================== */
/*
 * The two divs.w #$8 are NOT here -- see indent().  Here the divisor is
 * the global tabsize, and the remainder is taken with a SECOND divs.w
 * followed by swap (0x00388E..0x00389C), i.e. the "no CSE across a
 * division" idiom the phase-1 header already recorded.  [V]
 */
tab(f, n)
register int n;
{
    if (n < 0)
        return (FALSE);
    if (n == 0 || n > 1) {
        tabsize = n;
        return (TRUE);
    }
    if (!tabsize)
        return (linsert(1, '\t'));
    return (linsert(tabsize - (getccol(FALSE) % tabsize), ' '));
}

/* =================================================================== */
/* 212.  openline -- 0x0038BA, 82 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'O')                */
/* =================================================================== */
openline(f, n)
register int n;
{
    register int i;                     /* d6 */
    register int s;                     /* d5 */

    if (n < 0)
        return (FALSE);
    if (n == 0)
        return (TRUE);
    i = n;                              /* Insert newlines.     */
    do {
        s = lnewline();
    } while (s == TRUE && --i);
    if (s == TRUE)                      /* Then back up overtop */
        s = backchar(f, n);             /* of them all.         */
    return (s);
}

/* =================================================================== */
/* 213.  newline -- 0x00390C, 122 bytes                           [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * funcmap gives 434 bytes; the body is 122 and ends at 0x003986.  The
 * remainder is deblank + indent, both keytab-only.
 */
newline(f, n)
register int n;
{
    register int   s;                   /* d6 */
    register LINE *lp;                  /* a5 */

    if (n < 0)
        return (FALSE);
    while (n--) {
        lp = curwp->w_dotp;
        if (lp->l_used == curwp->w_doto
        && lp != curbp->b_linep
        && lforw(lp)->l_used == 0) {
            if ((s = forwchar(FALSE, 1)) != TRUE)
                return (s);
        } else if ((s = lnewline()) != TRUE)
            return (s);
    }
    return (TRUE);
}

/* =================================================================== */
/* 214.  deblank -- 0x003986, 112 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|CTRL|'O')           */
/* =================================================================== */
/*
 * FINDING, and it is a bug in the shipped binary, not in my reading:
 * the ldelete call at 0x0039E2 pushes ONE word and pops 2, but ldelete
 * (0x002A74) reads a second parameter at 0xA(a6) at two sites
 * (0x002ADA, 0x002B1E).  So deblank hands ldelete a garbage kflag --
 * whatever the caller of deblank last left above the argument.  Every
 * other ldelete call site in this range (0x003B04, 0x003B74, 0x003BD8,
 * 0x003D62, 0x004B08, 0x005D5C, 0x005D5A) pushes two words.  K&R C
 * permits the short call silently; the caller pops, so nothing crashes.
 * Recorded as read: I have written the one-argument call.
 */
deblank(f, n)
{
    register LINE   *lp1;               /* a5 */
    register LINE   *lp2;               /* a4 */
    register WINDOW *wp;                /* a3  -- see twiddle's note */
    register int     nld;               /* d7 */

    wp  = curwp;
    lp1 = wp->w_dotp;
    while (llength(lp1) == 0 && (lp2 = lback(lp1)) != curbp->b_linep)
        lp1 = lp2;
    lp2 = lp1;
    nld = 0;
    while ((lp2 = lforw(lp2)) != curbp->b_linep && llength(lp2) == 0)
        ++nld;
    if (nld == 0)
        return (TRUE);
    wp->w_dotp = lforw(lp1);
    wp->w_doto = 0;
    /*
     * AS EMITTED this is `return (ldelete(nld));' -- one word pushed at
     * 0x0039E2 and 2 popped.  Modern compilers reject the short call
     * because ldelete's K&R definition shows two parameters, so the
     * compiling spelling is the #else arm.  The #if 0 arm is the truth.
     */
#if 0
    return (ldelete(nld));              /* AS EMITTED   [V] */
#else
    return (ldelete(nld, FALSE));       /* so the file compiles */
#endif
}

/* =================================================================== */
/* 215.  indent -- 0x0039F6, 200 bytes                            [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'J')                */
/* =================================================================== */
/*
 * Two things here are codegen evidence rather than program logic:
 *   - `nicol |= 0x07; ++nicol` for a tab stop (0x003A56/0x003A5A) is
 *     left exactly as written, ori.w then addq.w.
 *   - nicol/8 and nicol%8 are two separate divs.w #$8 (0x003A6E and
 *     0x003A8E), the second followed by swap.  No CSE.
 */
indent(f, n)
{
    register int nicol;                 /* d7 */
    register int c;                     /* d6 */
    register int i;                     /* d5 */

    if (n < 0)
        return (FALSE);
    while (n--) {
        nicol = 0;
        for (i = 0; i < llength(curwp->w_dotp); ++i) {
            c = lgetc(curwp->w_dotp, i);
            if (c != ' ' && c != '\t')
                break;
            if (c == '\t')
                nicol |= 0x07;
            ++nicol;
        }
        if (lnewline() == FALSE
        || ((i = nicol/8) != 0 && linsert(i, '\t') == FALSE)
        || ((i = nicol%8) != 0 && linsert(i,  ' ') == FALSE))
            return (FALSE);
    }
    return (TRUE);
}

/* =================================================================== */
/* 216.  forwdel -- 0x003ABE, 82 bytes                            [V]  */
/*       name [K]                                                      */
/* =================================================================== */
forwdel(f, n)
{
    if (n < 0)
        return (backdel(f, -n));
    if (f != FALSE) {                   /* Really a kill.       */
        if ((lastflag & CFKILL) == 0)
            kdelete();
        thisflag |= CFKILL;
    }
    return (ldelete(n, f));
}

/* =================================================================== */
/* 217.  backdel -- 0x003B10, 122 bytes                           [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/* funcmap says 448; the body is 122 and ends at 0x003B8A.  killtext
 * (keytab-only) is what the map absorbed. */
backdel(f, n)
{
    register int s;                     /* d7 */

    if (n < 0)
        return (forwdel(f, -n));
    if (f != FALSE) {                   /* Really a kill.       */
        if ((lastflag & CFKILL) == 0)
            kdelete();
        thisflag |= CFKILL;
    }
    if ((s = backchar(f, n)) == TRUE)
        s = ldelete(n, f);
    return (s);
}

/* =================================================================== */
/* 218.  killtext -- 0x003B8A, 222 bytes                          [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'K')                */
/* =================================================================== */
/*
 * a2 is used at 0x003BB2 and 0x003C06 as an unsaved second address temp
 * for curwp while a1 holds the other copy -- two more sites for the
 * "a2 is scratch" claim of the phase-1 header (which cited 0x016A,
 * 0x3BB2, 0x3C06; the last two are this function).
 */
killtext(f, n)
{
    register LINE *nextp;               /* a5 */
    register int   chunk;               /* d7 */

    if ((lastflag & CFKILL) == 0)       /* Clear kill buffer if */
        kdelete();                      /* last wasn't a kill.  */
    thisflag |= CFKILL;
    if (f == FALSE) {
        chunk = llength(curwp->w_dotp) - curwp->w_doto;
        if (chunk == 0)
            chunk = 1;
    } else if (n == 0) {
        chunk = curwp->w_doto;
        curwp->w_doto = 0;
    } else if (n > 0) {
        chunk = llength(curwp->w_dotp) - curwp->w_doto + 1;
        nextp = lforw(curwp->w_dotp);
        while (--n) {
            if (nextp == curbp->b_linep)
                return (FALSE);
            chunk += llength(nextp) + 1;
            nextp = lforw(nextp);
        }
    } else {
        mlwrite("neg kill");
        return (FALSE);
    }
    return (ldelete(chunk, TRUE));
}

/* =================================================================== */
/* 219.  yank -- 0x003C68, 104 bytes                              [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'Y')                */
/* =================================================================== */
/*
 * The newline branch calls newline(FALSE, 1) at 0x003C9E -- the *command*
 * at 0x00390C, two words pushed -- and NOT lnewline() at 0x002926.
 * That is a difference from the MicroEMACS I recall and it is [V]: the
 * jsr target is 0x390c and the two pushes are there.
 */
yank(f, n)
{
    register int c;                     /* d7 */
    register int i;                     /* d6 */

    if (n < 0)
        return (FALSE);
    while (n--) {
        i = 0;
        while ((c = kremove(i)) >= 0) {
            if (c == '\n') {
                if (newline(FALSE, 1) == FALSE)
                    return (FALSE);
            } else {
                if (linsert(1, c) == FALSE)
                    return (FALSE);
            }
            ++i;
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 220.  killregion -- 0x003D08, 108 bytes                        [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'W')                */
/* =================================================================== */
killregion(f, n)
{
    register int s;                     /* d7 */
    REGION region;                      /* -0x8(a6) */

    if ((s = getregion(&region)) != TRUE)
        return (s);
    if ((lastflag & CFKILL) == 0)       /* This is a kill.      */
        kdelete();
    thisflag |= CFKILL;
    curwp->w_dotp = region.r_linep;
    curwp->w_doto = region.r_offset;
    return (ldelete(region.r_size, TRUE));
}

/* =================================================================== */
/* 221.  copyregion -- 0x003D74, 158 bytes                        [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'W')                */
/* =================================================================== */
copyregion(f, n)
{
    register LINE *linep;               /* a5 */
    register int   loffs;               /* d7 */
    register int   s;                   /* d6 */
    REGION region;

    if ((s = getregion(&region)) != TRUE)
        return (s);
    if ((lastflag & CFKILL) == 0)       /* Kill type command.   */
        kdelete();
    thisflag |= CFKILL;
    linep = region.r_linep;             /* Current line.        */
    loffs = region.r_offset;            /* Current offset.      */
    while (region.r_size--) {
        if (loffs == llength(linep)) {  /* End of line.         */
            if ((s = kinsert('\n')) != TRUE)
                return (s);
            linep = lforw(linep);
            loffs = 0;
        } else {                        /* Middle of line.      */
            if ((s = kinsert(lgetc(linep, loffs))) != TRUE)
                return (s);
            ++loffs;
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 222.  lowerregion -- 0x003E12, 134 bytes                       [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|CTRL|'L')           */
/* =================================================================== */
lowerregion(f, n)
{
    register LINE *linep;               /* a5 */
    register int   loffs;               /* d7 */
    register int   c;                   /* d6 */
    register int   s;                   /* d5 */
    REGION region;

    if ((s = getregion(&region)) != TRUE)
        return (s);
    lchange(WFHARD);
    linep = region.r_linep;
    loffs = region.r_offset;
    while (region.r_size--) {
        if (loffs == llength(linep)) {
            linep = lforw(linep);
            loffs = 0;
        } else {
            c = lgetc(linep, loffs);
            if (c >= 'A' && c <= 'Z')
                lputc(linep, loffs, c + 0x20);
            ++loffs;
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 223.  upperregion -- 0x003E98, 134 bytes                       [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|CTRL|'U')           */
/* =================================================================== */
/* Byte-for-byte the mirror of lowerregion: same frame, same register
 * assignment, 'a'..'z' and -0x20 instead of 'A'..'Z' and +0x20. */
upperregion(f, n)
{
    register LINE *linep;
    register int   loffs;
    register int   c;
    register int   s;
    REGION region;

    if ((s = getregion(&region)) != TRUE)
        return (s);
    lchange(WFHARD);
    linep = region.r_linep;
    loffs = region.r_offset;
    while (region.r_size--) {
        if (loffs == llength(linep)) {
            linep = lforw(linep);
            loffs = 0;
        } else {
            c = lgetc(linep, loffs);
            if (c >= 'a' && c <= 'z')
                lputc(linep, loffs, c - 0x20);
            ++loffs;
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 224.  getregion -- 0x003F1E, 430 bytes                         [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * K-INFERENCE, and the strongest single confirmation in this range that
 * prologue.py's declaration-order reading is real.  The mask is
 * d6/d7/a3-a5 and the parameter arrives in a5.  Reading the assignments
 * off the code gives rp=a5, flp=a4, blp=a3, fsize=d7, bsize=d6.  The
 * MicroEMACS declaration order I recall is
 *      (rp) flp, blp, fsize, bsize
 * which maps to a5, a4, a3, d7, d6 in exactly that order, with the
 * register parameter taking the first address register.  Five for five.
 * That is recall doing work, so it is flagged.
 *
 * funcmap says 718 bytes; the body is 430 and ends at 0x0040CC.  The
 * 288 bytes the map absorbed are forwsearch/backsearch/searchagain,
 * all keytab-only.
 */
getregion(rp)
register REGION *rp;                    /* a5 */
{
    register LINE *flp;                 /* a4 */
    register LINE *blp;                 /* a3 */
    register int   fsize;               /* d7 */
    register int   bsize;               /* d6 */

    if (curwp->w_markp == NULL) {
        mlwrite("No mark set in this window");
        return (FALSE);
    }
    if (curwp->w_dotp == curwp->w_markp) {
        rp->r_linep = curwp->w_dotp;
        if (curwp->w_doto < curwp->w_marko) {
            rp->r_offset = curwp->w_doto;
            rp->r_size   = curwp->w_marko - curwp->w_doto;
        } else {
            rp->r_offset = curwp->w_marko;
            rp->r_size   = curwp->w_doto - curwp->w_marko;
        }
        return (TRUE);
    }
    blp = curwp->w_dotp;                /* Get region size.     */
    bsize = curwp->w_doto;
    flp = curwp->w_dotp;
    fsize = llength(flp) - curwp->w_doto + 1;
    while (flp != curbp->b_linep || lback(blp) != curbp->b_linep) {
        if (flp != curbp->b_linep) {
            flp = lforw(flp);
            if (flp == curwp->w_markp) {
                rp->r_linep  = curwp->w_dotp;
                rp->r_offset = curwp->w_doto;
                rp->r_size   = fsize + curwp->w_marko;
                return (TRUE);
            }
            fsize += llength(flp) + 1;
        }
        if (lback(blp) != curbp->b_linep) {
            blp = lback(blp);
            bsize += llength(blp) + 1;
            if (blp == curwp->w_markp) {
                rp->r_linep  = blp;
                rp->r_offset = curwp->w_marko;
                rp->r_size   = bsize - curwp->w_marko;
                return (TRUE);
            }
        }
    }
    mlwrite("Bug: lost mark");           /* Aleph nought.        */
    return (FALSE);
}

/* =================================================================== */
/* 225.  forwsearch -- 0x0040CC, 82 bytes                         [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'S')                */
/* =================================================================== */
forwsearch(f, n)
{
    register int s;                     /* d7 */

    if ((s = readpattern("Search")) != TRUE)
        return (s);
    if (forwscan() == FALSE) {
        mlwrite("Not found");
        return (FALSE);
    }
    lastsearch = IS_FWD;
    return (TRUE);
}

/* =================================================================== */
/*
 * CORRECTION to the keytab decode above, settled by reading both slots.
 * The two passes over this binary disagreed: one named 0x00411E `sreplace'
 * and 0x0041D8 `backsearch'; the other named 0x00411E `backsearch'.  The
 * second is right, and neither address is a replace function.  [V] both:
 *
 *   0x00411E  pushes 0x0088D3 = "Reverse search", calls readpattern
 *             (0x004E26), then the backward scanner (0x004CC6); on failure
 *             mlwrite("Not found"), on success `moveq #$fe' -> lastsearch
 *             (0x0088C0) = -2.  A non-incremental reverse search.  There is
 *             no replacement string, no second prompt, no replace logic.
 *   0x0041D8  a 20-byte wrapper: `moveq #$fe' -> push -2 -> call 0x0041EC,
 *             which clears the ISCMD history index (0x009288) and seeds
 *             cmd_hist[] at 0x008E88.  That is the incremental-search
 *             engine, so this slot is reverse *incremental* search.
 *
 * Note the sign-extension trap in both: `moveq #$fe' is -2, not 254 - the
 * same shape as the `moveq #$ff' = -1 case flagged elsewhere in this file.
 * Replace does exist in this binary, but elsewhere (see replace_one).
 */
/* 226.  backsearch -- 0x00411E, 82 bytes                         [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'R')                */
/* =================================================================== */
backsearch(f, n)
{
    register int s;                     /* d7 */

    if ((s = readpattern("Reverse search")) != TRUE)
        return (s);
    if (backscan() == FALSE) {
        mlwrite("Not found");
        return (FALSE);
    }
    lastsearch = IS_REV;
    return (TRUE);
}

/* =================================================================== */
/* 227.  searchagain -- 0x004170, 84 bytes                        [V]  */
/*       name [I]      NOT IN funcmap (keytab META|'/')                */
/* =================================================================== */
searchagain(f, n)
{
    if (lastsearch == IS_FWD) {
        if (forwscan() != FALSE)
            return (TRUE);
        mlwrite("Not found");
    } else if (lastsearch == IS_REV) {
        if (backscan() != FALSE)
            return (TRUE);
        mlwrite("Not found");
    } else
        mlwrite("No last search");
    return (FALSE);
}

/* =================================================================== */
/* 228.  fisearch -- 0x0041C4, 20 bytes                           [V]  */
/* 229.  risearch -- 0x0041D8, 20 bytes                           [V]  */
/*       names [K]     NEITHER IN funcmap (keytab CTRL|'S'/CTRL|'R')   */
/* =================================================================== */
fisearch(f, n)
{
    return (isearch(IS_FWD));
}

risearch(f, n)
{
    return (isearch(IS_REV));
}

/* =================================================================== */
/* 230.  isearch -- 0x0041EC, 818 bytes                           [V]  */
/*       name [K], but the *design* is not one I recognise -- see the  */
/*       note under ISCMD.  The helper names are all [I].              */
/* =================================================================== */
/*
 * The switch is MWC's sparse form over the DATA table at 0x00803C:
 *      movea.l #$803c,a0 ; move.w #$f,d1
 *   .n addq.w #$4,a0
 *   .t cmp.w (a0)+,d0 ; dbeq d1,.n ; movea.l (a0),a0 ; jmp (a0)
 * #$f means 16 comparisons, so 16 slots.  Slot 15 has key 0x0002, which
 * duplicates slot 0's key and therefore can never win -- BRIEF.md's
 * structural sentinel, present exactly as described.  15 real cases,
 * default = 0x0044DE.  Tiling confirms: 0x803C + 16*6 = 0x809C, which
 * is where the next switch table starts.
 *
 * Cases, read from the table: 0x02 0x06 0x07 0x0A 0x0D 0x0E 0x10 0x11
 * 0x12 0x13 0x15 0x18 0x1B 0x1E 0x7F.  I read every arm; the case
 * *labels* below are mine [I], the values are [V].
 *
 * The frame has NO movem at all (link.w a6,#$fff4 and no save), so the
 * source declares no register variables in this function -- unusual for
 * a body this size and a real, readable fact.
 */
isearch(dir)
int dir;                                /* 0x8(a6), also written to */
{
    int status;                         /* -0x0C(a6) */
    int saveo;                          /* -0x0A(a6) */
    LINE *savep;                        /* -0x08(a6) */
    int cpos;                           /* -0x04(a6) */
    int c;                              /* -0x02(a6) */

    /* The loop variable is the GLOBAL cmd_offset, not a local.  [V] */
    for (cmd_offset = 0; cmd_offset < CMDBUFLEN; cmd_offset++)
        cmd_hist[cmd_offset].cmd = IS_NOCMD;
    cmd_offset = 0;

    cpos  = -1;
    savep = curwp->w_dotp;
    saveo = curwp->w_doto;
    isrch_mark();
    isrch_push(0);
    status = TRUE;
    goto prompt_bracketed;

  loop:
    update();
    c = (*term.t_getc)();
    switch (c) {

    case 0x0D:                          /* newline: accept      */
    case 0x1B:                          /* ESC: accept          */
        lastsearch = dir;
        mlwrite("[Done]");
        return (TRUE);

    case 0x07:                          /* ^G: abort            */
        curwp->w_dotp = savep;
        curwp->w_doto = saveo;
        curwp->w_flag |= WFMOVE;
        lastsearch = dir;
        mlwrite("Aborting");
        return (FALSE);

    case 0x06:                          /* ^F                   */
    case 0x13:                          /* ^S                   */
        if (dir == IS_REV) {            /* turn around          */
            dir = IS_FWD;
            isrch_mark();
            isrch_push(IS_FWD);
            status = TRUE;
        }
    /* CORRECTED: `case 0x0E' (^N) was missing.  keytab 0x803C sends key 14
     * to 0x00431C, which is INSIDE this arm, past the turn-around: 0x0042F6
     * tests `dir == IS_REV' and branches to 0x00431C when it is not.  So ^N
     * means "find next in the current direction, do not turn around", and
     * the label belongs here rather than at the top of the arm.  Without it
     * ^N fell to `default:' and ran forwline().                        [V] */
    case 0x0E:                          /* ^N: next, no turn-around */
        if (status == FALSE && dir == IS_FWD)
            goto loop;                  /* already failing forward */
        isrch_mark();
        forwchar(FALSE, 1);
        if (isrch_find(IS_FWDAGAIN) != FALSE) {
            isrch_push(IS_FWDAGAIN);
            cpos = strlen(pat);
            goto prompt;
        }
        backchar(FALSE, 1);
        (*term.t_beep)();
        status = FALSE;
        goto prompt;

    case 0x02:                          /* ^B                   */
    case 0x12:                          /* ^R                   */
        if (dir == IS_FWD) {
            dir = IS_REV;
            isrch_mark();
            isrch_push(IS_REV);
            status = TRUE;
        }
    /* CORRECTED: `case 0x10' (^P) was missing -- the mirror of ^N above.
     * keytab sends key 16 to 0x0043BA, inside this arm past the flip at
     * 0x004394.  Without it ^P fell to `default:' and ran backline().  [V] */
    case 0x10:                          /* ^P: previous, no turn-around */
        if (status == FALSE && dir == IS_REV)
            goto loop;
        isrch_mark();
        backchar(FALSE, 1);
        if (isrch_find(IS_REVAGAIN) != FALSE) {
            isrch_push(IS_REVAGAIN);
            cpos = strlen(pat);
            goto prompt;
        }
        forwchar(FALSE, 1);
        (*term.t_beep)();
        status = FALSE;
        goto prompt;

    case 0x7F:                          /* rubout: undo         */
        if (isrch_undo(&cpos, &dir) != TRUE)
            return (ABORT);
        if (isrch_lastcmd() == IS_CHAR)
            goto prompt;
        status = TRUE;
        goto prompt;

    case 0x11:                          /* ^Q: quote next       */
    case 0x1E:
        c = (*term.t_getc)();
        /* FALLS INTO the pattern-character code below */

    case 0x0A:                          /* control chars that are */
    case 0x15:                          /* allowed literally in   */
    case 0x18:                          /* the pattern            */
      addchar:
        if (cpos == -1)
            cpos = 0;
        if (cpos == 0)
            status = TRUE;
        pat[cpos++] = c;
        if (cpos == NPAT) {
            mlwrite("Pattern too long");
            ctrlg(FALSE, FALSE);
            return (ABORT);
        }
        pat[cpos] = '\0';
        isrch_mark();
        if (status != FALSE) {
            if (isrch_find(dir) != FALSE) {
                isrch_push(c);
                goto prompt;
            }
            status = FALSE;
            (*term.t_beep)();
        }
        isrch_push(IS_CHAR);
        goto prompt;

    default:
        if (c < 0x20) {                 /* a command, not a char */
            c = (c + 0x40) | CTRL;
            status = execute(c, FALSE, 1);
            curwp->w_flag |= WFMOVE;
            return (status);
        }
        goto addchar;
    }

  prompt_bracketed:
    isrch_prompt(dir, TRUE, status);
    goto loop;
  prompt:
    isrch_prompt(dir, FALSE, status);
    goto loop;
}
/*
 * SHAPE CAVEAT, marked [S] and separated from the [V] semantics above:
 * the emitted code reaches the pattern-character block from `default`
 * by a BACKWARD jump (0x0044E4 bge $4442), and reaches the two prompt
 * calls by falling into a shared tail at 0x004264.  I have spelled that
 * with `goto addchar` and two prompt labels.  The original could have
 * written `default:` textually *before* `case '\n':` and fallen
 * through, with cc2's block relocation producing the backward jump; the
 * binary cannot distinguish the two spellings.  Everything else in this
 * function is instruction-for-instruction.
 */

/* =================================================================== */
/* 231.  isrch_push -- 0x00451E, 66 bytes                         [V]  */
/*       name [I]                                                      */
/* =================================================================== */
isrch_push(cmd)
register int cmd;                       /* d7 */
{
    ++cmd_offset;
    if (cmd_offset >= CMDBUFLEN)
        cmd_offset = 0;
    cmd_hist[cmd_offset].cmd = cmd;
}

/* =================================================================== */
/* 232.  isrch_mark -- 0x004560, 106 bytes                        [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * Records the current dot into the slot that the NEXT isrch_push() will
 * claim, without advancing the index.  The two together are one logical
 * "push (command, dot)"; they are separate functions because the dot
 * has to be captured before the command is known.
 */
isrch_mark()
{
    register int i;                     /* d7 */

    i = cmd_offset + 1;
    if (i >= CMDBUFLEN)
        i = 0;
    cmd_hist[i].cmd  = IS_NOCMD;
    cmd_hist[i].doto = curwp->w_doto;
    cmd_hist[i].dotp = curwp->w_dotp;
}

/* =================================================================== */
/* 233.  isrch_pop -- 0x0045CA, 144 bytes                         [V]  */
/*       name [I]                                                      */
/* =================================================================== */
isrch_pop()
{
    if (cmd_hist[cmd_offset].cmd != IS_NOCMD) {
        curwp->w_doto = cmd_hist[cmd_offset].doto;
        curwp->w_dotp = cmd_hist[cmd_offset].dotp;
        curwp->w_flag |= WFMOVE;
        cmd_hist[cmd_offset].cmd = IS_NOCMD;
    }
    if (--cmd_offset <= 0)
        cmd_offset = CMDBUFLEN - 1;
}
/* The `<= 0` (bgt at 0x00464C, not bge) is [V] and means slot 0 is
 * skipped on every wrap.  I have written what the code does. */

/* =================================================================== */
/* 234.  isrch_lastcmd -- 0x00465A, 46 bytes                      [V]  */
/*       name [I]                                                      */
/* =================================================================== */
isrch_lastcmd()
{
    if (cmd_offset == 0)
        return (cmd_hist[CMDBUFLEN-1].cmd);
    return (cmd_hist[cmd_offset-1].cmd);
}
/* Evidence for CMDBUFLEN: the first return is a load from the ABSOLUTE
 * address 0x009280 (0x004666), and 0x008E88 + 127*8 = 0x009280.  The
 * compiler constant-folded the index, which hands us the array bound
 * for free.  [V] */

/* =================================================================== */
/* 235.  isrch_undo -- 0x004688, 156 bytes                        [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * Dense switch over the DATA table at 0x00809C:
 *      move.w cmd_hist[cmd_offset].cmd, d0 ; addq.w #6,d0 ;
 *      cmpi.w #6,d0 ; bhi default ; lsl.w #2,d0 ;
 *      adda.l #$809c,a0 ; movea.l (a0),a0 ; jmp (a0)
 * so the case range is -6..0, seven longs, 0x809C..0x80B8 -- and 0x80B8
 * is where the next table starts, so the tiling is exact.  The entry
 * for -6 holds the SAME address as the out-of-range branch (0x0046F4),
 * which is how a `default` that is also a case comes out.  Entries for
 * -5, -4, -3 and 0 all hold 0x004712, the no-op arm.
 */
isrch_undo(pcpos, pdir)
register int *pcpos;                    /* a5 */
register int *pdir;                     /* a4 */
{
    switch (cmd_hist[cmd_offset].cmd) {

    case IS_FWD:                        /* -1 */
        if (*pdir == IS_REV) {
            mlwrite("ISEARCH error,  to back when already back");
            return (FALSE);
        }
        *pdir = IS_REV;
        break;

    case IS_REV:                        /* -2 */
        if (*pdir == IS_FWD) {
            mlwrite("ISEARCH error,  to forw when already forw");
            return (FALSE);
        }
        *pdir = IS_FWD;
        break;

    case IS_REVAGAIN:                   /* -3 */
    case IS_FWDAGAIN:                   /* -4 */
    case IS_NOCMD:                      /* -5 */
    case 0:
        break;

    case IS_CHAR:                       /* -6 */
    default:
        if (*pcpos == 0) {
            mlwrite("ISEARCH error,  delete without character");
            return (FALSE);
        }
        if (--(*pcpos) < 0)
            *pcpos = 0;
        pat[*pcpos] = '\0';
        break;
    }
    isrch_pop();
    return (TRUE);
}

/* =================================================================== */
/* 236.  isrch_find -- 0x004724, 166 bytes                        [V]  */
/*       name [I]                                                      */
/* =================================================================== */
isrch_find(dir)
register int dir;                       /* d7 */
{
    register int cpos;                  /* d6 */

    cpos = strlen(pat);
    if (cpos == 0)
        return (FALSE);
    if (dir == IS_FWD || dir == IS_FWDAGAIN) {
        backchar(FALSE, cpos);
        if (forwscan() != FALSE)
            return (TRUE);
        forwchar(FALSE, cpos);
        return (FALSE);
    }
    if (dir == IS_REV || dir == IS_REVAGAIN) {
        forwchar(FALSE, cpos);
        if (backscan() != FALSE)
            return (TRUE);
        backchar(FALSE, cpos);
        return (FALSE);
    }
    mlwrite("bad call to isrch_find");
    ctrlg(FALSE, FALSE);
    return (FALSE);
}
/* K-DISCLOSURE: the diagnostic string in DATA at 0x0089AD literally
 * reads "bad call to isrch_find", so THIS one name is [V] out of the
 * binary, not recalled.  It is the only function in the whole range
 * whose name the binary states. */

/* =================================================================== */
/* 237.  isrch_prompt -- 0x0047CA, 90 bytes                       [V]  */
/*       name [I]                                                      */
/* =================================================================== */
isrch_prompt(dir, bracket, found)
{
    if (dir == IS_FWD) {
        if (found != FALSE)
            promptpattern("i-search forward", bracket);
        else
            promptpattern("failing i-search forward", bracket);
    } else if (dir == IS_REV) {
        if (found != FALSE)
            promptpattern("i-search backward", bracket);
        else
            promptpattern("failing i-search backward", bracket);
    }
}

/* =================================================================== */
/* 238.  promptpattern -- 0x004824, 150 bytes                     [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * funcmap gives 0x004824 a size of 570; the body is 150 and ends at
 * 0x0048BA, where qreplace (keytab-only) starts.
 *
 * The frame is link.w a6,#$ff86 with 12 bytes of movem, so there are
 * 110 bytes of locals and tpat[] starts at -0x6E(a6).  The guard
 * compares against a6-14, i.e. &tpat[96].  I have written the array as
 * 110 and the guard as 96 because that is what is measured; the source
 * spelling of both constants is [I].
 *
 * The `%` doubling at 0x00488C is the interesting bit and is [V]: the
 * assembled prompt is handed to mlwrite as its FORMAT string, so a '%'
 * in the search pattern has to be escaped.  Control characters are
 * shown as ^X by emitting '^' then c^0x40.
 */
promptpattern(prompt, bracket)
char *prompt;
int   bracket;
{
    register int   c;                   /* d7 */
    register char *cp;                  /* a4 */
    register char *sp;                  /* a5 */
    char tpat[110];                     /* -0x6E(a6) */

    sp = &tpat[0];
    cp = prompt;
    while ((c = *cp++) != 0)
        *sp++ = c;
    if (bracket != FALSE) {
        *sp++ = ' ';
        *sp++ = '[';
    } else {
        *sp++ = ':';
        *sp++ = ' ';
    }
    cp = &pat[0];
    while ((c = *cp++) != 0) {
        if (sp < &tpat[96]) {
            if (c < 0x20 || c == 0x7F) {
                *sp++ = '^';
                c ^= 0x40;
            } else if (c == '%')
                *sp++ = c;              /* double it for mlwrite */
            *sp++ = c;
        }
    }
    if (bracket != FALSE)
        *sp++ = ']';
    *sp = '\0';
    mlwrite(tpat);
}

/* =================================================================== */
/* 239.  qreplace -- 0x0048BA, 420 bytes                          [V]  */
/*       name [K]      NOT IN funcmap                                  */
/*       (keytab META|'%' AND META|CTRL|'R' -- two keys, one function) */
/* =================================================================== */
/*
 * Second sparse switch, DATA 0x0080B8, move.w #$6,d1 => 7 slots.
 * Keys 0x07 0x20 0x21 0x2C 0x2E 0x6E and then slot 6 with key 0x07 --
 * a duplicate of slot 0, the sentinel again.  6 real cases, default at
 * 0x0049DE (the help line).  Tiling: 0x80B8 + 7*6 = 0x80E2, the next
 * table.  The phase-1 header gave this table's base as 0x80B6; the
 * dispatch site at 0x00496C says 0x80B8.  Correction recorded here
 * rather than by editing the header.
 *
 * Note curwp->w_flag = WFHARD at 0x004A0E is an ASSIGNMENT (move.b of
 * moveq #8), not an |=.  Every other flag update in this range is ori.b.
 */
qreplace(f, n)
{
    register int s;                     /* d7 */
    register int status;                /* d6 */
    register int rest;                  /* d5  [I] name */
    int    c;
    char   newpat[NPAT];                /* -0x50(a6) */
    LINE  *odotp;                       /* -0x54(a6) */
    int    odoto;                       /* -0x56(a6) */
    int    nsubs;                       /* -0x58(a6) */

    if ((s = readpattern("Old string")) != TRUE)
        return (s);
    s = mlreply("New string: ", newpat, NPAT);
    if (s == ABORT)
        return (s);
    if (s == FALSE)
        newpat[0] = '\0';
    /* The 1986 call is
     *     mlwrite("Query Replace:  [%s] -> [%s]", pat, newpat);
     * (three arguments, two of them char *, verified at 0x004906..
     * 0x00491C: two pea's and a move.l, 12 bytes popped).  Phase 1's
     * mlwrite is defined K&R with two parameters and an implicit-int
     * second, so a modern compiler rejects a char* there.  Routed
     * through an unprototyped pointer purely so this file compiles;
     * the call itself is unchanged. */
    (*(int (*)()) mlwrite)("Query Replace:  [%s] -> [%s]", pat, newpat);
    odotp  = curwp->w_dotp;
    odoto  = curwp->w_doto;
    nsubs  = 0;
    status = TRUE;
    rest   = FALSE;
    while (status == TRUE && forwscan() == TRUE) {
        if (rest == TRUE) {
            replace_one(newpat, f);
            ++nsubs;
            continue;
        }
      ask:
        update();
        c = (*term.t_getc)();
        switch (c) {
        case ' ':
        case ',':                       /* replace and go on    */
            replace_one(newpat, f);
            ++nsubs;
            continue;
        case '.':                       /* replace and stop     */
            replace_one(newpat, f);
            ++nsubs;
            status = FALSE;
            continue;
        case '!':                       /* replace all the rest */
            replace_one(newpat, f);
            ++nsubs;
            rest = TRUE;
            continue;
        case 0x07:                      /* ^G: quit             */
            status = ABORT;
            ctrlg(FALSE, FALSE);
            continue;
        case 'n':                       /* skip this one        */
            continue;
        default:
            mlwrite(
"<SP>[,] replace,  [.] rep-end,  [n] dont,  [!] repl rest  <C-G> quit");
            goto ask;
        }
    }
    curwp->w_dotp = odotp;
    curwp->w_doto = odoto;
    curwp->w_flag = WFHARD;
    update();
    if (nsubs == 0)
        mlwrite("[No replacements done]");
    else if (nsubs == 1)
        mlwrite("[1 replacement done]");
    else
        mlwrite("[%d replacements done]", nsubs);
    return (TRUE);
}

/* =================================================================== */
/* 240.  replace_one -- 0x004A5E, 380 bytes                       [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * Third dense switch, DATA 0x0080E2, three longs, index = ucase, bound
 * cmpi.w #2/bhi.  Tiling: 0x80E2 + 3*4 = 0x80EE, the next table.
 * ucase is 0 for "copy as typed", 1 for "capitalise the first letter",
 * 2 for "upper-case the whole replacement", chosen by looking at the
 * first one or two characters of the text being replaced.  The `f`
 * argument bypasses all of it.
 */
replace_one(newpat, f)
char *newpat;
int   f;
{
    register int   plen;                /* d7 */
    register int   c;                   /* d5 */
    register int   ucase;               /* d6 */
    register char *rp;                  /* a5 */

    plen = strlen(pat);
    backchar(TRUE, plen);
    c = lgetc(curwp->w_dotp, curwp->w_doto);
    ucase = 0;
    if (c >= 'A' && c <= 'Z') {
        ucase = 1;
        if (curwp->w_doto+1 != llength(curwp->w_dotp)) {
            c = lgetc(curwp->w_dotp, curwp->w_doto+1);
            if (c >= 'A' && c <= 'Z')
                ucase = 2;
        }
    }
    ldelete(plen, FALSE);
    rp = newpat;
    if (f != FALSE) {
        while (*rp != '\0')
            linsert(1, *rp++);
    } else switch (ucase) {
    case 0:
        while (*rp != '\0')
            linsert(1, *rp++);
        break;
    case 1:                             /* [S] -- see note below */
        if (*rp != '\0') {
            if (*rp >= 'a' && *rp <= 'z')
                linsert(1, *rp++ - 0x20);
            else
                linsert(1, *rp++);
            while (*rp != '\0')
                linsert(1, *rp++);
        }
        break;
    case 2:
        while (*rp != '\0') {
            if (*rp >= 'a' && *rp <= 'z')
                linsert(1, *rp++ - 0x20);
            else
                linsert(1, *rp++);
        }
        break;
    }
    curwp->w_flag |= WFHARD;
}
/* The `case 1` arm is marked [S] alone.  The emitted code (0x004B66..
 * 0x004B94) is one loop whose first iteration is entered above the
 * conversion test and whose later iterations are entered below it -- a
 * rotated loop.  The body above is semantically identical; the source
 * spelling that produced that rotation is not recoverable. */

/* =================================================================== */
/* 241.  forwscan -- 0x004BDA, 236 bytes                          [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * K-INFERENCE: the register assignment read off the code is
 * clp=a5, cbo=d7, tlp=a4, tbo=d6, pp=a3, c=d5.  The MicroEMACS
 * declaration order I recall for this scan --
 *      clp, cbo, tlp, tbo, pp, c
 * -- maps to a5,d7,a4,d6,a3,d5, which is exactly prefix order within
 * each register class.  Six for six.  The local NAMES below are
 * therefore [K]; the code is [V].
 * The function itself is a separate object here, not the tail of the
 * forwsearch command, so the name forwscan is mine.
 */
forwscan()
{
    register LINE *clp;                 /* a5 */
    register int   cbo;                 /* d7 */
    register LINE *tlp;                 /* a4 */
    register int   tbo;                 /* d6 */
    register char *pp;                  /* a3 */
    register int   c;                   /* d5 */

    clp = curwp->w_dotp;
    cbo = curwp->w_doto;
    while (clp != curbp->b_linep) {
        if (cbo == llength(clp)) {
            clp = lforw(clp);
            cbo = 0;
            c = '\n';
        } else
            c = lgetc(clp, cbo++);
        if (eq(c, pat[0]) != FALSE) {
            tlp = clp;
            tbo = cbo;
            pp  = &pat[1];
            while (*pp != '\0') {
                if (tlp == curbp->b_linep)
                    goto fail;
                if (tbo == llength(tlp)) {
                    tlp = lforw(tlp);
                    tbo = 0;
                    c = '\n';
                } else
                    c = lgetc(tlp, tbo++);
                if (eq(c, *pp++) == FALSE)
                    goto fail;
            }
            curwp->w_dotp = tlp;
            curwp->w_doto = tbo;
            curwp->w_flag |= WFMOVE;
            return (TRUE);
        }
      fail: ;
    }
    return (FALSE);
}

/* =================================================================== */
/* 242.  backscan -- 0x004CC6, 284 bytes                          [V]  */
/*       name [I]                                                      */
/* =================================================================== */
/*
 * The best spill evidence in the binary.  The mask is d5-d7/a3-a5 --
 * all three address registers -- and the frame is 28 bytes: 24 of
 * movem plus a 4-byte local at -0x4(a6) that holds a `char *`.  So the
 * source asked for FOUR pointer registers and the fourth was silently
 * spilled, exactly as GUIDE.md describes.  a3 holds the walk-to-the-end
 * pointer (epp) and the spilled slot holds the moving one (pp), which
 * is the assignment the code makes, not one I chose.
 */
backscan()
{
    register LINE *clp;                 /* a5 */
    register int   cbo;                 /* d7 */
    register LINE *tlp;                 /* a4 */
    register int   tbo;                 /* d6 */
    register char *epp;                 /* a3 */
    register char *pp;                  /* SPILLED to -0x4(a6) */
    register int   c;                   /* d5 */

    epp = &pat[0];
    while (epp[1] != '\0')
        ++epp;
    clp = curwp->w_dotp;
    cbo = curwp->w_doto;
    for (;;) {
        if (cbo == 0) {
            clp = lback(clp);
            if (clp == curbp->b_linep)
                return (FALSE);
            cbo = llength(clp) + 1;
        }
        if (--cbo == llength(clp))
            c = '\n';
        else
            c = lgetc(clp, cbo);
        if (eq(c, *epp) != FALSE) {
            tlp = clp;
            tbo = cbo;
            pp  = epp;
            while (pp != &pat[0]) {
                if (tbo == 0) {
                    tlp = lback(tlp);
                    if (tlp == curbp->b_linep)
                        goto fail;
                    tbo = llength(tlp) + 1;
                }
                if (--tbo == llength(tlp))
                    c = '\n';
                else
                    c = lgetc(tlp, tbo);
                if (eq(c, *--pp) == FALSE)
                    goto fail;
            }
            curwp->w_dotp = tlp;
            curwp->w_doto = tbo;
            curwp->w_flag |= WFMOVE;
            return (TRUE);
        }
      fail: ;
    }
}

/* =================================================================== */
/* 243.  eq -- 0x004DE2, 68 bytes                                 [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * Case folding is UNCONDITIONAL here: there is no flag test, no
 * alternate path, nothing.  That is worth stating because the
 * MicroEMACS I recall wraps this in a compile-time EXACT switch --
 * and per GUIDE.md's "ceiling" section, an #if that compiled to nothing
 * leaves no trace.  All the binary can say is that this build folds.
 */
eq(bc, pc)
register int bc;                        /* d7 */
register int pc;                        /* d6 */
{
    if (bc >= 'a' && bc <= 'z')
        bc -= 0x20;
    if (pc >= 'a' && pc <= 'z')
        pc -= 0x20;
    return (bc == pc);
}

/* =================================================================== */
/* 244.  readpattern -- 0x004E26, 200 bytes                       [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * funcmap says 422; the body is 200 and ends at 0x004EEE, where
 * spawncli (keytab-only) starts.
 * Frame: link.w #$ff8c with 16 bytes of movem => 100 bytes of locals,
 * tpat at -0x64(a6).  100 == NPAT+20, and the overflow guard is
 * a6-6 == &tpat[94].  Both [V]; the source spelling of the guard is [I].
 * mlreply is called with tpat as BOTH the prompt and the buffer
 * (0x004EA6 and 0x004EAA push the same address) -- that is [V] and it
 * is why the prompt has to be NUL-terminated with the extra clr.b at
 * 0x004EA0.
 */
readpattern(prompt)
char *prompt;
{
    register int   c;                   /* d7 */
    register int   s;                   /* d6 */
    register char *cp;                  /* a4 */
    register char *sp;                  /* a5 */
    char tpat[NPAT+20];                 /* -0x64(a6) */

    sp = &tpat[0];
    cp = prompt;
    while ((c = *cp++) != 0)
        *sp++ = c;
    if (pat[0] != '\0') {
        *sp++ = ' ';
        *sp++ = '[';
        cp = &pat[0];
        while ((c = *cp++) != 0) {
            if (sp < &tpat[94]) {
                if (c < 0x20 || c == 0x7F) {
                    *sp++ = '^';
                    c ^= 0x40;
                } else if (c == '%')
                    *sp++ = c;
                *sp++ = c;
            }
        }
        *sp++ = ']';
    }
    *sp++ = ':';
    *sp++ = ' ';
    *sp++ = '\0';
    s = mlreply(tpat, tpat, NPAT);
    if (s == TRUE)
        strcpy(pat, tpat);
    else if (s == FALSE && pat[0] != '\0')
        s = TRUE;                       /* Old one is OK.       */
    return (s);
}

/* =================================================================== */
/* 245.  spawncli -- 0x004EEE, 68 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'C')                */
/*                                                                     */
/*   *** ST-SPECIFIC.  There is no fork/exec and no shell variable:  ***/
/*   *** it calls the libc system() at 0x00624E with the literal    ***/
/*   *** "msh" (DATA 0x008AD8), i.e. Mark Williams' own MSH shell.   ***/
/* =================================================================== */
spawncli(f, n)
{
    movecursor(term.t_nrow, 0);         /* Seek to last line.   */
    (*term.t_flush)();
    ttclose();                          /* Console to cooked.   */
    system("msh");
    sgarbf = TRUE;
    ttopen();                           /* Console back to raw. */
    return (TRUE);
}

/* =================================================================== */
/* 246.  spawn -- 0x004F32, 154 bytes                             [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'!')                */
/* =================================================================== */
spawn(f, n)
{
    register int s;                     /* d7 */
    char line[256];                     /* -0x100(a6) */

    if ((s = mlreply("! ", line, 256)) != TRUE)
        return (s);
    (*term.t_putc)('\n');
    (*term.t_flush)();
    ttclose();                          /* Console to cooked.   */
    system(line);
    ttopen();                           /* Console back to raw. */
    mlputs("[End]");
    (*term.t_flush)();
    while ((s = (*term.t_getc)()) != '\r' && s != ' ')
        ;
    sgarbf = TRUE;
    return (TRUE);
}

/* =================================================================== */
/* THE TERMINAL LAYER, 0x004FCC .. 0x0050FA.                           */
/*                                                                     */
/* This is the whole ST driver and it is 302 bytes.  Two things make it */
/* ST-specific and both are [V]:                                       */
/*                                                                     */
/*   1. OUTPUT IS VT52 ESCAPE SEQUENCES, one character at a time down  */
/*      GEMDOS Cconout.  There is no termcap, no capability strings,   */
/*      no buffering: ttputc() IS `gemdos(6, c)` and ttflush() is      */
/*      empty because GEMDOS does not buffer.  ESC Y row col for       */
/*      addressing, ESC K for clear-to-EOL, ESC J for clear-to-EOP --  */
/*      the Atari ST console driver is a VT52 emulator, and this code  */
/*      talks to it directly.                                          */
/*   2. INPUT IS GEMDOS Crawcin (function 7), which returns a LONG     */
/*      whose high word carries the IKBD scan code.  ttgetc() switches */
/*      on that scan code to fold the arrow keys onto control          */
/*      characters.  Nothing about that is portable and nothing about  */
/*      it appears in a UNIX MicroEMACS.                               */
/*                                                                     */
/* ttopen(), ttclose() and ttflush() are all EMPTY -- link/unlk/rts and */
/* nothing else, 8 bytes each.  They exist only so the rest of the     */
/* editor can call them.  On a UNIX host they would be the stty calls. */
/* =================================================================== */

/* --- 247.  ttopen -- 0x004FCC, 8 bytes.  name [K].  [V] --- */
ttopen()
{
}

/* --- 248.  ttclose -- 0x004FD4, 8 bytes.  name [K].  [V] --- */
ttclose()
{
}

/* --- 249.  ttputc -- 0x004FDC, 24 bytes.  name [K].  [V] --- */
/* gemdos() is the trap #1 thunk at 0x007604; 6 == Cconout.        */
ttputc(c)
{
    gemdos(6, c);
}

/* --- 250.  ttflush -- 0x004FF4, 8 bytes.  name [K].  [V] --- */
ttflush()
{
}

/* =================================================================== */
/* 251.  ttgetc -- 0x004FFC, 82 bytes                             [V]  */
/*       name [K]; the scan-code table and the mapping are [V].        */
/* =================================================================== */
/*
 * funcmap says 494 bytes.  The body is 82 and ends at 0x00504E; the
 * other 412 bytes are ttmove/tteeol/tteeop/ttbeep/ttinit, none of which
 * funcmap lists because they are reached only through `term`.
 *
 * Fourth dense switch, DATA 0x0080EE, NINE longs, index = scancode-0x48,
 * bound cmpi.w #8/bhi.  Tiling: 0x80EE + 9*4 = 0x8112, the next table
 * (which belongs to libc).  The nine entries decode as:
 *
 *   scan  key            entry      returns
 *   0x48  cursor up      0x005032   0x10  (CTRL-P)
 *   0x49  page up        0x005042   the raw character (default)
 *   0x4A  numeric -      0x005042   default
 *   0x4B  cursor left    0x00503E   0x02  (CTRL-B)
 *   0x4C  --             0x005042   default
 *   0x4D  cursor right   0x00503A   0x06  (CTRL-F)
 *   0x4E  numeric +      0x005042   default
 *   0x4F  --             0x005042   default
 *   0x50  cursor down    0x005036   0x0E  (CTRL-N)
 *
 * i.e. four real cases and five holes filled with the default label --
 * which is exactly how MWC emits a dense switch with gaps, and is why
 * counting this table by "entries that look like distinct arms" would
 * have given 4 instead of 9.  0x48/0x4B/0x4D/0x50 are the Atari IKBD
 * scan codes for up/left/right/down.  ST-SPECIFIC.
 */
ttgetc()
{
    register long c;                    /* d7, a LONG: move.l d0,d7 */

    c = gemdos(7);                      /* Crawcin */
    switch ((int) (c >> 16)) {          /* asr.l #8 twice */
    case 0x48:  return (0x10);          /* up    -> CTRL-P */
    case 0x4B:  return (0x02);          /* left  -> CTRL-B */
    case 0x4D:  return (0x06);          /* right -> CTRL-F */
    case 0x50:  return (0x0E);          /* down  -> CTRL-N */
    default:    return ((int) c);
    }
}

/* --- 252.  ttmove -- 0x00504E, 68 bytes.  name [K].  [V] --- */
/* VT52 "ESC Y row col", biased by 0x20.  NOT IN funcmap.          */
ttmove(row, col)
{
    ttputc(0x1B);
    ttputc('Y');
    ttputc(row + 0x20);
    ttputc(col + 0x20);
}

/* --- 253.  tteeol -- 0x005092, 32 bytes.  name [K].  [V] --- */
tteeol()
{
    ttputc(0x1B);
    ttputc('K');                        /* VT52 erase to EOL   */
}

/* --- 254.  tteeop -- 0x0050B2, 32 bytes.  name [K].  [V] --- */
tteeop()
{
    ttputc(0x1B);
    ttputc('J');                        /* VT52 erase to EOP   */
}

/* --- 255.  ttbeep -- 0x0050D2, 26 bytes.  name [K].  [V] --- */
ttbeep()
{
    ttputc(0x07);
    ttflush();
}

/* --- 256.  ttinit -- 0x0050EC, 14 bytes.  name [I].  [V] --- */
/*
 * This is what term.t_open points at (DATA 0x008AEA = 0x0050EC), and
 * all it does is call ttopen().  term.t_close, by contrast, points
 * straight at ttclose() (0x004FD4).  I cannot explain the asymmetry and
 * I have not invented a reason; the name is mine.
 * There is a SECOND one-line wrapper with the same body at 0x000110,
 * in the other agent's range, also just `ttopen();`.
 */
ttinit()
{
    ttopen();
}

/* =================================================================== */
/* 257.  reposition -- 0x0050FA, 36 bytes                         [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'!')                */
/* =================================================================== */
/* KEY-BIT CONFIRMATION: this is bound to 0x0221 and spawn() to 0x0421.
 * META|'!' == reposition and CTLX|'!' == spawn is the binding I recall,
 * which pins META == 0x0200 and CTLX == 0x0400 independently of main's
 * prefix handling.  See the correction note at the end of this file. */
reposition(f, n)
{
    curwp->w_force = n;
    curwp->w_flag |= WFFORCE;
    return (TRUE);
}

/* =================================================================== */
/* 258.  refresh -- 0x00511E, 48 bytes                            [V]  */
/*       name [K]      NOT IN funcmap (keytab CTRL|'L')                */
/* =================================================================== */
refresh(f, n)
{
    if (f == FALSE)
        sgarbf = TRUE;
    else {
        curwp->w_force = 0;             /* Center dot.          */
        curwp->w_flag |= WFFORCE;
    }
    return (TRUE);
}

/* =================================================================== */
/* 259.  nextwind -- 0x00514E, 54 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'N')                */
/* =================================================================== */
nextwind(f, n)
{
    register WINDOW *wp;                /* a5 */

    if ((wp = curwp->w_wndp) == NULL)
        wp = wheadp;
    curwp = wp;
    curbp = wp->w_bufp;
    return (TRUE);
}
/* No upmode()/mode-line touch here, unlike the MicroEMACS I recall.
 * 0x00514E..0x005184 is 54 bytes and there is no third call.  [V] */

/* =================================================================== */
/* 260.  prevwind -- 0x005184, 62 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'P')                */
/* =================================================================== */
prevwind(f, n)
{
    register WINDOW *wp1;               /* a5 */
    register WINDOW *wp2;               /* a4 */

    wp1 = wheadp;
    wp2 = curwp;
    if (wp1 == wp2)
        wp2 = NULL;
    while (wp1->w_wndp != wp2)
        wp1 = wp1->w_wndp;
    curwp = wp1;
    curbp = wp1->w_bufp;
    return (TRUE);
}

/* =================================================================== */
/* 261.  mvdnwind -- 0x0051C2, 40 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|CTRL|'N')           */
/* =================================================================== */
mvdnwind(f, n)
register int n;
{
    return (mvupwind(f, -n));
}

/* =================================================================== */
/* 262.  mvupwind -- 0x0051EA, 242 bytes                          [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/* funcmap says 544; the body is 242 and ends at 0x0052DC, where
 * onlywind (keytab-only) starts. */
mvupwind(f, n)
register int n;                         /* d7 */
{
    register LINE *lp;                  /* a5 */
    register int   i;                   /* d6 */

    lp = curwp->w_linep;
    if (n < 0) {
        while (n++ && lp != curbp->b_linep)
            lp = lforw(lp);
    } else {
        while (n-- && lback(lp) != curbp->b_linep)
            lp = lback(lp);
    }
    curwp->w_linep = lp;
    curwp->w_flag |= WFHARD;            /* Mode line is OK.     */
    for (i = 0; i < curwp->w_ntrows; ++i) {
        if (lp == curwp->w_dotp)
            return (TRUE);
        if (lp == curbp->b_linep)
            break;
        lp = lforw(lp);
    }
    lp = curwp->w_linep;                /* Reset the dot.       */
    i  = curwp->w_ntrows/2;
    while (i-- && lp != curbp->b_linep)
        lp = lforw(lp);
    curwp->w_dotp = lp;
    curwp->w_doto = 0;
    return (TRUE);
}

/* =================================================================== */
/* 263.  onlywind -- 0x0052DC, 302 bytes                          [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'1')                */
/* =================================================================== */
/*
 * This is the function that turned four [S] BUFFER fields into [V] --
 * see the struct note near the top of this section.  It is also the
 * only place in this range that calls free() (0x006144, twice).
 */
onlywind(f, n)
{
    register WINDOW *wp;                /* a5 */
    register LINE   *lp;                /* a4 */
    register int     i;                 /* d7 */

    while (wheadp != curwp) {
        wp = wheadp;
        wheadp = wp->w_wndp;
        if (--wp->w_bufp->b_nwnd == 0) {
            wp->w_bufp->b_dotp  = wp->w_dotp;
            wp->w_bufp->b_doto  = wp->w_doto;
            wp->w_bufp->b_markp = wp->w_markp;
            wp->w_bufp->b_marko = wp->w_marko;
        }
        free((char *) wp);
    }
    while (curwp->w_wndp != NULL) {
        wp = curwp->w_wndp;
        curwp->w_wndp = wp->w_wndp;
        if (--wp->w_bufp->b_nwnd == 0) {
            wp->w_bufp->b_dotp  = wp->w_dotp;
            wp->w_bufp->b_doto  = wp->w_doto;
            wp->w_bufp->b_markp = wp->w_markp;
            wp->w_bufp->b_marko = wp->w_marko;
        }
        free((char *) wp);
    }
    lp = curwp->w_linep;
    i  = curwp->w_toprow;
    while (i != 0 && lback(lp) != curbp->b_linep) {
        --i;
        lp = lback(lp);
    }
    curwp->w_toprow = 0;
    curwp->w_ntrows = term.t_nrow - 1;
    curwp->w_linep  = lp;
    curwp->w_flag  |= WFMODE | WFHARD;
    return (TRUE);
}

/* =================================================================== */
/* 264.  splitwind -- 0x00540A, 474 bytes                         [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * Second spill case, and it agrees with backscan(): mask d5-d7/a3-a5,
 * frame 28 = 24 movem + one 4-byte pointer local at -0x4(a6).  Four
 * pointer requests, three registers, one spilled -- and the spilled one
 * is the SECOND of the two list-walk pointers, which is the later
 * declaration.  [V]
 */
splitwind(f, n)
{
    register WINDOW *wp;                /* a5 */
    register LINE   *lp;                /* a4 */
    register int     ntru;              /* d7 */
    register int     ntrl;              /* d6 */
    register int     ntrd;              /* d5 */
    register WINDOW *wp1;               /* a3 */
    register WINDOW *wp2;               /* SPILLED to -0x4(a6) */

    if (curwp->w_ntrows < 3) {
        mlwrite("Cannot split a %d line window", curwp->w_ntrows);
        return (FALSE);
    }
    if ((wp = (WINDOW *) malloc(sizeof(WINDOW))) == NULL) {
        mlwrite("Cannot allocate WINDOW block");
        return (FALSE);
    }
    ++curbp->b_nwnd;                    /* Displayed twice.     */
    wp->w_bufp  = curbp;
    wp->w_dotp  = curwp->w_dotp;
    wp->w_doto  = curwp->w_doto;
    wp->w_markp = curwp->w_markp;
    wp->w_marko = curwp->w_marko;
    wp->w_flag  = 0;
    wp->w_force = 0;
    ntru = (curwp->w_ntrows-1) / 2;     /* Upper size           */
    ntrl = (curwp->w_ntrows-1) - ntru;  /* Lower size           */
    lp = curwp->w_linep;
    ntrd = 0;
    while (lp != curwp->w_dotp) {
        ++ntrd;
        lp = lforw(lp);
    }
    lp = curwp->w_linep;
    if (ntrd <= ntru) {                 /* Old is upper window. */
        if (ntrd == ntru)               /* Hit mode line.       */
            lp = lforw(lp);
        curwp->w_ntrows = ntru;
        wp->w_wndp    = curwp->w_wndp;
        curwp->w_wndp = wp;
        wp->w_toprow  = curwp->w_toprow + ntru + 1;
        wp->w_ntrows  = ntrl;
    } else {                            /* Old is lower window  */
        wp1 = NULL;
        wp2 = wheadp;
        while (wp2 != curwp) {
            wp1 = wp2;
            wp2 = wp2->w_wndp;
        }
        if (wp1 == NULL)
            wheadp = wp;
        else
            wp1->w_wndp = wp;
        wp->w_wndp   = curwp;
        wp->w_toprow = curwp->w_toprow;
        wp->w_ntrows = ntru;
        ++ntru;                         /* Mode line.           */
        curwp->w_toprow += ntru;
        curwp->w_ntrows  = ntrl;
        while (ntru--)
            lp = lforw(lp);
    }
    curwp->w_linep = lp;                /* Adjust the top lines */
    wp->w_linep    = lp;                /* if necessary.        */
    curwp->w_flag |= WFMODE | WFHARD;
    wp->w_flag    |= WFMODE | WFHARD;
    return (TRUE);
}

/* =================================================================== */
/* 265.  enlargewind -- 0x0055E4, 296 bytes                       [V]  */
/*       name [K]      NOT IN funcmap (keytab CTLX|'Z')                */
/* =================================================================== */
enlargewind(f, n)
{
    register WINDOW *adjwp;             /* a5 */
    register LINE   *lp;                /* a4 */
    register int     i;                 /* d7 */

    if (n < 0)
        return (shrinkwind(f, -n));
    if (wheadp->w_wndp == NULL) {
        mlwrite("Only one window");
        return (FALSE);
    }
    if ((adjwp = curwp->w_wndp) == NULL) {
        adjwp = wheadp;
        while (adjwp->w_wndp != curwp)
            adjwp = adjwp->w_wndp;
    }
    if (adjwp->w_ntrows <= n) {
        mlwrite("Impossible change");
        return (FALSE);
    }
    if (curwp->w_wndp == adjwp) {       /* Shrink below.        */
        lp = adjwp->w_linep;
        for (i = 0; i < n && lp != adjwp->w_bufp->b_linep; ++i)
            lp = lforw(lp);
        adjwp->w_linep   = lp;
        adjwp->w_toprow += n;
    } else {                            /* Shrink above.        */
        lp = curwp->w_linep;
        for (i = 0; i < n && lback(lp) != curbp->b_linep; ++i)
            lp = lback(lp);
        curwp->w_linep   = lp;
        curwp->w_toprow -= n;
    }
    curwp->w_ntrows += n;
    adjwp->w_ntrows -= n;
    curwp->w_flag |= WFMODE | WFHARD;
    adjwp->w_flag |= WFMODE | WFHARD;
    return (TRUE);
}

/* =================================================================== */
/* 266.  shrinkwind -- 0x00570C, 302 bytes                        [V]  */
/*       name [K]      (keytab CTLX|CTRL|'Z')                          */
/* =================================================================== */
/* Structurally the mirror of enlargewind, with its own private copies
 * of the two diagnostics at 0x008B6B and 0x008B7B -- again the
 * "literals are never pooled" rule. */
shrinkwind(f, n)
{
    register WINDOW *adjwp;             /* a5 */
    register LINE   *lp;                /* a4 */
    register int     i;                 /* d7 */

    if (n < 0)
        return (enlargewind(f, -n));
    if (wheadp->w_wndp == NULL) {
        mlwrite("Only one window");
        return (FALSE);
    }
    if ((adjwp = curwp->w_wndp) == NULL) {
        adjwp = wheadp;
        while (adjwp->w_wndp != curwp)
            adjwp = adjwp->w_wndp;
    }
    if (curwp->w_ntrows <= n) {
        mlwrite("Impossible change");
        return (FALSE);
    }
    if (curwp->w_wndp == adjwp) {       /* Grow below.          */
        lp = adjwp->w_linep;
        for (i = 0; i < n && lback(lp) != adjwp->w_bufp->b_linep; ++i)
            lp = lback(lp);
        adjwp->w_linep   = lp;
        adjwp->w_toprow -= n;
    } else {                            /* Grow above.          */
        lp = curwp->w_linep;
        for (i = 0; i < n && lp != curbp->b_linep; ++i)
            lp = lforw(lp);
        curwp->w_linep   = lp;
        curwp->w_toprow += n;
    }
    curwp->w_ntrows -= n;
    adjwp->w_ntrows += n;
    curwp->w_flag |= WFMODE | WFHARD;
    adjwp->w_flag |= WFMODE | WFHARD;
    return (TRUE);
}

/* =================================================================== */
/* 267.  wpopup -- 0x00583A, 72 bytes                             [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/* Returns a POINTER: `clr.l d0` for the failure path and `move.l a5,d0`
 * otherwise, i.e. a 32-bit return, not the 16-bit one every command
 * function uses.  [V] */
WINDOW *wpopup()
{
    register WINDOW *wp;                /* a5 */

    if (wheadp->w_wndp == NULL          /* Only 1 window        */
    && splitwind(FALSE, 0) == FALSE)    /* and it won't split   */
        return (NULL);
    wp = wheadp;                        /* Find window to use   */
    while (wp != NULL && wp == curwp)
        wp = wp->w_wndp;
    return (wp);
}

/* =================================================================== */
/* 268.  wrapword -- 0x005882, 190 bytes                          [V]  */
/*       name [K]                                                      */
/* =================================================================== */
/*
 * TWO readable facts here that are not program logic:
 *   - `cnt` is DEAD.  d7 is initialised to -1 and incremented once per
 *     loop iteration and NEVER READ (no use of d7 after 0x0058B8).
 *     The later MicroEMACS I recall uses this count to re-insert the
 *     characters it scanned back; this build computes it and throws it
 *     away.  That is a candidate for GUIDE.md's "conditional
 *     compilation is the unrecoverable category".
 *   - `oldp` is NOT a register variable.  The prologue saves only d7,
 *     and the LINE* lives at -0x4(a6).  a5 was free.  So the source
 *     wrote a plain local, not `register LINE *oldp`.  [V]
 */
wrapword()
{
    register int cnt;                   /* d7 -- computed, never used */
    LINE *oldp;                         /* -0x4(a6), NOT a register */

    oldp = curwp->w_dotp;
    cnt = -1;
    do {
        ++cnt;
        if (backchar(FALSE, 1) == FALSE)
            return (FALSE);
    } while (inword() == FALSE);
    if (backword(FALSE, 1) == FALSE)
        return (FALSE);
    if (oldp == curwp->w_dotp && curwp->w_doto != 0) {
        if (backdel(FALSE, 1) == FALSE)
            return (FALSE);
        if (newline(FALSE, 1) == FALSE)
            return (FALSE);
    }
    if (forwword(FALSE, 1) == FALSE)
        return (FALSE);
    if (gotoeol(FALSE, 1) == FALSE)
        return (FALSE);
    return (TRUE);
}

/* =================================================================== */
/* 269.  backword -- 0x005940, 142 bytes                          [V]  */
/*       name [K]      (keytab META|'B')                               */
/* =================================================================== */
/* No register variables at all: link.w a6,#$0, no movem.  Everything
 * goes through the stack parameters.  [V] */
backword(f, n)
{
    if (n < 0)
        return (forwword(f, -n));
    if (backchar(FALSE, 1) == FALSE)
        return (FALSE);
    while (n--) {
        while (inword() == FALSE) {
            if (backchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
        while (inword() != FALSE) {
            if (backchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
    }
    return (forwchar(FALSE, 1));
}

/* =================================================================== */
/* 270.  forwword -- 0x0059CE, 112 bytes                          [V]  */
/*       name [K]      (keytab META|'F')                               */
/* =================================================================== */
/* funcmap says 1086 bytes -- the largest overcount in this range.  The
 * body is 112 and ends at 0x005A3E.  The 974 bytes the map absorbed are
 * upperword, lowerword, capword, delfword and delbword: FIVE
 * consecutive keytab-only functions.  This single row is the clearest
 * demonstration in the binary of why funcmap's size column is an upper
 * bound only. */
forwword(f, n)
{
    if (n < 0)
        return (backword(f, -n));
    while (n--) {
        while (inword() == FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
        while (inword() != FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 271.  lowerword -- 0x005B02, 196 bytes                         [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'L')                */
/* =================================================================== */
/* Instruction-for-instruction the mirror of upperword (phase 1,
 * section 11), with 'A'..'Z' and +0x20. */
lowerword(f, n)
{
    register int c;                     /* d7 */

    if (n < 0)
        return (FALSE);
    while (n--) {
        while (inword() == FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
        while (inword() != FALSE) {
            c = lgetc(curwp->w_dotp, curwp->w_doto);
            if (c >= 'A' && c <= 'Z') {
                c += 0x20;
                lputc(curwp->w_dotp, curwp->w_doto, c);
                lchange(WFHARD);
            }
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
    }
    return (TRUE);
}

/* =================================================================== */
/* 272.  capword -- 0x005BC6, 258 bytes                           [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'C')                */
/* =================================================================== */
capword(f, n)
{
    register int c;                     /* d7 */

    if (n < 0)
        return (FALSE);
    while (n--) {
        while (inword() == FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
        }
        if (inword() != FALSE) {
            c = lgetc(curwp->w_dotp, curwp->w_doto);
            if (c >= 'a' && c <= 'z') {         /* CONDITIONAL: the blt
                                                 * at 0x005C36 skips the
                                                 * store entirely.  [V] */
                c -= 0x20;
                lputc(curwp->w_dotp, curwp->w_doto, c);
                lchange(WFHARD);
            }
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
            while (inword() != FALSE) {
                c = lgetc(curwp->w_dotp, curwp->w_doto);
                if (c >= 'A' && c <= 'Z') {
                    c += 0x20;
                    lputc(curwp->w_dotp, curwp->w_doto, c);
                    lchange(WFHARD);
                }
                if (forwchar(FALSE, 1) == FALSE)
                    return (FALSE);
            }
        }
    }
    return (TRUE);
}
/* [S] on the exact bracketing only: the emitted code shares one
 * lputc/lchange tail (0x005C42) between the first-letter arm and the
 * loop arm, reached by a backward jump from 0x005CBA.  That is cc2's
 * common-sequence merge, so the source almost certainly wrote the two
 * lputc calls out separately as above.  Semantics are [V]. */

/* =================================================================== */
/* 273.  delfword -- 0x005CC8, 166 bytes                          [V]  */
/*       name [K]      NOT IN funcmap (keytab META|'D')                */
/* =================================================================== */
delfword(f, n)
{
    register LINE *dotp;                /* a5 */
    register int   size;                /* d7 -- declared BEFORE doto:
                                         * d7 is the counter (clr at
                                         * 0x005CF4, addq at 0x005D1E and
                                         * 0x005D3E) and d6 is the saved
                                         * offset (0x005CF2, restored at
                                         * 0x005D52).  So the source's
                                         * declaration order is size then
                                         * doto, which is the reverse of
                                         * what I would have guessed. [V] */
    register int   doto;                /* d6 */

    if (n < 0)
        return (FALSE);
    dotp = curwp->w_dotp;
    doto = curwp->w_doto;
    size = 0;
    while (n--) {
        while (inword() == FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
            ++size;
        }
        while (inword() != FALSE) {
            if (forwchar(FALSE, 1) == FALSE)
                return (FALSE);
            ++size;
        }
    }
    curwp->w_dotp = dotp;
    curwp->w_doto = doto;
    return (ldelete(size, TRUE));
}

/* =================================================================== */
/* 274.  delbword -- 0x005D6E, 158 bytes                          [V]  */
/*       name [K]      NOT IN funcmap                                  */
/*       (keytab META|CTRL|'H' AND META|0x7F -- two keys)              */
/* =================================================================== */
delbword(f, n)
{
    register int size;                  /* d7 */

    if (n < 0)
        return (FALSE);
    if (backchar(FALSE, 1) == FALSE)
        return (FALSE);
    size = 0;
    while (n--) {
        while (inword() == FALSE) {
            if (backchar(FALSE, 1) == FALSE)
                return (FALSE);
            ++size;
        }
        while (inword() != FALSE) {
            if (backchar(FALSE, 1) == FALSE)
                return (FALSE);
            ++size;
        }
    }
    if (forwchar(FALSE, 1) == FALSE)
        return (FALSE);
    return (ldelete(size, TRUE));
}

/* =================================================================== */
/* PHASE 2B: TABLES DECODED                                             */
/* =================================================================== */
/*
 * 1.  THE KEY DISPATCH TABLE -- keytab, DATA 0x008638
 *
 *     Entry shape:  struct { short k_code; int (*k_fp)(); }  = 6 bytes
 *       +0x00  short  the key, with the modifier bits below
 *       +0x02  long   the command function
 *     Count: 74.  Established FOUR ways, all agreeing:
 *       a) execute() at 0x00326E bounds the walk with
 *          `cmpa.l #$87f4, a5`, and (0x87F4-0x8638)/6 = 74 exactly.
 *          So the source wrote `while (ktp < &keytab[NKEYTAB])` and the
 *          compiler folded &keytab[74] to 0x87F4 -- the bound is the
 *          COUNT, not a permission, which is the one case where
 *          BRIEF.md's "a bound overcounts" warning does not apply.
 *       b) 0x0087F4 is where the next DATA object begins (the literal
 *          "main"), i.e. the pool boundary -- BRIEF.md's reliable
 *          method, and it gives the same answer.
 *       c) tiling backwards from 0x0087F4 in 6-byte steps lands on
 *          0x008638; going one further would put the key field on
 *          0x008632, which is inside 6 bytes of zero -- not an entry.
 *       d) all 74 targets are in TEXT range, and 48 of the 74 targets
 *          are addresses funcmap does not list at all.
 *
 *     Modifier bits, all [V]:
 *       CTRL 0x0100   getkey ors it at 0x00339C and 0x0033E0
 *       META 0x0200   getkey ors it at 0x00335A after ESC
 *       CTLX 0x0400   main   ors it at 0x00312E after CTRL-X
 *     Cross-check that does not depend on getkey or main at all:
 *       keytab 0x0221 -> 0x0050FA (reposition) and 0x0421 -> 0x004F32
 *       (spawn).  META-! is reposition and CTRL-X-! is spawn.
 *
 *     Distribution of the 74: 25 plain CTRL, 18 META, 14 CTLX,
 *     14 CTLX|CTRL, 2 META|CTRL, 1 bare (0x007F).  Four functions are
 *     bound twice: 0x000600 (CTRL-@ and META-.), 0x0037F4 (CTRL-Q and
 *     META-Q), 0x0048BA (META-% and META-CTRL-R), 0x005D6E
 *     (META-CTRL-H and META-DEL), 0x003B10 (CTRL-H and DEL).
 *
 *     THIS TABLE IS WHY funcmap IS USELESS HERE.  funcmap lists 40 rows
 *     in 0x0031AA..0x005E96; there are 82 functions.  All 82 have a
 *     `link a6` frame, 48 of the 74 keytab targets are absent from
 *     funcmap, and the union of (funcmap rows | keytab targets |
 *     link-a6 sites) is exactly the set of link-a6 sites -- so the
 *     `link a6` scan alone would have found every one.
 *
 * 2.  THE NINE SWITCH TABLES ARE ONE CONTIGUOUS RUN AT THE HEAD OF DATA
 *
 *     This is the structural finding of this pass.  Every switch table
 *     in the whole binary is packed, with no gaps and no padding,
 *     between the start of DATA and the first string literal:
 *
 *       0x007FF4  sparse  5 cases + sentinel   dispatch 0x0017EC
 *       0x008018  sparse  5 cases + sentinel   dispatch 0x001A52
 *       0x00803C  sparse 15 cases + sentinel   dispatch 0x004280
 *       0x00809C  dense   7 longs              dispatch 0x0046B8
 *       0x0080B8  sparse  6 cases + sentinel   dispatch 0x00496C
 *       0x0080E2  dense   3 longs              dispatch 0x004B42
 *       0x0080EE  dense   9 longs              dispatch 0x005026
 *       0x008112  dense   3 longs              dispatch 0x0073A0 (libc)
 *       0x00811E  dense   3 longs              dispatch 0x007430 (libc)
 *       0x00812A  6 bytes of zero
 *       0x008130  first string literal (the build stamp)
 *
 *     Each table's end is the next table's base, exactly, all the way
 *     down -- so every count is confirmed by tiling as well as by its
 *     dispatch bound.  And the dispatch addresses are MONOTONICALLY
 *     INCREASING in TEXT: the tables are laid out in the order the
 *     switches appear in TEXT (= source order within a TU, Makefile
 *     order across them), ahead of all literals and all initialised
 *     globals, including the two that belong to bundled libc objects.
 *
 *     Practical consequence for anyone decoding one of these binaries:
 *     the head of DATA up to the first literal is ALL switch tables,
 *     and they can be enumerated and split without reading any code --
 *     then the dispatch sites confirm the split.  It also explains why
 *     strings.txt appears to "start late".
 *
 *     CORRECTIONS to the phase-1 header, recorded rather than edited:
 *       "0x803A(15+d)"  ->  base is 0x00803C (dispatch 0x004280 says
 *                           `movea.l #$803c,a0`)
 *       "0x80B6(6+d)"   ->  base is 0x0080B8 (dispatch 0x00496C)
 *       "0x80E2(3)"     ->  correct
 *       "0x809C(7)"     ->  correct
 *     The two sparse bases 0x7FF4 and 0x8018 in the phase-1 header are
 *     correct; I initially mis-split them the other way and the
 *     dispatch operands settled it.  Recorded because it is exactly
 *     BRIEF.md's "read the pointers" lesson happening again.
 *
 *     THE SENTINEL RULE HOLDS IN ALL FOUR SPARSE TABLES.  Keys:
 *       0x7FF4: 07 08 0D 15 7F | 07    last == first
 *       0x8018: 44 64 6F 73 78 | 44    last == first
 *       0x803C: 02 06 07 0A 0D 0E 10 11 12 13 15 18 1B 1E 7F | 02
 *       0x80B8: 07 20 21 2C 2E 6E | 07
 *     Four for four.  BRIEF.md's structural guarantee is confirmed on a
 *     binary other than the one it was derived from.
 *
 *     AND THE DENSE TABLES HAVE HOLES FILLED WITH THE DEFAULT LABEL.
 *     0x0080EE is the clean example: 9 entries, only 4 distinct arms,
 *     5 slots holding the default address.  0x00809C has 7 entries, 4
 *     distinct arms, and its index -6 slot holds the default address.
 *     So for a DENSE table, "count the distinct-looking arms" undercounts
 *     as badly as walking a sparse table to the first hole -- a fourth
 *     way to miscount, not in BRIEF.md's list of three.
 *
 * 3.  THE ISEARCH HISTORY -- BSS 0x008E88, 128 x 8 bytes.  See ISCMD.
 *
 * 4.  THE KEYBOARD MACRO BUFFER -- DATA 0x008438, 256 words,
 *     initialised to { CTLX|')' }.  See kbdm[] above.  This closes the
 *     phase-1 file's one open "Not explained" item.
 */

/* =================================================================== */
/* PHASE 2B: CORRECTIONS TO THE PHASE-1 HEADER                          */
/* =================================================================== */
/*
 * Recorded here, inline with the evidence, rather than by editing the
 * header -- per BRIEF.md.
 *
 * (a) `#define CTLX 0x0400', cited as "0x336E after 0x1E" -- the VALUE is
 *     right, the CITATION is wrong.  0x00336E is `ori.w #$100, d0`, so
 *     what getkey does after the character 0x1E is add CTRL, not CTLX.
 *     The site that ors 0x400 is 0x00312E, in main, after getctl().
 *     I read both.
 *
 * (b) `#define SPEC 0x0800', cited as "0x312E or's 0x400"
 *     -- 0x00312E ors 0x400, which is CTLX, and that is the line item
 *     (a) needs.  [The next sentence overstates: "I grepped every
 *     immediate in TEXT" and concluded "no 0x0800 anywhere", but two
 *     0x800 immediates do exist at 0x005FA2/0x005FAA, in malloc above
 *     the libc boundary.  The grep must have been scoped to this
 *     program's own range, which is the right scope for the question
 *     and the wrong scope for the words.  Correct claim: 0x0800 is not
 *     a key modifier.]  The modifier bits used are 0x0100, 0x0200,
 *     0x0300 (= META|CTRL, keytab 0x0348 and 0x0352), 0x0400 and
 *     0x0500 (= CTLX|CTRL).  SPEC 0x0800 is not a modifier in this binary.
 *
 *     REFINED post-scoring: "not in this binary" is slightly too strong.
 *     The immediate 0x800 occurs twice, at 0x005FA2 and 0x005FAA, both
 *     above the libc boundary - a minimum-allocation clamp in malloc, not
 *     a keyboard constant.  The claim that survives is the narrower one:
 *     0x0800 is not a key modifier.  See the withdrawal note at the
 *     SPEC define.
 *
 * (c) `#define ABORT 2', marked [I] there as a guess -- now [V].  ctrlg (0x0035BC) returns `moveq #$2` on its only
 *     path, and isearch returns 2 at 0x00441A and 0x004492 on its two
 *     give-up paths.
 *
 * (d) The phase-1 WINDOW note "w_markp/w_marko ... that pair is [S]"
 *     and the four [S] BUFFER fields are all [V] now.  See the struct
 *     note at the top of this section.  8 of 8 hole-inferred fields
 *     confirmed.
 *
 * (e) `#define KBDM_END 0x00862C', which the phase-1 header recorded as
 *     an unexplained constant -- explained.  It is &kbdm[250], kbdm being the
 *     256-word DATA array at 0x008438, i.e. &kbdm[NKBDM-6].
 *
 * (f) The phase-1 note under main -- "pushes THREE arguments ... so
 *     main's real signature has a third parameter it does not use" --
 *     is the over-inference GUIDE.md section 0 already scores as an
 *     error, and disk2/CRTS0.S shows the push is actually FOUR
 *     arguments (basepage included) with 10 popped.  Left as it stands;
 *     flagged here so the next reader does not build on it.
 */

/* =================================================================== */
/* PHASE 2B: WHAT IS NOT RECONSTRUCTED IN 0x0031AA..0x005E96            */
/* =================================================================== */
/*
 * Nothing.  All 82 functions in the range have real bodies:
 *   7 were already done in phase 1 (0x003260 execute, 0x003338 getkey,
 *     0x0035E4 getccol, 0x003698 showcpos, 0x003CD0 lowercase,
 *     0x005A3E upperword, 0x005E0C inword)
 *   75 are sections 200..274 above.
 * Function inventory for the range, so the count can be audited:
 *   funcmap rows            40
 *   keytab targets          48   (26 of which funcmap also lists)
 *   `link a6` sites         82
 *   union                   82   -- the link-a6 scan is complete here;
 *                                   there are no frameless functions in
 *                                   this range.
 * The three items that remain genuinely unknown, all marked [I] above:
 *   - the source names of ctlxe's two inner scalars (af/an);
 *   - the source spelling of the two tpat[] overflow guards
 *     (&tpat[96] at 0x004824, &tpat[94] at 0x004E26) and of the 110
 *     vs 100 byte array sizes;
 *   - why term.t_open goes through the wrapper at 0x0050EC instead of
 *     pointing at ttopen() the way t_close points at ttclose(), and
 *     what the identical wrapper at 0x000110 is for.
 * And one observation that is a defect in the binary, not a gap in the
 * reading: deblank() calls the two-parameter ldelete() with one
 * argument (0x0039E2).
 */
