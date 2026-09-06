/*
 * db.c -- reconstruction of DB.PRG, the Mark Williams C 1.0.4 debugger
 *         for the Atari ST.  Disk 2, file dated 3 July 1986.
 *
 * -------------------------------------------------------------------------
 * SEGMENTS (GEMDOS 0x601A; file offset = 28 + address)
 *
 *      TEXT   0x000000 - 0x008260    33,376 bytes   10,133 instructions
 *      DATA   0x008260 - 0x009E58     7,160 bytes
 *      BSS    0x009E58 - 0x00A726     2,254 bytes
 *
 *      198 call targets in funcmap.txt.  No symbol table: every name in
 *      this file is mine.
 *
 *      crt0        0x000000 - 0x00010F      1 function
 *      DEBUGGER    0x000110 - 0x005637    115 functions
 *      libc        0x005638 - 0x00825F     82 functions
 *
 *      Those are FUNCMAP counts and are therefore lower bounds.  The
 *      second pass over 0x000110-0x001D84 found two functions the map
 *      cannot see -- an uncalled wrapper at 0x000240 and the SIGINT
 *      handler at 0x0019A0, which is only ever an argument to signal().
 *      Each is silently absorbed into its predecessor's map size.  See
 *      PART L.                                                      [V]
 *
 * BUILD STAMP: none.  Unlike CC3.PRG (which carries
 * "/usr/src/c/m68000/st/n3/cc3 1986/6/25") DB.PRG has no path or date
 * string anywhere in DATA.  [V] -- grep of strings.txt.
 *
 * -------------------------------------------------------------------------
 * WHAT THIS IS
 *
 * A command-driven source-less debugger in the adb/sdb tradition: a line
 * of the form  <expression> <command-letter> <format-string>  applied to a
 * running child process, a core file, or a static object file.  It embeds
 *
 *   - a complete 68000/68010 disassembler driven by a 107-entry
 *     match/mask table with a printf-like operand mini-language,
 *   - a reader for the Mark Williams object format that cc2 writes,
 *   - an expression evaluator with symbol lookup,
 *   - breakpoint and single-step machinery over a child process.
 *
 * All static tables are decoded in db-tables.md, with the address, entry
 * size, entry count, how the count was established, and the index
 * expression for each.  This file does not repeat those tables.
 *
 * -------------------------------------------------------------------------
 * WHAT THIS BINARY SETTLES ABOUT THE REST OF THE TOOLCHAIN
 *
 *  - The object format DB READS is field-for-field the format cc2
 *    WRITES: magic 0x0107, 48-byte header, 22-byte symbol records,
 *    segment codes 0..5 with 0x0A for absolute, and the middle-endian
 *    32-bit convention (high half first, each half byte-swapped).
 *    Reader and writer were built from one header file.  Verified
 *    numerically against a real object, disk1/CRTS0.O.
 *  - DB resolves two of the questions CC2/cc2-tables.md left open:
 *    the header's size[] indices 1 and 6 are in-file sections ahead of
 *    the symbol table (DB adds them), 2 and 5 are not, 7 is the symbol
 *    table and 8 the relocation area after it; and CRTS0.O shows the
 *    relocation record is 5 or 7 bytes (byte type, long address,
 *    optional word symbol index), not the 6 or 8 that document records.
 *    See db-tables.md 5.4.
 *  - DB's disassembler tables are UNRELATED to cc2's optab and cc3's
 *    itab.  Those two are the same table at two revisions -- same
 *    6-byte stride, same word/byte/long grouping, same holes, both
 *    indexed by the opcode byte in cc1's record stream.  DB's is an
 *    8-byte match/mask table keyed on the real 68000 instruction word,
 *    alphabetically ordered, with no holes, and it covers instructions
 *    cc2 can never emit.  Same company, same year, no shared source.
 *  - The MWC ABI is NOT encoded in DB's frame walker (section 8b).  It
 *    is confirmed instead by disk1/SETRTE.S, which saves exactly
 *    a0, a1, a2, d0, d1, d2 and calls them "the unsafe registers".
 *
 * -------------------------------------------------------------------------
 * CONFIDENCE, per declaration:
 *
 *      [V] read instruction by instruction
 *      [S] layout and control flow verified, body paraphrased
 *      [I] identified from strings / call graph, body NOT transcribed
 *
 * Anything [I] appears here only as a declaration with its address.
 *
 * -------------------------------------------------------------------------
 * THE LIBC BOUNDARY: TEXT 0x005638
 *
 * The last debugger function is 0x00538A (the child-process loader,
 * called from 0x0025B4 and containing a jsr into mapinit at 0x000110);
 * the first library function is 0x005638 = tzset(), reachable only
 * through ctime() (0x00580A) which the debugger calls at 0x00315E.
 *
 * Two things sit between them and belong to the DEBUGGER, not the
 * library, which is why the boundary is not at the malloc module:
 *
 *   0x005554  DB's OWN sbrk().  At 0x005578 it tests BSS 0xA29A -- the
 *             flag the child-process loader sets while a debuggee owns
 *             memory -- and fails the allocation.  So DB deliberately
 *             overrides the library's sbrk to stop the C library
 *             calling GEMDOS Malloc behind a running child.  [V]
 *   0x0055CA  an exception-vector stub that swaps two saved-register
 *             contexts through BSS 0xA458/0xA45C, written only from
 *             0x004F88..0x005446, all inside the child-control code.
 *   0x005628  a second private trap #1 thunk with its own save slot
 *             (0xA460), called only from 0x004FBC.
 *
 * The DATA boundary is around 0x009902: every string from 0x009928 up
 * ("GMT", "SunMonTue...", the ctype table at 0x0099FC, "Bad pointer in
 * free.", the signal names, "No shell"/"msh.prg"/"SHELL"/"PATH", the
 * printf -f message, "?:\*.*") is referenced only from TEXT >= 0x5638.
 */

#include <stdio.h>

/* ======================================================================
 * 1.  TYPES
 * ==================================================================== */

/*
 * The Mark Williams object header, 48 bytes on disk.        [V] 0x004B2A
 *
 * Verified by decoding a real object, disk1/CRTS0.O:
 *   magic 0x0107, flag 0x0010, stamp 0x000A, hdrsize 48,
 *   size[] = {272,0,0,0,6,0,0,220,68}, entry 0
 *   48 + 272+0+0+6+0 = 326 = symbol table offset
 *   220/22 = 10 symbols; 326+220+68 = 614 = the file's exact length.
 *
 * cc2 writes size[] indices 0,3,4,5,7,8,9 and never touches 1,2,6; DB
 * sums 0,1,3,4,6 to find the symbol table and skips 2,5,7,8.  The two
 * accounts are consistent: 2 is cc2's permanent hole, 5 is bss, 7 is the
 * symbol table itself and 8 is the relocation area that follows it.
 */
struct ldheader {
    unsigned short  h_magic;    /* +0x00  0x0107                        */
    unsigned short  h_flag;     /* +0x02  0x0010 = 32-bit; 0x0100 = PRG */
    unsigned short  h_stamp;    /* +0x04  0x000A in every file seen     */
    unsigned short  h_hdrsize;  /* +0x06  48, or 44 in the 16-bit form  */
    long            h_size[9];  /* +0x08  0 text 1 data 2 bss 3,4 reloc */
    long            h_entry;    /* +0x2C                                */
};                              /* = 48 bytes                           */

#define OMAGIC      0x0107
#define HF_LONG     0x0010      /* 32-bit addresses: 22-byte symbols    */
#define HF_PRG      0x0100      /* the image is a GEMDOS .PRG           */

/*
 * Symbol record, 22 bytes on disk (20 when HF_LONG is clear, in which
 * case s_value is a word).                                  [V] 0x004D70
 *
 * cc2 writes s_type = 0x10 | (relocatable ? segcode[seg] : 0x0A) with
 * segcode in 0..5.  DB relocates exactly when (s_type & ~0x10) <= 5.
 */
struct sym {
    char            s_name[16]; /* +0x00, NUL padded, truncated at 16   */
    unsigned short  s_type;     /* +0x10                                */
    long            s_value;    /* +0x12                                */
};

/* The in-memory symbol index, 6 bytes per symbol.           [V] 0x001AE8 */
struct symx {
    char            x_hash;     /* sum of name bytes, '_' skipped, &0xFF */
    char            x_type;     /* low byte of s_type                    */
    long            x_value;
};

/*
 * The saved machine context, 0x5A bytes.  Three instances exist:
 * 0x9E96 (the child), 0xA2A4 (the debugger), 0xA2FE (the Pexec launcher
 * coroutine).  0xA458 points at the one to save into, 0xA45C at the one
 * to resume; the stub at 0x005600 swaps them and RTEs.        [V]
 *
 * The layout is exactly what the exception stub at 0x0055CA writes:
 * "movem.l d0-d7/a1-a6,-(a0)" plus separate stores of usp, a0, sr, pc
 * and the handler address.  0x9E96 + 0x5A == 0x9EF0, the breakpoint
 * table, so the two blocks abut.
 */
/*
 * CORRECTION, 2nd pass (range 0x000110-0x001D84).  The version of this
 * struct that stood here had  c_ssp at +0x04, "raw" longs at +0x08 and
 * +0x0C, and the registers as c_a0 / c_a7 / c_d[8] / c_a[6].  Three read
 * sites in the low range settle the real layout and it is different:
 *
 *   getregs()   0x000264  writes u-area fields into +0x04 (word),
 *               +0x06 (long), +0x0A (word), +0x0C (long).
 *   showregs()  0x000490  prints them with the format string at DATA
 *               0x8781, " fc %04x, aa %08x, ir %04x", from
 *               *(short *)0x9EA0, *(long *)0x9E9C, *(short *)0x9E9A
 *               = ctx+0x0A, ctx+0x06, ctx+0x04 -- so the names are the
 *               binary's own, not mine.  It also prints
 *               " flt = %d ssp = %08lx" from ctx+0x10 (top byte) and
 *               ctx+0x0C, which puts SSP at +0x0C, not +0x04.
 *   lookup_reg()0x000376  and showregs()'s two register loops address
 *               every register as  *(long *)(0x9EB0 + 4 * regmap[i]),
 *               i.e. ctx+0x1A is a  long[16]  and regmap[] permutes it.
 *
 * +0x04/+0x06/+0x0A carry the extra fields of the 68000's 14-byte group-0
 * exception frame and are written only for vectors 2 and 3; the frame is
 * SSW(+0) addr(+2) IR(+6) SR(+8) PC(+10), and getregs() copies it from
 * u+0x4C accordingly.  This also RESOLVES the "ir/sr look transposed"
 * loose end recorded for 0x0054CA in db-tables.md 8.4.        [V]
 *
 * NOTE the usual caveat: `long' is 8 bytes on the host, so this struct
 * does not have size 0x5A when compiled here.  The offsets in the
 * comments are the truth; the C is documentation.
 */
struct ctx {
    long            c_basepage; /* +0x00  basepage of the process     */
    short           c_ir;       /* +0x04  instruction register (grp 0)*/
    long            c_aa;       /* +0x06  access address       (grp 0)*/
    short           c_fc;       /* +0x0A  special status word  (grp 0)*/
    long            c_ssp;      /* +0x0C */
    long            c_flt;      /* +0x10  top byte = exception vector*/
    long            c_pc;       /* +0x14 */
    short           c_sr;       /* +0x18 */
    /*
     * +0x1A is one long[16].  The two views are the same 64 bytes: the
     * array is what lookup_reg() and showregs() index through regmap[],
     * and the named fields are the order the exception stub's
     * "movem.l d0-d7/a1-a6,-(a0)" plus its separate a0/usp stores
     * actually produce.  Anonymous union so both spellings work.   [V]
     */
    union {
        long        c_regs[16]; /* +0x1A  a0,a7,d0-d7,a1-a6            */
        struct {
            long    c_a0;       /* +0x1A  = c_regs[0]                  */
            long    c_a7;       /* +0x1E  = c_regs[1]   (usp)          */
            long    c_d[8];     /* +0x22  = c_regs[2..9]   d0-d7       */
            long    c_a[6];     /* +0x42  = c_regs[10..15] a1-a6       */
        };
    };
};                              /* = 0x1A + 64 = 0x5A bytes            */

/*
 * Slot numbers within ctx.c_regs[]: exactly the values regmap[] holds
 * (DATA 0x8746 = {2,3,4,5,6,7,8,9, 0,10,11,12,13,14,15,1}).      [V]
 *      a0 -> 0     a7 -> 1     d0..d7 -> 2..9     a1..a6 -> 10..15
 */
#define CR_A0   0
#define CR_A7   1
#define CR_D(n) (2 + (n))       /* n = 0..7                            */
#define CR_A(n) (9 + (n))       /* n = 1..6                            */
#define CR_A6   CR_A(6)         /* = 15, the frame pointer             */

/*
 * Breakpoint, 24 bytes.  Table of 16 at BSS 0x9EF0.  Offsets read at
 * 0x001ED2 (b_kind), 0x001EDC (b_addr), 0x001EE8 (b_save), and written
 * by setbp() 0x003742 via the 4-entry table at DATA 0x8598.        [V]
 */
struct bp {
    unsigned short  b_flags;    /* +0x00  0 = free; bits 0x1 0x2 0x4        */
    long            b_addr;     /* +0x02  relocated by biasall()            */
    long            b_framer;   /* +0x06  a6 qualifying a type-2 (return)   */
    long            b_frames;   /* +0x0A  a6 qualifying a type-4 (step out) */
    char           *b_cmd1;     /* +0x0E  command string for type 1         */
    char           *b_cmd2;     /* +0x12  command string for type 2         */
    unsigned short  b_save;     /* +0x16  the displaced instruction word    */
};                              /* = 24 bytes                               */

/*
 * b_flags [V] from 0x002118-0x002196 and the setter 0x003742:
 *   0x1  plain breakpoint; on hit run b_cmd1.
 *   0x2  break on return: fires only when the child's a6 == b_framer;
 *        self-clearing (andi.w #$fffd at 0x00217A); runs b_cmd2.
 *   0x4  step-out: fires when b_frames == 0 or == the child's a6;
 *        self-clearing; if the step mode is 4 it drops back to 2.
 *
 * OFF-BY-ONE, recorded as found [V]: the run loop (0x001EC8, 0x002004)
 * and biasall() (0x005358) iterate all 16 slots, but the allocator's two
 * search loops (0x00377A, 0x003796) and delallbp() (0x0036BE) start from
 * 16 with "subq.w #$1,d7 / beq", so they only ever touch slots 0..14.
 * The last slot can never be allocated or cleared by the user.
 */

#define NBP     16              /* 16 * 24 = 384 = 0x9EF0..0xA070  [V] */

/*
 * Value produced by the expression evaluator, 6 bytes.     [V] 0x003B62
 * (the stride comes from `addq.l #$6, a5` in exprlist()).
 */
struct val {
    char            v_type;     /* 0 constant, 1 absent, 2 address     */
    char            v_space;    /* 0 data, 1 instruction, 2 user area  */
    long            v_value;
};

/* An entry of the disassembler's instruction table.         [V] 0x0088E8 */
struct dis {
    unsigned short  d_match;
    unsigned short  d_mask;
    char           *d_fmt;
};

/* An address-map region built by mapinit().                 [S] 0x001D86 */
struct map {
    struct map     *m_next;     /* +0x00                                  */
    long            m_base;     /* +0x04  first address covered           */
    long            m_hi;       /* +0x08  CORRECTED, see section 20       */
    long            m_off;      /* +0x0C  corresponding file offset       */
    int           (*m_get)();   /* +0x10  = 0x004874                      */
    int           (*m_put)();   /* +0x14  = 0x0048C6                      */
    /*
     * +0x18 is NOT a flag word: 0x004370 passes it as the FIRST argument
     * to m_get / m_put, and mapget() (0x004874) uses it as a stream
     * selector -- 0 selects objfp (0xA074), nonzero selects 0xA070.
     * The direct-memory pair 0x000AF6 / 0x000B40 ignores it.  Both
     * spellings are in use in this file; anonymous union so that each
     * range's own name resolves.  See section L.3.              [V]
     */
    union {
        short       m_handle;   /* +0x18  backing-store selector          */
        short       m_flags;    /* +0x18  the earlier name                */
    };
};


/* ======================================================================
 * 2.  GLOBALS  (BSS unless stated; addresses are load addresses)
 * ==================================================================== */

struct ldheader objhdr;         /* 0x009E58  copy of the header      [V] */
unsigned short  disinsn;        /* 0x009E88  current instruction word[V] */
short           diswstate;      /* 0x009E8A  0 = none fetched yet    [V] */
short           sinarmed;       /* 0x009E92  the sin hack is armed   [V] */
unsigned short  sinsave;        /* 0x009E94  word displaced by sin   [V] */
struct ctx      childctx;       /* 0x009E96                          [V] */
struct bp       bptab[NBP];     /* 0x009EF0                          [V] */

FILE           *objfp;          /* 0x00A074  the object/PRG stream   [V] */
FILE           *symfp;          /* 0x00A078  stream the symbols come from*/
unsigned short  objflags;       /* 0x00A07C  copy of objhdr.h_flag   [V] */
struct map     *maps[3];        /* 0x00A086, 0x00A08A, 0x00A08E      [S] */
struct symx    *symx;           /* 0x00A092  the 6-byte index        [V] */
char           *lasterror;      /* 0x00A096  CORRECTED, see section 20[V] */
char           *objname;        /* 0x00A09A                          [S] */
char           *lastfmt;        /* 0x00A09E  remembered format string[S] */
char           *faultmsg;       /* 0x00A0A2  "???" 0x9472 initially  [V] */
char            linebuf[256];   /* 0x00A0A6  command / output line   [V] */
char            spacefmt[3][64];/* 0x00A1A6  default format per space[S] */

short           sflag;          /* 0x00A266 */
short           curspace;       /* 0x00A268  CORRECTED: the default
                                 * address space for a display command,
                                 * set at 0x0028DA, read at 0x0027DE,
                                 * 0x00308E and 0x003E72 (the lexer's
                                 * `.').  Was "g268".               [V] */
short           haschild;       /* 0x00A26A */
/* CORRECTED names for 0xA26C..0xA270; see section 20.7.            [V] */
short           intrflag;       /* 0x00A26C  set by the SIGINT catcher
                                 * (0x0019A0), polled and cleared by
                                 * intrcheck() 0x0019AE               */
short           pushback;       /* 0x00A26E  getcmdchar()'s one-char
                                 * pushback slot, 0x0041B0/0x00425A   */
short           itemsize;       /* 0x00A270  width in bytes of the last
                                 * item displayed; the store width of
                                 * the next `=' -- see db-tables 21.1 */
short           hassyms;        /* 0x00A272  object opened OK        [V] */
short           childpid;       /* 0x00A274 */
short           running;        /* 0x00A276 */
short           rflag;          /* 0x00A27A  -r                      [V] */
short           sflag2;         /* 0x00A27C  -s                      [V] */
short           stepmode;       /* 0x00A27E  run mode parked by `x',
                                 * taken out again by a bare newline
                                 * (0x0027AA)                    [V] */
short           stepcount;      /* 0x00A280 */
short           runstate;       /* 0x00A282  0 idle, 1 cont, 2 step, 4 ? */
/* CORRECTED, see section 20.2.  These three were "dot", "lastval" and
 * "g28C"; the first two names were the wrong way round.            [V] */
long            taddr;          /* 0x00A284  the TRANSFER CURSOR: the
                                 * address readtarget/writetarget use
                                 * and advance (0x00441E)             */
long            dot;            /* 0x00A288  `.' -- the user-visible
                                 * current address (lexer 0x003E46,
                                 * written by flushline 0x002D06)     */
long            nextdot;        /* 0x00A28C  just past the last item
                                 * displayed (0x002CCC); the default
                                 * `.' for the next display command   */
long            symtaboff;      /* 0x00A290  file offset of the symtab[V]*/
long            nsyms;          /* 0x00A294  count = h_size[7]/22    [V] */
short           fflag;          /* 0x00A298  -f                      [V] */
long            relbias;        /* 0x00A29A  load bias added to symbols  */
long            g29E;
short           lastrequest;    /* 0x00A2A2  7 CONT, 8 KILL, 9 STEP  [V] */
struct ctx      dbctx;          /* 0x00A2A4  the debugger's context  [V] */
struct ctx      launchctx;      /* 0x00A2FE  the Pexec coroutine     [V] */
struct ctx     *savectx;        /* 0x00A458  save into this one      [V] */
struct ctx     *nextctx;        /* 0x00A45C  resume this one         [V] */

/* DATA, not BSS: */
short           radix   = 16;   /* 0x0093B2  the 'n' command; 0x004AC0[V] */
short           namewidth;      /* 0x0095BA  set by the 'a'/'A' modifiers*/
char           *spacename[3]    /* 0x0093B4  index sites 0x3A24, 0x3A60 */
                = { "Data space", "Instruction space", "User area" };
short           errno;          /* 0x008740  written only by 0x007E42 [V] */
short           swapopt;        /* 0x0093B0  the 'o' command; 0x004324 [V] */
char          **environ;        /* 0x008742  written by crt0 at 0x0AE  [V] */


/* ======================================================================
 * 3.  STARTUP AND ARGUMENTS
 * ==================================================================== */

/*
 * crt0, TEXT 0x000000, 272 bytes.                                   [V]
 * The standard MWC ST crt0 (see disk1/CRTS0.S): splits the basepage
 * command tail, honours an "ARGV=" marker in the environment, does
 * Mshrink (GEMDOS 0x4A), calls main() at 0x001596 and Pterm (0x4C).
 * It writes the environment pointer to DATA 0x008742.
 */

void initmaps();
void setup();
void delallbp();
void symspace();
int  mainloop();

int
main(argc, argv)
    int argc;
    char **argv;
{                                                       /* [V] 0x001596 */
    initmaps();                                         /* 0x0015F6 */
    setup(argc, argv);                                  /* 0x001650 */
    signal(0x24, 0x19A0);       /* the interrupt handler        [S] */
    signal(0x25, 1);            /* SIG_IGN                      [S] */
    mainloop();                                         /* 0x001E6E */
    return 0;
}

/* Exit path used by 'q' and by -e.                        [V] 0x0015DE */
void
quit()
{
    cleanup();                                          /* 0x00256A */
    exit(0);
}

/*
 * Install the default per-space display formats.           [V] 0x0015F6
 *
 *      for (i = 0; i < 3; i++) strcpy(spacefmt[i], "aw");
 *      strcpy(spacefmt[1], "ai");        -- instruction space
 *      delallbp();                       -- 0x0036BE
 *      instvec(1) ... via 0x004E78
 */

/*
 * Command-line handling.                                   [V] 0x001650
 *
 *      db [-cefkort] [object file] [auxiliary file]
 *
 * Option letters are dispatched through opttab (DATA 0x8360, 18 entries,
 * index c-'c').  -c -e -f -k -o are mutually exclusive "modes" and are
 * remembered in a single variable; a second one is a usage error.
 * -r and -s set flags; -t opens "con:" and dup2()s it onto fds 0, 1, 2.
 *
 * NOTE: -k is accepted but is NOT in the usage string
 * ("Usage: db [-cefort] [object file] [auxiliary file]", DATA 0x9405).
 * It reads a symbol file, default "\tos.sym" (DATA 0x93EE).        [V]
 *
 * The mode then selects a setup routine through modetab (DATA 0x83D8),
 * and that routine selects an argc-dependent arm through one of the four
 * 3-entry tables at 0x83A8 / 0x83B4 / 0x83C0 / 0x83CC.
 *
 * Defaults: object file "l.prg" (0x939E), core file "core" (0x93A4).
 */

void usage();                                           /* [V] 0x00198A */
/*
 * CORRECTION: 0x0019AE was declared here as "void fatal()".  It is not
 * fatal(): it is the ^C poll, it returns the pending-interrupt count and
 * it does not exit.  Read instruction by instruction and defined as
 * intrcheck() in PART L below -- the same name the middle range uses.
 */
int  intrcheck();                                       /* [V] 0x0019AE */


/* ======================================================================
 * 4.  THE OBJECT AND SYMBOL READER
 *
 * This is the part of DB that is cross-checkable against CC2, and it
 * agrees with cc2's writer in every field.  See db-tables.md section 5.
 * ==================================================================== */

/* Byte-order helpers.  These are the exact inverse of what cc2 writes. */

unsigned short
swab(w)                                                 /* [V] 0x007226 */
    unsigned short w;
{
    return (unsigned short)((w >> 8) | (w << 8));
}

long
swal(l)                                                 /* [V] 0x007218 */
    long l;
{
    /*  swap / ror.w #8 / swap / rol.w #8
     *  file bytes B0 B1 B2 B3  ->  (B1<<24)|(B0<<16)|(B3<<8)|B2
     *  i.e. high half first, each half byte-swapped.  Exactly
     *  CC2/cc2-tables.md's "32-bit fields: each half little-endian,
     *  high half first".                                              */
    return ((l & 0x00FF0000L) << 8) | ((l & 0xFF000000L) >> 8)
         | ((l & 0x000000FFL) << 8) | ((l & 0x0000FF00L) >> 8);
}

/*
 * Read and normalise a 48-byte object header.               [V] 0x004B2A
 * Returns 0 on success, 1 if the magic is wrong.
 */
int
readobjhdr(h, flags)
    struct ldheader *h;
    int flags;
{
    long off;
    int i;

    fread((char *)h, 1, 0x30, objfp);
    h->h_magic   = swab(h->h_magic);
    h->h_flag    = swab(h->h_flag);
    h->h_stamp   = swab(h->h_stamp);
    if (h->h_magic != OMAGIC)
        return 1;

    /*
     * The 16-bit form of the header is 44 bytes and carries at +6 the
     * value that the 32-bit form carries as a long at +0x2C.  Promote
     * it, and substitute the constant header length.
     */
    h->h_hdrsize = swab(h->h_hdrsize);
    if (!(h->h_flag & HF_LONG)) {
        h->h_entry   = (long)(short)h->h_hdrsize;
        h->h_hdrsize = 0x2C;                    /* 44 */
    } else {
        h->h_entry   = swal(h->h_entry);
    }

    off = (long)(short)h->h_hdrsize;
    for (i = 0; i < 9; i++) {
        h->h_size[i] = swal(h->h_size[i]);
        if (i < 7 && i != 2 && i != 5)          /* skip bss, hole, symtab */
            off += h->h_size[i];
    }
    if (flags & 1) {
        symtaboff = off;
        nsyms = ldiv(h->h_size[7], (h->h_flag & HF_LONG) ? 22L : 20L);
    }
    return 0;
}

/* The "auxiliary format" probe: always fails.               [V] 0x004C70 */
int
readauxhdr(h, flags)
    struct ldheader *h; int flags;
{
    return 1;
}

/*
 * A GEMDOS .PRG built by the MWC linker carries the whole relocatable
 * object appended after the relocation table.  Find it.     [V] 0x004C7A
 */
int
readprghdr(h, flags)
    struct ldheader *h;
    int flags;
{
    struct { short magic; long tlen, dlen, blen, ssize, res; short absflag; } g;
    long off;
    int c;

    fseek(objfp, 0L, 0);
    fread((char *)&g, 1, 28, objfp);
    if (g.magic != 0x601A)
        return 1;
    off = 28L + g.tlen + g.dlen + g.ssize;      /* past the GEMDOS symtab */
    fseek(objfp, off, 0);
    if (g.absflag == 0) {
        fseek(objfp, 4L, 1);                    /* the first fixup long   */
        while ((c = getc(objfp)) != 0)          /* the fixup byte stream  */
            if (c == EOF)
                return 1;
    }
    off = ftell(objfp);
    if (readobjhdr(h, flags))
        return 1;
    off += (long)(short)h->h_hdrsize + h->h_size[6];
    if (flags & 1)
        symtaboff = off;
    return 0;
}

/*
 * Read symbol number `index'.                               [V] 0x004D70
 * Records are 22 bytes when the object is 32-bit and 20 otherwise, in
 * which case the value is a 16-bit unsigned quantity.
 */
int
readsym(s, index)
    struct sym *s;
    int index;
{
    long off;

    off = symtaboff + (long)(index * 22);
    if (!(objflags & HF_LONG))
        off -= (long)(index * 2);
    if (ftell(symfp) != off)
        fseek(symfp, off, 0);

    if (!(objflags & HF_LONG)) {
        fread((char *)s, 1, 20, symfp);
        s->s_value = (unsigned short)swab(*(unsigned short *)&s->s_type + 1);
        /* [V] the code reads the word at +0x12, swabs it and zero-extends */
    } else {
        fread((char *)s, 1, 22, symfp);
        s->s_value = swal(s->s_value);
    }
    s->s_type = swab(s->s_type);

    /* Segment codes 0..5 are relocatable; 0x0A (cc2's "absolute") is not. */
    if (relbias != 0 && (s->s_type & ~0x10) <= 5)
        s->s_value += relbias;
    return 0;
}

/*
 * The pre-filter hash stored in symx.x_hash.                [V] 0x001B80
 * Sum of the first <=16 name bytes with '_' skipped, masked to 8 bits.
 * '_' is skipped because MWC appends one to every C identifier, so
 * skipping it makes "main" and "main_" hash alike.
 */
int
symhash(name)
    char *name;
{
    int h = 0, n = 16;

    while (n--) {
        if (*name != '_')
            h += *name;
        if (*name++ == 0)
            break;
    }
    return h & 0xFF;
}

/*
 * Build the in-memory index.                                [V] 0x001AE8
 * Names are deliberately NOT cached; only a hash byte, the type byte and
 * the value are kept, at 6 bytes per symbol, and readsym() goes back to
 * the file for anything else.
 */
void
loadsyms()
{
    struct sym s;
    struct symx *p;
    int i, n;

    n = (int)nsyms;
    if ((symx = (struct symx *)malloc(n * 6)) == 0)
        return;
    for (i = 0, p = symx; i < n; i++, p++) {
        if (readsym(&s, i)) {
            free((char *)symx);
            symx = 0;
            return;
        }
        p->x_hash  = symhash(s.s_name);
        p->x_type  = (char)s.s_type;
        p->x_value = s.s_value;
    }
}

/*
 * Compare a user-typed name with a symbol name.             [V] 0x00474A
 * Returns  1 exact,  -1 when the two differ only by MWC's trailing '_',
 * 0 otherwise.  lookupname() prefers an exact match but will fall back
 * to a remembered -1 match.                            [V] 0x004700/0x004720
 */
int symcmp(/* char *symname, char *username */);

/*
 * Find a symbol by name.                                    [V] 0x00467C
 * Hashes the name, then scans the 6-byte index for a matching hash byte
 * and only then reads the record from the file.
 */
int lookupname(/* struct sym *s */);

/*
 * Find the symbol with the greatest value <= addr, restricted to one
 * address space.                                            [V] 0x004798
 * `space' 0 selects the data segments (codes 3,4,5), 1 the instruction
 * segments (codes 0,1,2), anything else both -- via the 6-entry table at
 * DATA 0x866E indexed by (s_type & 0x0F).
 */
int lookupaddr(/* int space, long addr, struct sym *s */);

/*
 * Turn a symbol into an expression value.                   [V] 0x0044F0
 * Dispatches on (s_type & 0x0F) through the 12-entry table at DATA
 * 0x8626: codes 0-2 -> instruction space, 3-5 and 9 -> data space,
 * 6-8 -> no space, 10 -> "Symbol not defined", 11 -> data space sub 2.
 */
int symvalue(/* struct value *v, char *name */);

/* Adjust every symbol and breakpoint by a load bias.        [V] 0x005330 */
void
biasall(bias)
    long bias;
{
    struct symx *p;
    struct bp *b;
    int i;

    for (i = (int)nsyms, p = symx; --i >= 0; p++)
        p->x_value += bias;
    for (i = NBP, b = bptab; --i >= 0; b++)
        if (b->b_flags)
            b->b_addr += bias;
}


/* ======================================================================
 * 5.  THE DISASSEMBLER
 *
 * Table: 107 entries of { match, mask, fmt } at DATA 0x0088E8, sorted
 * alphabetically by mnemonic, terminated by a NULL fmt at 0x008C40.
 * It covers the 68010 (movec/moves/rtd and the sfc/dfc/usp/vbr control
 * registers) and nothing beyond.  Full listing in db-tables.md.
 * ==================================================================== */

extern struct dis optab[107];                            /* DATA 0x88E8 */

/*
 * Disassemble one instruction into `buf'.                   [V] 0x000B8A
 * Returns the end of the text written, or 0 if the word could not be
 * fetched from the target.
 *
 * Note the structure: a linear scan with *backtracking*.  An entry whose
 * mask matches can still be rejected by expand(), because the operand
 * letters in the format string encode which addressing modes are legal;
 * the scan then simply continues.  That is why the table needs no
 * secondary discrimination and can be kept in alphabetical order.
 */
char *expand();

char *
disasm(buf, space)
    char *buf;
    int space;
{
    unsigned short insn;
    struct dis *d;
    char *p;

    if (!readtarget(space, &insn, 2))                   /* 0x0042AC */
        return 0;
    diswstate = 0;
    disinsn   = 0;
    for (d = optab; d->d_fmt != 0; d++) {
        if ((insn & d->d_mask) != d->d_match)
            continue;
        if ((p = expand(buf, space, d->d_fmt, insn)) != 0)
            return p;
    }
    sprintf(buf, ".word     %04x", insn);
    return buf + 14;
}

/*
 * Expand one format string.                                 [V] 0x000C2A
 * 2192 bytes -- the largest function in the debugger.  Two passes:
 *
 *   Pass 1 (0x000C46) validates.  Only "<[digit]e...>" groups matter.
 *     The digit selects which operand field of the instruction word to
 *     read:  absent -> mode = (insn>>3)&7, reg = insn&7;
 *            present -> mode = (insn>>6)&7, reg = (insn>>9)&7.
 *     Mode 7 with reg > 4 is rejected outright.  Then every letter after
 *     'e' EXCLUDES an addressing mode, via the 7-entry table at DATA
 *     0x8260:  a=An  d=Dn  +=(An)+  -=-(An)  i=#imm  p=PC-relative
 *     (and 'p' falls through into the 'i' test, so it excludes both).
 *     So <eap> is data-alterable and <eda+-i> is control.
 *
 *   Pass 2 (0x000D32) emits, dispatching each letter through the
 *     26-entry table at DATA 0x82F8 (index letter-'a').
 *
 * A leading digit is also the argument of <Ns>, which selects one of
 * seven size-extraction rules (DATA 0x82DC) -- that is how one format
 * language covers move's 12/13 size field, movea's 12, ext/movem/movep's
 * 6, adda/cmpa/suba's 6-8 opmode and the bit instructions' "Dn means
 * long, memory means byte" rule.
 *
 * '\t' in a format string is not a tab: 0x00148E pads with spaces to
 * column 10.
 */
/* char *expand(char *buf, int space, char *fmt, unsigned short insn); */

/* Fetch the next extension word of the instruction being decoded, into
 * DATA 0x9E88.  Returns 0 on success.                       [V] 0x0014BA */
int nextword(/* int space */);

/*
 * Pick a printf format for a value.                         [V] 0x0014F8
 *      size = strchr("bwlv", size) - "bwlv";
 *      base = strchr("duox", base) - "duox";
 *      return numfmt[size * 4 + base];
 * with 'f'/'F' short-circuiting to "%g" and 'h' folded to 'w'.
 */
char *numfmt(/* int size, int base */);


/* ======================================================================
 * 6.  THE COMMAND LOOP
 *
 * cmdtab, DATA 0x008526: 19 entries of {word key, long handler}, the
 * last a sentinel whose pointer is the "Illegal command" arm.  18 live
 * commands:  =  ?  a b c d e f k m n o p q r s t x
 * ==================================================================== */

/*
 * main() calls the MAIN LOOP at 0x001E6E (section 8), which never
 * returns: it resumes the child, reports, then runs the ":x" command
 * string through 0x002640 -> 0x0026A6 -> 0x00317C, and branches back to
 * 0x001E76.  0x00317C below is the command interpreter proper.  [V]
 *
 * The interpreter.                                          [V] 0x00317C
 *
 *      for (;;) {
 *          c = getcmdchar();          -- 0x0041A8
 *          dispatch c through cmdtab (DATA 0x8526)
 *          default: error("Illegal command");
 *                   skip input up to the next newline
 *      }
 */

/* Per-command handlers, in cmdtab order.  Addresses are exact. */
int cmd_equal();        /* '=' 0x0031C8  print the value in octal   [V] */
int cmd_query();        /* '?' 0x0031F6  examine instruction space  [S] */
int cmd_a();            /* 'a' 0x003218                             [S] */
int cmd_setbp();        /* 'b' 0x003266  set a breakpoint           [V] */
int cmd_cont();         /* 'c' 0x0032CE  continue                   [V] */
int cmd_delbp();        /* 'd' 0x003316  delete breakpoint(s)       [V] */
int cmd_e();            /* 'e' 0x00338E                             [S] */
int cmd_fault();        /* 'f' 0x0033CA  print the current fault    [V] */
int cmd_kill();         /* 'k' 0x0033F6  send a signal              [V] */
int cmd_map();          /* 'm' 0x003442  print the address map      [S] */
int cmd_inbase();       /* 'n' 0x003458  set the input radix        [V] */
int cmd_outbase();      /* 'o' 0x0034A4  set the output radix       [V] */
int cmd_print();        /* 'p' 0x0034C6  -> 0x0038AA                [I] */
int cmd_quit();         /* 'q' 0x0034DC                             [V] */
int cmd_run();          /* 'r' 0x003506  -> 0x000490                [S] */
int cmd_step();         /* 's' 0x003528  single step                [V] */
int cmd_trace();        /* 't' 0x0035C0  -> 0x0005C4 backtrace      [S] */
int cmd_x();            /* 'x' 0x0035F0                             [S] */

/* Shared tail: skip to end of line, returning 0 if the line was bad. */
int endcmd();                                           /* [V] 0x003658 */

/* Lexer for the command line. */
int  getcmdchar();      /* 0x0041A8, 23 callers                     [S] */
void ungetcmdchar();    /* 0x004256, 15 callers                     [S] */
long vlong();           /* 0x004092  CORRECTED, see section 20      [V] */
int  vabsent();         /* 0x0040BC  CORRECTED, see section 20      [V] */
void getfmt();          /* 0x0040D0  CORRECTED, see section 30      [V] */
int  eval();


/* ======================================================================
 * 7.  OUTPUT FORMATTING
 * ==================================================================== */

/*
 * Interpret a format string against `dot'.                  [S] 0x002AAC
 * Digits accumulate a repeat count (tested with the libc _ctype table at
 * DATA 0x99FC, bit 0x08 = digit).  Letters go through fmtmodtab (DATA
 * 0x843C, 11 entries): '+' '-' 'A' '^' 'a' 'd' 'n' 'o' 'u' 'x' change
 * state, anything else defaults size to 'w' and radix to 'x' and calls
 * showitem().
 */
int doformat();  /* CORRECTED signature + body in section 24 */

/*
 * Print one item in one format.                             [S] 0x002D62
 * Dispatches on the letter through fmtlettab (DATA 0x847E, 15 entries):
 *      b byte      c char (uses escape())      f float
 *      h           i INSTRUCTION               l long
 *      p pointer   s string                    v
 *      w word      C   F   S   Y
 */
char *showitem();  /* CORRECTED signature + body in section 24 */

/*
 * Render a character with a C escape.                       [V] 0x0030B0
 * Always emits a leading '\', then dispatches through esctab (DATA
 * 0x84D8): \0 \b \n \f \r \\ ; a printable character overwrites the
 * backslash, anything else becomes "%03o".
 */
char *escape(/* char *buf, int c */);

/* Read 24 bytes of formatted target memory into a buffer.   [V] 0x003132 */
char *fetchitem();

void error();                                           /* [S] 0x004A22 */
void errorf();                                          /* [S] 0x0049EE */
void fileerror();                                       /* [S] 0x004966 */
int  dbprintf();                                        /* [S] 0x004A46, 29 callers */
char *putlong();                                        /* [S] 0x004AB4 */


/* ======================================================================
 * 8.  TARGET ACCESS, BREAKPOINTS AND EXECUTION
 * ==================================================================== */

/*
 * There is no operating-system ptrace here.  DB and the debuggee share
 * one address space: the debugger installs its own exception vectors,
 * launches the child with GEMDOS Pexec from a coroutine, and switches
 * between the two by saving and restoring a 0x5A-byte struct ctx.
 *
 * TARGET ACCESS.  Every read and write of the target goes through one
 * pair, which takes no address argument -- the address is the global
 * `dot' (0xA284) and the transfer advances it (0x00441E).
 *
 *      readtarget (space, buf, n)      0x0042AC, 31 callers        [V]
 *      writetarget(space, buf, n)      0x0042E6,  8 callers        [V]
 *
 * `space' is 0 = data, 1 = instruction, 2 = user area, matching the
 * letters d/i/u (DATA 0x8656) and the three list heads at 0xA086 /
 * 0xA08A / 0xA08E.  Both call 0x004318 first, which -- only when the
 * 'o' option (DATA 0x93B0) is 1 and the count is even -- swaps adjacent
 * bytes across the buffer; then 0x004370 walks the segment list for
 * that space, clipping at each segment's high address.
 *
 * A segment descriptor is 0x1A bytes (allocated at 0x001D86):
 *      +0x00 next  +0x04 lo  +0x08 hi  +0x0C offset in the backing store
 *      +0x10 read fn  +0x14 write fn  +0x18 handle
 * with two backing-store pairs [V]:
 *      0x000AF6 / 0x000B40  direct memory: Super(0), byte copy,
 *                           Super(old).  Installed as lo = 0,
 *                           len = 0x7FFFFFFF, i.e. all of memory.
 *      0x004874 / 0x0048C6  file-backed fread/fwrite on the object or
 *                           core file opened by 0x001CFE ("rwb", falling
 *                           back to "rb" with "%s: opened read only").
 */
int readtarget();
int writetarget();

/*
 * THE BREAKPOINT INSTRUCTION is the two bytes at DATA 0x008866: 4E 4C,
 * i.e. the 68000 word 0x4E4C = TRAP #12.  Confirmed twice: it is what
 * writetarget(1, 0x8866, 2) plants at 0x001F40, and the "is a
 * breakpoint here" predicate at 0x000AC0 compares the fetched word
 * with "cmpi.w #$4e4c" at 0x000AE4.  TOS uses traps 1, 2, 13 and 14;
 * 12 is free, which is why it was chosen.                           [V]
 */
extern char bptinsn[2];                                 /* DATA 0x008866 */

int  setbp();           /* 0x003742  install one breakpoint         [V] */
int  delbp();           /* 0x00381E  sub-letter b/r/s, DATA 0x85A8  [V] */
int  findbp();          /* 0x003866                                 [S] */
int  bpcmd();           /* 0x0036EC                                 [S] */

/*
 * EXCEPTION VECTORS.  0x004F24(on) installs (on != 0) or restores
 * (on == 0) every vector in the 10-byte-stride table at DATA 0x0981A,
 * through BIOS Setexc (function 5) via the trap-#13 thunk at 0x007FD4.
 * There is not one direct write to low memory in the whole binary.
 *
 * Hooked: 2-9 (bus, address, illegal, /0, CHK, TRAPV, privilege,
 * TRACE), 0x20 (trap #0), 0x23-0x2C (traps #3-#12), 0x2F (trap #15),
 * all to the stub at 0x0055CA; and 0x102 (etv_term) to 0x00501C.
 * NOT hooked: line-A, line-F, trap #1 (GEMDOS), trap #2 (AES/VDI),
 * trap #13 (BIOS), trap #14 (XBIOS) -- the child's OS calls run at
 * full speed.                                                       [V]
 *
 * How the stub learns which vector fired: at install time 0x004EE4 ORs
 * (vecnum << 24) into the handler address.  The 68000 ignores address
 * bits 24-31, so the stub is still entered, but its own
 * "lea -$1c(pc),a1" (0x0055E4) recovers the full 32-bit value whose top
 * byte is the vector number, and that byte becomes ctx.c_flt.  Elegant,
 * and the reason this debugger cannot work on a 68020.              [V]
 */
int instvec();                                          /* [V] 0x004F24 */

/*
 * RESUMING THE CHILD.                                      [V] 0x00538A
 *
 * 0x00537A records a request code in 0xA2A2 -- 7 CONT, 8 KILL,
 * 9 SINGLESTEP, the classic Unix ptrace numbers -- and 0x00538A
 * dispatches it through the 3-entry table at DATA 0x86AA:
 *
 *   7 CONT        0x0053BE  andi.w #$7fff, childctx.c_sr   clear T
 *   9 SINGLESTEP  0x0053F2  ori.w  #$8000, childctx.c_sr   set T
 *   8 KILL        0x0053C8  set the child's pc to its text base and
 *                 writetarget(1, 0x98FC, 4).  The four bytes at DATA
 *                 0x98FC are 42 67 4E 41 = "clr.w -(a7); trap #1" =
 *                 GEMDOS Pterm0 -- the child is killed by overwriting
 *                 its entry point with an exit sequence.  Then it
 *                 falls into the CONT arm.
 *
 * So single-stepping is the 68000 T bit in the saved SR, with vector 9
 * hooked.  0x004EF8 then launders the report: when the last request was
 * 9 and the fault is 9, it reports 0x2C (Breakpoint) instead of
 * "Trace trap".
 *
 * The switch itself (0x0053FA): savectx = &dbctx; nextctx = &childctx;
 * write the child's basepage into the TOS current-process variable at
 * absolute 0x0000602C (movea.w #$602c -- deliberately not a relocated
 * reference); instvec(1); then 0x0073E0(0, 0x2C), which BUILDS
 * "TRAP #12; RTS" on the stack and jsr's it.  On return, instvec(0).
 */
int resume();                                           /* [V] 0x00538A */

/*
 * STARTING THE CHILD.                                      [V] 0x005072
 *
 * Builds a GEMDOS command tail and an "ARGV=" environment (DATA
 * 0x98F6), saves the word at the child's entry point into 0x9E94,
 * plants TRAP #12 there, then fabricates a stack for the launcher
 * context 0xA2FE (pc = 0x004F84, sr = 0x0300) and switches into it.
 * The coroutine at 0x004F84 calls GEMDOS Pexec (function 0x4B, mode 0)
 * through the private trap-#1 stub at 0x005628 and does not return
 * until the child exits.  When the child hits the planted trap the stub
 * saves it into childctx and control returns to 0x005242, which
 * recovers the basepage from the child's own stack (0x005290:
 * c_basepage = *(long *)(child_a7 + 4)), restores the original entry
 * word, sets relbias (0xA29A) to the child's p_tbase and calls
 * biasall() to slide every symbol and breakpoint.
 *
 * If Pexec ever returns to the coroutine's own tail it prints
 * "fatal: switch returned to cstart!" and exits.
 */
int startchild();                                       /* [V] 0x005072 */

/*
 * WAIT.                                                    [V] 0x0025A8
 * Unix wait() semantics on top of resume():
 *   (status & 0xFF) == 0x7F  -> stopped, return 1
 *   otherwise "Child process terminated (%d)" with (status >> 8) & 0xFF
 *   a pid that is not ours   -> "Adopted a child %d"
 *   pid < 0                  -> "Nonexistant child"
 * NOTE [V]: 0xA274, the "child pid", is read at 0x001F8A, 0x00257A and
 * 0x0025BE and NEVER written anywhere in TEXT.  It is permanently 0,
 * and resume() always returns 0, so the comparison always succeeds.
 */
int waitchild();                                        /* [V] 0x0025A8 */

/*
 * THE MAIN LOOP -- called from main() and never returning; it branches
 * back to 0x001E76 / 0x001E7E rather than falling out.     [S] 0x001E6E
 *   1. run the ":x" display command; clear the step flag 0xA266
 *   2. if the step mode 0xA282 is 1..3, force single-stepping; in mode
 *      2, 0x000A44 reads the word at the pc and promotes the mode to 3
 *      when it is 0x4EB9 (JSR abs.l) -- "step over a call"
 *   3. for each live breakpoint: save the original word into b_save
 *      ("cannot read"), plant TRAP #12 ("cannot install")
 *   4. arm the "sin" hack (below)
 *   5. resume, wait, restore every original word ("cannot replace
 *      instr"), decode the fault (0x001C50)
 *   6. on fault 0x2C back the pc up over the trap, find the breakpoint,
 *      and dispatch the step mode through the 3-entry table at 0x8402
 *
 * THE "sin" HACK -- how DB steps over an OS call without tracing into
 * TOS.                                                     [V] 0x000990
 *      if (!stepping) return;
 *      w = word at pc;
 *      if ((w & 0xFFF0) != 0x4E40) return;   -- not a TRAP: T bit is fine
 *      save the word at pc+2 into 0x9E94;    -- "Cannot get breakpoint"
 *      plant TRAP #12 at pc+2;               -- "Cannot set breakpoint"
 *      stepping = 0;  sinarmed = 1;          -- resume with T CLEAR
 * and 0x000932 undoes it afterwards ("Cannot set sin", "Cannot get
 * sin").  So GEMDOS, BIOS and AES calls execute at full speed with a
 * temporary breakpoint on the instruction after them.
 */
int mainloop();                                         /* [S] 0x001E6E */

/*
 * Fault decoding: faultname[flt-1] from the 50-pointer table at DATA
 * 0x9AA4, index site 0x001C94, bounded to 1..48 at 0x001C50; out of
 * range gives "Bad fault type".  The index is the 68000 exception
 * vector number, so 44 (= 0x2C = TRAP #12) is "Breakpoint".         [V]
 */
extern char *faultname[50];                             /* DATA 0x009AA4 */


/* ======================================================================
 * 8b.  THE FRAME WALKER  --  and what it says about the MWC ABI
 *
 * backtrace(int maxframes)                                  [V] 0x0005C4
 *
 * FINDING, stated plainly because the question deserves a precise
 * answer: the walker does NOT decode MOVEM masks and does not locate
 * the caller's saved d3-d7 / a3-a5 anywhere.  It follows the a6 chain
 * and nothing else.  The register display (0x000490) always shows the
 * innermost values out of childctx; no caller's registers are ever
 * recovered.  The known MWC ABI -- a3-a5 and d3-d7 callee-saved, a0-a2
 * and d0-d2 scratch -- is therefore NOT encoded in the frame walker.
 * It is encoded elsewhere in the toolchain: disk1/SETRTE.S saves
 * exactly a0, a1, a2, d0, d1, d2 and calls them "the unsafe registers",
 * which is vendor-source confirmation of the same split.
 *
 * What the walker does decode, in full:
 *
 *  (1) The prologue state of the frame it is standing in, three cases
 *      and no more (0x000634):
 *          cmpi.w #$4e56, w   -- LINK A6,#imm: frame not built yet
 *          cmpi.w #$4e75, w   -- RTS:          frame already torn down
 *      either of which gives the pseudo-frame  fp = a7 - 4 (0x000650),
 *      so that fp+4 is the return address; plus a third case at
 *      0x000656 for the MWC system-call stub
 *      "move.l (a7)+,$xxxxxxxx.l" followed by a TRAP.  Otherwise
 *      fp = a6, full stop (0x00068E).  There is no 0x48E7 (MOVEM to
 *      -(A7)) case anywhere in the function.
 *
 *  (2) The chain step is a bare dereference: fp = *(long *)fp
 *      (0x000876-0x000888), and the return address is always fp+4
 *      (0x0006AA).
 *
 *  (3) The argument count, recovered from the CALLER's stack-cleanup
 *      instruction -- the only ABI decoding present, and it is about
 *      arguments, not saved registers (0x0006F0):
 *          (w & 0xF1FF) == 0x504F   ADDQ.W #n,A7   n == 0 means 8
 *          w == 0x4FEF              LEA d16(A7),A7 -- next word is n
 *          w == 0xDEFC              ADDA.W #imm,A7 -- next word is n
 *          otherwise                no arguments
 *      then n >>= 1 for a word count.  Arguments are dumped as raw
 *      16-bit words from fp+8 with "0x%04x": there is no type
 *      information anywhere, so this is a word dump, not a typed print.
 *
 *  (4) Termination: the symbol "main_" (DATA 0x87B1) is looked up once
 *      at 0x0005D2, and each frame's call site is checked with
 *          cmpi.w #$4eb9, w    -- JSR abs.l
 *      followed by comparing the absolute operand with main_'s value
 *      (0x000788-0x000798).  A call to main through a register, or a
 *      BSR, would not stop the walk.
 *
 *  (5) "Illegal pc" (0x87B7) is printed at 0x000622 when the first
 *      readtarget on the frame's pc fails, i.e. the pc lies outside
 *      every mapped instruction-space segment.
 *
 * The same three-case prologue test is duplicated at 0x00089E, used by
 * the "br" command through 0x0036EC to plant a type-2 breakpoint on the
 * caller's return address -- again LINK/RTS only.
 */
int backtrace();                                        /* [V] 0x0005C4 */
int getframe();                                         /* [V] 0x00089E */
int showregs();                                         /* [S] 0x000490 */


/* ======================================================================
 * 9.  THE EXPRESSION EVALUATOR
 * ==================================================================== */

/*
 * The grammar (see db-tables.md 5.7 for the three tables):
 *
 *      exprlist := expr { ',' expr }              at most 10
 *      expr     := unary { ('*'|'/') unary | ('+'|'-') unary }
 *      unary    := '(' expr ')' | '*' unary | '-' unary | '~' unary
 *                | number | symbol | '.'
 *
 * Two binary precedence levels and nothing else -- no comparison, shift
 * or bitwise operators.  ',' and '.' occupy slots in the binary table
 * but both report "Unimplemented operator".
 *
 * Diagnostics: "Missing ')'" 0x9728, "Unimplemented operator" 0x9734,
 * "Missing operand" 0x974B, "Missing opr before '.'" 0x975B,
 * "Missing opr before number" 0x9772, "Missing opr before symbol"
 * 0x978C, "Symbol not found" 0x97A9, "Symbol not defined" 0x97BA.
 */

int
exprlist(v)                                             /* [V] 0x003B62 */
    struct val *v;
{
    int n = 10, c;

    for (;;) {
        if (eval(v, 0) < 0)
            return 0;
        v++; n--;
        if ((c = getcmdchar()) != ',')
            break;
    }
    ungetcmdchar(c);
    while (n--)
        (v++)->v_type = 1;              /* mark the rest absent */
    return 1;
}

/*
 * Precedence climbing.                                     [V] 0x003BBE
 * lex() returns -2 when it stored an operand, -3 after reporting an
 * error, otherwise (class << 8) | character with class 0x200 for * and
 * / and 0x100 for + and -.  An operator whose class is <= prec is
 * pushed back, which makes binaries left-associative; the unary arms
 * recurse with prec = 0x400, a class lex() can never produce, so they
 * bind tighter than everything.
 */
int eval(/* struct val *v, int prec */);

int  lex();             /* 0x003E1C  tokeniser                       [V] */
void unlex();           /* 0x003EF4  push an operator token back     [V] */
int  number();          /* 0x003F1E  numeric literal                 [V] */
int  symbolref();       /* 0x003FFE  identifier -> readsymname()     [V] */
int  readsymname();     /* 0x004474  resolve an identifier           [V] */
int  lookup_pseudo();   /* 0x00457E  the single letters d, i, u      [V] */
int  lookup_reg();      /* 0x000376  pc, sp, sr, d0-d7, a0-a7        [V] */
int  lookup_symtab();   /* 0x00466E  the object's symbol table       [S] */


/* ======================================================================
 * 10.  ADDRESS MAP
 * ==================================================================== */

/*
 * Build the map from the object header.                     [V] 0x000110
 *
 *      copy the 48-byte header into objhdr (BSS 0x9E58)
 *      hdr = h_hdrsize;  if (h_flag & HF_PRG) hdr = 28;
 *      region 1: address 0, length h_size[0] + h_size[1], file offset hdr
 *      region 2: address h_size[2] + that length,
 *                length h_size[3] + h_size[4],
 *                file offset (h_size[0]+h_size[1]) + hdr
 *      both with getter 0x004874 and setter 0x0048C6
 */
void mapinit(/* struct ldheader *h */);
struct map *mapadd();                                   /* [S] 0x001D86 */
struct map *mapfree();                                  /* [V] 0x001DD6 */
void mapreset();                                        /* [V] 0x001E06 */
void mapprint();                                        /* [S] 0x0039F0 */
int  mapget();                                          /* [I] 0x004874 */
int  mapput();                                          /* [I] 0x0048C6 */


/*
 * ======================================================================
 * ## What is not reconstructed
 * ======================================================================
 *
 * Everything below is listed with its TEXT address and size so the next
 * person starts where this pass stopped.  Nothing here is guessed at in
 * the file above: where a body was not read, only a declaration with an
 * address appears.
 *
 * --- DEBUGGER CODE, BODY NOT TRANSCRIBED --------------------------
 *
 * NOTE, second pass: everything listed below between 0x001D86 and
 * 0x0039EF now HAS a body -- 0x0021B8, 0x00223A, 0x0023C0, 0x002544,
 * 0x00256A, 0x002640, 0x002924, 0x002A5E, 0x002AAC, 0x002CFA, 0x002D62,
 * 0x0030B0, 0x003132, 0x00317C, 0x003658, 0x003672, 0x0036BE, 0x0036EC,
 * 0x003742, 0x00381E, 0x003866, 0x0038AA, 0x00394C, plus mainloop
 * (0x001E6E) and the three map allocators.  See sections 20-27.  Only
 * 0x0026A6 (docmdline) is still [S] in that span.  The list below is
 * left as written so the two accounts can be compared.
 *
 *  0x000264   274  getregs(): copies a 0x6C-byte u-area image at
 *                  offset 0x380 into the context block, calling the
 *                  direct-memory reader 0x000AF6 rather than the space
 *                  mapper -- so in live-child mode it reads absolute
 *                  memory 0x380 (the unused 68000 vector slots).  It is
 *                  called only at attach time (0x0001DA, 0x000230) and
 *                  the values it writes are overwritten by 0x0052F0 /
 *                  0x005308, so it is effectively vestigial: it looks
 *                  like carry-over from COHERENT's PTRACE_PEEKUSER.
 *                  The u-area layout it decodes is nonetheless real:
 *                  +0x04..0x20 d0-d7, +0x24 a0, +0x28..0x3C a1-a6,
 *                  +0x40 ssp, +0x44 flt, +0x48 usp, +0x4C the exception
 *                  frame (6 or 14 bytes depending on flt).       [S]
 *  0x000490   308  the register display; body not transcribed.
 *  0x0021B8   130, 0x00223A 390, 0x0023C0 388, 0x002544 38,
 *  0x00256A    62, 0x002640 102, 0x0026A6 638,
 *  0x002924   314, 0x002A5E 78 -- file/core attach and the -e mode.
 *  0x002AAC   590  doformat()   -- structure read, body paraphrased.
 *  0x002D62   846  showitem()   -- dispatch read, arms not transcribed.
 *  0x003672    76, 0x003742 220, 0x00381E 72, 0x003866 68,
 *  0x0038AA   162, 0x00394C 164, 0x0039F0 266, 0x003AFA 104,
 *  0x003B62    92 -- breakpoint bookkeeping and register display.
 *  0x003BBE   606  expr(), and 0x003E1C 216, 0x003EF4 42, 0x003F1E 224,
 *                  0x003FFE 62, 0x004474 266 -- the evaluator.  The two
 *                  operator tables are decoded; the precedence
 *                  machinery is not.
 *  0x004138    56, 0x004170 56, 0x004266 70, 0x004318 88, 0x004370 192,
 *  0x004430    68, 0x00457E 84, 0x0045D2 156, 0x00466E 220 -- line
 *                  handling and symbol-table glue.
 *  0x004874 / 0x0048C6  the map get/put callbacks.
 *  0x004E78   128  symspace(); 0x005040 50 -- attach/detach glue.
 *  0x0055CA        the exception stub itself: verified from its raw
 *                  bytes, but written as assembly, not C.
 *
 * --- THE BUNDLED LIBC:  TEXT 0x005638 - 0x00825F, 82 functions ------
 *
 *  About 10.7 KB, a third of TEXT, plus DATA 0x009928..0x009E58.
 *  Not reconstructed; identified as follows.
 *
 *  stdio.  FILE is 26 bytes:
 *      +0x00 char *_ptr   +0x04 char *_base   +0x08 long _bufsiz
 *      +0x0C short _cnt   +0x0E int (*_getfn)()  +0x12 int (*_putfn)()
 *      +0x16 char _flags (1 open, 2 eof/err, 8 text/CRLF)
 *      +0x17 char _fd
 *  stdin 0x9D58, stdout 0x9D72, stderr 0x9D8C; _iob[20] at DATA 0x9D08.
 *      0x0061DC printf     0x0061F6 fprintf    0x00620E sprintf
 *      0x00624A _doprnt (876 bytes; conversion table DATA 0x86BE,
 *               15 entries D O U X c d e f g o r s u x; digits 0x8718)
 *      0x0065B6 _itoa      0x006624 _ltoa      0x00717C float stub
 *      0x006696 getc       0x0066DC putc       0x006732 fopen
 *      0x00699C _openfp    0x006786 fread      0x006842 fwrite
 *      0x0068DC fseek      0x00694A ftell      0x006BCE _getbuf
 *      0x006C94 _blkoff    0x006D2E _cleanup   0x006D60 fclose
 *      0x006DC6 _flsbuf    0x0070EE fflush
 *  malloc:
 *      0x006040 malloc  0x005F44 _malloc  0x005E9E morecore
 *      0x006058 free ("Bad pointer in free.", written a byte at a time
 *               through BIOS Bconout because stdio may be the problem)
 *      free list head DATA 0x9A7E
 *  string:
 *      0x0060BE strcpy   0x0060E0 strlen   0x006102 strncpy
 *      0x005E00 strchr   0x0078E6 prefix compare (NOT strcmp)
 *      0x00814A atol     0x005E2E l3tol    0x005E68 ltol3
 *      no strcmp/strcat/memcpy/memset/qsort/bsearch are linked in
 *  ctype: DATA 0x99FC, 130 bytes, indexed _ctype[c+1] so slot 0 is EOF;
 *      0x01 upper 0x02 lower 0x08 digit 0x10 space 0x20 punct
 *      0x40 control 0x80 blank
 *  GEMDOS/BIOS (errno = DATA 0x8740, environ = DATA 0x8742):
 *      0x007FC4 trap #1 thunk (28 refs)  0x007FD4 trap #13 thunk
 *      0x007E42 _cnvret (negative return -> errno, -1)
 *      0x007450 open   0x00727E creat  0x00722E close  0x0074DC read
 *      0x007D16 write  0x007424 lseek  0x007306 dup    0x00735E dup2
 *      0x0071B8 _exit  0x007162 exit   0x0073C0 isatty
 *      0x007D46 _devchar (jump table DATA 0x8728, index fd+3)
 *      0x007DD6 _devopen (jump table DATA 0x8734, index fd+3)
 *      0x0071D0 access 0x007B7C stat   0x007918 execve
 *      0x00613A system 0x005DB4 getenv 0x00768C signal 0x0077D0 sigdfl
 *      0x0078DC _sigreturn      0x0073E0 _dotrap (builds TRAP #n on
 *               the stack; called only from DB's child-control code)
 *  time:
 *      0x005638 tzset  0x005712 _tzparse 0x00580A ctime
 *      0x005828 localtime 0x00589A asctime 0x005A68 gmtime
 *      0x005BE2 isleap 0x007E64 _dos2time
 *  32-bit arithmetic runtime, 0x007FE4-0x008149.  Two primitives,
 *  0x008094 divide and 0x0080BE multiply, each operation having a
 *  by-value and a by-pointer entry (the latter is how cc2 compiles
 *  `x /= y`):
 *      0x007FEA / 0x007FE4  signed long divide
 *      0x008030 / 0x008028  signed long multiply
 *      0x008064 / 0x00805E  signed long remainder
 *      0x0080E2             unsigned long divide
 *      0x008108 / 0x008100  unsigned long multiply
 *      0x00812A / 0x008124  unsigned long remainder
 *  funcmap.txt lists only *called* targets, so several real library
 *  entry points (0x0055B2, 0x0055CA, 0x008094, 0x0080BE, 0x008100,
 *  0x00805E, 0x008124) do not appear in the 82; the true count is ~90.
 *
 * --- KNOWN GAPS IN THE TABLE WORK ----------------------------------
 *
 *  One jump table is decoded as addresses but its arms were not read,
 *  so no meaning is claimed:
 *      DATA 0x00842C  4 entries, dispatch 0x0029C4
 *          {0x2A06, 0x2A14, 0x2A22, 0x2A3E}
 *
 *  Two loose ends in the exception handling, both recorded rather than
 *  resolved:
 *      the bus/address-error fix-up at 0x0054CA-0x005546 appears to
 *      transpose `ir' and `sr' relative to the 68000's own 14-byte
 *      frame (IR at +6, SR at +8).  Four of the six field placements
 *      are unambiguous; this pair is not.
 *      0x0043DA does "tst.w $a298" inside the transfer loop and then
 *      discards the condition codes -- dead code.
 *
 *  The object header's h_size[] entries 5, 6 and 8 have verified
 *  contents and verified positions in the file layout, but no verified
 *  names.  h_size[6] is in the file ahead of the symbol table (DB adds
 *  it), h_size[5] is not, h_size[8] follows the symbol table and is 68
 *  bytes of relocation records in disk1/CRTS0.O.
 */


/* ======================================================================
 * ======================================================================
 *
 *   PASS 2 -- TEXT 0x001D86 .. 0x0039EF, THE COMMAND INTERPRETER
 *
 * Sections are numbered from 20 so that they cannot collide with the two
 * concurrent passes over 0x000110-0x001D86 and 0x0039F0-0x005638.
 *
 * SCOPE.  29 funcmap rows fall in this range and all 29 have bodies or
 * paraphrases below.  There are NO pointer-reached routines here: DATA
 * was swept for every long whose value lands in 0x1D86..0x39EF (81 of
 * them, plus five coincidental alignments inside strings), and every
 * real one is an arm of a switch inside a funcmap function
 * (tables 0x8402, 0x840E, 0x842C, 0x843C, 0x847E, 0x84D8, 0x8502,
 * 0x8526, 0x8598, 0x85A8).  So for this range funcmap is complete.  [V]
 * ======================================================================
 * ====================================================================== */


/* ======================================================================
 * 20.  CORRECTIONS TO SECTIONS 1-10, WITH EVIDENCE
 *
 * Recorded rather than silently overwritten, per BRIEF.md.  Five of these
 * change what a command *means*, so they matter.
 * ==================================================================== */

/*
 * 20.1  0x00A096 IS NOT `corename'.  IT IS THE LAST ERROR MESSAGE.  [V]
 *
 * The only writer in TEXT is 0x004A26, the first instruction of
 * error():
 *
 *      error(msg)  char *msg;                          0x004A22
 *      {
 *          lasterror = msg;                            0x004A26
 *          fprintf(stderr, "?\n");                     0x004A2E, DATA 0x97FE
 *      }
 *
 * That is the whole of error().  **DB answers every diagnosable mistake
 * with a bare `?', ed-style, and remembers the text**; the `?' command
 * (0x0031F6) and the `:?' line command (0x0026EA) are how you ask what
 * it was, the latter printing "No error" (0x95C9) when the pointer is
 * NULL.  Nothing anywhere writes a core-file name to 0xA096.
 *
 * This also settles the "?" row of the command table: `?' does not
 * examine instruction space.  See 21.2.
 *
 * (The string at DATA 0x97FE was previously invisible because the
 * strings dump shows 0x97FB '%r' and the next entry only at 0x9801;
 * 0x97FE is the three bytes  3F 0A 00.)
 */

/*
 * 20.2  THE THREE "CURRENT ADDRESS" GLOBALS ARE DISTINCT.          [V]
 *
 *      0xA284   the transfer cursor.  readtarget()/writetarget() take no
 *               address; they read and advance THIS.  Every caller sets
 *               it immediately before the transfer.
 *      0xA288   dot -- the user-visible `.'.  This is what the lexer's
 *               `.' token yields (0x003E46), what the `=' command prints
 *               and what every command uses as its default operand.
 *               doformat() copies it into 0xA284 on entry (0x002AB8) and
 *               flushline() writes it back at each output line
 *               (0x002D06), so `.' ends up naming the START OF THE LAST
 *               LINE DISPLAYED, which is exactly adb's rule.
 *      0xA28C   the address just past the last item displayed, stored at
 *               0x002CCC when a format string runs out.  It is the
 *               default `dot' for the NEXT display command (0x00288E),
 *               which is what makes a bare newline continue where the
 *               previous line stopped.
 *
 * db.c section 2 named 0xA284 "dot" and 0xA288 "lastval"; the names are
 * the wrong way round and 0xA28C ("g28C") is not a spare.
 */

/*
 * 20.3  0x004092 AND 0x004068 ARE THE SAME FUNCTION, TWICE.        [V]
 *
 *      long vlong(v, dflt) struct val *v; long dflt;
 *      { return (v->v_type & 1) ? dflt : v->v_value; }
 *
 * 0x004068 and 0x004092 are byte-for-byte identical (compare 0x00406C..
 * 0x004090 with 0x004096..0x0040BA); both are live, with different
 * callers.  So it is not dead code -- it is one static function that
 * appeared in two translation units, or one that was written twice.
 * `getexpr' was the wrong name: it evaluates nothing, it just picks
 * between a parsed value and a default.  Its companions:
 *
 *      int vspace(v, dflt)  0x00403C
 *      { return (v->v_type & 2) ? v->v_space : dflt; }
 *      int vabsent(v)       0x0040BC   { return v->v_type & 1; }
 *
 * so v_type bit 0 = "the user typed nothing" and bit 1 = "the value
 * carries an address space".  That confirms section 1's struct val.
 */

/*
 * 20.4  struct map's THIRD FIELD IS AN ADDRESS, NOT A LENGTH.      [V]
 *
 * mapadd() (0x001DA6) stores  base + len  at +0x08, and the transfer
 * walker at 0x0043B0 uses it as an INCLUSIVE last address:
 *
 *      if (dot + n > m->m_hi) n = m->m_hi - dot + 1;
 *
 * db.c section 8's prose already said "+0x08 hi"; the struct in section
 * 1 said m_len.  The prose was right.
 *
 * The field at +0x18 is likewise not a flag word: it is passed as the
 * FIRST ARGUMENT to the +0x10 / +0x14 callbacks (0x0043EE).  mapget()
 * uses it to choose a stream -- 0 selects objfp (0xA074), anything else
 * selects the pointer at BSS 0xA070.  **0xA070 is read at 0x004882 and
 * 0x0048D4 and is never written anywhere in TEXT**, so the second stream
 * does not exist; the "auxiliary file" of the usage message has no
 * reader.  The memory backing pair (0x000AF6 / 0x000B40) ignores the
 * argument entirely, which is why startproc() can pass 1, 0 and 2 for
 * its three maps (0x0024A6, 0x0024D2, 0x0024FC) with no effect.
 */

/*
 * 20.5  THE 18 `cmd_xxx' DECLARATIONS IN SECTION 6 ARE NOT FUNCTIONS.
 *
 * They are the arms of one switch inside cmdloop() (0x00317C).  None has
 * a link/unlk of its own; they all leave through the single epilogue at
 * 0x00364E.  funcmap's 1244-byte row for 0x00317C is the whole
 * interpreter, arms included, and that is why no `cmd_' address appears
 * in funcmap.  The declarations are kept above as address markers; the
 * real body is section 21.
 *
 * Four of their one-line descriptions were wrong.  See 21.2.
 */

/*
 * 20.6  showitem() TAKES FIVE ARGUMENTS AND RETURNS A POINTER.     [V]
 *
 *      char *showitem(char *buf, int space, int letter, int radix,
 *                     int (*fetch)());
 *
 * from the call at 0x002C28-0x002C3E, which pushes readtarget's address
 * (0x0042AC) as the last argument and uses the result as a pointer
 * (0x002C42 movea.l d0,a4).  Passing the transfer routine in is what
 * lets one formatter serve both the target and, in principle, a buffer.
 * A NULL return means "the fetch failed" and is what produces
 * "Addressing error".
 */

/*
 * 20.7  FOUR MORE NAMES.                                            [V]
 *
 *      0xA26C  intrflag  -- set by the ^C catcher installed by main()
 *                           at 0x0019A0; polled and cleared by
 *                           intrcheck() (0x0019AE), which is called at
 *                           the top of every output item, between
 *                           breakpoints in the `p' listing, after every
 *                           shell escape and after every command line.
 *                           Also consulted by waitchild() (0x0025DC) to
 *                           distinguish "^C interrupted the wait" from
 *                           "the child is gone".
 *      0xA26E  pushback  -- getcmdchar()'s single-character pushback
 *                           slot (0x0041B0, written by 0x00425A).  One
 *                           character deep, and cleared by docmd().
 *      0xA270  itemsize  -- the width in bytes of the last item
 *                           displayed, written by all eleven arms of
 *                           showitem() and read only by assign().  This
 *                           IS DB's type system: the width you last
 *                           looked at is the width you next write.
 *      0xA27E  stepmode  -- the run mode parked by the `x' command
 *                           (0x00360E) and taken out again by the
 *                           bare-newline arm of docmdline() (0x0027AA),
 *                           which is what makes RETURN at a breakpoint
 *                           prompt carry on stepping.
 */

/* Helpers that live outside this range but are called from it. */
int   intrcheck();      /* 0x0019AE  ^C poll; see 22.1              [V] */
long  getpc();          /* 0x000464  childctx.c_pc                  [V] */
void  setpc();          /* 0x000472                                 [V] */
long  getfp();          /* 0x000482  childctx a6 (BSS 0x9EEC)       [V] */
int   isbpinsn();       /* 0x000AC0  word at addr == 0x4E4C         [V] */
int   setsin();         /* 0x000990  arm the trap-step-over hack    [V] */
int   clrsin();         /* 0x000932  undo it                        [V] */
void  stepover();       /* 0x000A44  promote step mode 2 -> 3       [V] */
void  stepout();        /* 0x000A7E  plant a kind-4 breakpoint      [V] */
int   faultdecode();    /* 0x001C50  -> faultmsg, returns the vector[V] */
void  ptreq();          /* 0x00537A  store the request in 0xA2A2    [V] */
int   ptwait();         /* 0x00538A  resume + wait, returns the pid [V] */
void  bperror();        /* 0x0049A6  "Breakpoint error at %08lx"    [V] */
char *symaddr();        /* 0x0045D2  format "symbol+offset"         [S] */
void  printaddr();      /* 0x004266  symaddr() into linebuf, print  [V] */
int   vspace();         /* 0x00403C                                 [V] */
void  pushstring();     /* 0x004138  push a string input source     [V] */
void  pushfile();       /* 0x004170  push a FILE input source       [V] */
char *dbmalloc();       /* 0x004932  malloc or fileerror("No memory")[V] */
int   syncregs();       /* 0x000254  { running = 1; return 1; }     [V] */
char *ctime();          /* libc 0x00580A                                */

/* Forward declarations for this range, so the file compiles in order. */
char *savestr();                                        /* [V] 0x003672 */
void  listbp();                                         /* [V] 0x0038AA */
void  showbp();                                         /* [V] 0x00394C */
void  flushline();                                      /* [V] 0x002CFA */
int   runcmd();                                         /* [V] 0x00223A */
int   startproc();                                      /* [V] 0x0023C0 */
int   assign();                                         /* [V] 0x002924 */
void  shellescape();                                    /* [V] 0x002A5E */
int   cmdloop();                                        /* [V] 0x00317C */
void  docmd();                                          /* [V] 0x002640 */
int   cleanup();                                        /* [V] 0x00256A */
int   reopenobj();                                      /* [V] 0x0021B8 */

/* Globals this range needs that section 2 did not name. */
struct input {                  /* 10 bytes, allocated by 0x004138  [V] */
    struct input   *i_next;     /* +0x00                                */
    short           i_kind;     /* +0x04  1 = FILE *, 2 = char *        */
    char           *i_ptr;      /* +0x06                                */
};
struct input   *inputs;         /* 0x00A07E  the input-source stack  [V] */
/* intrflag, pushback, itemsize, stepmode, taddr, dot and nextdot are
 * declared in section 2, renamed there per 20.2 and 20.7. */


/* ======================================================================
 * 21.  THE COMMAND INTERPRETER -- cmdloop(), TEXT 0x00317C, 1244 bytes
 * ==================================================================== */

/*
 * 21.1  HOW A LINE REACHES HERE
 *
 *      mainloop 0x001E6E  ->  docmd     0x002640   (a whole line, or
 *                                                   several lines)
 *                         ->  docmdline 0x0026A6   (one line)
 *                         ->  exprlist  0x003B62   (the operands)
 *                         ->  the 5-entry table at DATA 0x840E on the
 *                             character that follows the operands
 *                         ->  ':' arm 0x002758  ->  cmdloop 0x00317C
 *
 * So DB's syntax is TWO grammars, not one:
 *
 *      <exprlist> ?<format>        display memory      (arms 0x27D8/0x27CE)
 *      <exprlist> = <exprlist>     assign to memory    (arm  0x2924)
 *      <exprlist> : <letter> ...   a debugger verb     (cmdloop)
 *      !<shell command>            escape              (0x002A5E)
 *      <newline>                   repeat the last step
 *
 * and the leading ':' is why the strings DB feeds itself are ":x\n" and
 * ":f\n:x\n" rather than "x" and "f".
 *
 * The first argument of cmdloop is the struct val[10] that exprlist()
 * filled in, so `v[0]' is the operand and `v[1]' the count.  Proof:
 * 0x00355A does `pea $6(a5)' to reach the second element, and 6 is the
 * struct's size.                                                    [V]
 */

/*
 * 21.2  WHAT THE 18 COMMANDS REALLY DO
 *
 * Four rows of db-tables.md section 1 were wrong and are corrected here
 * with the evidence.  The other fourteen stand.
 *
 *   `?'  0x0031F6  NOT "examine instruction space".  It prints the
 *                  remembered text of the last error (0xA096, see 20.1)
 *                  and prints nothing at all when there has been none.
 *   `a'  0x003218  NOT "print the current line/args".  It prints the
 *                  operand AS A SYMBOLIC ADDRESS: printaddr(vspace(v,-1),
 *                  vlong(v,dot), 0x7FFF) then a newline.  "a" = address.
 *   `p'  0x0034C6  NOT "print registers".  0x0038AA walks bptab and
 *                  prints every breakpoint with its command string --
 *                  it is the breakpoint LIST.  "p" = print breakpoints.
 *   `r'  0x003506  NOT "run the target".  0x000490 is the register
 *                  display ("pc = %08lx sr = %04x", DATA 0x8756).
 *                  "r" = registers.  Nothing runs the target except `e'
 *                  and the implicit resume that follows `c' and `s'.
 *
 * And two that were right but under-described:
 *
 *   `e'  0x00338E  is EXEC.  It sets the pc if an operand was given,
 *                  takes the REST OF THE LINE as a shell-style command
 *                  (with < > >> redirection and "quotes"), and starts a
 *                  fresh child.  Section 22.4.
 *   `k'  0x0033F6  cannot send a signal.  Its entire body after the
 *                  argument checks is  errorf("Cannot send %d", sig).
 *                  There is no kill, no Pkill, no signal delivery of any
 *                  kind in the binary.  The command is a stub.       [V]
 *
 * THE RETURN VALUE IS THE RESUME SWITCH.  cmdloop() returns 1 to keep
 * reading commands and 0 to fall out of docmdline() so that mainloop()
 * resumes the child.  Exactly three arms return 0:  `c' (0x003310),
 * `s' (0x0035BC -> 0x003310) and `e' (which returns runcmd()'s own
 * result, 0 on success).  Every other arm returns 1 through 0x00364C.
 * That single fact is the whole of DB's run control.                [V]
 */

int cmdloop(v)                                          /* [V] 0x00317C */
    struct val *v;
{
    int c;                      /* d7 */

    c = getcmdchar();                                   /* 0x003188 */
    switch (c) {                /* cmdtab, DATA 0x8526, dbeq at 0x0031A0 */

    case '=':                                           /* 0x0031C8 */
        if (!endcmd()) goto illegal;
        dbprintf("%lo\n", vlong(v, dot));               /* DATA 0x9640 */
        return 1;

    case '?':                                           /* 0x0031F6 */
        if (!endcmd()) goto illegal;
        if (lasterror == 0)
            return 1;
        dbprintf("%s\n", lasterror);                    /* DATA 0x9645 */
        return 1;

    case 'a':                                           /* 0x003218 */
        if (!endcmd()) goto illegal;
        printaddr(vspace(v, -1), vlong(v, dot), 0x7FFF);
        putc('\n', stdout);
        return 1;

    case 'b':                                           /* 0x003266 */
        if (!hassyms) goto illegal;
        c = getcmdchar();
        if (c != 'r') { ungetcmdchar(c); c = 'b'; }
        getfmt("i+.?i\n:x\n");                  /* DATA 0x9649 -> linebuf */
        if (!bpcmd(c, vlong(v, dot), linebuf))
            error("Cannot set breakpoint");
        return 1;

    case 'c':                                           /* 0x0032CE */
        if (!endcmd()) goto illegal;
        c = '\n';                       /* so `illegal' does not re-scan */
        if (!haschild) goto illegal;
        if (!vabsent(v))
            setpc(vlong(v, 0L));
        runstate = 0;
        return 0;                       /* <-- resume the child */

    case 'd':                                           /* 0x003316 */
        if (!hassyms) goto illegal;
        c = getcmdchar();
        if (c != 'r' && c != 's' && c != 'a') { ungetcmdchar(c); c = 'b'; }
        if (!endcmd()) goto illegal;
        if (c == 'a') { delallbp(); return 1; }
        if (!delbp(c, vlong(v, dot)))
            error("Cannot delete breakpoint");
        return 1;

    case 'e':                                           /* 0x00338E */
        if (!vabsent(v))
            setpc(vlong(v, 0L));
        getfmt("");                                     /* DATA 0x9681 */
        return runcmd();                /* 0 = started -> resume */

    case 'f':                                           /* 0x0033CA */
        if (!endcmd()) goto illegal;
        dbprintf("%s\n", faultmsg ? faultmsg : "No fault");
        return 1;

    case 'k':                                           /* 0x0033F6 */
        if (!haschild) goto illegal;
        if (!endcmd()) goto illegal;
        if (vabsent(v)) { error("No signal specified"); return 1; }
        errorf("Cannot send %d", (int)vlong(v, 0L));
        return 1;                       /* there is no signal machinery */

    case 'm':                                           /* 0x003442 */
        if (!endcmd()) goto illegal;
        mapprint();                                     /* 0x0039F0 */
        return 1;

    case 'n':                                           /* 0x003458 */
        if (!endcmd()) goto illegal;
        if (vabsent(v)) { error("No input base specified"); return 1; }
        switch ((int)vlong(v, 0L) - 8) {        /* basetab, DATA 0x8502 */
        case 0:  radix = 8;  break;                     /* 0x00362C */
        case 2:  radix = 10; break;                     /* 0x003636 */
        case 8:  radix = 16; break;                     /* 0x00363A */
        default: error("Bad input base"); break;        /* 0x00363E */
        }
        return 1;

    case 'o':                                           /* 0x0034A4 */
        if (!endcmd()) goto illegal;
        swapopt = (int)vlong(v, 0L);
        return 1;

    case 'p':                                           /* 0x0034C6 */
        if (!endcmd()) goto illegal;
        listbp();                                       /* 0x0038AA */
        return 1;

    case 'q':                                           /* 0x0034DC */
        if (!endcmd()) goto illegal;
        if (vlong(v, 1L) == 0)          /* `0q' does NOT quit           */
            return 1;
        quit();                                         /* 0x0015DE */
        return 1;

    case 'r':                                           /* 0x003506 */
        if (!endcmd()) goto illegal;
        c = '\n';
        if (!running) goto illegal;
        showregs();                                     /* 0x000490 */
        return 1;

    case 's':                                           /* 0x003528 */
        if (!haschild) goto illegal;
        if (!vabsent(v))
            setpc(vlong(v, 0L));
        stepcount = (int)vlong(v + 1, 1L);      /* the SECOND operand   */
        runstate  = 2;                  /* `sc' -- step OVER calls      */
        c = getcmdchar();
        if (c != 'c') { runstate = 1; ungetcmdchar(c); }  /* `s' = into  */
        getfmt("i+.?i");                                /* DATA 0x96D9 */
        lastfmt = savestr(lastfmt, linebuf);
        return 0;                       /* <-- resume the child */

    case 't':                                           /* 0x0035C0 */
        if (!endcmd()) goto illegal;
        c = '\n';
        if (!running) goto illegal;
        backtrace((int)vlong(v, 0L));                   /* 0x0005C4 */
        return 1;

    case 'x':                                           /* 0x0035F0 */
        if (!endcmd()) goto illegal;
        if (vlong(v, 1L) == 0)
            return 1;
        stepmode = runstate;            /* park it for the bare-newline */
        runstate = 0;                   /* command; see 22.3            */
        pushfile(stdin);                /* read commands from the tty   */
        return 1;

    default:                                            /* 0x0031A8 */
    illegal:
        error("Illegal command");
        while (c != '\n')               /* flush the rest of the line   */
            c = getcmdchar();
        return 1;
    }
}

/*
 * The command letter must be the last thing on its line.       [V] 0x3658
 * (The operands came BEFORE the letter, adb-style, so there is nothing
 * left to parse -- except for `b', `d' and `s', which read a sub-letter
 * or a format string first.)
 */
int
endcmd()
{
    return getcmdchar() == '\n';
}


/* ======================================================================
 * 22.  THE MAIN LOOP AND THE COMMAND PLUMBING
 * ==================================================================== */

/*
 * 22.1  intrcheck(), 0x0019AE -- not in this range but load-bearing here.
 *
 *      int intrcheck() {
 *          int f = intrflag;                   BSS 0xA26C
 *          if (f) {
 *              if (stepcount) stepcount = 1;   cut a long `s' short
 *              error("Interrupt");
 *          }
 *          intrflag = 0;
 *          return f;
 *      }
 *
 * It is polled at the top of every output item (0x002C10), between
 * breakpoints in the `p' listing (0x0038C0, 0x0038E8, 0x003910), after
 * every shell escape and after every command line.  ^C during a long
 * `100s' therefore stops after the current step rather than at the end.
 */

/*
 * 22.2  docmd() -- run one command STRING.                 [V] 0x002640
 *
 * Note what it throws away first: the entire input-source stack.  A new
 * command string always starts from a clean input state, which is how a
 * breakpoint's command string cannot be left half-read.
 */
void
docmd(s)
    char *s;
{
    struct input *p;

    while ((p = inputs) != 0) {                         /* 0x002648 */
        inputs = p->i_next;
        free((char *)p);
    }
    itemsize = 2;                                       /* 0x002664 */
    stepmode = 0;
    dot      = getpc();                                 /* 0x002672 */
    pushback = 0;
    pushstring(s);                                      /* 0x004138 */
    docmdline();                                        /* 0x0026A6 */
    intrcheck();                                        /* 0x0019AE */
}

/*
 * 22.3  docmdline() -- the outer grammar.                  [S] 0x0026A6
 *
 * Layout and control flow read instruction by instruction; written out
 * as C rather than transcribed statement for statement.
 *
 *      for (;;) {
 *          c = getcmdchar();
 *          if (c == -1) return;                        0x0026B6
 *          if (c == '!') { shellescape(); continue; }  0x0026C4
 *          if (c == '?') {                             0x0026CC
 *              if (getcmdchar() != '\n') goto syntax;
 *              if (lasterror) dbprintf("%s\n", lasterror);
 *              else           dbprintf("No error\n");
 *              continue;
 *          }
 *          ungetcmdchar(c);
 *          if (!exprlist(v)) goto flush;               0x002722
 *          switch (getcmdchar()) {         DATA 0x840E, dbeq 0x00274C
 *          case ':':                                   0x002758
 *              stepmode = 0;
 *              if (!cmdloop(v)) return;    <-- 0 means "resume"
 *              continue;
 *          case '\n':                                  0x002774
 *              if (vabsent(v) && stepmode) {
 *                  if (!haschild) {
 *                      stepmode = 0;
 *                      error("Cannot single step");
 *                      continue;
 *                  }
 *                  runstate  = stepmode;   <-- resume the parked step
 *                  stepcount = (int)vlong(v+1, 1L);
 *                  return;
 *              }
 *              ungetcmdchar('\n');
 *              goto display;
 *          case '=':  ungetcmdchar('='); goto display; 0x0027CE
 *          case '?':  goto display;                    0x0027D8
 *          default:                                    0x0028F4
 *          syntax:
 *              stepmode = 0;
 *              error("Syntax error");
 *          flush:
 *              while (getcmdchar() != '\n') ;
 *              continue;
 *          }
 *
 *      display:                                        0x0027D8
 *          stepmode = 0;
 *          space = vspace(v, curspace);                BSS 0xA268
 *          c = getcmdchar();
 *          if (c == '=') {                             0x0027FE
 *              long val = vlong(v, dot);
 *              if (getcmdchar() == '\n') {             0x00281C
 *                  printlong(val); dbprintf("\n");     0x004A60
 *                  continue;
 *              }
 *              ungetcmdchar(c);
 *              if (!assign(space, val)) goto flush;    0x002924
 *              continue;
 *          }
 *          if (c != '\n') {                            0x00285C
 *              char *q = spacefmt[space];      0xA1A6 + space*64
 *              while (c != '\n') { *q++ = c; c = getcmdchar(); }
 *              *q = 0;                 <-- the format is REMEMBERED
 *          }
 *          savedot = dot;  savenext = nextdot;         0x002882
 *          dot = vlong(v, nextdot);        <-- default: continue on
 *          doformat(space, spacefmt[space], (int)vlong(v+1, 1L));
 *          if (space == 2) { dot = savedot; nextdot = savenext; }
 *          else            curspace = space;
 *      }
 *
 * TWO THINGS WORTH KEEPING.  (1) `stepmode' (0xA27E) is where the `x'
 * command parks the run mode, and the bare-newline arm is what takes it
 * out again -- so after a breakpoint fires you press RETURN to carry on
 * stepping.  (2) The format string is stored per address space, which is
 * why `?i' once makes every later bare `?' in instruction space
 * disassemble.  Reading the user area (space 2, the registers) does NOT
 * disturb `.', which is why you can print a register in the middle of a
 * memory dump.
 */
int docmdline();                                        /* [S] 0x0026A6 */

/*
 * 22.4  runcmd() -- the `e' command's shell-style line.     [V] 0x00223A
 *
 * A miniature sh(1): word splitting on _ctype's blank bit, "double
 * quotes", and < > >> redirection, all rewritten IN PLACE inside
 * linebuf.  argv is 20 slots on the stack (-0x58(a6)..-0x0C(a6)),
 * 19 usable plus the NULL, and the bound test is `argc >= 19'.
 */
int
runcmd()
{
    char *argv[20];
    char *infile, *outfile;
    int append, inquote, argc;
    char *p, *q;
    int c;

    cleanup();                                          /* 0x002242 */
    if (!hassyms) { error("No executable"); return 1; }

    infile = outfile = 0;
    append = inquote = argc = 0;
    p = q = linebuf;
    c = *p++;
    while (c != '\n') {                                 /* 0x00228A */
        if (c == '<')      { infile  = q; c = *p++; }   /* 0x0022C6 */
        else if (c == '>') {                            /* 0x0022CC */
            outfile = q;
            c = *p++;
            if (c == '>') { append = 1; c = *p++; }
        } else {
            if (argc >= 19) { error("Too many arguments"); return 1; }
            argv[argc++] = q;
        }
        for (;;) {                                      /* 0x0022E8 */
            if (!inquote && !(c & 0xFF80) && isspace(c)) break;
            if (c == '\n') break;
            if (c == '"') { inquote ^= 1; c = *p++; continue; }
            *q++ = c;
            c = *p++;
        }
        if (inquote) { error("Missing \""); return 1; }
        *q++ = 0;                                       /* 0x002334 */
        if (c == '\n') break;
        while (!(c & 0xFF80) && isspace(c))             /* 0x00233C */
            c = *p++;
    }
    if (argc == 0)                                      /* 0x002366 */
        argv[argc++] = objname;         /* default: the object itself */
    argv[argc] = 0;
    if (!startproc(argv, infile, outfile, append))      /* 0x0023C0 */
        return 1;
    return 0;                           /* 0 -> cmdloop returns 0 -> run */
}

/*
 * 22.5  startproc() -- redirect, then launch.               [V] 0x0023C0
 *
 * Note the three maps it installs afterwards: all three cover
 * 0 .. 0x7FFFFFFF with the direct-memory backing pair, because once a
 * child exists DB reads the live address space, not the file.  Their
 * +0x18 words are 1, 0 and 2, which the memory pair ignores (20.4).
 */
int
startproc(argv, infile, outfile, append)
    char **argv, *infile, *outfile;
    int append;
{
    int fd;

    if (infile) {                                       /* 0x0023C8 */
        if ((fd = open(infile, 0)) < 0)
            fileerror("Cannot open %s", infile);
        dup2(fd, 0);
        close(fd);
    }
    if (outfile) {                                      /* 0x002408 */
        fd = -1;
        if (append) {                                   /* 0x002410 */
            if ((fd = open(outfile, 1)) >= 0)
                lseek(fd, 0L, 2);
        }
        if (fd < 0) {                                   /* 0x00243A */
            if ((fd = creat(outfile, 0644)) < 0)
                fileerror("%s: cannot create", outfile);
        }
        dup2(fd, 1);
        close(fd);
    }
    ptreq(0, 0, 0L, 0);                 /* request 0 = TRACEME  0x00247C */
    startchild(objname, argv);                          /* 0x005072 */
    mapreset();                                         /* 0x001E06 */
    maps[0] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L, 0xAF6, 0xB40, 1);
    maps[1] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L, 0xAF6, 0xB40, 0);
    maps[2] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L, 0xAF6, 0xB40, 2);
    haschild = 1;
    running  = 1;
    return 1;
}

/* Re-read the object header after the child has gone.      [V] 0x0021B8 */
int
reopenobj()
{
    struct ldheader h;

    mapreset();
    hassyms = 0;
    fseek(objfp, 0L, 0);
    if (readobjhdr(&h, 0) && readauxhdr(&h, 0) && readprghdr(&h, 0))
        fileerror("Can't reset object file");   /* fileerror exits(1) */
    hassyms = 1;
    mapinit(&h);
    return 1;
}

/* Resynchronise after a stop that did not come through mainloop.
 * [V] 0x002544; the only caller is the -e startup path at 0x0017E6. */
int
resync()
{
    if (!clrsin())   return 0;
    if (!syncregs()) return 0;
    return faultdecode();
}

/* Kill the child, if any.                                  [V] 0x00256A */
int
cleanup()
{
    if (haschild) {
        ptreq(8, childpid, 0L);         /* request 8 = KILL */
        waitchild();
    }
    haschild = 0;
    running  = 0;
    faultmsg = 0;
    return 0;
}

/*
 * Unix wait() over ptwait().                                [V] 0x0025A8
 * This replaces the paraphrase in section 8: 0x00538A takes the address
 * of a status word and returns a pid, and the "always returns 0" note
 * there is about that pid, not about a resume result.
 */
int
waitchild()
{
    int status;
    int pid;

    for (;;) {
        pid = ptwait(&status);                          /* 0x00538A */
        if (pid == childpid)
            break;
        if (pid >= 0) { errorf("Adopted a child %d", pid); continue; }
        if (intrflag) { intrflag = 0; continue; }       /* ^C: retry   */
        haschild = 0;
        errorf("Nonexistant child");
        return 0;
    }
    if ((status & 0xFF) == 0x7F)                        /* stopped     */
        return 1;
    haschild = 0;
    errorf("Child process terminated (%d)", (status >> 8) & 0xFF);
    return 0;
}

/*
 * 22.6  THE MAIN LOOP.                                      [V] 0x001E6E
 *
 * Replaces the section-8 paraphrase; the shape below is the real one.
 * `bpskip' (d5) is the one subtle part: after stopping ON a breakpoint,
 * the next resume must not re-plant TRAP #12 at the pc it is about to
 * execute, so that one breakpoint is left out and the CPU's T bit is
 * turned on instead -- one single-step, then everything is re-planted.
 */
int
mainloop()
{
    int    bpskip;              /* d5 */
    int    onbp;                /* d6 */
    long   pc;                  /* d4 */
    long   fp;                  /* d3 */
    int    flt;                 /* -2(a6) */
    struct bp *b;               /* a5 */
    int    i;                   /* d7 */

restart:                                                /* 0x001E76 */
    bpskip = 0;
    docmd(":x\n");                                      /* DATA 0x94B4 */

top:                                                    /* 0x001E86 */
    sflag = 0;                                          /* 0xA266 */
    onbp  = 0;
    if (runstate != 0 && runstate != 4) {                /* 0x001E8E */
        sflag = 1;                              /* ask for a T-bit step */
        if (runstate == 2)
            stepover();                 /* JSR abs.l ahead? -> mode 3   */
    }
    pc = getpc();                                       /* 0x001EB8 */

    for (i = NBP, b = bptab; i--; b++) {                /* 0x001EC8 */
        if (b->b_flags == 0)
            continue;
        taddr = b->b_addr;
        if (!readtarget(1, &b->b_save, 2)) {            /* 0x001EF0 */
            fprintf(stderr, "cannot read\n");
            bperror(b->b_addr);
            goto stop;
        }
        if (bpskip && pc == b->b_addr) {                /* 0x001F20 */
            sflag = 1;                  /* step off it instead          */
            continue;
        }
        taddr = b->b_addr;
        if (!writetarget(1, bptinsn, 2)) {              /* 0x001F4A */
            fprintf(stderr, "cannot install\n");
            bperror(b->b_addr);
            goto stop;
        }
    }
    bpskip = 0;
    if (isbpinsn(pc))                                   /* 0x001F60 */
        onbp = 1;                       /* the pc is ON a TRAP #12      */
    if (!setsin())                                      /* 0x001F70 */
        goto stop;

    errno = 0;
    ptreq(sflag ? 9 : 7, childpid, 1L, 0);              /* 0x001FA0 */
    if (errno) { errorf("Ptrace error (%d)", errno); goto stop; }
    if (!waitchild())   goto stop;                      /* 0x001FCA */
    if (!clrsin())      goto stop;                      /* 0x001FD6 */
    if (!syncregs())    goto stop;                      /* 0x001FE2 */
    if ((flt = faultdecode()) == 0) goto stop;          /* 0x001FEE */

    for (i = NBP, b = bptab; i--; b++) {                /* 0x001FFC */
        if (b->b_flags == 0)
            continue;
        taddr = b->b_addr;
        if (!writetarget(1, &b->b_save, 2)) {           /* 0x00202A */
            fprintf(stderr, "cannot replace instr\n");
            bperror(b->b_addr);
            goto stop;
        }
    }

    if (flt != 0x2C) {                  /* not our breakpoint trap      */
        docmd(":f\n:x\n");              /* report and go interactive    */
        goto top;                                       /* 0x002048 */
    }

    pc = getpc() - 2;                   /* back up over the TRAP #12    */
    if (!sflag || !onbp) {                              /* 0x00205C */
        for (i = NBP, b = bptab; i--; b++) {            /* 0x002070 */
            if (b->b_flags == 0)
                continue;
            if (b->b_addr != pc)
                continue;
            setpc(pc);
            bpskip = 1;
            break;
        }
    }

    switch (runstate) {                 /* DATA 0x8402, index runstate-1 */
    case 1:                                             /* 0x0020B2 */
    case 2:
        docmd(lastfmt);                 /* the `s' command's format     */
        if (--stepcount)
            goto top;                   /* keep stepping                */
        docmd(":x\n");
        goto top;
    case 3:                                             /* 0x0020D4 */
        for (i = 0, b = bptab; i < NBP; i++, b++)
            b->b_flags &= ~4;           /* drop every old step-out mark */
        runstate = 4;
        stepout();                      /* plant one on the return addr */
        break;
    }

    /* 0x0020FC.  See 22.7: `b' can never be NULL here. */
    fp = getfp();                                       /* 0x002118 */
    if ((b->b_flags & 4)                                /* 0x002120 */
     && (b->b_frames == 0 || b->b_frames == fp)) {
        b->b_flags &= ~4;
        if (runstate == 4) {                            /* 0x002138 */
            runstate = 2;
            docmd(lastfmt);
            if (--stepcount)
                goto top;
            docmd(":x\n");
            goto top;
        }
    }
    if ((b->b_flags & 2) && b->b_framer == fp) {        /* 0x00216C */
        b->b_flags &= ~2;               /* break-on-return is one-shot  */
        docmd(b->b_cmd2);
        goto top;
    }
    if (b->b_flags & 1) {                               /* 0x002186 */
        docmd(b->b_cmd1);
        goto top;
    }
    goto top;

stop:                                                   /* 0x002198 */
    cleanup();
    reopenobj();
    delallbp();
    goto restart;
}

/*
 * 22.7  A BUG, RECORDED AS FOUND.                                   [V]
 *
 * At 0x0020FC the code does  `move.l a5,d0 / bne 0x002118', i.e. it
 * tests the breakpoint pointer for NULL and has a whole alternative arm
 * at 0x002100 for "no breakpoint matched" (print ":f\n:x\n" unless we
 * were stepping).  **a5 can never be NULL there.**  Every path into
 * 0x0020FC leaves it at the address one past the table:
 *
 *      the 0x002004 loop exits with a5 = 0x9EF0 + 16*24 = 0xA070
 *      the 0x002070 loop exits the same way when nothing matches
 *      the 0x0020D4 loop likewise
 *
 * and nothing ever assigns 0 to it -- the source's `b = 0' initialiser
 * is simply not in the object, presumably because cc2 gave `b' and the
 * loop cursor the same register.  So when the child takes a TRAP #12
 * that is not one of DB's breakpoints, DB reads the four bytes at BSS
 * 0xA070 as a struct bp.  Those bytes are the unused gap between bptab
 * and objfp and are never written (grep: 0xA070 is only ever READ, at
 * 0x004882 and 0x0048D4), so b_flags reads 0, all three tests fail, and
 * DB silently re-plants and resumes instead of reporting the fault.
 * Harmless in practice, unreachable by design, and a clean example of
 * the "check for branches INTO a region" rule: 0x0020FC has four
 * predecessors and none of them can satisfy its test.
 */


/* ======================================================================
 * 23.  BREAKPOINTS
 *
 * The mechanism end to end, since this is what the range is for:
 *
 *   SET.    `b' -> bpcmd() -> setbp(kind, addr, frameval, cmdstring).
 *           setbp only RECORDS: it probes that the address is readable
 *           in instruction space, finds or allocates a slot, ORs in the
 *           kind bit and stashes the command string.  Nothing is written
 *           to the child.
 *   PLANT.  mainloop() writes the two bytes at DATA 0x8866 (4E 4C =
 *           TRAP #12) over every live breakpoint immediately before it
 *           resumes, having first saved the displaced word into b_save,
 *           and puts every original word back the moment the child
 *           stops.  So a breakpoint exists in the child's memory ONLY
 *           while the child is running -- `?i' at a breakpoint address
 *           shows the real instruction, never the trap.
 *   HIT.    The TRAP #12 vector is one of the twenty hooked at
 *           0x004F24; the stub records vector 44 and switches back to
 *           DB.  mainloop() sees flt == 0x2C, backs the pc up by two,
 *           finds the slot, and runs its command string.
 *   DELETE. `d' -> delbp() maps the sub-letter to a kind bit and
 *           findbp() clears just that bit.  A slot returns to the free
 *           pool only when every bit is gone.  `da' -> delallbp().
 *
 * THE THREE KINDS, and who can create each:
 *
 *   1  plain, set by `b',  runs b_cmd1
 *   2  break on return, set by `br', qualified by b_framer, ONE-SHOT,
 *      runs b_cmd2.  bpcmd() gets the address and the frame from
 *      getframe() (0x00089E), i.e. it plants it on the caller.
 *   4  step-out, deleted with `ds' but **not settable by hand** -- the
 *      only creator is stepout() (0x000A7E), which mainloop() calls when
 *      a `s' in mode 3 needs to run a subroutine to completion.
 *
 * THE OFF-BY-ONE, now measured on both sides.  mainloop's three loops
 * and biasall() iterate 16 slots; delallbp(), setbp()'s two search loops
 * and findbp() are written `d7 = 16; while (--d7)' and iterate 15.  So
 * slot 15 can be planted and relocated but never allocated, cleared or
 * matched.  It is permanently free, and it is what the pointer in 22.7
 * would have pointed just past.
 * ==================================================================== */

/* Copy a string into a 128-byte buffer, allocating one if needed.
 * [V] 0x003672.  The old buffer is REUSED, so a breakpoint's command
 * string keeps its address; delallbp() drops the pointers without
 * freeing them, which leaks 128 bytes per `da' per breakpoint. */
char *
savestr(buf, s)
    char *buf, *s;
{
    char *p;

    if (buf == 0)
        buf = dbmalloc(0x80);                           /* 0x00368A */
    p = buf;
    while (*s && p < buf + 0x7F)                        /* 0x003696 */
        *p++ = *s++;
    *p = 0;
    return buf;
}

/* `da' -- forget every breakpoint.  Slots 0..14 only.      [V] 0x0036BE */
void
delallbp()
{
    struct bp *b;
    int i;

    for (i = NBP, b = bptab; --i; b++) {
        b->b_flags = 0;
        b->b_cmd1  = 0;
        b->b_cmd2  = 0;
    }
}

/* The `b' command's two forms.                             [V] 0x0036EC */
int
bpcmd(letter, addr, cmd)
    int letter;
    long addr;
    char *cmd;
{
    long retaddr, framer;

    if (letter == 'b')                                  /* 0x0036F4 */
        return setbp(1, addr, 0L, cmd);
    getframe(&retaddr, &framer);                        /* 0x00089E */
    return setbp(2, retaddr, framer, cmd);
}

/* Record one breakpoint.                                   [V] 0x003742 */
int
setbp(kind, addr, frameval, cmd)
    int kind;
    long addr, frameval;
    char *cmd;
{
    struct bp *b;
    int i;
    unsigned short probe;

    taddr = addr;
    if (!readtarget(1, &probe, 2))      /* is it even readable?  0x003760 */
        return 0;

    for (i = NBP, b = bptab; --i; b++)                  /* 0x00377A */
        if (b->b_flags && b->b_addr == addr)
            goto found;
    for (i = NBP, b = bptab; --i; b++)                  /* 0x003796 */
        if (b->b_flags == 0)
            goto found;
    return 0;                           /* the table is full            */

found:
    if (kind != 1 && (b->b_flags & kind))               /* 0x0037A4 */
        return 0;                       /* that kind is already set     */
    b->b_flags |= kind;
    b->b_addr   = addr;
    switch (kind) {                     /* DATA 0x8598, index kind-1    */
    case 1:                                             /* 0x0037DA */
        b->b_cmd1 = savestr(b->b_cmd1, cmd);
        break;
    case 2:                                             /* 0x0037F0 */
        b->b_framer = frameval;
        b->b_cmd2   = savestr(b->b_cmd2, cmd);
        break;
    case 3:                                             /* 0x003812 */
        break;                          /* nothing; kind 3 is unused    */
    case 4:                                             /* 0x00380C */
        b->b_frames = frameval;
        break;
    }
    return 1;
}

/* `d' -- sub-letter to kind bit.                           [V] 0x00381E */
int
delbp(letter, addr)
    int letter;
    long addr;
{
    int kind;

    switch (letter) {                   /* DATA 0x85A8, dbeq at 0x00383A */
    case 'b': kind = 1; break;                          /* 0x003844 */
    case 'r': kind = 2; break;                          /* 0x003848 */
    case 's': kind = 4; break;                          /* 0x00384C */
    }
    /* THE DEFAULT ARM (sentinel -> 0x00384E) FALLS STRAIGHT INTO THE
     * CALL WITH d7 UNINITIALISED.  Unreachable: the `d' handler only
     * ever passes 'b', 'r' or 's' ('a' is filtered out first).  The
     * 2-byte fragment at 0x003842 (bra 0x00384E) is unreferenced dead
     * code -- the sentinel points past it.                        [V] */
    return findbp(kind, addr);
}

/* Clear one kind bit at one address.  The name is section 8's; the
 * function does not find anything for a caller, it deletes.  [V] 0x3866 */
int
findbp(kindmask, addr)
    int kindmask;
    long addr;
{
    struct bp *b;
    int i;

    for (i = NBP, b = bptab; --i; b++)                  /* 0x00387A */
        if ((b->b_flags & kindmask) && b->b_addr == addr) {
            b->b_flags &= ~kindmask;
            return 1;
        }
    return 0;
}

/* `p' -- list the breakpoints.                             [V] 0x0038AA */
void
listbp()
{
    struct bp *b;
    int i;

    for (i = NBP, b = bptab; --i; b++) {
        if (intrcheck()) return;                        /* 0x0038C0 */
        if (b->b_flags & 1) showbp(' ', b->b_addr, b->b_cmd1);
        if (intrcheck()) return;                        /* 0x0038E8 */
        if (b->b_flags & 2) showbp('r', b->b_addr, b->b_cmd2);
        if (intrcheck()) return;                        /* 0x003910 */
        if (b->b_flags & 4) showbp('s', b->b_addr, "");
    }
}

/* One line of that listing.                                [V] 0x00394C */
void
showbp(letter, addr, cmd)
    int letter;
    long addr;
    char *cmd;
{
    int c;

    dbprintf("%08lx", addr);                            /* DATA 0x96F0 */
    dbprintf("%c (", letter);                           /* DATA 0x96F6 */
    printaddr(1, addr, 0x7FFF);         /* symbol+offset  0x004266     */
    dbprintf(") ");                                     /* DATA 0x96FB */
    while ((c = *cmd++) != 0) {
        if      (c == '\n') dbprintf("\\n");            /* DATA 0x96FE */
        else if (c == '\\') dbprintf("\\\\");           /* DATA 0x9701 */
        else                putc(c, stdout);
    }
    putc('\n', stdout);
}


/* ======================================================================
 * 24.  OUTPUT FORMATTING -- the bodies section 7 left paraphrased
 * ==================================================================== */

/*
 * Interpret one format string, `repeat' times over.         [V] 0x002AAC
 *
 * The output line is built in linebuf and is 64 columns wide (a3 =
 * linebuf + 0x40 at 0x002ADE); an item that would cross the margin is
 * moved down to the next line rather than truncated (0x002C78-0x002C9A),
 * which is why a `20x' dump lines up.  An `i' item always ends its line.
 *
 * The digit-and-letter loop is worth noting: after collecting a repeat
 * count the pointer is backed up one (0x002B60) and control returns to
 * the character fetch, so `4x' is read as "4" then "x" with no special
 * case.
 */
int
doformat(space, fmt, repeat)
    int space;
    char *fmt;
    int repeat;
{
    int   n;                    /* d6  per-item repeat count            */
    int   radix;                /* d4 */
    int   letter;               /* d5 */
    int   c;                    /* d7 */
    long  lineaddr;             /* d3  address the current line labels  */
    long  itemaddr;             /* -8(a6) */
    long  groupaddr;            /* -0xC(a6)  where `^' goes back to     */
    char *out, *limit, *p, *q;

    n     = 1;
    radix = 0;
    taddr = lineaddr = itemaddr = groupaddr = dot;      /* 0x002AB8 */
    out   = linebuf;
    limit = linebuf + 0x40;

    while (repeat-- != 0) {                             /* 0x002AE2 */
        p = fmt;
        for (;;) {                                      /* 0x002AF6 */
            c = *p++;
            if (!(c & 0xFF80) && isdigit(c)) {          /* 0x002B0C */
                n = 0;
                do { n = n * 10 + c - '0'; c = *p++; }
                while (!(c & 0xFF80) && isdigit(c));
                p--;
                continue;
            }
            switch (c) {        /* fmtmodtab, DATA 0x843C, dbeq 0x2B78 */
            case '^': taddr = groupaddr;           continue;  /* 0x2B84 */
            case '+': taddr += n; n = 1;           continue;  /* 0x2B90 */
            case '-': taddr -= n; n = 1;           continue;  /* 0x2BA0 */
            case 'n':                                         /* 0x2BAC */
                *out = 0; flushline(lineaddr);
                out = linebuf; lineaddr = taddr;   continue;
            case 'd': case 'o': case 'u': case 'x':           /* 0x2BC8 */
                radix = c;                         continue;
            case 'a': namewidth = 0x7FFF;          continue;  /* 0x2BCE */
            case 'A': namewidth = 0xFF;            continue;  /* 0x2BDA */
            default:  break;                                  /* 0x2BE6 */
            }
            letter = c;
            if (letter == 0 && radix == 0)
                goto endstring;
            if (letter == 0) letter = 'w';
            if (radix  == 0) radix  = 'x';
            groupaddr = taddr;                                /* 0x2BFE */
            for (;;) {                                        /* 0x2C06 */
                if (n-- == 0) {
                    n = 1; radix = 0;
                    if (c != 0) break;          /* back to the fmt scan */
                    goto endstring;
                }
                if (intrcheck())                              /* 0x2C10 */
                    return 1;
                *out++ = ' ';
                itemaddr = taddr;
                q = showitem(out, space, letter, radix, readtarget);
                if (q == 0) {                                 /* 0x2C48 */
                    *--out = 0;
                    if (out != linebuf) flushline(lineaddr);
                    error("Addressing error");
                    return 0;
                }
                if (q <= limit)
                    out = q;
                else {                  /* wrap the item to a new line  */
                    *--out = 0;                               /* 0x2C78 */
                    flushline(lineaddr);
                    *q = 0; *out = ' ';
                    q = out; out = linebuf;
                    while (*q) *out++ = *q++;
                    lineaddr = itemaddr;
                }
                if (c == 'i') {         /* one instruction per line     */
                    *out++ = 0;                               /* 0x2CA6 */
                    flushline(lineaddr);
                    out = linebuf; lineaddr = taddr;
                }
            }
        }
    endstring:                                                /* 0x2CCC */
        nextdot = taddr;
    }
    if (out != linebuf) {                                     /* 0x2CDA */
        *out = 0;
        flushline(lineaddr);
    }
    return 1;
}

/*
 * Emit one output line, labelled with its address.          [V] 0x002CFA
 * This is where dot (0xA288) is set, and where the -f flag shows: with
 * -f the label is a plain number, without it a symbol+offset limited by
 * `namewidth' (the `a' / `A' format modifiers).
 */
void
flushline(addr)
    long addr;
{
    char label[0x40];

    dot = addr;
    if (fflag)
        putlong(label, addr);                           /* 0x004AB4 */
    else
        symaddr(label, -1, addr, namewidth);            /* 0x0045D2 */
    dbprintf("%-14s %s\n", label, linebuf);             /* DATA 0x9631 */
}

/*
 * Format one item.                                          [V] 0x002D62
 *
 * Returns the end of what it wrote, or NULL when the fetch failed.
 * Every arm records the width it consumed in `itemsize' (0xA270), which
 * is what the assignment path later uses to decide how wide a store to
 * make -- so `4x' followed by `=0' writes words, not longs.
 *
 * NOTES ON INDIVIDUAL ARMS, all [V]:
 *  - 'f' fetches FOUR bytes and hands sprintf the value FOLLOWED BY A
 *    ZERO LONG (0x002EA0-0x002EA4).  That is the vendor's own float ->
 *    double widening: append 32 zero bits.  Independent confirmation of
 *    FLOAT-ABI.md's "widening a float is free", from a completely
 *    different part of the toolchain.
 *  - 'v' fetches THREE bytes and calls l3tol() (libc 0x005E2E), the v7
 *    3-byte-to-long converter -- which is why numfmt[] has a `v' row at
 *    all.  The matching store path uses ltol3() (0x005E68).
 *  - 'Y' fetches four bytes and copies exactly 24 characters of
 *    ctime()'s output (0x003132), i.e. the string without its "\n\0".
 *    It then falls into 'i's tail and records itemsize = 2, which is
 *    wrong for a four-byte value.  Recorded, not repaired.
 *  - 'h' and 'w' are the same: 'h' routes the word through a temporary
 *    when the radix is 'd' (0x002F28) and the temporary is also a word,
 *    so the sign handling is a no-op.  numfmt() folds 'h' to 'w' too.
 *  - 's' escapes each character, 'S' does not (0x003004).  Both stop at
 *    a NUL or after 64 characters.
 *  - the default arm returns NULL, so an unknown format letter is
 *    reported as "Addressing error".
 */
char *
showitem(buf, space, letter, radix, fetch)
    char *buf;
    int   space, letter, radix;
    int (*fetch)();
{
    char  b1;  unsigned short w;  long l;  char b3[3];
    char  d[8];
    char *p;

    switch (letter) {           /* fmtlettab, DATA 0x847E, dbeq 0x2D82 */

    case 'b':                                           /* 0x002D98 */
        if (!(*fetch)(space, &b1, 1)) return 0;
        itemsize = 1;
        w = (radix == 'd') ? (short)b1 : (unsigned char)b1;
        sprintf(buf, numfmt(letter, radix), w);
        break;

    case 'c':                                           /* 0x002DFE */
        if (!(*fetch)(space, &b1, 1)) return 0;
        itemsize = 1;
        return escape(buf, (unsigned char)b1);

    case 'C':                                           /* 0x002E38 */
        if (!(*fetch)(space, &b1, 1)) return 0;
        itemsize = 1;
        *buf++ = (b1 >= 0x20 && b1 < 0x7F) ? b1 : '.';
        return buf;

    case 'f':                                           /* 0x002E7A */
        if (!(*fetch)(space, d, 4)) return 0;
        itemsize = 4;
        sprintf(buf, numfmt(letter, radix), *(long *)d, 0L);
        break;

    case 'F':                                           /* 0x002EC8 */
        if (!(*fetch)(space, d, 8)) return 0;
        itemsize = 8;
        sprintf(buf, numfmt(letter, radix), *(long *)d, *(long *)(d + 4));
        break;

    case 'h':                                           /* 0x002EF4 */
        if (!(*fetch)(space, &w, 2)) return 0;
        itemsize = 2;
        sprintf(buf, numfmt(letter, radix), w);
        break;

    case 'i':                                           /* 0x002F38 */
        buf = disasm(buf, space);                       /* 0x000B8A */
        itemsize = 2;
        return buf;

    case 'l':                                           /* 0x002F54 */
        if (!(*fetch)(space, &l, 4)) return 0;
        itemsize = 4;
        sprintf(buf, numfmt(letter, radix), l);
        break;

    case 'p':                                           /* 0x002F9C */
        if (!(*fetch)(space, &l, 4)) return 0;
        itemsize = 4;
        return symaddr(buf, -1, l, 0x7FFF);

    case 's': case 'S':                                 /* 0x002FDA */
        p = buf + 0x40;
        do {
            b1 = 0;
            if (!(*fetch)(space, &b1, 1)) return 0;
            if (b1 == 0) { itemsize = 2; return buf; }
            if (letter == 's') buf = escape(buf, (unsigned char)b1);
            else               *buf++ = b1;
        } while (buf <= p);
        return 0;                       /* unterminated: 64 chars, stop */

    case 'v':                                           /* 0x00302C */
        if (!(*fetch)(space, b3, 3)) return 0;
        itemsize = 3;
        l3tol(&l, b3, 1);                               /* libc 0x5E2E */
        sprintf(buf, numfmt(letter, radix), l);
        break;

    case 'w':                                           /* 0x003066 */
        if (!(*fetch)(space, &w, 2)) return 0;
        itemsize = 2;
        sprintf(buf, numfmt(letter, radix), w);
        break;

    case 'Y':                                           /* 0x00308A */
        buf = fetchitem(buf, curspace, fetch);          /* 0x003132 */
        itemsize = 2;                   /* see the note above          */
        return buf;

    default:                                            /* 0x0030A4 */
        return 0;
    }
    while (*buf) buf++;                                 /* 0x002D8A */
    return buf;
}

/* One character with a C escape.                           [V] 0x0030B0 */
char *
escape(buf, c)
    char *buf;
    int   c;
{
    *buf++ = '\\';                                      /* 0x0030C0 */
    switch (c) {                /* esctab, DATA 0x84D8, dbeq at 0x30D6 */
    case 0x00: *buf++ = '0';  break;                    /* 0x0030E0 */
    case 0x08: *buf++ = 'b';  break;                    /* 0x0030E6 */
    case 0x0A: *buf++ = 'n';  break;                    /* 0x0030EA */
    case 0x0C: *buf++ = 'f';  break;                    /* 0x0030EE */
    case 0x0D: *buf++ = 'r';  break;                    /* 0x0030F2 */
    case '\\': *buf++ = '\\'; break;                    /* 0x0030F6 */
    default:                                            /* 0x0030FA */
        if (c < 0x20 || c >= 0x7F) {
            sprintf(buf, "%03o", c);                    /* DATA 0x963B */
            while (*buf) buf++;
        } else
            buf[-1] = c;        /* overwrite the backslash             */
        break;
    }
    return buf;
}

/* Four bytes of target, rendered as a date.                [V] 0x003132 */
char *
fetchitem(buf, space, fetch)
    char *buf;
    int   space;
    int (*fetch)();
{
    long  t;
    char *p;
    int   i;

    if (!(*fetch)(space, &t, 4))
        return 0;
    p = ctime(&t);                                      /* libc 0x580A */
    for (i = 24; i--; )
        *buf++ = *p++;                  /* no NUL, no "\n"             */
    return buf;
}

/*
 * Store into the target.                                    [V] 0x002924
 *
 * The right-hand side of `<addr> = <exprlist>' -- up to ten values, each
 * written at `itemsize' bytes wide with the address advancing by that
 * much.  itemsize is whatever the LAST DISPLAY left behind (24), which
 * is DB's whole type system: you say `?x' to look at words and then
 * `=1,2,3' to write words.
 */
int
assign(space, addr)
    int  space;
    long addr;
{
    struct val v[10];
    long value;
    char b1; short w2; char b3[3];
    char *src;
    int i;

    if (!exprlist(v))                                   /* 0x002930 */
        return 0;
    if (getcmdchar() != '\n')                           /* 0x002942 */
        return 0;
    for (i = 0; i < 10; i++) {                          /* 0x002952 */
        if (vabsent(&v[i])) {           /* an omitted item just skips   */
            addr += itemsize;                           /* 0x00297E */
            continue;
        }
        value = vlong(&v[i], 0L);                       /* 0x0029A4 */
        switch (itemsize) {             /* DATA 0x842C, index size-1    */
        case 1: b1 = value;  src = &b1;         break;  /* 0x002A06 */
        case 2: w2 = value;  src = (char *)&w2; break;  /* 0x002A14 */
        case 3: ltol3(b3, &value, 1);                   /* 0x002A22 */
                src = b3;                       break;  /* libc 0x5E68 */
        case 4: src = (char *)&value;           break;  /* 0x002A3E */
        default:                                        /* 0x002A44 */
            error("Bad change type");
            return 1;
        }
        taddr = addr;                                   /* 0x0029CE */
        if (!writetarget(space, src, itemsize)) {
            error("Cannot change value");
            return 1;
        }
        addr += itemsize;
    }
    if (space == 2)                     /* wrote a register: re-sync    */
        syncregs();                                     /* 0x0029FE */
    return 1;
}

/* `!command' -- hand the line to the shell.                [V] 0x002A5E */
void
shellescape()
{
    char *p = linebuf;
    int   c;

    while ((c = getcmdchar()) != '\n')
        *p++ = c;
    *p = 0;
    system(linebuf);                                    /* libc 0x613A */
    intrcheck();
    printf("!\n");                                      /* DATA 0x961D */
}


/* ======================================================================
 * 25.  THE ADDRESS MAP -- the three allocators
 * ==================================================================== */

struct map *
mapadd(next, base, len, off, get, put, flags)            /* [V] 0x001D86 */
    struct map *next;
    long base, len, off;
    int (*get)(), (*put)();
    int flags;
{
    struct map *m;

    m = (struct map *)dbmalloc(0x1A);   /* 26 bytes; no NULL test here  */
    m->m_next  = next;
    m->m_base  = base;
    m->m_hi    = base + len;            /* NOT the length; see 20.4     */
    m->m_off   = off;
    m->m_get   = get;
    m->m_put   = put;
    m->m_flags = flags;
    return m;
}

/* Free a list from `m' up to but not including `stop'.     [V] 0x001DD6 */
struct map *
mapfree(m, stop)
    struct map *m, *stop;
{
    struct map *next;

    while (m != stop) {
        next = m->m_next;
        free((char *)m);
        m = next;
    }
    return m;
}

/*
 * Throw all three space lists away.                         [V] 0x001E06
 *
 * The first test is not tidiness, it is an anti-double-free.  mapinit()
 * (0x0001D0) assigns ONE list to both maps[0] and maps[1] when the
 * object is a file, so freeing both would free every node twice.
 */
void
mapreset()
{
    int i = 0;

    if (maps[0] == maps[1])                             /* 0x001E10 */
        maps[i++] = 0;                  /* drop the alias, free once    */
    for (; i < 3; i++)
        maps[i] = mapfree(maps[i], (struct map *)0);
}


/* ======================================================================
 * 26.  THE `n' AND `o' ODDITIES -- both settled
 * ==================================================================== */

/*
 * 26.1  `n' DOES NOT SET THE INPUT BASE.  The mislabelling is real.  [V]
 *
 * DATA 0x93B2 is written at exactly three instructions -- 0x00362C,
 * 0x003636, 0x00363A, the three arms of basetab -- and READ at exactly
 * one: 0x004AC0, the first instruction of putlong(), which chooses
 * between "0%lo", "%ld" and "0x%lx" (and forces 10 for a negative
 * value).  putlong()'s callers are flushline() in -f mode (0x002D1A),
 * printlong() (0x004A6C, the `<expr> =' echo) and 0x004A96.  All three
 * are OUTPUT.
 *
 * The lexer never reads it.  number() (0x003F1E) hard-codes `0x' for hex
 * and a leading `0' for octal.  So the two diagnostics, "No input base
 * specified" (0x96B2) and "Bad input base" (0x96CA), describe a feature
 * that is not there.  The most economical reading is that the command
 * predates the current number(): the messages were left behind when
 * reading was changed to C-style prefixes.  That is a reading, not a
 * finding -- what is [V] is that 0x93B2 is output-only.
 *
 * A second detail: only 8, 10 and 16 work.  basetab has nine slots
 * (index base-8) and the six unused ones all point at "Bad input base".
 *
 * 26.2  `o' IS A BYTE-ORDER SWITCH, and a strict one.               [V]
 *
 * DATA 0x93B0 is written only at 0x0034BC and read only at 0x004324,
 * as `cmpi.w #$1' -- so it is not a flag test, it is an equality test:
 * `1o' enables the swap, `2o' or `0o' disables it.  0x004318 is called
 * first thing by BOTH readtarget and writetarget and exchanges adjacent
 * bytes across the whole buffer when the count is even.
 *
 * So `o' means "the image I am looking at is in the other byte order"
 * -- exactly the problem CANON.H's _canw/_canl exist to solve elsewhere
 * in this toolchain.  It has nothing to do with radix, and the mnemonic
 * collision with adb's octal `o' is presumably why db-tables.md's first
 * pass suspected one.
 */


/* ======================================================================
 * 27.  WHAT THIS PASS DID NOT ESTABLISH
 *
 *  - docmdline() (0x0026A6, 638 bytes) is [S]: every branch target and
 *    every table were read, and the C in 22.3 reproduces the control
 *    flow, but it is written as prose-C rather than transcribed
 *    instruction by instruction.
 *  - The `e' command's exec path leaves this range at 0x005072
 *    (startchild) and is section 8's territory.
 *  - showitem()'s 'F' arm is [V] for its shape but the eight bytes it
 *    fetches are handed to sprintf as two longs; whether the resulting
 *    "%g" is correct for the PDP-11 D_floating layout was not checked
 *    against FLOAT-ABI.md's word order.
 *  - `itemsize' after a 'Y' item is 2 and the value is 4 bytes wide; the
 *    consequence for a following `=' was not traced through.
 *  - 0x0039F0 (mapprint) is the first row of the next range and was left
 *    alone; the `m' command's output format is "%-14s %s" (DATA 0x9631),
 *    the same one flushline() uses.
 * ==================================================================== */


/* ######################################################################
 *
 *  PART L  --  TEXT 0x000110 .. 0x001D84, transcribed in address order
 *
 *  Second pass over DB.PRG.  Sections here are LETTERED (L.0, L.1, ...)
 *  so they cannot collide with the numbered sections above or with the
 *  two concurrent passes over 0x001D86-0x0039F0 and 0x0039F0-0x005638.
 *
 *  WHAT IS IN RANGE.  funcmap.txt lists 35 call targets between 0x000110
 *  and 0x001D84.  Two more functions are invisible to it; both were
 *  found by scanning for a `link a6' at an address funcmap does not name
 *  whose predecessor is an `rts':
 *
 *      0x000240   20 bytes   a one-argument forwarding wrapper onto
 *                            0x0001EA.  NOT referenced from anywhere in
 *                            TEXT and not present as a longword in DATA
 *                            -- genuinely uncalled code.  It is the
 *                            `getc.o' false positive that
 *                            header-reconciliation.md section 6 warns
 *                            about: DB's own code, not libc.
 *      0x0019A0   14 bytes   the SIGINT handler.  Reached only as the
 *                            second argument of signal() in main(), so
 *                            it is invisible to a bsr/jsr scan.
 *
 *  Each is absorbed into its predecessor's funcmap size, exactly the
 *  failure mode BRIEF.md describes: funcmap gives 0x0001EA a size of 106
 *  when it really ends at 0x000240 and is 86, and gives 0x00198A a size
 *  of 36 when usage() is 22 bytes long.
 *
 *  37 functions in range; 37 transcribed.  Eight of them (mapinit,
 *  disasm, main, quit, initfmts, setup, symhash, loadsyms) already had
 *  bodies or verified descriptions above; those are cross-checked here
 *  and the differences recorded, not silently rewritten.
 *
 * ####################################################################*/

/* ----------------------------------------------------------------------
 * L.0  Names and globals used below
 * -------------------------------------------------------------------- */

/*
 * 0x0045D2, 0x004266, 0x004932 and 0x004EF8 are declared further up as
 * symaddr(), printaddr(), dbmalloc() and faultcode() by the passes that
 * own them; those are the names used below.  NOTE that 0x0045D2 is NOT
 * the same function as putaddr() (0x003AFA) -- an earlier draft of this
 * section called it putaddr and that was wrong.               [V]
 * The calls made from this range are
 *      symaddr(buf, 0xFF, val, 0x7FFF)   an address, symbol+offset
 *      symaddr(buf, 0xFF, val, 0)        an immediate, exact match only
 * i.e. space 0xFF ("any") and maxoff 0x7FFF or 0.
 */
extern int   memget();      /* 0x000AF6, defined in L.5                     */
extern int   memput();      /* 0x000B40, defined in L.5                     */
extern int   getregs();     /* 0x000264, defined in L.1                     */
extern int   getfault();    /* 0x001C50, defined in L.9                     */
extern FILE *openfile();    /* 0x001CFE, defined in L.9                     */
extern long  Super();       /* GEMDOS 0x20 through the thunk at 0x007FC4    */
extern char *strchr(), *strcpy();
extern unsigned char regmap[16];                        /* DATA 0x008746 */
extern char *ccname[16];                                /* DATA 0x0088A8 */
extern char *numfmttab[16];                             /* DATA 0x008868 */

/*
 * Globals in this range that section 2 above names only by address, or
 * does not name at all.  The two #defines are aliases so that no second
 * C object is created for one machine address.
 */
#define stepping    sflag       /* 0xA266  1 = single-step requested   [V] */
/*
 * (`intrflag' for 0xA26C was already introduced above by the pass over
 * 0x001D86-0x0039F0, which reached the same conclusion from its callers;
 * this pass reached it from the SIGINT handler at 0x0019A0.)
 */

FILE           *corefp;         /* 0x00A070  READ at 0x004882 and 0x0048D4
                                 * and WRITTEN NOWHERE IN TEXT: permanently
                                 * NULL.  See L.9.                    [V] */
long            deadmapslot;    /* 0x00A082  cleared by mapinit() at
                                 * 0x00016E and never read anywhere   [V] */
short           deadsinword;    /* 0x009E90  set to 0xFF by sinclear() at
                                 * 0x000938 and never read anywhere   [V] */

/*
 * struct map, one field refined.  m_flags (+0x18) is not a flag word: it
 * is the FIRST ARGUMENT handed to m_get / m_put.  0x004370 does
 *
 *      (*(writing ? m->m_put : m->m_get))(m->m_flags,
 *                                         dot - m->m_base + m->m_off,
 *                                         buf, n);
 *
 * and mapget() (0x004874) uses it as a stream selector: 0 means objfp
 * (0xA074), anything else means corefp (0xA070).  The direct-memory pair
 * 0x000AF6 / 0x000B40 ignores the argument entirely.               [V]
 */


/* ----------------------------------------------------------------------
 * L.1  THE ADDRESS MAP AND THE ATTACH MODES
 *
 * DB keeps three independent segment lists, one per address space:
 *      maps[0] 0xA086  data      maps[1] 0xA08A  instruction
 *      maps[2] 0xA08E  user area
 * and every attach path is a different way of filling them.
 * -------------------------------------------------------------------- */

/*
 * Build the map from an object header.                      [V] 0x000110
 * Confirms the description in section 10 and adds mapadd()'s exact
 * argument list plus the header size (a `dbra' from 48 that copies on 48
 * of its 49 iterations -- 48 bytes, sizeof(struct ldheader)).
 */
void
mapinit(h)
    struct ldheader *h;
{
    register long   hdr;        /* d7 */
    register long   base;       /* d6 -- see the note below            */
    register long   textdata;   /* d5 */
    register long   bsslen;     /* d4 */
    register long   rellen;     /* d3 */
    register char  *p;          /* a5 */
    int i;

    p = (char *)h;
    if (h == 0)
        p = (char *)&objhdr;                    /* 0x00013A */
    else
        for (i = 48; --i >= 0; )                /* 0x00012E, byte copy */
            ((char *)&objhdr)[i] = p[i];
    h = (struct ldheader *)p;                   /* reads use the CALLER's
                                                 * copy, not objhdr     */
    base     = 0;
    hdr      = (short)h->h_hdrsize;
    if (h->h_flag & HF_PRG)
        hdr  = 28;                              /* the GEMDOS header   */
    textdata = h->h_size[0] + h->h_size[1];
    bsslen   = h->h_size[2];
    rellen   = h->h_size[3] + h->h_size[4];

    deadmapslot = 0;                            /* 0x00016E, dead      */

    maps[0] = mapadd((struct map *)0, base, textdata, hdr,
                     mapget, mapput, 0);
    maps[0] = mapadd(maps[0], bsslen + (textdata + base), rellen,
                     textdata + hdr, mapget, mapput, 0);
    maps[1] = maps[0];
    getregs();                                  /* 0x000264 */
}
/*
 * NOTE on `base' [V]: d6 is cleared at 0x000140 and never assigned
 * again, so region 1 always starts at 0 and region 2 always at
 * bsslen + textdata.  It is a real variable -- it is added in twice, at
 * 0x000186 and 0x0001B2 -- that the built configuration never gives a
 * value: a load-bias hook compiled in but unused.  maps[2] is not set by
 * this path, so `u' space stays empty in object-file mode.
 */

/*
 * Attach to raw memory.                                     [V] 0x0001EA
 * Called from setup()'s -k arm (0x001878) and from the uncalled wrapper
 * at 0x000240.  All three spaces get one segment covering 0..0x7FFFFFFF
 * through the direct-memory reader and writer.
 *
 * The argument is passed but never read, and the function links a
 * 26-byte frame and saves d7 without using either.  A `register' scalar
 * and 22 bytes of locals that the emitted code never touches is the
 * signature of a body mostly #ifdef'ed out -- GUIDE.md section 0's
 * "ceiling", visible here as a hole in the frame.                  [V]
 */
void
initmaps(ignored)
    long ignored;
{
    maps[2] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L,
                     memget, memput, 1);
    maps[0] = maps[1] = maps[2];
    getregs();
}

/* The uncalled wrapper.  20 bytes, no callers in TEXT.     [V] 0x000240 */
void
initmaps_unused(x)
    long x;
{
    initmaps(x);
}

/* running = 1.  Four callers.                              [V] 0x000254 */
void
setrunning()
{
    running = 1;                                        /* 0xA276 */
}

/*
 * Load the child's registers out of a COHERENT-style u-area. [V] 0x000264
 *
 * "What is not reconstructed" above called this vestigial and it is: the
 * reader it uses is the absolute-memory one, so with a live child it
 * reads physical 0x380 (unused 68000 vector slots), and every value it
 * writes is later overwritten by 0x0052F0 / 0x005308.  It is transcribed
 * anyway because the u-area offsets it decodes are what pin down
 * struct ctx -- see the correction at the head of this file.
 */
int
getregs()
{
    char u[0x6C];               /* -0x6C(a6) */
    int i;

    memget(2, (char *)0x380L, u, 0x6C);                 /* 0x000AF6 */

    for (i = 0; i < 8; i++)                             /* 0x000284.. */
        childctx.c_regs[CR_D(i)] = *(long *)(u + 0x04 + 4 * i);
    childctx.c_regs[CR_A0] = *(long *)(u + 0x24);
    for (i = 1; i <= 6; i++)
        childctx.c_regs[CR_A(i)] = *(long *)(u + 0x24 + 4 * i);
    childctx.c_regs[CR_A7] = *(long *)(u + 0x48);       /* usp */

    *(char *)&childctx.c_flt = u[0x44];                 /* top byte only */
    childctx.c_ssp           = *(long *)(u + 0x40);

    if (u[0x44] == 2 || u[0x44] == 3) {
        /* the 68000 group-0 frame, 14 bytes from u+0x4C:
         *      SSW(+0)  access address(+2 .l)  IR(+6)  SR(+8)  PC(+10) */
        childctx.c_sr = *(short *)(u + 0x54);
        childctx.c_pc = *(long  *)(u + 0x56);
        childctx.c_aa = *(long  *)(u + 0x4E);
        childctx.c_fc = *(short *)(u + 0x4C);
        childctx.c_ir = *(short *)(u + 0x52);
    } else {
        /* the ordinary 6-byte frame:  SR  PC.l */
        childctx.c_pc = *(long  *)(u + 0x4E);
        childctx.c_sr = *(short *)(u + 0x4C);
    }
    running = 1;
    return 0;
}


/* ----------------------------------------------------------------------
 * L.2  REGISTER NAMES AND THE REGISTER DISPLAY
 * -------------------------------------------------------------------- */

/*
 * Resolve a register name into a fake symbol.               [V] 0x000376
 *
 * The argument is a struct sym whose s_name the caller has filled; this
 * fills in s_type and s_value.  s_value is the ADDRESS of the saved
 * register inside childctx and s_type is 11, which symvalue()'s 12-entry
 * table at DATA 0x8626 maps to a data-space value.
 *
 * Accepted: pc, sp, sr, d0-d7, a0-a7 and nothing else, each with an
 * exact 2- or 3-character match (the trailing NUL is tested).  `sp' and
 * `a7' both work and give the same address, 0x9EB4.
 *
 * QUIRK [V]: "sr" yields 0x9EAE, the address of a 16-bit field, and the
 * caller carries no width, so `sr' names a long overlapping c_sr and the
 * high half of c_regs[CR_A0].
 */
int
lookup_reg(s)
    struct sym *s;
{
    register int    c;          /* d7 */
    register int    n;          /* d6 */
    register char  *p;          /* a5 */

    if (!running)                                       /* 0xA276 */
        return 0;
    p = s->s_name;
    c = *p++;

    if (c == 'p' && p[0] == 'c' && p[1] == 0) {
        s->s_value = (long)&childctx.c_pc;              /* 0x9EAA */
        s->s_type  = 11;
        return 1;
    }
    if (c == 's' && p[0] == 'p' && p[1] == 0) {
        s->s_value = (long)&childctx.c_regs[CR_A7];     /* 0x9EB4 */
        s->s_type  = 11;
        return 1;
    }
    if (c == 's' && p[0] == 'r' && p[1] == 0) {
        s->s_value = (long)&childctx.c_sr;              /* 0x9EAE */
        s->s_type  = 11;
        return 1;
    }
    if (c == 'd' || c == 'a') {
        n = *p++ - '0';
        if (n < 0 || n > 7)
            return 0;
        if (*p != 0)
            return 0;
        n = regmap[(c == 'a') ? n + 8 : n];
        s->s_value = (long)&childctx.c_regs[0] + (n << 2);
        s->s_type  = 11;
        return 1;
    }
    return 0;
}

/* Three one-line accessors on the child's context. */

long
getpc()                                                 /* [V] 0x000464 */
{
    return childctx.c_pc;
}

void
setpc(v)                                                /* [V] 0x000472 */
    long v;
{
    childctx.c_pc = v;
}

long
getfp()                                                 /* [V] 0x000482 */
{
    return childctx.c_regs[CR_A6];                      /* 0x9EEC */
}

/*
 * The register display.                                     [V] 0x000490
 * Section 8b marked this [S]; here is the body.  It is also the site
 * that NAMES the group-0 frame fields, through DATA 0x8781.
 */
int
showregs()
{
    register int i;             /* d7 */

    dbprintf("pc = %08lx sr = %04x", childctx.c_pc, childctx.c_sr);
    dbprintf(" flt = %d ssp = %08lx",
             (int)*(char *)&childctx.c_flt, childctx.c_ssp);
    if (*(char *)&childctx.c_flt == 2 || *(char *)&childctx.c_flt == 3)
        dbprintf(" fc %04x, aa %08x, ir %04x",
                 childctx.c_fc, childctx.c_aa, childctx.c_ir);
    putc('\n', stdout);
    dbprintf("dn");
    for (i = 0; i <= 7; i++)
        dbprintf(" %08lx", childctx.c_regs[regmap[i]]);
    dbprintf("\nan");
    for (i = 8; i <= 15; i++)
        dbprintf(" %08lx", childctx.c_regs[regmap[i]]);
    putc('\n', stdout);
    return 0;
}
/*
 * The two " %08lx" strings are separate: DATA 0x879F for the `dn' loop
 * and DATA 0x87AA for the `an' loop.  See L.10 on literal pooling.  [V]
 */


/* ----------------------------------------------------------------------
 * L.3  THE FRAME WALKER  --  exactly what it can and cannot recover
 *
 * Section 8b had the outline right.  Here is the body, plus two details
 * it did not state: the return address is fetched through DATA space,
 * and the walk makes FIVE separate readtarget() calls per frame, any of
 * which silently ends the backtrace with no diagnostic.
 *
 * WHAT THE WALKER RECOVERS from a stopped frame:
 *   - the frame pointer, by following the a6 chain with one bare
 *     dereference per step (0x000876);
 *   - the return address, always at fp+4;
 *   - the argument BYTE COUNT, decoded from the caller's stack-cleanup
 *     instruction at the return address -- the only ABI decoding in the
 *     function, and it is about arguments, not registers;
 *   - the argument words, dumped raw from fp+8;
 *   - the pc of the innermost frame and thereafter each frame's return
 *     address, printed symbolically via printaddr();
 *   - whether the innermost frame's prologue has run, in three shapes
 *     and no more.
 *
 * WHAT IT CANNOT RECOVER:
 *   - ANY SAVED REGISTER.  There is no 0x48E7 (MOVEM.L <list>,-(A7))
 *     test anywhere in the function and no movem mask is ever decoded,
 *     so a caller's d3-d7 / a3-a5 are never located, never displayed and
 *     never restored.  showregs() always shows childctx, i.e. the
 *     innermost frame only.  The MWC callee-saved convention is simply
 *     not encoded here.
 *   - ANY ARGUMENT TYPE.  Arguments print as "0x%04x" 16-bit words, so a
 *     long shows as two words and a pointer as two words, in stack
 *     order.  There is no type information anywhere in the binary.
 *   - THE FRAME SIZE, hence any local variable: the LINK displacement is
 *     never read, only the 0x4E56 opcode is matched.
 *   - a frame for a function that never built one, except for the
 *     innermost frame via the three special cases.
 *   - the caller of a function entered by BSR or by an indirect JSR: the
 *     walk terminates on JSR abs.l to main_ and on nothing else.
 * -------------------------------------------------------------------- */

int
backtrace(nframes)
    int nframes;                                        /* [V] 0x0005C4 */
{
    struct sym      sym;        /* -0x30 */
    unsigned short  w;          /* -0x1A  one instruction word          */
    long            calltarget; /* -0x18  the operand of a JSR abs.l    */
    long            framepc;    /* -0x14  what to print for this frame  */
    long            ret;        /* -0x10  the frame's return address    */
    long            fp;         /* -0x0C */
    long            mainaddr;   /* -0x08 */
    short           atmain;     /* -0x04 */
    short           haveframe;  /* -0x02 */
    register int    nargs;      /* d7 */
    register int    argno;      /* d6 */

    mainaddr = 1;                               /* an address that cannot
                                                 * match a JSR operand  */
    strcpy(sym.s_name, "main_");                        /* DATA 0x87B1 */
    if (lookup_symtab(&sym))                            /* 0x00466E    */
        mainaddr = sym.s_value;

    framepc = dot = childctx.c_pc;
    if (!readtarget(1, &w, 2)) {
        error("Illegal pc");                            /* DATA 0x87B7 */
        return 0;
    }

    /*
     * Three prologue shapes, and no others (0x000634-0x000694):
     *   4E56  LINK A6,#d16  -- the frame has not been built yet
     *   4E75  RTS           -- the frame has already been torn down
     *   23DF  MOVE.L (A7)+,$xxxxxxxx.l followed by a TRAP #n -- MWC's
     *         system-call stub, which pops its own return address before
     *         trapping, so a7 already points at the caller's frame
     * In all three the innermost frame is a pseudo-frame at a7-4, so
     * that fp+4 is the return address as in every other frame.
     */
    if (w == 0x4E56 || w == 0x4E75) {
        haveframe = 0;
        fp = childctx.c_regs[CR_A7] - 4;
    } else if (w == 0x23DF) {
        dot += 4;                       /* step over the absolute long  */
        readtarget(1, &w, 2);
        if ((w & 0xFFF0) == 0x4E40) {   /* TRAP #n */
            haveframe = 0;
            fp = childctx.c_regs[CR_A7] - 4;
        }
        /* else neither haveframe nor fp is assigned -- see the note */
    } else {
        haveframe = 1;
        fp = childctx.c_regs[CR_A6];
    }

    atmain = 0;
    for (;;) {
        if (atmain)
            return 0;
        if (fp == 0)
            return 0;

        dot = fp + 4;
        if (!readtarget(0, &ret, 4))            /* DATA space      [V] */
            return 0;
        dot = ret;
        if (!readtarget(1, &w, 2))
            return 0;

        /* the argument convention, from the CALLER's cleanup insn */
        if ((w & 0xF1FF) == 0x504F) {           /* ADDQ.W #n,A7 */
            nargs = (w & 0x0E00) >> 9;
            if (nargs == 0)
                nargs = 8;                      /* the #8 encoding */
        } else if (w == 0x4FEF || w == 0xDEFC) { /* LEA d16(A7),A7 or
                                                  * ADDA.W #imm,A7 */
            if (!readtarget(1, &w, 2))          /* the displacement */
                return 0;
            nargs = w;
        } else
            nargs = 0;                          /* no arguments */
        nargs >>= 1;                            /* bytes -> words */

        /* is the call site a JSR abs.l to main_ ?  0x000748-0x000798 */
        dot = ret - 6;
        if (!readtarget(1, &w, 2))
            return 0;
        if (!readtarget(1, &calltarget, 4))
            return 0;
        if (w == 0x4EB9 && calltarget == mainaddr)
            atmain = 1;

        dbprintf("0x%06lx", fp);
        dbprintf("  ");
        printaddr(1, framepc, 0x7FFF);                  /* 0x004266 */
        putc('(', stdout);
        argno = 0;
        dot = fp + 8;
        while (nargs-- != 0) {
            if (!readtarget(0, &w, 2))
                break;
            if (argno++ != 0)
                dbprintf(", ");
            dbprintf("0x%04x", w);
        }
        dbprintf(")\n");

        if (intrcheck())                                /* 0x0019AE */
            return 0;
        if (--nframes == 0)
            return 0;

        if (!haveframe) {
            haveframe++;                /* leave the pseudo-frame: the
                                         * real chain starts at a6      */
            fp = childctx.c_regs[CR_A6];
        } else {
            dot = fp;
            if (!readtarget(0, &fp, 4))         /* fp = *(long *)fp */
                return 0;
        }
        framepc = ret;
    }
}
/*
 * NOTE [V]: no exit path assigns d0 deliberately, so backtrace()'s
 * return value is meaningless; the `return 0' above is a C artefact.
 *
 * NOTE [V] on the 0x23DF arm: when the word after "MOVE.L (A7)+,abs.l"
 * is not a TRAP, control reaches 0x000696 with `fp' and `haveframe'
 * still uninitialised stack locals.  The walk then either stops at once
 * (fp happens to be 0) or follows garbage.  There is no fourth case and
 * no diagnostic.
 *
 * NOTE [V] on `nframes': it is decremented with `subq.w #1,$8(a6)' and
 * compared with zero, so backtrace(0) walks 65536 frames, not none.
 */

/*
 * The same prologue test, for the "br" (break on return) command.
 *                                                          [V] 0x00089E
 * Fills in the innermost frame's return address and the caller's frame
 * pointer; returns 1 on success.  Only LINK and RTS are recognised --
 * the system-call-stub case backtrace() handles is absent, so `br'
 * inside a syscall stub takes the wrong return address.
 */
int
getframe(retp, fpp)
    long *retp;                 /* a5 */
    long *fpp;                  /* a4 */
{
    unsigned short w;           /* -0x2(a6) */

    dot = childctx.c_pc;
    if (!readtarget(1, &w, 2))
        return 0;
    if (w == 0x4E56 || w == 0x4E75) {           /* LINK A6 / RTS */
        dot  = childctx.c_regs[CR_A7];
        *fpp = childctx.c_regs[CR_A6];
    } else {
        dot = childctx.c_regs[CR_A6];
        if (!readtarget(0, fpp, 4))             /* *fpp = *(long *)a6 */
            return 0;
        /* dot now stands at a6+4 */
    }
    if (!readtarget(0, retp, 4))
        return 0;
    return 1;
}


/* ----------------------------------------------------------------------
 * L.4  THE "sin" HACK, STEP-OVER, AND THE BREAKPOINT PROBE
 *
 * "sin" is how DB steps over a TOS call without tracing into the OS:
 * instead of setting the T bit it plants a one-shot TRAP #12 on the
 * instruction AFTER the trap and resumes at full speed.
 * -------------------------------------------------------------------- */

/*
 * Undo an armed sin breakpoint.                             [V] 0x000932
 * sinarmed is NOT cleared here; sinarm() clears it on the way in.
 */
int
sinclear()
{
    deadsinword = 0xFF;                                 /* 0x9E90, dead */
    if (!sinarmed)                                      /* 0x9E92 */
        return 1;
    childctx.c_pc -= 2;                                 /* back over it */
    dot = childctx.c_pc;
    if (!writetarget(1, &sinsave, 2)) {                 /* 0x9E94 */
        errorf("Cannot set sin");                       /* DATA 0x87DA */
        return 0;
    }
    stepping = 1;                                       /* 0xA266 */
    return 1;
}

/*
 * Arm a sin breakpoint if the child is about to execute a TRAP.
 *                                                          [V] 0x000990
 */
int
sinarm()
{
    unsigned short w;           /* -0x2(a6) */

    sinarmed = 0;
    if (!stepping)
        return 1;
    dot = childctx.c_pc;
    if (!readtarget(1, &w, 2)) {
        errorf("Cannot get sin");                       /* DATA 0x87E9 */
        return 0;
    }
    if ((w & 0xFFF0) != 0x4E40)         /* not TRAP #n: the T bit is fine */
        return 1;
    /* dot is now pc+2: save and replace the word after the trap */
    if (!readtarget(1, &sinsave, 2)) {
        errorf("Cannot get breakpoint");                /* DATA 0x87F8 */
        return 0;
    }
    dot -= 2;
    if (!writetarget(1, bptinsn, 2)) {                  /* DATA 0x8866 */
        errorf("Cannot set breakpoint");                /* DATA 0x880E */
        return 0;
    }
    stepping = 0;                       /* resume with T CLEAR */
    sinarmed = 1;
    return 1;
}

/*
 * "Step over a call": if the pc holds JSR abs.l, promote the step mode
 * from 2 to 3.  0x4EB9 only -- BSR and indirect JSR are not recognised,
 * so `next' steps INTO a function called through a pointer.[V] 0x000A44
 */
void
stepovercall()
{
    unsigned short w;

    dot = childctx.c_pc;
    if (readtarget(1, &w, 2) && w == 0x4EB9)
        runstate = 3;                                   /* 0xA282 */
}

/*
 * Plant a "step out of this function" breakpoint on the caller's return
 * address.                                                 [V] 0x000A7E
 * The return address is taken off the top of the child's stack, so this
 * is correct only at a function's first instruction.
 */
void
setoutbp()
{
    long ret;                   /* -0x4(a6) */

    dot = childctx.c_regs[CR_A7];
    if (!readtarget(0, &ret, 4))
        return;
    setbp(4, ret, childctx.c_regs[CR_A6], 0L);          /* 0x003742 */
}

/*
 * Is there already a breakpoint at `addr'?                  [V] 0x000AC0
 * Compares the fetched word with 0x4E4C (TRAP #12): the second of the
 * two independent confirmations of DB's breakpoint instruction.
 */
int
isbpat(addr)
    long addr;
{
    unsigned short w;

    dot = addr;
    if (readtarget(1, &w, 2) && w == 0x4E4C)
        return 1;
    return 0;
}


/* ----------------------------------------------------------------------
 * L.5  THE DIRECT-MEMORY BACKING STORE
 *
 * The pair installed as m_get / m_put for every "live memory" map.  The
 * first argument is struct map's +0x18 selector and is IGNORED here; it
 * matters only to the file-backed pair 0x004874 / 0x0048C6.
 * -------------------------------------------------------------------- */

int
memget(sel, addr, buf, n)                               /* [V] 0x000AF6 */
    int   sel;                  /* 8(a6)  -- never read */
    char *addr;                 /* a5 */
    char *buf;                  /* a4 */
    int   n;                    /* d7 */
{
    long old;                   /* -0x4(a6) */

    old = Super(0L);                            /* GEMDOS 0x20 */
    while (--n >= 0)
        *buf++ = *addr++;
    Super(old);
    return 1;
}

int
memput(sel, addr, buf, n)                               /* [V] 0x000B40 */
    int   sel;                  /* never read */
    char *addr;                 /* a5 */
    char *buf;                  /* a4 */
    int   n;
{
    long old;

    old = Super(0L);
    while (--n >= 0)
        *addr++ = *buf++;
    Super(old);
    return 1;
}
/*
 * Both enter supervisor mode for the copy, which is why DB can display
 * and patch the 68000 vector table and the TOS low-memory variables, and
 * both return 1 unconditionally: there is no bus-error trap-out, so
 * reading an unmapped address through these takes the machine down.
 * `subq.w #1,d7 / blt' means a zero count copies nothing.           [V]
 */


/* ----------------------------------------------------------------------
 * L.6  THE DISASSEMBLER'S FORMAT ENGINE
 *
 * disasm() at 0x000B8A already has a body in section 5; it is confirmed
 * instruction by instruction, and expand() is called as
 * expand(buf, space, fmt, insn).
 *
 * expand() itself is transcribed here.  All six of its tables are
 * decoded in db-tables.md 3.2 and are not repeated; three corrections to
 * that section are recorded in L.7.
 *
 * THE ONE STRUCTURAL FACT that makes the language work: mode and reg
 * (d4, d3) are set in PASS 1 and SURVIVE INTO PASS 2.  That is why
 * `btst<5s>\t<b>, <eai>' works -- rule 5 asks whether the operand is a
 * data register, and it is asked before pass 2 has seen the `<eai>'
 * group that would set mode.  Pass 1 has already set it.            [V]
 * -------------------------------------------------------------------- */

char *
expand(outbuf, space, format, insn0)
    char *outbuf;               /* 8(a6) */
    int   space;                /* 0xC(a6) */
    char *format;               /* 0xE(a6) */
    unsigned int insn0;         /* 0x12(a6) -- MWC's int is 16 bits */
{
    register char  *buf;        /* a5 -- the output cursor */
    register char  *fmt;        /* a4 -- the format cursor */
    register unsigned int insn; /* d7 */
    register int    c;          /* d6, a bit or register index */
    register int    ch;         /* d5, the current format character */
    register int    mode;       /* d4 */
    register int    reg;        /* d3 */
    register char  *s;          /* a3, a name to copy out */
    char           *bufstart;   /* -0x10 */
    long            val;        /* -0x0C */
    unsigned short  w;          /* -0x08, also the movem "printed" flag */
    short           isareg;     /* -0x06 */
    short           digit;      /* -0x04 */
    short           size;       /* -0x02 */

    buf      = outbuf;
    insn     = insn0;
    bufstart = buf;
    fmt      = format;
    isareg   = 0;

    /* ---------------- PASS 1: validation only, 0x000C46 ------------- */
    while ((ch = *fmt++) != 0) {
        if (ch != '<')
            continue;
        digit = 0;
        ch = *fmt++;
        if (ch >= '0' && ch <= '9') {
            digit = ch - '0';
            ch = *fmt++;
        }
        if (ch != 'e') {                        /* 0x000D2C */
            fmt++;                              /* skip one more char */
            continue;
        }
        if (digit == 0) {                       /* the source operand */
            mode = (insn >> 3) & 7;
            reg  =  insn       & 7;
        } else {                                /* the dest operand */
            mode = (insn >> 6) & 7;
            reg  = (insn >> 9) & 7;
        }
        if (mode == 1)
            isareg = 1;
        if (mode == 7 && reg > 4)
            return 0;
        for (;;) {                              /* 0x000CCC */
            ch = *fmt++;
            if (ch == '>')
                break;
            /* eaexcl, DATA 0x8260: each letter EXCLUDES a mode */
            switch (ch) {
            case 'p':                           /* 0x000CF6 */
                if (mode == 7 && (reg == 2 || reg == 3))
                    return 0;
                /* FALLS THROUGH into the 'i' test: 0x000D06 branches to
                 * 0x000D08, which IS the 'i' handler.  That one
                 * instruction is why <edap> excludes #imm too.     [V] */
            case 'i':                           /* 0x000D08 */
                if (mode == 7 && reg == 4)
                    return 0;
                break;
            case 'a':  if (mode == 1) return 0;  break;  /* 0x000D16 */
            case 'd':  if (mode == 0) return 0;  break;  /* 0x000D1C */
            case '+':  if (mode == 3) return 0;  break;  /* 0x000D20 */
            case '-':  if (mode == 4) return 0;  break;  /* 0x000D26 */
            default:   break;                            /* 0x000CCC */
            }
        }
    }

    /* ---------------- PASS 2: emission, 0x000D32 -------------------- */
    fmt = format;                       /* re-read the stack parameter */
    for (;;) {
        ch = *fmt++;
        if (ch == 0)
            return buf;                         /* 0x0014AE */
        if (ch != '<') {
            if (ch == '\t') {                   /* 0x00148E: not a tab */
                while ((int)(buf - bufstart) < 10)
                    *buf++ = ' ';
            } else
                *buf++ = ch;
            continue;
        }
        digit = 0;
        ch = *fmt++;
        if (ch >= '0' && ch <= '9') {
            digit = ch - '0';
            ch = *fmt++;
        }
        if ((unsigned)(ch - 'a') > 25)
            goto skipgroup;                     /* 0x001484 */

        switch (ch) {                           /* phtab, DATA 0x82F8 */

        case 'a':                               /* 0x000D8E */
        case 'd':
            /* NOTE the digit convention here is the REVERSE of <e>'s:
             * with NO digit the register comes from bits 11-9, WITH a
             * digit from bits 2-0.                                 [V] */
            c = digit ? (insn & 7) : ((insn >> 9) & 7);
            *buf++ = ch;                        /* 'a' or 'd' verbatim */
            *buf++ = c + '0';
            goto skipgroup;

        case 'b':                               /* 0x000DB0 */
            if (nextword(space))
                return 0;
            val = disinsn & 0xFF;
            goto emitdollar;

        case 'c':                               /* 0x000DD6 shift count */
            if (insn & 0x20) {                  /* count in a register */
                ch = 'd';                       /* 0x000DE0 sets d5 and
                                                 * re-enters the 'a'/'d'
                                                 * arm at 0x000D8E, so the
                                                 * digit rule applies here
                                                 * too                  */
                c = digit ? (insn & 7) : ((insn >> 9) & 7);
                *buf++ = ch;
                *buf++ = c + '0';
                goto skipgroup;
            }
            goto quickcount;                    /* 0x0013CE */

        case 'e':                               /* 0x000DE4 */
            if (digit == 0) {
                mode = (insn >> 3) & 7;
                reg  =  insn       & 7;
            } else {
                mode = (insn >> 6) & 7;
                reg  = (insn >> 9) & 7;
            }
            switch (mode) {                     /* eatab, DATA 0x829E */
            case 0:                             /* 0x000E26  dn */
                *buf++ = 'd';  *buf++ = reg + '0';
                goto skipgroup;
            case 1:                             /* 0x000E30  an */
                *buf++ = 'a';  *buf++ = reg + '0';
                goto skipgroup;
            case 2:                             /* 0x000E34  (an) */
              paren:
                *buf++ = '(';  *buf++ = 'a';  *buf++ = reg + '0';
                *buf++ = ')';
                goto skipgroup;
            case 3:                             /* 0x000E4A  (an)+ */
                *buf++ = '(';  *buf++ = 'a';  *buf++ = reg + '0';
                *buf++ = ')';  *buf++ = '+';
                goto skipgroup;
            case 4:                             /* 0x000E64  -(an) */
                *buf++ = '-';
                goto paren;
            case 5:                             /* 0x000E6A  d16(an) */
                if (!readtarget(space, &w, 2))
                    return 0;
                val = w;                        /* zero-extended */
                buf = putlong(buf, val);        /* no '$': current radix */
                goto paren;
            case 6:                             /* 0x000EA0 d8(an,Xn) */
                if (!readtarget(space, &w, 2))
                    return 0;
                val = w & 0xFF;
                if (val >= 0x80)
                    val -= 0x100;
                buf = putlong(buf, val);
                *buf++ = '(';  *buf++ = 'a';  *buf++ = reg + '0';
                *buf++ = ',';
              index:
                *buf++ = (w & 0x8000) ? 'a' : 'd';
                *buf++ = ((w >> 12) & 7) + '0';
                *buf++ = '.';
                *buf++ = (w & 0x800) ? 'l' : 'w';
                *buf++ = ')';
                goto skipgroup;
            default:                            /* mode 7 -> ea7tab */
                if (reg > 4)
                    goto skipgroup;
                switch (reg) {                  /* DATA 0x828A */
                case 0:                         /* 0x000F52  abs.w */
                    if (!readtarget(space, &w, 2))
                        return 0;
                    val = w;
                    buf = symaddr(buf, 0xFF, val, 0x7FFF);
                    *buf++ = '.';  *buf++ = 'w';
                    goto skipgroup;
                case 1:                         /* 0x000F9A  abs.l */
                    if (!readtarget(space, &val, 4))
                        return 0;
                    buf = symaddr(buf, 0xFF, val, 0x7FFF);
                    *buf++ = '.';  *buf++ = 'l';
                    goto skipgroup;
                case 2:                         /* 0x000FD8  d16(pc) */
                    if (!readtarget(space, &w, 2))
                        return 0;
                    val = w;
                    val += dot - 2;             /* correct */
                    buf = symaddr(buf, 0xFF, val, 0x7FFF);
                    *buf++ = '(';  *buf++ = 'p';  *buf++ = 'c';
                    *buf++ = ')';
                    goto skipgroup;
                case 3:                         /* 0x001030 d8(pc,Xn) */
                    if (!readtarget(space, &w, 2))
                        return 0;
                    val = w & 0xFF;
                    if (val >= 0x80)
                        val -= 0x100;
                    val += dot + 2;             /* BUG: see L.7(b) */
                    buf = symaddr(buf, 0xFF, val, 0x7FFF);
                    *buf++ = '(';  *buf++ = 'p';  *buf++ = 'c';
                    *buf++ = ',';
                    goto index;
                default:                        /* 0x0010B2  #imm */
                    goto immediate;
                }
            }

        case 'i':                               /* 0x0010B2 */
          immediate:
            if (size == 0 || size == 1) {
                if (!readtarget(space, &w, 2))
                    return 0;
                if (size == 0) {                /* byte: sign-extend */
                    w &= 0xFF;
                    if (w >= 0x80)
                        w -= 0x100;
                }
                val = w;                        /* then ZERO-extend, so a
                                                 * byte -1 prints $ffff */
                goto emitdollar;
            }
            if (!readtarget(space, &val, 4))
                return 0;
            *buf++ = '$';
            buf = symaddr(buf, 0xFF, val, 0);   /* maxoff 0: exact only */
            goto skipgroup;

        case 'k':                               /* 0x001138 movec creg */
            if (nextword(space))
                return 0;
            switch (disinsn & 0xFFF) {          /* ctlregtab DATA 0x82BE */
            case 0x000:  s = "sfc";  break;
            case 0x001:  s = "dfc";  break;
            case 0x800:  s = "usp";  break;
            case 0x801:  s = "vbr";  break;
            default:     s = "<bad control>";  break;
            }
            goto emitstr;

        case 'l':                               /* 0x0011A2 */
        case 'w':
            if (nextword(space))
                return 0;
            val = disinsn;                      /* zero-extended */
            goto emitdollar;

        case 'p':                               /* 0x0011C0 branch dest */
            if (digit == 0 && (insn & 0xFF) != 0) {
                val = insn & 0xFF;
                if (val >= 0x80)
                    val -= 0x100;               /* 8-bit: sign-extended */
            } else {
                if (nextword(space))
                    return 0;
                val = (unsigned short)(disinsn - 2);   /* BUG: L.7(b) */
            }
            val += dot;
            buf = symaddr(buf, 0xFF, val, 0x7FFF);
            goto skipgroup;

        case 'q':                               /* 0x00122A */
            if (digit == 0)
                goto quickcount;
            val = insn & 0xFF;                  /* moveq's signed data */
            if (val >= 0x80)
                val -= 0x100;
            goto emitdollar;

        case 'r':                               /* 0x00125A movem list */
            if (nextword(space))
                return 0;
            w = 0;                              /* "something printed" */
            for (c = 0; (unsigned)c < 16; c++) {
                int bit;

                bit = (mode == 4) ? 15 - c : c; /* -(An) reverses it */
                if (!(disinsn & (1 << bit)))
                    continue;
                if (w)
                    *buf++ = '/';               /* no range compression */
                else
                    w = 1;
                *buf++ = (c < 8) ? 'd' : 'a';
                *buf++ = (c & 7) + '0';
            }
            goto skipgroup;

        case 's':                               /* 0x0012C4 size suffix */
            switch (digit) {                    /* sizetab DATA 0x82DC */
            case 0:                             /* 0x0012E2 */
                size = (insn >> 6) & 3;
                if (size == 3)
                    return 0;
                break;
            case 1:                             /* 0x0012FA  move */
                size = ((insn >> 12) & 3) - 1;
                if (size == -1)
                    return 0;
                if (size != 0)
                    size ^= 3;
                break;
            case 2:                             /* 0x001324 ext/movem */
                size = ((insn >> 6) & 1) + 1;
                break;
            case 3:                             /* 0x001330  movea */
                size = (((insn >> 12) & 1) ^ 1) + 1;
                break;
            case 4:                             /* 0x001340 adda/cmpa */
                size = (insn >> 6) & 7;
                if (size == 3)
                    size = 1;
                else if (size == 7)
                    size = 2;
                else
                    return 0;
                break;
            case 5:                             /* 0x001362 bchg etc. */
                size = (mode == 0) ? 2 : 0;     /* mode is from PASS 1 */
                break;
            default:                            /* 0x00136C: word */
                size = 1;
                break;
            }
            *buf++ = '.';
            *buf++ = "bwl"[size];               /* DATA 0x8851 */
            if (size == 0 && isareg)
                return 0;                       /* no byte ops on An */
            goto skipgroup;

        case 't':                               /* 0x001396 */
            /* pre-fetch the movem register-list word, BEFORE the ea's
             * own extension words are consumed; nextword() caches it so
             * that a later <r> sees it.  Reject on a failed fetch. [V] */
            if (nextword(space))
                return 0;
            goto skipgroup;

        case 'u':                               /* 0x0013A6 */
            /* fetch the moves extension word, then REJECT the entry when
             * its direction bit is set.  The `beq' at 0x00138E is
             * reached with the flags from `andi.w #$800,d0', not from
             * the isareg test that lexically precedes it.          [V] */
            if (nextword(space))
                return 0;
            if (disinsn & 0x800)
                return 0;
            goto skipgroup;

        case 'v':                               /* 0x0013C4 trap vector */
            val = insn & 0xF;
            goto emitdollar;

        case 'x':                               /* 0x001404 moves reg */
            if (nextword(space))
                return 0;
            *buf++ = (disinsn & 0x8000) ? 'a' : 'd';
            *buf++ = ((disinsn >> 12) & 7) + '0';
            goto skipgroup;

        case 'y':                               /* 0x00143C shift dir */
            *buf++ = (insn & 0x100) ? 'l' : 'r';
            goto skipgroup;

        case 'z':                               /* 0x00144C cond code */
            c = (insn >> 8) & 0xF;
            if (digit == 1 && (unsigned)c < 2)
                return 0;              /* bra/bsr have their own rows */
            s = ccname[c];                      /* DATA 0x88A8 */
            goto emitstr;

        default:                                /* f g h j m n o */
            goto skipgroup;
        }

        /* shared tails, reached only by goto */
      quickcount:                               /* 0x0013CE */
        val = (insn >> 9) & 7;
        if (val == 0)
            val = 8;
      emitdollar:                               /* 0x0013EA / 0x0013EE */
        *buf++ = '$';
        buf = putlong(buf, val);
        goto skipgroup;
      emitstr:                                  /* 0x00147C */
        while (*s)
            *buf++ = *s++;
      skipgroup:                                /* 0x001484 */
        while (*fmt++ != '>')
            ;
    }
}

/* ----------------------------------------------------------------------
 * L.7  expand(): corrections, bugs, and one mechanism
 *
 * (a) CORRECTIONS to db-tables.md 3.2, all [V]:
 *
 *     - sizetab[6] is 0x00136C, not 0x001372.  0x00136C is
 *       "moveq #1 / size = 1", so rule 6 sets the size to WORD
 *       unconditionally.  The published address is the shared emit
 *       point; taking it as the handler would leave `size' an
 *       uninitialised stack local at every <6s>, and it is not.  The
 *       described behaviour ("word") was right, the address was wrong.
 *       The seven optab rows that use <6s> are chk, divs, divu, muls,
 *       mulu and move to ccr/sr -- all word operations, so ".w" is
 *       correct for all of them.
 *     - `<t>' is not a "movem direction marker".  It PRE-FETCHES the
 *       extension word.  optab's only user is
 *       `movem<t><2s>\t<eda-i>, <r>' and the point is ordering: the
 *       register-list word must be consumed before the effective
 *       address's own extension words, and nextword()'s cache then hands
 *       the same word to <r>.
 *     - `<u>' does not print the moves direction; it REJECTS the table
 *       entry when bit 0x800 of the extension word is set.  optab has
 *       exactly one `moves' row, so MOVES in the register-to-memory
 *       direction is not disassembled at all -- it comes out as
 *       ".word".
 *
 * (b) TWO ARITHMETIC BUGS, both about PC-relative targets:
 *
 *     - `<p>' with a 16-bit displacement (0x001204) computes
 *           val = (unsigned short)(disinsn - 2);  val += dot;
 *       The swap/clr.w/swap idiom at 0x00120E-0x001212 ZERO-extends, so
 *       a BACKWARD bra.w / bsr.w prints a target 0x10000 too high.  The
 *       8-bit form directly above it sign-extends correctly, so short
 *       branches are right and long ones are not.  Since MWC emits
 *       bra.w freely for spans over 127 bytes, this is reachable on
 *       ordinary compiler output.
 *     - `d8(pc,Xn)' (0x00106A) computes  val += dot + 2  where the
 *       correct base is dot - 2 -- which is exactly what the
 *       neighbouring `d16(pc)' arm (0x000FFC) uses.  The target comes
 *       out 4 too high.  Not reachable from MWC output: cc2 never emits
 *       PC-relative indexed addressing.
 *
 * (c) nextword() CACHES.  0x0014BA fetches at most ONE extension word
 *     per instruction -- diswstate 0 = none yet, 1 = fetched, 2 = fetch
 *     failed -- and every later call returns the cached answer.  So
 *     <b> <k> <l> <w> <p> <r> <t> <u> <x> all see the SAME word, which
 *     is what `movem<t><2s>' and `movec.l <k>, <x>' and
 *     `moves<s><u>\t<edap>, <x>' require, and which makes a
 *     two-extension-word format impossible to express.  The addressing
 *     mode arms bypass it and call readtarget() directly, which is why
 *     `movem.l d0-d7,$1234.w' decodes: the register list comes from the
 *     cache and the absolute address from the stream.               [V]
 *
 * (d) `size' is a plain stack local that ONLY an <Ns> group assigns, so
 *     an `<i>' reached before any `<s>' would read the previous call's
 *     stack.  Checked against all 107 optab rows: every row containing
 *     `<i>' also contains `<s>' or `<5s>', and always earlier in the
 *     string.  The same holds for `<e...>' mode 7 reg 4, which shares
 *     the `<i>' arm.  So the hole exists but the table never opens it.
 *     `mode' is the mirror image: `<5s>' reads it BEFORE pass 2 has set
 *     it, and gets away with it only because pass 1 left it set.  [V]
 * -------------------------------------------------------------------- */

int
nextword(space)                                         /* [V] 0x0014BA */
    int space;
{
    if (diswstate == 0)                                 /* 0x9E8A */
        diswstate = readtarget(space, &disinsn, 2) ? 1 : 2;
    return diswstate - 1;                       /* 0 = ok, 1 = failed */
}

/*
 * Pick a printf format.                                     [V] 0x0014F8
 * The body for the description in section 5; numfmt[16] at DATA 0x8868
 * is decoded in db-tables.md 4.
 */
char *
numfmt(size, base)
    register int size;          /* d7 */
    register int base;          /* d6 */
{
    register char *set;         /* a4 */
    register char *p;           /* a5 */

    if (size == 'f' || size == 'F')
        return "%g";                                    /* DATA 0x8855 */
    if (size == 'h')
        size = 'w';
    set = "bwlv";                                       /* DATA 0x8858 */
    if ((p = strchr(set, size)) == 0)
        return "?";                                     /* DATA 0x885D */
    size = p - set;
    set = "duox";                                       /* DATA 0x885F */
    if ((p = strchr(set, base)) == 0)
        return "?";                                     /* DATA 0x8864 */
    base = p - set;
    return numfmttab[size * 4 + base];
}


/* ----------------------------------------------------------------------
 * L.8  STARTUP
 *
 * main() 0x001596, quit() 0x0015DE and setup() 0x001650 already have
 * bodies or verified descriptions above and are confirmed, with these
 * additions:
 *   - main()'s two signal numbers are 36 and 37.  SIGNAL.H puts
 *     SIGHUP..SIGKILL at 35..43, so they are SIGINT and SIGQUIT, and the
 *     calls are signal(SIGINT, sigint) and signal(SIGQUIT, SIG_IGN).[V]
 *   - 0x0015F6 is not only the format initialiser: it also calls
 *     delallbp() and symspace().  Body below.
 * -------------------------------------------------------------------- */

void
initfmts()                                              /* [V] 0x0015F6 */
{
    register int i;             /* d7 */

    for (i = 0; i < 3; i++)
        strcpy(spacefmt[i], "aw");                      /* DATA 0x93E8 */
    strcpy(spacefmt[1], "ai");                          /* DATA 0x93EB */
    delallbp();                                         /* 0x0036BE */
    symspace();                                         /* 0x004E78 */
}

/*
 * The SIGINT handler installed by main().  14 bytes.       [V] 0x0019A0
 * Invisible to funcmap: it is only ever an argument to signal().
 */
void
sigint()
{
    intrflag++;                                         /* 0xA26C */
}

/*
 * Report the usage line and DIE.                            [V] 0x00198A
 * fileerror() (0x004966) is fprintf(stderr, "%r", args), a newline, then
 * exit(1) -- so usage() never returns and every `jsr $198a' in setup()
 * is followed by dead code.  22 bytes; funcmap credits it with 36
 * because the SIGINT handler at 0x0019A0 is invisible to the map.
 */
void
usage()
{
    fileerror("Usage: db [-cefort] [object file] [auxiliary file]");
    /* NOT REACHED */
}

/*
 * Poll for ^C.                                              [V] 0x0019AE
 * Section 3 declared 0x0019AE as "void fatal()"; it is not.  It returns
 * the pending count, clears it, and reports "Interrupt" through error()
 * (0x004A22, which returns).  Nine callers, all of them loops that want
 * to be interruptible: backtrace(), the format engine, the command
 * reader.  The stepcount clamp means ^C during a long `s' count stops
 * after the current step rather than abandoning the child.
 */
int
intrcheck()
{
    register int n;             /* d7 */

    n = intrflag;                                       /* 0xA26C */
    if (n != 0) {
        if (stepcount != 0)                             /* 0xA280 */
            stepcount = 1;
        error("Interrupt");                             /* DATA 0x9438 */
    }
    intrflag = 0;
    return n;
}


/* ----------------------------------------------------------------------
 * L.9  OPENING THE OBJECT, THE SYMBOLS, AND THE THREE ATTACH MODES
 * -------------------------------------------------------------------- */

/*
 * Open an object or symbol file and set up whatever the flags ask for.
 *                                                          [V] 0x0019EE
 *      flags & 1   read the symbol table from it
 *      flags & 2   it is THE object: honour -r, remember the name and
 *                  build the address map from its header
 * setup() calls it with 3 for an object and 1 for a -k symbol file.
 */
void
openobj(name, flags)
    char *name;
    int   flags;
{
    struct ldheader h;          /* -0x30(a6), 48 bytes */

    objfp = openfile(name, (flags & 2) ? rflag : 1);    /* 0x001CFE */

    /* Three format probes in this order; ALL THREE must fail before a
     * diagnostic.  The middle one, readauxhdr(), always returns 1. */
    if (readobjhdr(&h, flags)                           /* 0x004B2A */
     && readauxhdr(&h, flags)                           /* 0x004C70 */
     && readprghdr(&h, flags))                          /* 0x004C7A */
        fileerror("Bad object file %s", name);          /* DATA 0x9442 */

    if (ferror(objfp))          /* the binary tests FILE+0x16 & 0x80,
                                 * i.e. STDIO.H's _ff and _FERR    [V] */
        fileerror("Read error on object file %s", name);/* DATA 0x9455 */

    hassyms = 1;                                        /* 0xA272 */
    if ((flags & 1) && nsyms != 0) {
        symfp    = objfp;                               /* 0xA078 */
        objflags = h.h_flag;                            /* 0xA07C */
        if (!sflag2)                    /* -s suppresses the index */
            loadsyms();                                 /* 0x001AE8 */
    }
    if (flags & 2) {
        objname = name;                                 /* 0xA09A */
        mapinit(&h);                                    /* 0x000110 */
    }
}

/*
 * loadsyms() 0x001AE8 and symhash() 0x001B80 already have bodies in
 * section 4; both are confirmed instruction by instruction.  Three
 * refinements, all [V]:
 *
 *  - the allocation is  xalloc((int)nsyms * 6).  0x001AF0 reads only the
 *    LOW WORD of the long at 0xA294 and does `muls.w #6', so the count
 *    is truncated to 16 bits and the product wraps.  Above 10,922
 *    symbols the index is undersized.  biasall() (0x00533C) reads the
 *    same low word, so the two agree with each other and both disagree
 *    with readobjhdr(), which stores a full long.
 *  - the loop passes the symbol number as a POINTER DIFFERENCE,
 *    (p - symx), with a `divs.w #6' at 0x001B2A -- so the 6-byte stride
 *    is confirmed by the arithmetic as well as by the stores.
 *  - dbmalloc() (0x004932) calls fileerror("No memory") on failure and
 *    therefore never returns 0, so loadsyms()'s NULL test and mapadd()'s
 *    lack of one are both harmless.
 */

/*
 * "Attach to memory" -- what the core-file argument really does.
 *                                                          [V] 0x001BB4
 * THE ARGUMENT IS NEVER READ: the function links a zero-byte frame and
 * never touches 8(a6).  What it does is throw the existing maps away and
 * point all three spaces at raw memory, declare the child running, and
 * decode the current fault.  There is no core file on the ST, so
 * `db l.prg core' means "debug the machine as it stands".
 */
void
memmode(corename_ignored)
    char *corename_ignored;
{
    mapreset();                                         /* 0x001E06 */
    maps[0] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L,
                     memget, memput, 1);
    maps[1] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L,
                     memget, memput, 0);
    maps[2] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L,
                     memget, memput, 2);
    setrunning();                                       /* 0x000254 */
    getfault();                                         /* 0x001C50 */
}
/*
 * The three selector values 1, 0, 2 land in struct map's +0x18 and are
 * handed to memget/memput, which ignore them, so they are inert here.
 * They mean something only to mapget/mapput, where 0 selects objfp and
 * nonzero selects corefp -- and corefp (0xA070) is read at 0x004882 and
 * 0x0048D4 and WRITTEN NOWHERE IN TEXT, so the nonzero path is dead.
 *
 * Together with getregs()'s COHERENT u-area read and the discarded
 * filename here, that is THREE separate vestiges of core-file support
 * that was never wired up on the ST.                                [V]
 */

/*
 * Decode the current fault into faultmsg.                   [V] 0x001C50
 * Confirms section 8 and db-tables.md 8.1 exactly, bound included: `ble'
 * on 0 and `cmpi.w #$30 / ble' admit 1..48, so the two ST-specific
 * entries 49 (Critical error) and 50 (Terminate) that the 50-pointer
 * table really holds can never be selected.  48 is NSIG from SIGNAL.H;
 * the table outgrew the constant.
 */
int
getfault()
{
    short flt;                  /* -0x2(a6) */

    faultmsg = "???";                                   /* DATA 0x9472 */
    flt = faultcode();                                  /* 0x004EF8 */
    if (flt <= 0 || flt > 48) {
        errorf("Bad fault type");                       /* DATA 0x9476 */
        return 0;
    }
    faultmsg = faultname[flt - 1];                      /* DATA 0x9AA4 */
    return flt;
}

/*
 * The -f mode: map a plain file over all of address space.  [V] 0x001CAA
 * No header is read and no symbols are loaded, so this is the "look at
 * an arbitrary file as if it were memory" mode.  maps[2] is left empty.
 */
void
openaux(name)
    char *name;
{
    objfp   = openfile(name, rflag);                    /* 0x001CFE */
    maps[0] = mapadd((struct map *)0, 0L, 0x7FFFFFFFL, 0L,
                     mapget, mapput, 0);
    maps[1] = maps[0];
}

/*
 * Open a file read/write if possible, read-only if not.     [V] 0x001CFE
 * "rwb" and "rb" are MWC's own mode strings: 'b' is binary, i.e. no
 * CRLF translation, which is FILE flag 8.
 */
FILE *
openfile(name, readonly)
    char *name;
    int   readonly;
{
    register FILE *fp;          /* a5 */

    if (readonly) {
        if ((fp = fopen(name, "rb")) == 0)              /* DATA 0x9485 */
            fileerror("Cannot open %s", name);          /* DATA 0x94A4 */
        return fp;
    }
    if ((fp = fopen(name, "rwb")) == 0) {               /* DATA 0x9488 */
        if ((fp = fopen(name, "rb")) == 0)              /* DATA 0x948C */
            fileerror("Cannot open %s", name);
        errorf("%s: opened read only", name);           /* DATA 0x948F */
    }
    return fp;
}
/*
 * On the failure paths 0x001D36 branches PAST `move.l a5,d0', so the
 * return value would be whatever fileerror() left in d0.  Unreachable,
 * because fileerror() exits.                                       [V]
 */


/* ----------------------------------------------------------------------
 * L.10  Two compiler facts this range establishes
 *
 * (a) MWC 1.0.4 DOES NOT POOL IDENTICAL STRING LITERALS.  Read straight
 *     off DATA, each pair from a single function:
 *       - openfile() 0x001CFE emits "rb" TWICE, at 0x9485 and 0x948C,
 *         with "rwb" between them, in exactly source order;
 *       - "Cannot open %s" exists twice, 0x93F6 (setup) and 0x94A4
 *         (openfile);
 *       - " %08lx" exists twice, 0x879F and 0x87AA, both inside
 *         showregs().
 *     Literals are emitted in source order and are not aligned (0x9485
 *     is an odd address).                                          [V]
 *
 * (b) So the three names that ARE shared between call sites cannot be
 *     literals: they are INITIALISED char ARRAYS.  "l.prg" 0x939E,
 *     "core" 0x93A4 and "con:" 0x93AA are each pushed as an immediate
 *     from two different places, each is even-aligned with a pad byte
 *     after it, and all three sit in the run that continues with the
 *     initialised scalars swapopt (0x93B0) and radix (0x93B2) and the
 *     initialised pointer array spacename[] (0x93B4) -- i.e. in the
 *     initialised-data block, ahead of the literal pool that starts at
 *     0x93E8.  The source reads roughly
 *         char objfile[]  = "l.prg";
 *         char corefile[] = "core";
 *         char console[]  = "con:";
 *     which is also why "core" can serve as the default for two
 *     different argument positions.                                [S]
 *
 * Both are useful beyond DB: (a) makes a literal's address a reliable
 * per-occurrence fingerprint in any MWC binary, and the two together say
 * the initialised-globals / literal-pool boundary inside a translation
 * unit's DATA is findable by alignment.
 * -------------------------------------------------------------------- */


/* ----------------------------------------------------------------------
 * L.11  What PART L leaves open
 *
 *  - setup() 0x001650 is described in section 3 and its six tables are
 *    fully decoded in db-tables.md 2; its 826 bytes are control flow
 *    over those tables and are not re-transcribed.  ONE correction to
 *    that section: argtab_c[1] (0x001794, `db -c file' with two
 *    arguments) calls ONLY memmode(argv[1]).  db-tables.md 2 lists it as
 *    "l.prg + argv1", but there is no openobj() on that arm, so -c with
 *    one filename opens no object and loads no symbols.             [V]
 *  - mapadd() 0x001D86 is the first function of the NEXT range and is
 *    not transcribed here, but its argument list is needed above:
 *        mapadd(next, base, len, off, get, put, sel)
 *    and it stores +0x08 as base + len, i.e. the limit.             [V]
 *  - the -e mode's two helpers 0x0023C0 and 0x002544, reached from
 *    setup() at 0x0017D8 and 0x0017E6, are out of range.
 *  - memget/memput call GEMDOS Super() through the trap-#1 thunk at
 *    0x007FC4; the thunk is libc and is not transcribed.
 *  - three write-only globals found in this range and reported rather
 *    than explained: 0x00A082 (mapinit), 0x009E90 (sinclear) and
 *    0x00A070 (corefp, read twice, never written).                  [V]
 * -------------------------------------------------------------------- */


/* ======================================================================
 * ======================================================================
 *
 *      TEXT 0x0039F0 .. 0x005637  --  the last third of DB's own code
 *
 * Sections 30-37.  51 funcmap rows fall in this span plus six routines
 * funcmap cannot see; 0x005638 (tzset) is the first library routine and
 * is NOT here.  Everything below was read instruction by instruction
 * unless it says otherwise.  Where it contradicts sections 1-10 the
 * contradiction is stated, never patched over.
 *
 * Names already fixed by section 20 are used as section 20 fixed them
 * (vspace, vlong, vabsent, lasterror, m_hi, struct input, pushback), and
 * the revised struct ctx of section L is used as section L revised it
 * (c_ir, c_aa, c_fc, c_ssp, c_regs[16] with CR_A7).
 *
 * THREE FUNCTIONS IN THIS RANGE HAVE TWO NAMES, because two earlier
 * passes named them independently.  Recorded rather than renamed:
 *
 *      0x0045D2   symaddr()  (section 20)   ==  putaddr()  (section L)
 *      0x004266   printaddr()               ==  printsym()
 *      0x004932   dbmalloc()                ==  xalloc()
 *
 * The bodies below are defined under the section-20 names.  Section L's
 * spellings remain valid declarations of the same addresses.  Nothing at
 * 0x003AFA had a name yet; it is putmapaddr() here, so as not to collide
 * with section L's putaddr() at a different address.
 *
 * ======================================================================
 * ==================================================================== */

/* ----------------------------------------------------------------------
 * 30.  THE PROGRAM'S OWN BASEPAGE -- what 0xFFFFFFxx operands are
 * -------------------------------------------------------------------- */

/*
 * 30.1  THE FINDING.                                                [V]
 *
 * Six instructions in this range address memory through an absolute
 * long in the 0xFFFFFFxx range:
 *
 *      0x005028  move.l  $a358, $ffffff7c        etv_term handler
 *      0x005032  move.l  $a35c, $ffffff78
 *      0x005298  move.l  $ffffff7c, $a358        startchild()
 *      0x0052A2  move.l  $ffffff78, $a35c
 *      0x005570  move.l  $ffffff04, d0           sbrk()
 *      0x0055A0  move.l  d0, $ffffff04
 *
 * These are not literal addresses and they are not a 68000 wrap-around
 * trick.  **Every one of the six extension words is in DB.PRG's
 * relocation table** (checked by parsing the GEMDOS fixup stream: the
 * offsets 0x00502A, 0x005034, 0x00529A, 0x0052A4, 0x005572, 0x0055A2
 * are all present), so at load time GEMDOS adds the text base to each.
 * text2.asm is based at 0, which is why they read as negative.
 *
 * GEMDOS puts the 256-byte basepage immediately below the text segment,
 * so with base 0 the basepage is at -256 = 0xFFFFFF00 and:
 *
 *      0xFFFFFF00  =  BP                (the basepage itself)
 *      0xFFFFFF04  =  BP->p_hitpa       basepage +0x04
 *      0xFFFFFF78  =  BP->p_savea6      basepage +0x78
 *      0xFFFFFF7C  =  BP->p_saveusp     basepage +0x7C
 *
 * and the value 0xFFFFFF00 that resume() stores into the TOS variable
 * at 0x602C (0x005440) is DB's OWN basepage, not a poison constant.
 *
 * The idiom comes straight out of the shipped header.  disk1/BASEPAGE.H
 * ends its struct with
 *
 *      long p_savea6;    / * 78 Undoc  * /
 *      long p_saveusp;   / * 7C Undoc  * /
 *      char p_cmdlin[128];
 *      extern BASEPAGE _start[];
 *      #define BP  (&_start[-1])
 *
 * so `BP->p_hitpa' compiles to an absolute long relocated against the
 * symbol `_start_' with the addend -252.  That is verified numerically,
 * not inferred: disk1/LIBC.A's member `sbrk.o' is the SAME CODE as
 * TEXT 0x005554 (below), and its relocation records are
 *
 *      47 0000001E 0002      offset 0x1E, symbol 2  (the ffffff04 operand)
 *      47 00000036 0001      offset 0x36, symbol 1  (the gemdos_ call)
 *      47 00000046 0002      offset 0x46, symbol 2  (the ffffff04 store)
 *      40 00000064           offset 0x64, class 0   (the lsbrk_ call)
 *
 * and its symbol table is  0 sbrk_, 1 gemdos_, 2 _start_, 3 lsbrk_.
 * **Symbol 2 is `_start_'.**  The 7-byte / 5-byte relocation split of
 * db-tables.md 5.4 is confirmed a third time by the same four records.
 *
 * GENERAL RULE, worth more than this binary: in any of these base-0
 * disassemblies, an absolute-long operand of the form 0xFFFFFFxx is a
 * reference to the program's own GEMDOS basepage at offset xx-0x100,
 * emitted from BASEPAGE.H's BP macro.  It is never an I/O address.
 */

#ifndef BASEPAGE_H
#define BASEPAGE_H
typedef struct {                /* disk1/BASEPAGE.H, quoted for offsets */
    long p_lowtpa, p_hitpa, p_tbase, p_tlen;
    long p_dbase, p_dlen, p_bbase, p_blen;
    long p_fxx0, p_parent, p_fxx1, p_env;
    long p_fxx2[16];                            /* 0x30 .. 0x67 */
    long p_saved0, p_savea3, p_savea4, p_savea5;
    long p_savea6;              /* 0x78 */
    long p_saveusp;             /* 0x7C */
    char p_cmdlin[128];
} BASEPAGE;
extern BASEPAGE _start[];
#define BP      (&_start[-1])
#endif

/* Globals this range needs that no earlier section named. */
FILE           *auxfp;          /* 0x00A070  never written; see 20.4  [V] */
char           *_progname;      /* DATA 0x009DFC, set by crt0 0x000046[V] */
long            savedbpa6;      /* 0x00A358  BP->p_savea6 while a child
                                 *           is alive                 [V] */
long            savedbpusp;     /* 0x00A35C  BP->p_saveusp likewise   [V] */
long            gdosret;        /* 0x00A460  the private trap-#1 slot [V] */

/* Forward declarations for this range. */
void  putmapaddr();                                        /* [V] 0x003AFA */
int   xfer();                                           /* [V] 0x004370 */
void  byteswap();                                       /* [V] 0x004318 */
struct map *mapfind();                                  /* [V] 0x004430 */
void  printval();                                       /* [V] 0x004A60 */
void  printval20();                                     /* [V] 0x004A8A */
void  initvectab();                                     /* [V] 0x004E78 */
int   faultcode();                                      /* [V] 0x004EF8 */
void  cstart();                                         /* [V] 0x004F84 */
void  etvterm();                                        /* [V] 0x00501C */
int   strprefix();                                      /* [V] 0x005040 */
char *lsbrk();                                          /* [V] 0x005554 */
int   memput();                                         /* [S] 0x000B40 */
long  gemdos();         /* the library trap-#1 thunk, 0x007FC4         */
long  gdostrap();       /* DB's private trap-#1 thunk, 0x005628        */
long  longmul(), longdiv(), ulongmul();  /* 0x8028 0x7FE4 0x8108      */
extern char _ctype[];   /* DATA 0x0099FC, indexed [c+1]                */

/*
 * FILE._fd is the last byte of the 26-byte target FILE (STDIO.H).  The
 * host's FILE has no such member, so the target's offset is spelled out.
 */
#define FILE_FD(fp)     (*((char *)(fp) + 0x17))
int   dotrap();                                         /* libc 0x0073E0 */


/* ----------------------------------------------------------------------
 * 31.  THE ADDRESS-MAP PRINTER
 * -------------------------------------------------------------------- */

/*
 * 31.1  LANDMARK CORRECTION.                                        [V]
 *
 * The brief for this range said mapprint() at 0x0039F0 uses the format
 * "%-14s %s" at DATA 0x9631.  It does not.  0x9631 has exactly one
 * reference in TEXT, 0x002D48, inside doformat(); mapprint() uses
 * "%s" 0x9704, " == %s" 0x9707, "\n" 0x970E, "[" 0x9710, ", " 0x9712,
 * "] => " 0x9715 and " (%d)\n" 0x971B.  Its output per region is
 *
 *      Instruction space == Data space
 *      [000000, 002000] => 00001c (0)
 *
 * i.e. lo, hi, file offset, handle.  Consecutive spaces that share one
 * region list are collapsed onto the heading line with " == ", which is
 * how the two identical heads at 0xA086 and 0xA08A print once.
 */
void
mapprint()                                              /* [V] 0x0039F0 */
{
    register int i;                                     /* d7 */
    register struct map *m;                             /* a5 */

    for (i = 0; i < 3; i++) {
        if ((m = maps[i]) == 0)
            continue;
        dbprintf("%s", spacename[i]);
        while (i < 2 && maps[i + 1] == m) {             /* 0x003A3A */
            i++;
            dbprintf(" == %s", spacename[i]);
        }
        dbprintf("\n");
        for (; m != 0; m = m->m_next) {
            dbprintf("[");
            putmapaddr(m->m_base);
            dbprintf(", ");
            putmapaddr(m->m_hi);
            dbprintf("] => ");
            putmapaddr(m->m_off);
            dbprintf(" (%d)\n", m->m_flags);   /* the handle, 20.4 */
            if (intrcheck())                            /* 0x003AE2 */
                return;
        }
    }
}

/*
 * Print one map address, with the two sentinels spelled out.  [V] 0x003AFA
 * LONG_MIN prints as eight '-' and LONG_MAX as eight '+', which is how
 * the all-of-memory region installed by startproc() (base 0,
 * len 0x7FFFFFFF) reads on screen.  Note the direct putc() to stdout:
 * this is the only place in DB that bypasses dbprintf().
 */
void
putmapaddr(v)
    long v;
{
    register int c;                                     /* d7 */
    register int n;                                     /* d6 */

    if (v != 0x80000000L && v != 0x7FFFFFFFL) {
        dbprintf("%06lx", v);
        return;
    }
    c = (v == 0x80000000L) ? '-' : '+';
    for (n = 8; n != 0; n--)
        putc(c, stdout);
}


/* ----------------------------------------------------------------------
 * 32.  THE EXPRESSION EVALUATOR -- the bodies section 9 left as prose
 *
 * The three dispatch tables are already decoded in db-tables.md 5.7 and
 * every entry there is confirmed by this transcription.  Two additions:
 *
 *  - the ',' and '.' slots of the binary table (indices 2 and 4) are
 *    UNREACHABLE, not merely unimplemented.  The binary switch is only
 *    entered when (tok & 0xFF00) > prec, and lex() gives class 0x100 or
 *    0x200 to exactly `+ - * /'.  ',' comes back as a class-0 token and
 *    '.' as -2, so neither can ever get there.  The two slots are dead
 *    code that the compiler emitted because the source wrote a
 *    contiguous `case '*' ... case '/'' range.                     [V]
 *  - `*expr' reads FOUR bytes, always, whatever the display size is
 *    (0x003CAE), and the space it reads from is the space carried by
 *    the operand, defaulting to 0 = data.                          [V]
 * -------------------------------------------------------------------- */

/*
 * Precedence climbing.  Returns 1 = a value is in *v, 0 = nothing was
 * typed (v->v_type set to 1), -1 = an error was reported.  [V] 0x003BBE
 */
int
eval(v, prec)
    struct val *v;
    int prec;
{
    register struct val *rhs;   /* a4 -> &tmp                           */
    register struct val *lhs;   /* a5 -> v                              */
    struct val tmp;             /* -0x06(a6)                            */
    int tok;                    /* -0x08(a6)                            */
    int r;                      /* -0x0A(a6)                            */
    long ind;                   /* -0x0E(a6)                            */

    lhs = v;
    rhs = &tmp;

    tok = lex(lhs);                                     /* 0x003BD0 */
    if (tok != -2) {
        if (tok == -3)
            return -1;
        switch (tok & 0xFF) {           /* sparse, DATA 0x85C0     */
        case '(':                                       /* 0x003CE6 */
            if (eval(lhs, 0) <= 0)
                return -1;
            tok = lex((struct val *)0);
            if ((tok & 0xFF) != ')')
                goto missparen;
            break;
        case '*':                                       /* 0x003C92 */
            if (eval(lhs, 0x400) <= 0)
                return -1;
            dot = lhs->v_value;
            readtarget((lhs->v_type & 2) ? lhs->v_space : 0, &ind, 4);
            lhs->v_value = ind;
            lhs->v_type  = 2;
            lhs->v_space = 0;
            break;
        case '-':                                       /* 0x003C76 */
            if (eval(lhs, 0x400) <= 0)
                return -1;
            lhs->v_value = -lhs->v_value;
            break;
        case '~':                                       /* 0x003C54 */
            if (eval(lhs, 0x400) <= 0)
                return -1;
            lhs->v_value = ~lhs->v_value;
            break;
        default:                                        /* 0x003D12 */
            unlex(tok);
            lhs->v_type = 1;            /* nothing was typed        */
            return 0;
        }
    }

    for (;;) {                                          /* 0x003BF0 */
        tok = lex((struct val *)0);
        if ((tok & 0xFF00) <= prec) {                   /* 0x003C02 */
            unlex(tok);
            return 1;
        }
        switch ((tok & 0xFF) - '*') {   /* jump table, DATA 0x85DE  */
        case 0:                                         /* '*' 0x3D4E */
            if ((r = eval(rhs, 0x200)) <= 0)
                goto missopnd;
            lhs->v_value = longmul(lhs->v_value, &rhs->v_value);   /* 0x8028 */
            break;
        case 5:                                         /* '/' 0x3D78 */
            if ((r = eval(rhs, 0x200)) <= 0)
                goto missopnd;
            lhs->v_value = longdiv(lhs->v_value, &rhs->v_value);   /* 0x7FE4 */
            break;
        case 1:                                         /* '+' 0x3D9E */
            if ((r = eval(rhs, 0x100)) <= 0)
                goto missopnd;
            lhs->v_value += rhs->v_value;
            break;
        case 3:                                         /* '-' 0x3DC0 */
            if ((r = eval(rhs, 0x100)) <= 0)
                goto missopnd;
            lhs->v_value -= rhs->v_value;
            break;
        default:                        /* 2 = ',' and 4 = '.': dead */
            unlex(tok);                                 /* 0x003DE2 */
            error("Unimplemented operator");            /* DATA 0x9734 */
            return -1;
        }
    }

missopnd:                                               /* 0x003C20 */
    if (r != 0)                         /* already diagnosed        */
        return -1;
    error("Missing operand");                           /* DATA 0x974B */
    return -1;

missparen:                                              /* 0x003DF6 */
    unlex(tok);
    error("Missing ')'");                               /* DATA 0x9728 */
    return -1;
}

/*
 * The tokeniser.                                            [V] 0x003E1C
 * `v == 0' means "an operand here is a syntax error", which is how the
 * caller says it wants a punctuation token only.
 */
int
lex(v)
    struct val *v;
{
    register int c;                                     /* d7 */

    for (;;) {
        c = getcmdchar();
        switch (c) {                    /* sparse, DATA 0x85F6      */
        case '\t':
        case ' ':
            continue;                                   /* 0x003E24 */
        case '*':
        case '/':
            return c | 0x200;                           /* 0x003E90 */
        case '+':
        case '-':
            return c | 0x100;                           /* 0x003E98 */
        case '.':                                       /* 0x003E46 */
            if (v == 0) {
                error("Missing opr before '.'");        /* DATA 0x975B */
                ungetcmdchar(c);
                return -3;
            }
            v->v_type  = 2;
            v->v_space = curspace;                      /* 0xA268 */
            v->v_value = dot;                           /* 0xA288 */
            return -2;
        default:                                        /* 0x003EA0 */
            if (c >= '0' && c <= '9')
                return number(v, c);
            if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_')
                return symbolref(v, c);
            return c;                   /* class 0                  */
        }
    }
}

/* Push a token back.  Operand and error tokens have consumed nothing
 * that needs pushing.                                      [V] 0x003EF4 */
void
unlex(tok)
    int tok;
{
    if (tok == -3 || tok == -2)
        return;
    ungetcmdchar(tok & 0xFF);
}

/*
 * A numeric literal.                                        [V] 0x003F1E
 *
 * `0x' is hex, a bare leading `0' is octal -- unless the character after
 * it is '|' (0x7C), in which case the base stays 10.  db-tables.md 5.7
 * records that oddity and declines to explain it; this transcription
 * agrees with it byte for byte and also declines.  Note the accumulator
 * multiply goes through the UNSIGNED long primitive at 0x008108, so
 * `0xffffffff' parses without complaint.
 *
 * The digit decode is three subtractions in a fixed order and it accepts
 * more than it should: 'g'..'z' yield 16..35 and 'G'..'Z' yield 16..35,
 * which are then rejected only by the `base <= digit' test.  So `0x1g'
 * stops at 'g' rather than diagnosing it, and there is no "bad digit"
 * message anywhere.
 */
int
number(v, c0)
    struct val *v;
    int c0;
{
    register int  c;                                    /* d7 */
    register long acc;                                  /* d6 */
    register int  digit;                                /* d5 */
    register int  base;                                 /* d4 */

    c   = c0;
    acc = 0;
    base = 10;

    if (v == 0) {
        error("Missing opr before number");             /* DATA 0x9772 */
        ungetcmdchar(c);
        return -3;
    }
    if (c == '0') {                                     /* 0x003F52 */
        c = getcmdchar();
        if (c == 'x')
            base = 16;
        else {
            ungetcmdchar(c);
            if (c != '|')                               /* 0x003F74 */
                base = 8;
        }
    } else
        ungetcmdchar(c);

    for (;;) {                                          /* 0x003F88 */
        c = getcmdchar();
        if ((digit = c - 'W') < 10)                     /* 'a' -> 10 */
            if ((digit = c - '7') < 10)                 /* 'A' -> 10 */
                if ((digit = c - '0') < 0 || digit > 9)
                    break;
        if (base <= digit)
            break;
        acc = ulongmul((long)base, acc) + digit;           /* 0x008108 */
    }
    ungetcmdchar(c);
    v->v_type  = 0;                     /* a constant               */
    v->v_value = acc;
    return -2;
}

/* An identifier.                                            [V] 0x003FFE */
int
symbolref(v, c)
    struct val *v;
    int c;
{
    ungetcmdchar(c);
    if (v == 0) {
        error("Missing opr before symbol");             /* DATA 0x978C */
        return -3;
    }
    if (readsymname(v) == 0)
        return -3;
    return -2;
}

/*
 * Read an identifier and resolve it.                        [V] 0x004474
 *
 * IMPORTANT STRUCTURAL POINT, and a correction to section 4: there is no
 * separate symvalue() at 0x0044F0.  0x0044F0 is the middle of THIS
 * function; the 12-way storage-class dispatch (db-tables.md 6.1) is at
 * 0x004530, inside it.
 *
 * The name buffer handed to the three lookup helpers is not a char[16]:
 * it is a whole 22-byte `struct sym' built on the stack, so a helper
 * that recognises the name fills in s_type and s_value in place.  That
 * is why the helpers take one argument and yet return two values, and it
 * is why the on-disk symbol record and the lookup interface are the same
 * shape.  Frame: struct sym at -0x16, save area at -0x1E.
 */
int
readsymname(v)
    struct val *v;
{
    register int n;                                     /* d7 */
    register int c;                                     /* d6 */
    struct sym s;                                       /* -0x16(a6) */

    n = 0;
    for (;;) {                                          /* 0x00447E */
        c = getcmdchar();
        if (c & 0xFF80)
            break;
        if (!(_ctype[c + 1] & 0x0B) && c != '_')        /* DATA 0x99FC */
            break;                      /* 0x01 upper|0x02 lower|0x08 digit */
        if (n < 16)
            s.s_name[n++] = c;
    }
    ungetcmdchar(c);
    while (n < 16)
        s.s_name[n++] = 0;

    if (!lookup_pseudo(&s)              /* 0x00457E  d / i / u      */
     && !lookup_reg(&s)                 /* 0x000376  pc sp sr dn an */
     && !lookup_symtab(&s)) {           /* 0x00466E  the object     */
        error("Symbol not found");                      /* DATA 0x97A9 */
        return 0;
    }

    switch (s.s_type & 0x0F) {          /* jump table, DATA 0x8626  */
    case 0: case 1: case 2:                             /* 0x00453C */
        v->v_space = 1;                 /* instruction space        */
        v->v_type  = 2;
        break;
    case 3: case 4: case 5: case 9:                     /* 0x004544 */
        v->v_space = 0;                 /* data space               */
        v->v_type  = 2;
        break;
    case 11:                                            /* 0x004556 */
        v->v_space = 2;                 /* user area                */
        v->v_type  = 2;
        break;
    case 10:                                            /* 0x00454E */
        error("Symbol not defined");                    /* DATA 0x97BA */
        return 0;
    default:                            /* 6, 7, 8 -- 0x004568     */
        break;                          /* value only, type left 0  */
    }
    v->v_value = s.s_value;
    return 1;
}

/*
 * The three single-letter address-space pseudo-symbols.     [V] 0x00457E
 * `d', `i' and `u' each evaluate to address 0 in their space, which is
 * what makes `d' usable as a bare space qualifier.  Guarded on
 * s_name[1] == 0, so `di' is not one of these.
 */
int
lookup_pseudo(s)
    struct sym *s;
{
    if (s->s_name[1] != 0)
        return 0;
    switch (s->s_name[0]) {             /* sparse, DATA 0x8656      */
    case 'd':  s->s_type = 3;  break;                   /* 0x0045B4 */
    case 'i':  s->s_type = 0;  break;                   /* 0x0045BC */
    case 'u':  s->s_type = 11; break;                   /* 0x0045C2 */
    default:   return 0;
    }
    s->s_value = 0;
    return 1;
}

/*
 * Look a name up in the object's symbol table.              [V] 0x00466E
 * (Section 4 declares this twice, as lookupname() at "0x00467C" and as
 * lookup_symtab() at 0x00466E.  One function; 0x00467C is its call to
 * symhash().)
 *
 * The two-pass rule is exact: the first EXACT hit wins immediately, an
 * underscore-only hit is remembered in `best' and used only if the scan
 * finishes without an exact hit.  Both copies are 22-byte struct
 * assignments open-coded as dbra loops (0x0046EC, 0x00470C, 0x00472C).
 */
int
lookup_symtab(s)
    struct sym *s;
{
    register int found;                                 /* d7 */
    register int hash;                                  /* d4 */
    register long n;                                    /* d6 */
    register struct symx *x;                            /* a5 */
    struct sym cand;                                    /* -0x16(a6) */
    struct sym best;                                    /* -0x2C(a6) */
    int r;                                              /* d5 */

    found = 0;
    hash  = symhash(s->s_name);                         /* 0x00467C */
    for (n = nsyms, x = symx; n-- != 0; x++) {
        if (symx != 0 && x->x_hash != hash)             /* 0x0046A4 */
            continue;
        if (readsym(&cand, (int)(x - symx)))            /* 0x0046C4 */
            return 0;
        r = symcmp(s->s_name, cand.s_name);             /* 0x00474A */
        if (r > 0) {
            *s = cand;
            return 1;
        }
        if (r < 0) {
            best  = cand;
            found = 1;
        }
    }
    if (found) {
        *s = best;
        return 1;
    }
    return 0;
}

/*
 * Compare a typed name with a symbol-table name.            [V] 0x00474A
 *  1  identical (or identical through 16 characters)
 * -1  the table name is the typed name plus one trailing '_', and the
 *     typed name does not itself end in '_'
 *  0  no match
 * This is the whole of MWC's C-identifier convention: cc2 appends '_' to
 * every C name, so `main' has to find `main_', but `main_' typed
 * explicitly must not match `main__'.
 */
int
symcmp(user, tabl)
    char *user, *tabl;
{
    register int n;                                     /* d7 */
    register char *u;                                   /* a5 */
    register char *t;                                   /* a4 */

    n = 16;
    u = user;
    t = tabl;
    for (;;) {
        if (*u == *t++) {                               /* 0x004764 */
            if (*u++ == 0)
                return 1;
            if (--n == 0)
                return 1;
            continue;
        }
        if (*t != 0 || t[-1] != '_')                    /* 0x004768 */
            return 0;
        if (*u != 0 || u[-1] == '_')                    /* 0x004776 */
            return 0;
        return -1;
    }
}

/*
 * Find the symbol nearest below an address.                 [V] 0x004798
 * Confirms db-tables.md 5.6 exactly: classes 0-2 are eligible when
 * space != 0, classes 3-5 when space != 1, everything else never.  So
 * space 0 sees data symbols, space 1 sees text symbols and space 2 (the
 * user area) sees both.
 *
 * NOTE the `best != 0' guard: a symbol whose value is 0 can never be
 * chosen as the best candidate, so address 0 never resolves
 * symbolically.  And when symx is NULL the loop reads every record off
 * the file instead, which is the -k / no-index path.
 */
int
lookupaddr(space, addr, s)
    int space;
    long addr;
    struct sym *s;
{
    register long best;                                 /* d3 */
    register int  besti;                                /* d4 */
    register int  i;                                    /* d7 */
    register long val;                                  /* d6 */
    register int  type;                                 /* d5 */
    register struct symx *x;                            /* a5 */
    struct sym tmp;                                     /* -0x16(a6) */

    strncpy(s->s_name, "", 16);                         /* DATA 0x97D2 */
    if (symfp == 0)
        return 0;
    best  = 0;
    besti = -1;
    for (i = 0, x = symx; (long)i < nsyms; i++, x++) {
        if (symx != 0) {
            val  = x->x_value;
            type = x->x_type;
        } else {
            if (readsym(&tmp, i))
                return 0;
            val  = tmp.s_value;
            type = tmp.s_type;
        }
        switch (type & 0x0F) {          /* jump table, DATA 0x866E  */
        case 0: case 1: case 2:                         /* 0x004826 */
            if (space == 0)
                continue;
            break;
        case 3: case 4: case 5:                         /* 0x004832 */
            if (space == 1)
                continue;
            break;
        default:
            continue;
        }
        if (val > addr)
            continue;
        if (best != 0 && best >= val)
            continue;
        best  = val;
        besti = i;
    }
    if (besti < 0)
        return 0;
    if (readsym(s, besti))
        return 0;
    return 1;
}

/*
 * Format an address as "symbol+offset", or plain, into buf.  [V] 0x0045D2
 * Returns a pointer to the terminating NUL.
 *
 * A VERIFIED 16-BIT TRUNCATION, recorded because it is a real limit and
 * not a transcription slip.  0x0045FE reads the LOW WORD of `addr' and
 * zero-extends it (move.w 0x10(a6),d0 / swap / clr.w / swap) before
 * subtracting the symbol's value:
 *
 *      off = (unsigned)addr - s.s_value;
 *
 * With 16-bit int that is exactly what K&R C means by the cast, so the
 * source almost certainly wrote it.  The consequence is that symbolic
 * display only works while both the address and the symbol live in the
 * bottom 64K of the space; above that the (unsigned)off > maxoff test
 * fails and the address prints as bare hex.  Harmless, and invisible on
 * small programs, which is presumably why it shipped.
 *
 * `maxoff' < 0 disables the lookup entirely, which is how a caller asks
 * for plain hex through the same entry point.
 */
char *
symaddr(buf, space, addr, maxoff)
    char *buf;
    int space;
    long addr;
    int maxoff;
{
    register char *p;                                   /* a5 */
    struct sym s;                                       /* -0x18(a6) */
    int off;                                            /* -0x02(a6) */

    p = buf;
    if (maxoff < 0)
        goto plain;
    if (!lookupaddr(space, addr, &s))                   /* 0x0045F0 */
        goto plain;
    off = (int)((unsigned long)(unsigned short)addr - s.s_value);
    if ((unsigned)off > (unsigned)maxoff)
        goto plain;

    sprintf(p, "%.*s", 16, s.s_name);                   /* DATA 0x97CD */
    while (*p)
        p++;
    if (off) {
        *p++ = '+';
        putlong(p, (long)(unsigned)off);
    }
    while (*p)
        p++;
    return p;

plain:                                                  /* 0x004616 */
    putlong(p, addr);
    while (*p)
        p++;
    return p;
}

/* symaddr() into linebuf, then print it.                    [V] 0x004266 */
void
printaddr(space, addr, maxoff)
    int space;
    long addr;
    int maxoff;
{
    register char *p;                                   /* a5 */

    p = symaddr(linebuf, space, addr, maxoff);
    *p = 0;
    dbprintf("%s", linebuf);                            /* DATA 0x97A6 */
}


/* ----------------------------------------------------------------------
 * 33.  THE COMMAND-INPUT STACK
 *
 * DB has no `source' command and no macro facility, but it does have a
 * stack of input sources, and that is how breakpoint command strings,
 * the -e argument and the ":x" display command are executed: the string
 * is pushed as a source and the ordinary command loop reads it.
 * 0x004138 pushes a string, 0x004170 pushes a FILE, getcmdchar() pops
 * exhausted sources and free()s them.
 * -------------------------------------------------------------------- */

void
pushstring(s)                                           /* [V] 0x004138 */
    char *s;
{
    register struct input *p;                           /* a5 */

    p = (struct input *)dbmalloc(10);
    p->i_next = inputs;
    p->i_kind = 2;
    p->i_ptr  = s;
    inputs = p;
}

void
pushfile(fp)                                            /* [V] 0x004170 */
    FILE *fp;
{
    register struct input *p;                           /* a5 */

    p = (struct input *)dbmalloc(10);
    p->i_next = inputs;
    p->i_kind = 1;
    p->i_ptr  = (char *)fp;
    inputs = p;
}

/*
 * One character of command input.                           [V] 0x0041A8
 *
 * Returns -1 when the stack is empty.  EOF on a pushed FILE closes it
 * and pops; EOF on *stdin* is where ^C and end-of-input are
 * distinguished: if an interrupt is pending, retry (the read was aborted
 * by the signal); otherwise quit() the debugger.  That is the only exit
 * path out of DB other than the `q' command and fileerror().
 *
 * Note the pop uses the global head rather than the local pointer
 * (0x004230 movea.l $a07e,a0), which is equivalent here but is what a
 * source that wrote `inputs = inputs->i_next; free(p);' would produce.
 */
int
getcmdchar()
{
    register int c;                                     /* d7 */
    register struct input *p;                           /* a5 */

    if (pushback) {                                     /* 0xA26E */
        c = pushback;
        pushback = 0;
        return c;
    }
    for (;;) {
        if ((p = inputs) == 0)
            return -1;
        if (p->i_kind == 2) {                           /* a string */
            c = *(char *)p->i_ptr;
            p->i_ptr++;
            if (c != 0)
                return c;
        } else if (p->i_kind == 1) {                    /* a stream */
            c = getc((FILE *)p->i_ptr);
            if (c != -1)
                return c;
            if ((FILE *)p->i_ptr == stdin) {            /* DATA 0x9D58 */
                if (intrcheck())                        /* 0x004214 */
                    continue;
                quit();                                 /* 0x00421E */
            }
            fclose((FILE *)p->i_ptr);
        }
        inputs = inputs->i_next;
        free((char *)p);
        }
}

/* The single-character pushback slot.                       [V] 0x004256 */
void
ungetcmdchar(c)
    int c;
{
    pushback = c;
}

/*
 * Read a format string, or take a default.                  [V] 0x0040D0
 *
 * CORRECTION to section 6, which declared `char *getfmt()'.  It returns
 * nothing -- d0 is '\n' on exit by accident -- and it does not return a
 * buffer either: it writes into `linebuf' (0xA0A6) and every caller
 * reads linebuf afterwards.  The prototype above has been changed and
 * this note recorded rather than the old line deleted.
 *
 * Two details that matter to whoever reimplements the format language:
 *  - a completely empty line (the first character is '\n') substitutes
 *    the caller's default string, then appends '\n' (0x004120);
 *  - '\' is a one-character escape whose ONLY effect is to protect the
 *    next character from being seen as the end of the string: backslash
 *    before '\n' or before '\\' is swallowed, backslash before anything
 *    else is KEPT, so "\t" reaches doformat() as two characters.
 *    Backslash-newline therefore embeds a real newline in the format and
 *    keeps reading the next input line -- a line continuation.
 */
void
getfmt(dflt)
    char *dflt;
{
    register int c;                                     /* d7 */
    register char *p;                                   /* a4 */
    register char *s;                                   /* a5 */

    s = dflt;
    p = linebuf;                                        /* 0xA0A6 */

    c = getcmdchar();
    if (c == '\n') {                                    /* 0x0040EA */
        while (*s)
            *p++ = *s++;
    } else {
        while (c != '\n') {                             /* 0x0040F0 */
            if (c == '\\') {
                c = getcmdchar();
                if (c != '\n' && c != '\\')
                    *p++ = '\\';
            }
            *p++ = c;
            c = getcmdchar();
        }
    }
    *p++ = '\n';
    *p = 0;
}


/* ----------------------------------------------------------------------
 * 34.  TARGET ACCESS -- the whole path, four functions
 *
 * There is exactly one route from a command to the debuggee's memory and
 * it is these four.  Nothing in DB addresses the target any other way
 * except startchild()'s one direct call to the memory writer.
 * -------------------------------------------------------------------- */

int
readtarget(space, buf, n)                               /* [V] 0x0042AC */
    int space;
    char *buf;
    int n;
{
    if (!xfer(space, buf, n, 0))
        return 0;
    byteswap(buf, n);
    return 1;
}

int
writetarget(space, buf, n)                              /* [V] 0x0042E6 */
    int space;
    char *buf;
    int n;
{
    byteswap(buf, n);
    return xfer(space, buf, n, 1);
}

/*
 * The `o' option.                                           [V] 0x004318
 * 0x004324 is the ONLY read of DATA 0x93B0 in the binary (the only write
 * is the `o' command at 0x0034BC), so this is the whole of the
 * byte-order feature: when it is 1 and the count is even, adjacent bytes
 * are exchanged pairwise on the way in AND on the way out.  An odd count
 * is silently left alone, which means `o' has no effect at all on a
 * byte-sized display.
 *
 * The loop counter is compared unsigned (bcc at 0x00433E), so a negative
 * count would run away; no caller passes one.
 */
void
byteswap(buf, n)
    char *buf;
    int n;
{
    register char *p;                                   /* a5 */
    register int i;                                     /* d7 */
    register int t;                                     /* d6 */

    if (swapopt != 1)                                   /* DATA 0x93B0 */
        return;
    if (n & 1)
        return;
    p = buf;
    for (i = 0; (unsigned)i < (unsigned)n; i += 2) {
        t = p[i];
        p[i] = p[i + 1];
        p[i + 1] = t;
    }
}

/*
 * Move n bytes between `dot' and buf, across as many map regions as it
 * takes.                                                   [V] 0x004370
 *
 * The address is the global `dot' (0xA284) and the transfer ADVANCES it
 * by the full count on success (0x00441E) -- but note it advances by the
 * requested n, not by what was moved, and only if the whole transfer
 * succeeded.  A partial transfer returns 0 with dot unchanged and buf
 * already partly filled.
 *
 * TWO THINGS RECORDED AS FOUND [V]:
 *  - mapadd() stores base+len at +0x08, so m_hi is one PAST the region;
 *    mapfind() honours that (addr < m_hi) but the clip here computes
 *    m_hi - addr + 1, one byte too many.  A transfer that starts inside
 *    a region and ends exactly at its boundary therefore reads one byte
 *    from beyond it through the same handler.  Section 20.4 read the +1
 *    as evidence that m_hi is inclusive; the allocator says otherwise,
 *    so this is a genuine off-by-one, not a naming question.
 *  - 0x0043DA does `tst.w $a298' inside the loop and throws the
 *    condition codes away: dead code, as section 8's closing notes say.
 */
int
xfer(space, buf, n, wflag)
    int space;
    char *buf;
    int n;
    int wflag;
{
    register int nleft;                                 /* d6 */
    register int chunk;                                 /* d7 */
    register struct map *m;                             /* a5 */
    register int (*fn)();                               /* a4 */
    long addr;                                          /* -0x04(a6) */

    nleft = n;
    addr  = dot;                                        /* 0xA284 */
    while (nleft) {
        if ((m = mapfind(space, addr)) == 0)
            return 0;
        chunk = nleft;
        if ((unsigned long)(addr + chunk) > (unsigned long)m->m_hi)
            chunk = (int)(m->m_hi - addr + 1);          /* 0x0043B6 */
        fn = wflag ? m->m_put : m->m_get;
        /* m_flags is the HANDLE: it is the callbacks' first argument. */
        if ((*fn)(m->m_flags, m->m_off + (addr - m->m_base), buf, chunk) == 0)
            return 0;
        buf   += chunk;
        addr  += chunk;
        nleft -= chunk;
    }
    dot += n;
    return 1;
}

/* First region of `space' containing addr.                  [V] 0x004430 */
struct map *
mapfind(space, addr)
    int space;
    long addr;
{
    register struct map *m;                             /* a5 */

    for (m = maps[space]; m != 0; m = m->m_next)
        if (m->m_base <= addr && addr < m->m_hi)
            break;
    return m;
}

/*
 * The file-backed map handlers.                    [V] 0x004874 / 0x0048C6
 * These are the two routines mapinit() installs at +0x10 and +0x14 and
 * they never appear in funcmap because they are only ever reached
 * through those slots.  Signature, from the call site 0x0043EE:
 *
 *      int (*)(int handle, long off, char *buf, int n)
 *
 * `handle' selects the stream, and section 20.4's finding stands: BSS
 * 0xA070 is never written, so a nonzero handle selects a NULL FILE *.
 * mapinit() passes 0 for both of its regions (0x000174, 0x00019A), so
 * the dead branch is never taken from that path.
 *
 * mapput() flushes after every write (0x006DC6) -- the debugger never
 * leaves a modified target byte sitting in a stdio buffer.
 */
int
mapget(handle, off, buf, n)                             /* [V] 0x004874 */
    int handle;
    long off;
    char *buf;
    int n;
{
    register FILE *fp;                                  /* a5 */

    fp = handle ? auxfp : objfp;                        /* 0xA070 : 0xA074 */
    fseek(fp, off, 0);
    return fread(buf, n, 1, fp);
}

int
mapput(handle, off, buf, n)                             /* [V] 0x0048C6 */
    int handle;
    long off;
    char *buf;
    int n;
{
    register FILE *fp;                                  /* a5 */

    fp = handle ? auxfp : objfp;
    fseek(fp, off, 0);
    if (fwrite(buf, n, 1, fp) == 0)
        return 0;
    if (fflush(fp) == -1)                               /* 0x006DC6 */
        return 0;
    return 1;
}


/* ----------------------------------------------------------------------
 * 35.  DIAGNOSTICS AND NUMBER OUTPUT
 *
 * `%r' IS THE POINT OF THIS SECTION.  MWC's _doprnt implements a
 * conversion `%r' that takes a POINTER TO AN ARGUMENT LIST whose first
 * element is itself a format string, and that is how every varargs
 * routine in DB is written:
 *
 *      f(fmt, a, b, c) char *fmt; { fprintf(stderr, "%r", &fmt); }
 *
 * `&fmt' is the address of the first argument on the caller's stack, so
 * `%r' re-enters the formatter on the caller's own list.  It is the 1986
 * answer to <varargs.h>, it is in the conversion table at DATA 0x86BE
 * (db-tables.md 6), and it explains four functions here at a stroke.
 * -------------------------------------------------------------------- */

/* Fatal: report and exit(1).                                [V] 0x004966 */
void
fileerror(fmt)
    char *fmt;
{
    fprintf(stderr, "%r", &fmt);                        /* DATA 0x97DD */
    putc('\n', stderr);
    exit(1);
}

/* Non-fatal, printed immediately.                           [V] 0x0049EE */
void
errorf(fmt)
    char *fmt;
{
    fprintf(stderr, "%r", &fmt);                        /* DATA 0x97FB */
    putc('\n', stderr);
}

/*
 * The ed-style error.                                       [V] 0x004A22
 * Confirms section 20.1 independently: the message is stored, a bare
 * "?\n" is printed, and the `?' command (0x0031F6) prints the stored
 * pointer with "%s" (DATA 0x9645).
 */
void
error(msg)
    char *msg;
{
    lasterror = msg;                                    /* 0xA096 */
    fprintf(stderr, "?\n");                             /* DATA 0x97FE */
}

/* Breakpoint diagnostics.                                   [V] 0x0049A6
 * Three separate calls rather than one format, because the address is
 * printed with "%08lx" while the caller's text is a plain string. */
void
bperror(addr)
    long addr;
{
    fprintf(stderr, "Breakpoint error at ");            /* DATA 0x97E0 */
    fprintf(stderr, "%08lx", addr);                     /* DATA 0x97F5 */
    putc('\n', stderr);
}

/*
 * dbprintf(), TEXT 0x004A46, 29 callers, is the same one-liner:
 *
 *      dbprintf(fmt, ...)  char *fmt;
 *      { printf("%r", &fmt); }                 0x004A4A, DATA 0x9801
 *
 * It goes to stdout, unbuffered by nothing in particular; section 7
 * declares it int, which is why no body appears here.  [V]
 */

/*
 * Format a long in the current output radix.                [V] 0x004AB4
 *
 * SETTLES THE `n' / `o' QUESTION FROM THE BRIEF.  0x004AC0 is the only
 * read of DATA 0x93B2 in TEXT and it is here, in the OUTPUT path.  The
 * `n' command (0x003458) writes 0x93B2 at 0x00362E and its own
 * diagnostics call it an input base; they are wrong.  Nothing in
 * number() (0x003F1E) consults 0x93B2 at all -- input radix is fixed at
 * 10 with 0x/0 prefixes.
 *
 * Three radices are implemented and the 9-entry jump table
 * (db-tables.md 6) makes every other value PRINT NOTHING, silently, so
 * `2n' leaves every subsequent address blank.  A negative value always
 * prints in decimal (0x004ACC), which is what stops -1 appearing as
 * 0xffffffff.
 *
 * Returns a pointer to the terminating NUL -- except in the
 * print-nothing case, where the ++ in the scan loop runs before the
 * first test and the result is buf+1, one past the NUL.
 */
char *
putlong(buf, v)
    char *buf;
    long v;
{
    register int base;                                  /* d7 */
    register char *p;                                   /* a5 */

    p    = buf;
    base = radix;                                       /* DATA 0x93B2 */
    if (v < 0)
        base = 10;
    switch (base) {                     /* jump table, DATA 0x8686  */
    case 8:   sprintf(p, "0%lo",  v);  break;           /* DATA 0x980A */
    case 10:  sprintf(p, "%ld",   v);  break;           /* DATA 0x980F */
    case 16:  sprintf(p, "0x%lx", v);  break;           /* DATA 0x9813 */
    default:  break;                                    /* 0x004B16 */
    }
    while (*++p)
        ;
    return p;
}

/*
 * putlong() into a local buffer, then print it.     [V] 0x004A60 / 0x004A8A
 * Two functions, same three statements, different buffer sizes (40 and
 * 20 bytes) and their own private copies of "%s" at DATA 0x9804 and
 * 0x9807.  Duplicate literals like that are how you tell that MWC's
 * compiler pools nothing: two identical string constants in one
 * translation unit still get two addresses.
 *
 * 0x004A8A does not appear in funcmap, so funcmap credits its 84 bytes
 * to 0x004A60 -- exactly the size-column failure mode BRIEF.md warns
 * about.  0x004A60's real size is 42 bytes.
 */
void
printval(v)                                             /* [V] 0x004A60 */
    long v;
{
    char buf[40];                                       /* -0x28(a6) */

    putlong(buf, v);
    dbprintf("%s", buf);
}

void
printval20(v)                                           /* [V] 0x004A8A */
    long v;
{
    char buf[20];                                       /* -0x14(a6) */

    putlong(buf, v);
    dbprintf("%s", buf);
}

/* Allocate or die.                                          [V] 0x004932 */
char *
dbmalloc(n)
    int n;
{
    register char *p;                                   /* a5 */

    if ((p = malloc(n)) == 0)
        fileerror("No memory");                         /* DATA 0x97D3 */
    return p;
}


/* ----------------------------------------------------------------------
 * 36.  RUNNING THE CHILD
 *
 * Section 8 describes this machinery correctly in prose.  What follows
 * are the bodies, plus four things the prose did not have.
 * -------------------------------------------------------------------- */

/*
 * 36.1  ONE-TIME INITIALISATION.                            [V] 0x004E78
 *
 * Section 3 declares 0x004E78 as `symspace()'.  It has nothing to do
 * with symbols or spaces.  It does two unrelated things, once, from
 * setup() (0x001640):
 *
 *  (a) re-opens DB's own stdin, stdout and stderr onto fresh
 *      descriptors with dup(), by patching FILE._fd in place (byte
 *      +0x17 of each FILE; STDIO.H confirms _fd is the last member).
 *      That vacates descriptors 0, 1 and 2 for the child, and resume()
 *      dup2()s them back down when the child dies (0x005452).
 *  (b) walks the exception-vector table at DATA 0x981A and ORs
 *      (vecnum << 24) into each handler address, which is the trick
 *      db-tables.md 8.2 describes.  The walk stops at vecnum 0x102, so
 *      the etv_term entry -- the last live one -- is deliberately left
 *      un-tagged: 0x00501C does not need to know a vector number.
 */
struct vec {                    /* 10 bytes; DATA 0x981A, 21 live   [V] */
    short   v_num;
    long    v_old;
    long    v_new;
};

void
initvectab()                                            /* [V] 0x004E78 */
{
    register int num;                                   /* d7 */
    register struct vec *v;                             /* a5 */

    FILE_FD(stdin)  = dup(FILE_FD(stdin));                      /* 0x9D6F */
    FILE_FD(stdout) = dup(FILE_FD(stdout));                     /* 0x9D89 */
    FILE_FD(stderr) = dup(FILE_FD(stderr));                     /* 0x9DA3 */

    for (v = (struct vec *)0x981A; (num = v->v_num) != 0x102; v++)
        v->v_new |= (long)num << 24;                    /* 0x004EE4 */
}

/*
 * 36.2  THE REPORTED FAULT.                                 [V] 0x004EF8
 * Launders a trace trap into a breakpoint: if we asked for a single step
 * and got vector 9 (TRACE), report 0x2C (TRAP #12 = "Breakpoint")
 * instead, so the caller's breakpoint logic runs uniformly.  The fault
 * itself is the top byte of childctx.c_flt, i.e. BSS 0x9EA6.
 */
int
faultcode()
{
    if (lastrequest == 9 && *(char *)0x9EA6 == 9)       /* 0xA2A2 */
        return 0x2C;
    return *(char *)0x9EA6;
}

/*
 * 36.3  INSTALL / REMOVE THE VECTORS.                       [V] 0x004F24
 *
 *      instvec(on)
 *      {
 *          struct vec *v;
 *          if (on)
 *              for (v = vectab; v->v_num; v++)
 *                  v->v_old = Setexc(v->v_num, v->v_new);
 *          else
 *              for (v = vectab; v->v_num; v++)
 *                  Setexc(v->v_num, v->v_old);
 *      }
 *
 * Setexc is BIOS function 5 through the trap-#13 thunk at 0x007FD4.
 * Section 8 declares instvec() int; it returns nothing, so no body is
 * written here.  Note the loop bound is v_num == 0 (0x004F38), not
 * 0x102, so this one DOES cover the etv_term entry.  [V]
 */

/*
 * 36.4  THE LAUNCHER COROUTINE.                             [V] 0x004F84
 *
 * This is not called; it is *resumed*.  startchild() fabricates a stack
 * for it in BSS immediately below `savectx' and RTEs into it through the
 * exception stub.  It then spends the child's entire lifetime sitting
 * inside one GEMDOS Pexec call.
 *
 * Its two arguments arrive on that fabricated stack: name at +4 and the
 * 256-byte command-tail/environment buffer at +8, with a NULL return
 * address at +0.  The environment is that buffer + 0x80, so one
 * allocation carries the GEMDOS command tail (128 bytes) and the ARGV=
 * environment (the rest).
 *
 * The Pexec goes through DB's OWN trap-#1 thunk at 0x005628, not the
 * library's at 0x007FC4, because the library's single return-address
 * slot may already be in use by a GEMDOS call the debugger itself
 * suspended when it switched contexts.
 */
void
cstart(name, buf)
    char *name;
    char *buf;
{
    savectx = &childctx;                /* 0xA458 = 0x9E96          */
    nextctx = &dbctx;                   /* 0xA45C = 0xA2A4          */

    g29E = (long)(int)gdostrap(0x4B, 0, name, buf, buf + 0x80);  /* 0x005628 */

    savectx = &launchctx;               /* 0xA458 = 0xA2FE          */
    nextctx = &dbctx;
    dotrap(0, 0x2C);                    /* hand control back        */

    /* Only reachable if the switch above returned here, which cannot
     * happen while the stub is installed. */
    gemdos(9, "fatal: switch returned to cstart!");         /* DATA 0x9900 */
    instvec(0);
    exit(1);
}

/*
 * 36.5  etv_term.                                           [V] 0x00501C
 *
 * TOS calls the 0x102 vector when a process terminates.  All DB does
 * there is put back the two basepage words that GEMDOS clobbered while
 * DB's `_run' pointed at the child -- see section 30 for what those two
 * addresses actually are.  Guarded on relbias, so it is inert unless a
 * child was loaded.
 */
void
etvterm()
{
    if (relbias != 0) {                                 /* 0xA29A */
        BP->p_saveusp = savedbpusp;                     /* 0xFFFFFF7C */
        BP->p_savea6  = savedbpa6;                      /* 0xFFFFFF78 */
    }
}

/* DB's own prefix compare; the library has one at 0x0078E6 that this
 * does not use.  Returns 1 when pfx is a prefix of s.     [V] 0x005040 */
int
strprefix(s, pfx)
    char *s, *pfx;
{
    register int c;                                     /* d7 */
    register char *p;                                   /* a5 */
    register char *q;                                   /* a4 */

    p = s;
    q = pfx;
    while ((c = *q++) != 0)
        if (c != *p++)
            return 0;
    return 1;
}

/*
 * 36.6  LOAD AND STOP A CHILD.                              [V] 0x005072
 *
 * 702 bytes, the second largest function in DB, and it does six things.
 * Section 8's prose has them all; these are the details it lacked.
 *
 *  (1) It sizes ONE buffer for both the GEMDOS command tail and the
 *      environment: 0x80 for the tail, then "ARGV=" + argv[0] + every
 *      argument + a terminating NUL, plus every inherited environment
 *      entry except the parent's own ARGV=.  Rounded up to even.
 *
 *  (2) argv[0] for the child is `_progname' (DATA 0x9DFC) -- which crt0
 *      set to DB's OWN name out of DB's ARGV= entry (0x000046), or left
 *      pointing at the static default "CCAP" + 28 '?' at DATA 0x9E00 if
 *      DB was started without an ARGV= environment.  So the child sees
 *      the debugger's name as its argv[0], not its own.  Recorded as
 *      read; it is a bug, and an invisible one, because TOS programs
 *      rarely look.                                                [V]
 *
 *  (3) The GEMDOS tail length byte is written as 0x7F unconditionally
 *      (0x00516A) and the remainder of the 128 bytes is NUL-filled, so
 *      the tail always claims to be 127 characters long.  Arguments are
 *      joined with single spaces and argv[0] is skipped.           [V]
 *
 *  (4) TRAP #12 is planted at instruction-space address 0 -- i.e. at
 *      offset 0 of the object's text, which is where the entry point is
 *      -- after the original word is saved into BSS 0x9E94.
 *
 *  (5) The coroutine's stack is three longs in BSS at 0xA44C..0xA457,
 *      immediately below savectx (0xA458), and launchctx's pc, sr and a7
 *      are written by hand (0xA312 = +0x14, 0xA316 = +0x18,
 *      0xA31C = +0x1E).  sr = 0x0300 is supervisor, interrupts enabled,
 *      trace off.
 *
 *  (6) After the child stops, the basepage is recovered from the child's
 *      own stack -- *(long *)(childctx.c_regs[CR_A7] + 4), which is where GEMDOS
 *      leaves it for a freshly started process -- relbias is set from
 *      p_tbase, biasall() slides every symbol and breakpoint, and the
 *      whole register block from c_a0 up is zeroed EXCEPT c_a7, which
 *      is why getregs() (0x000264) is vestigial.
 */
int
startchild(name, argv)
    char *name;
    char **argv;
{
    register int    len;                                /* d7 */
    register int    c;                                  /* d6 */
    register char  *p;                                  /* a4 */
    register char  *s;                                  /* a5 */
    register char **ap;                                 /* a3 */
    char *buf;                                          /* -0x04(a6) */
    char *tail;                                         /* -0x08(a6) */
    char *args;                                         /* -0x0C(a6) */

    /* (1) size the buffer */
    len = strlen(_progname) + 0x87;                     /* 0x00507A */
    if (environ)
        for (ap = environ; (s = *ap) != 0; ap++)
            if (!strprefix(s, "ARGV="))                 /* DATA 0x98F6 */
                do { len++; } while (*s++);
    for (ap = argv; (s = *ap) != 0; ap++)
        do { len++; } while (*s++);
    len += len & 1;
    if ((buf = malloc(len)) == 0)
        return -1;

    /* (2) the environment, at buf + 0x80 */
    p = buf + 0x80;
    if (environ)
        for (ap = environ; (s = *ap) != 0; ap++)
            if (!strprefix(s, "ARGV="))
                while ((*p++ = *s++) != 0)
                    ;
    s = "ARGV=";
    while ((*p++ = *s++) != 0)
        ;
    p--;                                                /* 0x005132 */
    s = _progname;
    while ((c = *s++) != 0)
        *p++ = c;
    *p++ = 0;
    args = p;                                           /* first real arg */
    for (ap = argv; (s = *ap) != 0; ap++)
        while ((*p++ = *s++) != 0)
            ;
    *p++ = 0;                           /* terminates the ARGV block */

    /* (3) the GEMDOS command tail, at buf + 0 */
    p = tail = buf;
    *p++ = 0x7F;
    for (s = args; *s++; )
        ;                               /* skip argv[0]             */
    if (*s)
        for (;;) {                                      /* 0x00517A */
            if ((unsigned long)(tail + 0x7F) <= (unsigned long)p)
                break;
            if (*s) {
                *p++ = *s++;
                continue;
            }
            s++;
            if (*s == 0)
                break;
            *p++ = ' ';
        }
    while ((unsigned long)(tail + 0x80) > (unsigned long)p)
        *p++ = 0;

    /* (4) plant the breakpoint at the entry point */
    dot = 0;  readtarget(1, (char *)&sinsave, 2);       /* 0x9E94 */
    dot = 0;  writetarget(1, bptinsn, 2);               /* DATA 0x8866 */

    /* (5) fabricate the coroutine's stack and switch into it */
    {
        register long *q;                               /* a3 */
        q = (long *)&savectx;                           /* 0xA458 */
        *--q = (long)buf;                               /* 0xA454 */
        *--q = (long)name;                              /* 0xA450 */
        *--q = 0;                                       /* 0xA44C */
        p = (char *)q;
    }
    launchctx.c_regs[CR_A7] = (long)p;                           /* 0xA31C */
    launchctx.c_pc = 0x004F84;                          /* 0xA312 */
    launchctx.c_sr = 0x0300;                            /* 0xA316 */
    savectx = &dbctx;
    nextctx = &launchctx;
    instvec(1);
    dotrap(0, 0x2C);                                    /* 0x005242 */
    instvec(0);
    free(buf);

    /* (6) the child has stopped at its entry point */
    dot = 0;  writetarget(1, (char *)&sinsave, 2);      /* restore it */
    if (nextctx != &childctx)                           /* 0x00527C */
        return 0;                       /* nothing stopped          */
    childctx.c_basepage = *(long *)(childctx.c_regs[CR_A7] + 4); /* 0x005290 */
    savedbpusp = BP->p_saveusp;                         /* 0xFFFFFF7C */
    savedbpa6  = BP->p_savea6;                          /* 0xFFFFFF78 */
    *(long *)0x602C = (long)BP;                         /* 0xFFFFFF00 */
    relbias = ((BASEPAGE *)childctx.c_basepage)->p_tbase;
    memput(0, (char *)relbias, (char *)&sinsave, 2);            /* 0x000B40 */
    biasall(relbias);
    childctx.c_pc = relbias;                            /* 0x9EAA */
    childctx.c_sr = 0x0300;                             /* 0x9EAE */
    *(char *)0x9EA6 = 0;                /* clear the fault          */
    {
        register long *q;                               /* a3 */
        for (q = (long *)0x9EB0; q < (long *)0x9EF0; q++)
            if (q != (long *)0x9EB4)    /* keep a7                  */
                *q = 0;
    }
    return 0;
}

/* Record a ptrace-style request.                            [V] 0x00537A */
void
ptreq(req)
    int req;
{
    lastrequest = req;                                  /* 0xA2A2 */
}

/*
 * 36.7  RESUME THE CHILD AND WAIT FOR IT.                   [V] 0x00538A
 *
 * Section 8's account of the three request arms is right and is not
 * repeated.  Three additions:
 *
 *  - `_run' (absolute 0x602C, addressed short and NOT relocated) is set
 *    to the child's basepage before the switch and to DB's OWN basepage
 *    after it (0x005440 -- section 30).  Section 8 read the second store
 *    as a constant; it is a relocated reference to BP.
 *  - the exit status handed back is  (Pexec's return << 8), built from
 *    0xA29E, which is what makes waitchild()'s "(status >> 8) & 0xFF"
 *    print the child's exit code.  A stop is signalled as 0x7F.
 *  - the bus/address-error fix-up is now decoded; see 36.8.
 */
int
ptwait(statusp)
    short *statusp;
{
    short t_sr, t_ssw, t_ir;                    /* -0x0E, -0x10, -0x12 */
    long  t_ssp, t_pc, t_addr;                  /* -0x04, -0x08, -0x0C */

    if (relbias == 0) {                                 /* 0xA29A */
        *statusp = 0;
        return 0;
    }
    switch (lastrequest) {              /* jump table, DATA 0x86AA  */
    case 7:                                             /* 0x0053BE */
        childctx.c_sr &= 0x7FFF;        /* clear T                  */
        break;
    case 8:                                             /* 0x0053C8 */
        childctx.c_pc = relbias;
        dot = relbias;
        writetarget(1, (char *)0x98FC, 4);  /* clr.w -(a7); trap #1 */
        childctx.c_sr &= 0x7FFF;
        break;
    case 9:                                             /* 0x0053F2 */
        childctx.c_sr |= 0x8000;        /* set T                    */
        break;
    default:
        break;
    }

    savectx = &dbctx;                                   /* 0x0053FA */
    nextctx = &childctx;
    *(long *)0x602C = childctx.c_basepage;
    instvec(1);
    dotrap(0, 0x2C);                                    /* 0x00542A */
    instvec(0);
    *(long *)0x602C = (long)BP;                         /* 0x005440 */

    if (nextctx == &launchctx) {        /* the child exited         */
        dup2(FILE_FD(stdin),  0);                           /* 0x005452 */
        dup2(FILE_FD(stdout), 1);
        dup2(FILE_FD(stderr), 2);
        biasall(-relbias);
        relbias = 0;
        mapreset();                                     /* 0x001E06 */
        mapinit((struct ldheader *)0);   /* rebuild from objhdr     */
        *statusp = (short)(g29E << 8);                  /* 0xA29E */
        return 0;
    }

    /* 36.8  the group-0 exception fix-up, 0x0054CA..0x005546 */
    if (*(char *)0x9EA6 == 2 || *(char *)0x9EA6 == 3) {
        t_sr   = *(short *)0x9EA4;      /* +0x0E : SR from the frame */
        t_ssw  = *(short *)0x9EAE;      /* +0x18 : SSW              */
        t_ir   = *(short *)0x9EA2;      /* +0x0C : IR               */
        t_ssp  = *(long  *)0x9E9A;      /* +0x04 : ssp              */
        t_pc   = *(long  *)0x9E9E;      /* +0x08 : the real pc      */
        t_addr = *(long  *)0x9EAA;      /* +0x14 : the fault address */

        *(short *)0x9E9A = t_sr;        /* +0x04                    */
        *(short *)0x9EA0 = t_ssw;       /* +0x0A                    */
        *(short *)0x9EAE = t_ir;        /* +0x18 == c_sr  <-- bug   */
        *(long  *)0x9EA2 = t_ssp;       /* +0x0C                    */
        *(long  *)0x9EAA = t_pc;        /* +0x14 == c_pc            */
        *(long  *)0x9E9C = t_addr;      /* +0x06                    */
    }
    *statusp = 0x7F;                    /* stopped                  */
    return 0;
}

/*
 * 36.8  THE GROUP-0 FRAME, RESOLVED.  db-tables.md 8.4 left the `ir' /
 * `sr' pair "recorded, not asserted".  It can now be asserted, and the
 * answer is that DB has a bug.
 *
 * The 68000 pushes a 14-byte frame for vectors 2 and 3:
 *
 *      sp+0  special status word      sp+8   status register
 *      sp+2  access address (long)    sp+10  program counter (long)
 *      sp+6  instruction register
 *
 * The stub at 0x0055CA pops it in the SIX-byte order regardless -- word
 * then long -- so for a group-0 fault it stores
 *
 *      ctx+0x18 (c_sr) = the special status word
 *      ctx+0x14 (c_pc) = the access address
 *      ctx+0x0C        = IR:SR as one long   (IR at +0x0C, SR at +0x0E)
 *      ctx+0x08        = the real program counter
 *      ctx+0x04        = the supervisor stack pointer
 *
 * The fix-up above then re-sorts those six values into a 12-byte
 * sub-record at ctx+0x04..0x0F  { short sr; long addr; short ssw;
 * long ssp; } -- which fits the block exactly, since c_flt begins at
 * +0x10 -- and moves the real pc to c_pc.  Five of the six placements
 * are right.  The sixth is not: it takes the word at +0x0C (the
 * INSTRUCTION REGISTER) and writes it to +0x18, which is c_sr, the field
 * the stub reloads into the RTE frame and the field ptwait() ORs the
 * trace bit into.  The status register, sitting at +0x0E, goes to +0x04
 * instead -- the slot section L declares as `c_ir'.  So the two fields
 * really are exchanged, and section L's field names describe the layout
 * the author INTENDED while the code implements it the other way round.
 *
 * So: after a bus error or an address error in the child, DB's saved SR
 * for that child is the faulting instruction word.  Continuing from a
 * bus error therefore resumes with a fabricated status register --
 * frequently with the supervisor bit clear and interrupts masked to
 * whatever the opcode's bits 8-10 happen to be.  Displaying `sr' after a
 * bus error shows the opcode.  [V] on the placement, [S] on the
 * consequence, which was reasoned from the stub rather than observed.
 */


/* ----------------------------------------------------------------------
 * 37.  THE THREE ROUTINES IN THIS RANGE THAT ARE NOT ORDINARY C
 * -------------------------------------------------------------------- */

/*
 * 37.1  sbrk() -- TEXT 0x005554 and 0x0055B2.                       [V]
 *
 * This is C, and it is why DB's libc boundary is not at the malloc
 * module: **DB ships its own sbrk that refuses to allocate while a
 * debuggee is alive.**
 *
 * It is not a rewrite.  It is disk1/LIBC.A's `sbrk.o' with eight bytes
 * inserted.  The library member is 110 bytes; DB's is 118; the two are
 * byte-identical apart from
 *
 *      0x00557E   4a b9 0000a29a   tst.l   relbias
 *      0x005584   66 e4            bne     -> return (char *)-1
 *
 * and the three branch displacements that the insertion moved.  So the
 * source is the vendor's own sbrk.c with one `if' added, compiled into
 * DB ahead of the library so the linker takes it instead.
 *
 * The member's symbol table also NAMES both entry points, which is why
 * they carry real names here and not invented ones:
 *
 *      symbol 0  sbrk_    value 0x56   -> DB 0x0055B2
 *      symbol 3  lsbrk_   value 0x00   -> DB 0x005554
 *
 * `sbrk_' is the int wrapper and is UNCALLED in DB (funcmap has no row
 * for 0x0055B2, and no instruction references it); the library's
 * morecore (0x005EC6) calls the long entry directly.  Both are kept.
 *
 * The break lives in the program's own basepage, BP->p_hitpa -- see
 * section 30 -- so this sbrk hands out GEMDOS Malloc blocks and merely
 * records the top of the last one.  The blocks are not contiguous, which
 * is fine because MWC's malloc treats each morecore result as a fresh
 * arena.
 */
char *
lsbrk(incr)                                             /* [V] 0x005554 */
    long incr;
{
    register long n;                                    /* d7 */
    register char *p;                                   /* d6 */

    if (incr < 0)
        return (char *)-1;
    if (incr == 0)
        return (char *)BP->p_hitpa;                     /* 0xFFFFFF04 */
    if (relbias != 0)                                   /* 0x00557E */
        return (char *)-1;              /* a child owns memory      */
    n = (incr + 1) & ~1L;
    if ((p = (char *)gemdos(0x48, n)) == 0)             /* GEMDOS 0x48 */
        return (char *)-1;
    BP->p_hitpa = (long)(p + n);
    return p;
}

char *
sbrk(incr)                                              /* [V] 0x0055B2 */
    int incr;
{
    return lsbrk((long)incr);
}

/*
 * 37.2  THE EXCEPTION STUB -- TEXT 0x0055CA, 94 bytes, ASSEMBLER.   [V]
 *
 * Not compiled code and not expressible as C: it runs with the CPU in an
 * exception frame, saves one machine context, loads another, and leaves
 * through RTE.  It is the *whole* of DB's context switching -- both
 * directions, both the fault path and the deliberate TRAP #12 that
 * dotrap() builds on the stack.  Transcribed literally, with what each
 * instruction is for.
 *
 *      0055CA  move.l  a0,-(a7)            free one address register
 *      0055CC  movea.l savectx,a0          0xA458: where to save
 *      0055D2  adda.w  #$5a,a0             to the END of the block
 *      0055D6  movem.l d0-d7/a1-a6,-(a0)   +0x22 d0-d7, +0x42 a1-a6
 *      0055DA  move    usp,a1
 *      0055DC  move.l  a1,-(a0)            +0x1E  c_a7 = usp
 *      0055DE  move.l  (a7)+,-(a0)         +0x1A  c_a0
 *      0055E0  move.w  (a7)+,-(a0)         +0x18  c_sr   (6-byte frame)
 *      0055E2  move.l  (a7)+,-(a0)         +0x14  c_pc
 *      0055E4  lea     $55ca(pc),a1        the tagged handler address
 *      0055E8  move.l  a1,-(a0)            +0x10  c_flt
 *      0055EA  move.b  (a0),d0             d0 = the vector number
 *      0055EC  subq.b  #$2,d0
 *      0055EE  beq     $55f4               vector 2, bus error
 *      0055F0  subq.b  #$1,d0
 *      0055F2  bne     $55f8               not vector 3 either
 *      0055F4  move.l  (a7)+,-(a0)         +0x0C  8 more bytes of the
 *      0055F6  move.l  (a7)+,-(a0)         +0x08  14-byte group-0 frame
 *      0055F8  move.l  a7,-(a0)            +0x04  c_ssp
 *      0055FA  movea.l nextctx,a0          swap the two pointers, so
 *      005600  movea.l savectx,a1          whoever we resume will save
 *      005606  move.l  a1,nextctx          into whoever we came from
 *      00560C  move.l  a0,savectx
 *      005612  adda.w  #$14,a0             a0 = &next->c_pc
 *      005616  move.l  (a0)+,-(a7)         build an RTE frame: pc
 *      005618  move.w  (a0)+,-(a7)                              sr
 *      00561A  move.l  (a0)+,-(a7)         park the incoming a0
 *      00561C  movea.l (a0)+,a1
 *      00561E  move    a1,usp              restore usp from c_a7
 *      005620  movem.l (a0)+,d0-d7/a1-a6
 *      005624  movea.l (a7)+,a0
 *      005626  rte
 *
 * Three things worth keeping:
 *
 *  - the vector number really does arrive in the PC.  instvec() ORs
 *    (vecnum << 24) into the handler address before Setexc, the 68000
 *    loads all 32 bits of the vector into its PC and drives only 23 of
 *    them onto the bus, and `lea $55ca(pc),a1' reads the full register
 *    back.  It costs nothing, it needs no per-vector stubs, and it is
 *    the single reason this debugger is 68000-only.
 *  - the swap is symmetric and stateless.  There is no notion of "the
 *    debugger" or "the child" in the stub: it saves into savectx,
 *    resumes nextctx, and exchanges them.  Everything else -- who runs
 *    next, whether this was a fault or a voluntary switch -- is decided
 *    by whoever set those two pointers before the trap.
 *  - it saves `usp' and reloads it, so debugger and child have genuinely
 *    separate user stacks; only the supervisor stack is shared, and
 *    c_ssp records each side's.
 */

/*
 * 37.3  THE PRIVATE TRAP-#1 THUNK -- TEXT 0x005628, 16 bytes.      [V]
 *
 *      005628  move.l  (a7)+,$a460         pop the return address away
 *      00562E  trap    #$1                 GEMDOS sees only arguments
 *      005630  movea.l $a460,a0
 *      005636  jmp     (a0)
 *
 * GEMDOS reads its function number and arguments straight off the
 * caller's stack, so a C wrapper has to get its own return address out
 * of the way first.  The library does exactly this at 0x007FC4 with its
 * own slot; 0x005628 is a SECOND copy with a SECOND slot (0xA460) and
 * exactly one caller, the Pexec in cstart() (0x004FBC).
 *
 * The duplication is deliberate and necessary.  Neither thunk is
 * reentrant -- one static long holds the return address -- and the
 * launcher coroutine's Pexec is live for the child's entire lifetime,
 * across arbitrarily many context switches back into the debugger, which
 * makes GEMDOS calls of its own.  Sharing 0x007FC4's slot would destroy
 * the coroutine's return address the first time DB printed anything.
 * Two slots, two thunks, no reentrancy needed.
 *
 * (It is also why this range's boundary is untidy: 0x005628 is DB's code
 * sitting 16 bytes below the first library routine, tzset at 0x005638.)
 */

/* ----------------------------------------------------------------------
 * 38.  WHAT THIS PASS DID NOT ESTABLISH  (range 0x0039F0 - 0x005637)
 *
 * Every funcmap row in the range now has a body or is transcribed in an
 * earlier section, so this is a list of *questions*, not of addresses.
 *
 *  - WHY `0|' KEEPS BASE 10 in number() (0x003F74).  A leading `0' means
 *    octal unless the next character is '|', and then the '|' is pushed
 *    back and immediately terminates the literal.  So `0|' parses as the
 *    constant 0 followed by an unconsumed '|', and '|' is not an
 *    operator anywhere in DB.  The test costs six bytes and does
 *    nothing observable.  db-tables.md 5.7 recorded it as unexplained;
 *    this pass agrees and adds only that no other site in TEXT compares
 *    a character with 0x7C.
 *
 *  - WHY THE ALLOCATOR SKIPPED a4 in readobjhdr() (0x004B2A) and both a4
 *    and a5 in mapreset() (0x001E0A).  Both are ordinary compiled C and
 *    neither body references the missing register.  See db-tables.md
 *    30.8; the consequence for method is recorded there, the cause is
 *    not known.
 *
 *  - WHETHER THE 16-BIT TRUNCATION IN symaddr() (0x0045FE) IS THE
 *    SOURCE'S OR THE COMPILER'S.  `(unsigned)addr - s.s_value' with
 *    16-bit int produces exactly this code, so the source probably wrote
 *    the cast; but a compiler bug that narrowed a long compare would
 *    look the same from here.  Only the effect is asserted: symbolic
 *    display fails above 64K.
 *
 *  - WHAT h_size[5], h_size[6] and h_size[8] ARE CALLED.  Unchanged from
 *    the earlier passes; nothing in this range names them.
 *
 *  - WHETHER 0x004A8A AND 0x0055B2 WERE EVER CALLED.  Both are complete,
 *    correct routines with no reference anywhere in TEXT.  0x0055B2 is
 *    explained -- it is `sbrk_' out of LIBC.A's sbrk.o, kept because the
 *    module defines both entry points -- but 0x004A8A is DB's own code,
 *    a 20-byte-buffer twin of 0x004A60, and nothing accounts for it.
 * -------------------------------------------------------------------- */
