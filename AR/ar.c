/*
 * ar.c - reconstruction of AR.PRG, the library archiver of
 *        Mark Williams C 1.0.4 for the Atari ST (1986).
 *
 * Reconstructed by disassembly analysis.  The binary carries no symbol
 * table, so every identifier in this file is ours.
 *
 * ---------------------------------------------------------------------------
 * Binary
 * ---------------------------------------------------------------------------
 *   AR.PRG, GEMDOS 0x601A executable
 *   TEXT   0x004610  = 17,936 bytes  (load address 0x000000 here)
 *   DATA   0x0005BC  =  1,468 bytes  (0x004610 .. 0x004BCC)
 *   BSS    0x000362  =    866 bytes  (0x004BCC .. 0x004F2E)
 *   5,315 instructions.
 *   114 functions = 107 call targets in funcmap.txt
 *                 + 7 verb routines reached only through the function
 *                   pointer `verb` (DATA 0x0047AC), never by bsr/jsr:
 *                   0x0002E8 0x00072C 0x000912 0x0009C6
 *                   0x000AC0 0x000C68 0x000D9E
 *
 *   Build stamp, DATA 0x004724 (standard Mark Williams stamp; the
 *   obfuscated head "#:-);-)8-)" and tail "#(-8(-;(-:" stripped):
 *       /usr/src/cmd/ar   1986/5/8 0:13
 *   Note the tree: /usr/src/cmd/ar, NOT /usr/src/c/m68000/st/... which is
 *   where every compiler pass lives.  LD.PRG's stamp is /usr/src/cmd/nld/.
 *   See "Provenance" in ar-tables.md.
 *
 * ---------------------------------------------------------------------------
 * What is reconstructed
 * ---------------------------------------------------------------------------
 *   All of ar itself.  ar's own code is 0x000110 .. 0x001DA2 (7,314 bytes,
 *   34 functions); ALL 34 have real bodies below.  crt0 (0x000000..0x000110)
 *   is described but not transcribed.
 *
 *   The bundled libc is 0x001DA2 .. 0x004610 (10,862 bytes, 79 call targets)
 *   and is only declared, not transcribed.  The boundary is exact and was
 *   established two ways:
 *     - no instruction at or above 0x001DA2 calls anything below it;
 *     - no instruction at or above 0x001DA2 touches any of ar's globals
 *       (0x0047A8..0x0047AF, 0x004BCC..0x004E6B).  The single apparent
 *       exception, 0x004E6C, is a libc word (written at 0x00226A) that sits
 *       immediately above ar's last global.
 *   ar's DATA likewise ends at 0x004970; "GMT" at 0x004974 begins libc's
 *   ctime/localtime data.
 *
 * Confidence marking (per the project brief)
 *   [V] read instruction by instruction
 *   [S] layout and control flow verified, code paraphrased
 *   [I] identified from strings/call graph, body NOT transcribed
 *
 * Every function below with a body is [V].  Every libc entry point is [I]
 * unless its comment says otherwise.
 *
 * ---------------------------------------------------------------------------
 * Deviations from the original spelling, so nothing here is mistaken for
 * something that was read out of the binary
 * ---------------------------------------------------------------------------
 *   - ANSI prototypes instead of K&R definitions, so this file compiles
 *     clean today.  The binary is K&R; MWC 1.0.4 predates prototypes.
 *   - The original tests stdio errors by loading the FILE's flag byte at
 *     offset 0x16 and masking 0x80 (e.g. 0x00144A, 0x0011C8).  Written here
 *     as ferror().
 *   - libc's GEMDOS shims are declared with an mwc_ prefix (mwc_stat,
 *     mwc_chmod, mwc_utime, mwc_time, mwc_unlink) so they do not collide
 *     with the host's.  Their addresses are given at each declaration.
 *
 * ---------------------------------------------------------------------------
 * How ar behaves, in one paragraph
 * ---------------------------------------------------------------------------
 *   argv[1] is a bare option string with NO leading '-' (a '-' is rejected:
 *   the dispatch index is argv[1][i]-'a' compared unsigned against 23).  One
 *   letter selects a verb by storing a function pointer in `verb`; the rest
 *   set flags.  argv[2] is the positioning member if a/b/i was given, then
 *   the archive, then the member list.  Every verb walks the archive with
 *   getmem(), which freads a 28-byte header and byte-swaps its numeric fields
 *   out of PDP-11 order; members are byte-packed with NO alignment padding.
 *   The verbs that rewrite the archive (r m d) build a temp file, then
 *   wrapup() copies it back over the original.  With `s`, ar also writes a
 *   scratch file "ranlib.sym" in the current directory while copying, and
 *   wrapup() splices it in as the archive's FIRST member.
 * ---------------------------------------------------------------------------
 */

#include <stdio.h>
#include <string.h>

/* ===========================================================================
 * THE ARCHIVE FORMAT
 *
 * File   ::= ARMAG (2 bytes) followed by zero or more members, packed with
 *            no padding and no alignment of any kind.
 * Member ::= struct ar_hdr (28 bytes) followed by exactly ar_size bytes.
 *
 * ARMAG is written and compared as the 16-bit value 0xFF5D *after* the
 * byte-swap, so the first two bytes of the file are 0x5D 0xFF.        [V]
 *   written  setup()   0x00141E, mktemp_archive() 0x001592
 *   compared setup()   0x001506
 *   LD.PRG cross-check: LD compares 0xFF5D at its own 0x000AFE, after
 *   putting the word through its swab at 0x0047B0.
 *
 * ar_size is NEVER rounded: all 21 references to it (whole-binary xref) are
 * plain loads and stores.  A member with an odd length is followed
 * immediately by the next header, at an odd file offset.               [V]
 * ===========================================================================
 */

#define ARMAG   0xFF5D          /* on disk: 0x5D 0xFF                       */
#define ARHSIZ  28              /* sizeof(struct ar_hdr) as ar uses it      */
#define ARNSIZ  14              /* ar_name is NOT NUL-terminated when full  */

struct ar_hdr {
    char  ar_name[14];          /* +0   basename, NUL-padded, not -terminated */
    long  ar_date;              /* +14  see note below                        */
    short ar_uid;               /* +18  always 0 on the ST (see note)         */
    short ar_gid;               /* +20  always 0 on the ST (see note)         */
    short ar_mode;              /* +22  st_mode & 0777                        */
    long  ar_size;              /* +24  member length in bytes, exact         */
};                              /* = 28 bytes, no padding on the 68000        */

/*
 * On-disk byte order of the numeric fields.                            [V]
 *
 * Every numeric field is read raw and then passed through one of two
 * swappers before use, and passed back through the same swapper before it is
 * written:
 *
 *   swapw() 0x0036B8:  move.w 4(a7),d0 ; ror.w #8,d0 ; rts
 *                      -> bytes (b0,b1) become (b1,b0)
 *
 *   swapl() 0x0036AA:  move.l 4(a7),d0 ; swap d0 ; ror.w #8,d0 ;
 *                      swap d0 ; rol.w #8,d0 ; rts
 *                      -> bytes (b0,b1,b2,b3) become (b1,b0,b3,b2)
 *
 * swapl is NOT a full 32-bit reversal.  It swaps the bytes *within* each
 * 16-bit half and leaves the halves in place.  That is exactly the PDP-11
 * long layout: high-order word first, each word little-endian.  So:
 *
 *   a 16-bit field is stored least-significant byte first;
 *   a 32-bit field is stored as two 16-bit fields, MOST significant word
 *   first, each of them least-significant byte first.
 *
 * i.e. the long 0x12345678 appears on disk as 34 12 78 56.
 *
 * ar swaps ar_date, ar_uid, ar_gid, ar_mode and ar_size (getmem 0x0011A0,
 * putmem 0x001256, and the open-coded copy inside quick() 0x000B86).
 * LD.PRG swaps only ar_date and ar_size (LD 0x000B52, 0x000B62) - it has no
 * use for the other three.  Both agree on the field offsets.
 */

/*
 * NOTE on ar_uid / ar_gid.  The two 16-bit owner fields at +18 and +20 are
 * always zero in practice: the GEMDOS stat() emulation at 0x003ADC never
 * writes offsets 8 and 10 of struct stat, it only clears the buffer from the
 * template at 0x004ED8.  ar's own two code paths disagree about which is
 * which, and nothing on the ST can tell them apart:
 *
 *   mkhdr() 0x000F96  writes stat+8  (st_uid) -> hdr+20
 *                     writes stat+10 (st_gid) -> hdr+18
 *   table() 0x000CEC  prints "%5d %5d " with hdr+18 first, hdr+20 second
 *
 * The classic `ar tv` column order is uid then gid, which makes +18 = ar_uid
 * (as named above) and mkhdr's assignment the transposed one.  Recorded as an
 * observation, not a conclusion - both fields are 0 in every archive this
 * toolchain can produce.  The code below reproduces mkhdr's assignment as
 * written.                                                             [V]
 */

/*
 * THE SYMBOL DIRECTORY ("ranlib").                                     [V]
 *
 * Present only if the `s` modifier was given, or if the archive already had
 * one.  It is the archive's FIRST member and its ar_name is "ranlib.sym".
 * Its payload is a flat array of fixed 20-byte entries: no count, no header,
 * no terminator - the array runs to the end of the member.
 */

struct ranlib {
    char ran_name[16];          /* +0  symbol name, NUL-padded (not -term.)  */
    long ran_off;               /* +16 byte offset of the member's ar_hdr,   */
};                              /*     RELATIVE to the end of the ranlib.sym */
                                /*     member.  20 bytes.                    */

/*
 * ran_off is byte-swapped with swapl() like every other long in the format.
 *
 * The base it is relative to is 2 (ARMAG) + 28 (ranlib.sym's own header)
 * + ranlib.sym's ar_size.  Established from both ends:
 *
 *   WRITER  mksym() 0x001AB8 computes  ran_off = ftell(tmpfp) - 28 - 2
 *           at the moment putmem() has just written a member header into the
 *           temp file.  The temp file is ARMAG followed by the members; the
 *           final archive is ARMAG, the ranlib.sym member, then the temp
 *           file from offset 2 on.  So a member at temp offset T lands at
 *           final offset T + 28 + symsize, and ran_off = T - 2, giving
 *           final offset = ran_off + 30 + symsize.
 *
 *   READER  LD.PRG 0x000B72 computes  base = ar_size(ranlib.sym) + 30
 *           and at 0x000D12 does  ran_off = swapl(ran_off); ran_off += base;
 *           fseek(arfp, ran_off, 0); fread(&hdr, 28, 1, arfp).
 *           LD reads the directory itself by seeking a second stream on the
 *           archive to offset 30 (0x1E) and reading 20-byte entries until it
 *           reaches base.                                        (LD 0x000CA2)
 *
 * The two independent readings agree exactly.
 *
 * Staleness: ar stamps the ranlib.sym member with  time(0) + 30  seconds
 * (0x001D30, `addi.l #$1e`).  LD warns "outdated ranlib" when
 * ranlib_date + 150 < archive_mtime (LD 0x000C4C, `addi.l #$96`).
 */

/*
 * WHICH SYMBOLS GO IN.                                                  [V]
 *
 * mksym() 0x001AB8 is called from copy() for every member written while
 * symfp != NULL.  It reads a 48-byte l.out header from the front of the
 * member; a member whose first word is not 0x0107 (0407 octal, OMAGIC) is
 * silently skipped - it contributes no symbols and is not an error.
 *
 * Field offsets actually touched in that header (see ar-tables.md for the
 * full read-out and for what is NOT touched):
 *
 *   +0   short  magic        must be 0x0107
 *   +2   short  flag         bit 0x10 selects the extended layout
 *   +6   short  hdrsize      read only when (flag & 0x10); otherwise the
 *                            header length is taken to be 44 (0x2C)
 *   +8   long   size[0]      \
 *   +12  long   size[1]       |  summed
 *   +16  long   size[2]       |  SKIPPED - not swapped, not summed
 *   +20  long   size[3]       |  summed
 *   +24  long   size[4]       |  summed
 *   +28  long   size[5]       |  SKIPPED - not swapped, not summed
 *   +32  long   size[6]      /   summed
 *   +36  long   ssize        symbol table length in bytes
 *
 *   symbol table file offset = hdrsize + sum(size[0,1,3,4,6])
 *   symbol count             = ssize / (flag & 0x10 ? 22 : 20)
 *
 * A symbol entry:
 *   +0   char   s_name[16]
 *   +16  short  s_type       swapped with swapw()
 *   +18  short  s_value      when !(flag & 0x10); entry is 20 bytes
 *   +18  long   s_value      when  (flag & 0x10); entry is 22 bytes
 *
 * An entry is emitted to ranlib.sym when
 *        (s_type & 0x10) != 0   AND   (s_type & 0x0F) != 0x0A
 * (0x001C80 and 0x001C8C).  0x10 reads as "external"; low nibble 0x0A is
 * excluded, which by elimination is the undefined/imported class.  Stated as
 * read; the naming is not verified.                                    [S]
 *
 * Only the 16-byte name and the 4-byte offset are written out - putsym()
 * 0x0019B6 does fwrite(&sym, 16, 1, symfp) then fwrite(&ranoff, 4, 1, symfp).
 * s_type and s_value do not reach the directory.
 */

/* ===========================================================================
 * libc's GEMDOS shims, and the struct they fill.
 * ===========================================================================
 */

/*
 * struct stat as this libc lays it out: 30 bytes, the V7 shape.
 * Confirmed field by field from stat() 0x003ADC, which writes
 *   +0 st_dev, +2 st_ino, +4 st_mode, +14 st_size, +18/+22/+26 the times,
 * and never touches +6 (st_nlink), +8 (st_uid), +10 (st_gid) or
 * +12 (st_rdev) - the whole buffer having first been copied from a 30-byte
 * zero template at BSS 0x004ED8.                                       [V]
 */
struct mwc_stat {
    short st_dev;               /*  0 */
    short st_ino;               /*  2 */
    short st_mode;              /*  4 */
    short st_nlink;             /*  6  never written on the ST */
    short st_uid;               /*  8  never written on the ST */
    short st_gid;               /* 10  never written on the ST */
    short st_rdev;              /* 12  never written on the ST */
    long  st_size;              /* 14 */
    long  st_atime;             /* 18 */
    long  st_mtime;             /* 22 */
    long  st_ctime;             /* 26 */
};                              /* 30 */

/* The bundled libc, 0x001DA2 .. 0x004610.  Declarations only.       [I]
 * ANSI-only entry points (printf, fopen, fread, ...) are not redeclared
 * here; their addresses are:
 *      strcmp  0x00256A      strcpy  0x0025A2
 *      printf  0x002686      fprintf 0x0026A0      putc    0x002B40
 *      fopen   0x002B96      freopen 0x002BEA      fread   0x002C18
 *      fwrite  0x002CD4      fseek   0x002D6E      ftell   0x002DDC
 *      fclose  0x0031F2      exit    0x0035F4      malloc  0x004388
 *      printf's engine 0x0026F4
 * The rest are non-ANSI and are declared: */
char *mwc_ctime(long *);        /* 0x001F74  = asctime(localtime(t))     [S] */
long  swapl(long);              /* 0x0036AA  PDP-11 long <-> 68000 long  [V] */
short swapw(short);             /* 0x0036B8  byte-swap a 16-bit value    [V] */
int   mwc_chmod(const char *, int);
                                /* 0x0036C0  STUB: "clr.w d0 ; rts"      [V] */
int   mwc_stat_(const char *, struct mwc_stat *);
                                /* 0x003ADC  GEMDOS emulation            [S] */
long  mwc_time(long *);         /* 0x003C76 */
int   mwc_unlink(const char *); /* 0x003C9C */
int   mwc_utime(const char *, long *);
                                /* 0x003CBE */
long  ldivide(long, long);      /* 0x004014  signed 32-bit divide        [S] */
char *mktmpname(const char *, const char *);
                                /* 0x0025C4  see ar-tables.md            [V] */

/* stdio's _iob lives in DATA: the pointer array is at 0x004A60 and the three
 * 26-byte FILE structures at 0x004AAE (stdin), 0x004AC8 (stdout) and
 * 0x004AE2 (stderr).  ar reaches stdout and stderr by their addresses.
 * FILE's error/eof flag byte is at offset 0x16; ar tests it with & 0x80
 * after every fread/fwrite it cares about - written as ferror() here.  [V] */

/* ===========================================================================
 * ar's own routines, with their addresses.
 * ===========================================================================
 */
int  main(int, char **);        /* 0x000110 */
void options(char *);           /* 0x000200 */
void replace(void);             /* 0x0002E8  verb 'r' (and the default)     */
void updatefilter(void);        /* 0x000618 */
void move(void);                /* 0x00072C  verb 'm'                      */
void passthru(int);             /* 0x000850 */
void print(void);               /* 0x000912  verb 'p'                      */
void pcat(void);                /* 0x00097A */
void delete(void);              /* 0x0009C6  verb 'd'                      */
void quick(void);               /* 0x000AC0  verb 'q'                      */
void table(void);               /* 0x000C68  verb 't'                      */
void extract(void);             /* 0x000D9E  verb 'x'                      */
void mkhdr(char *, FILE *);     /* 0x000EFC */
int  matchclear(void);          /* 0x000FC6 */
void unique(int, char *);       /* 0x001022 */
int  notfound(char *);          /* 0x00107E */
void copy(FILE *, char *, FILE *, char *, long);
                                /* 0x0010F2 */
int  getmem(void);              /* 0x0011A0 */
void putmem(void);              /* 0x001256 */
int  match(char *);             /* 0x001300 */
void setup(int);                /* 0x001360 */
void mktemp_archive(void);      /* 0x00152C */
void wrapup(void);              /* 0x0015E2 */
void error(int, char *, ...);   /* 0x00173E */
void mesg(char *);              /* 0x00178E */
void ar_exit(int);              /* 0x001804 */
void ioerr(char *);             /* 0x00182E */
void usage(void);               /* 0x00184E */
long fsize(FILE *, char *);     /* 0x001876 */
void setsym(void);              /* 0x0018BC */
void putsym(void);              /* 0x0019B6 */
int  getsym(FILE *);            /* 0x001A14 */
void mksym(FILE *, FILE *);     /* 0x001AB8 */
void wrsym(void);               /* 0x001CC2 */

/* ===========================================================================
 * Globals.  BSS unless marked DATA.  Full map in ar-tables.md.
 * ===========================================================================
 */

FILE   *arfp;                   /* 0x004BCC  the archive being read          */
FILE   *tmpfp;                  /* 0x004BD0  the temp file being written     */
FILE   *symfp;                  /* 0x004BD4  scratch "ranlib.sym", or NULL   */
struct  ar_hdr arbuf;           /* 0x004BD8  the current member header       */
short   nfiles;                 /* 0x004BF4  members still wanted            */
char  **files;                  /* 0x004BF6  ->argv slot of the first        */
short   cflag;                  /* 0x004BFA  'c' suppress "new archive"      */
short   kflag;                  /* 0x004BFC  'k' keep file mtimes            */
short   lflag;                  /* 0x004BFE  'l' temp file in "."            */
short   sflag;                  /* 0x004C00  's' maintain ranlib.sym         */
short   uflag;                  /* 0x004C02  'u' replace only if newer       */
short   vflag;                  /* 0x004C04  'v' verbose                     */
char   *posname;                /* 0x004C06  argument of a / b / i           */
char   *arname;                 /* 0x004C0A  the archive's path              */
char   *tmpname;                /* 0x004C0E  the temp file's path            */
char    iobuf[512];             /* 0x004C12  copy() transfer buffer          */

short   status  = 0;            /* DATA 0x0047A8  exit status set by error() */
short   posflag = 0;            /* DATA 0x0047AA  0 none, 1 = b/i, 2 = a     */
void  (*verb)(void) = usage;    /* DATA 0x0047AC  init 0x0000184E            */

/* l.out reading, used only by mksym()/getsym() */
struct ldheader {
    short   l_magic;            /* 0x004E12 */
    short   l_flag;             /* 0x004E14 */
    short   l_machine;          /* 0x004E16  never referenced */
    short   l_hdrsize;          /* 0x004E18 */
    long    l_size[7];          /* 0x004E1A */
    long    l_ssize;            /* 0x004E36 */
    long    l_pad[2];           /* 0x004E3A  never referenced */
} lhdr;                         /* 48 bytes; freads 0x30 at 0x001B10        */

struct ldsym {
    char    s_name[16];         /* 0x004E42 */
    short   s_type;             /* 0x004E52 */
    long    s_value;            /* 0x004E54  a short in the compact layout  */
} symbuf;                       /* 0x004E42; 20 or 22 bytes are read        */

long    ranoff;                 /* 0x004E68  ran_off of the member in flight */

/* ===========================================================================
 * crt0, 0x000000 .. 0x000110.                                          [S]
 * Not transcribed.  Standard Mark Williams startup: it rebuilds argv from
 * the basepage command tail, honours an "ARGV=" marker in the environment
 * (the ST long-command-line convention; the extended vector is remembered at
 * DATA 0x004B4C), stores envp at DATA 0x004720, defaults argv[0] to "ar"
 * (DATA 0x004756), Mshrink()s to the stack top (stack size long at DATA
 * 0x004B9E, 0x800 = 2048, then overwritten with the stack limit), opens the
 * console twice when there was no command tail, calls main(), then exits
 * with its value.  Identical in shape to the crt0 of every other binary in
 * this toolchain.
 * ===========================================================================
 */

/* ---------------------------------------------------------------------------
 * main - 0x000110                                                      [V]
 * -------------------------------------------------------------------------*/
int
main(int argc, char **argv)
{
    register int i;
    register char *p;

    if (argc < 2)
        usage();

    options(argv[1]);

    nfiles = argc - 2;
    files  = &argv[2];

    for (i = 2; i < argc; i++) {
        p = argv[i];
        if (posflag && posname == NULL)
            posname = p;
        else if (arname == NULL)
            arname = p;
        else
            continue;
        files++;                        /* 0x000196 addq.l #4,files */
        nfiles--;
    }

    if (arname == NULL)
        usage();
    if (posflag && posname == NULL)
        usage();

    if (verb == usage)                  /* no verb letter given: default 'r' */
        verb = replace;                 /* 0x0001D6 */

    (*verb)();
    ar_exit(status);
    return status;                      /* not reached */
}

/* ---------------------------------------------------------------------------
 * options - 0x000200                                                   [V]
 *
 * argv[1] is a bare option string; there is no leading '-'.  The dispatch is
 *     d0 = c - 'a';  if ((unsigned short)d0 > 23) usage();
 *     jmp *optab[d0];                          optab = DATA 0x004610
 * so '-', any digit and any upper-case letter fall into usage(), which
 * exits(2).  Letters 'y' and 'z' are outside the table's 24 entries and are
 * rejected the same way; 'e' 'f' 'g' 'h' 'j' 'n' 'o' 'w' are inside it but
 * point at the usage() arm.  Full table in ar-tables.md.
 * -------------------------------------------------------------------------*/
void
options(char *s)
{
    register int c;

    while ((c = *s++) != '\0') {
        switch (c) {
        case 'a':  posflag = 2;   break;        /* after posname            */
        case 'b':
        case 'i':  posflag = 1;   break;        /* before posname           */
        case 'c':  cflag++;       break;
        case 'k':  kflag++;       break;
        case 'l':  lflag++;       break;
        case 's':  sflag++;       break;
        case 'u':  uflag++;       break;
        case 'v':  vflag++;       break;
        case 'd':  verb = delete;  break;       /* 0x0009C6 */
        case 'm':  verb = move;    break;       /* 0x00072C */
        case 'p':  verb = print;   break;       /* 0x000912 */
        case 'q':  verb = quick;   break;       /* 0x000AC0 */
        case 'r':  verb = replace; break;       /* 0x0002E8 */
        case 't':  verb = table;   break;       /* 0x000C68 */
        case 'x':  verb = extract; break;       /* 0x000D9E */
        default:   usage();       break;        /* does not return          */
        }
    }
}

/* ---------------------------------------------------------------------------
 * replace - 0x0002E8 - verb 'r', and the default verb                  [V]
 * -------------------------------------------------------------------------*/
void
replace(void)
{
    register int i;
    register char *p;
    FILE *fp;
    int found;

    if (nfiles == 0)
        error(1, "No work");

    setup(1);                           /* open r/w, creating if need be    */
    setsym();

    if (uflag) {
        updatefilter();
        fseek(arfp, 2L, 0);
        if (symfp) {
            getmem();                   /* result deliberately ignored      */
            if (match("ranlib.sym"))
                fseek(arfp, arbuf.ar_size, 1);
            else
                fseek(arfp, 2L, 0);
        }
    }

    mktemp_archive();

    p = NULL;
    while ((found = getmem()) != 0) {
        if (posflag == 1 && match(posname)) {
            fseek(arfp, -28L, 1);       /* back up over this header         */
            break;
        }
        if (posflag == 0) {
            for (i = 0; i < nfiles; i++) {
                p = files[i];
                if (p && match(p))
                    break;
            }
            if (i != nfiles) {
                /* replace this member in place */
                fseek(arfp, arbuf.ar_size, 1);
                files[i] = NULL;
                unique(i, p);
                if ((fp = fopen(p, "rb")) == NULL)
                    error(1, "%s: cannot open", p);
                mkhdr(p, fp);
                if (vflag)
                    printf("%s: in place replace.\n", p);
                putmem();
                copy(tmpfp, tmpname, fp, p, fsize(fp, p));
                fclose(fp);
                continue;
            }
        }
        passthru(0);
        if (posflag == 2 && match(posname))
            break;
    }

    if (found == 0 && posflag)
        error(1, "%s: not in archive", posname);

    /* append whatever names are left, in argv order */
    for (i = 0; i < nfiles; i++) {
        if ((p = files[i]) == NULL)
            continue;
        unique(i, p);
        if ((fp = fopen(p, "rb")) == NULL)
            error(1, "%s: cannot open", p);
        mkhdr(p, fp);
        if (vflag)
            printf("%s: replaced.\n", p);
        putmem();
        copy(tmpfp, tmpname, fp, p, fsize(fp, p));
        fclose(fp);
    }

    while (getmem())                    /* the tail of the archive          */
        passthru(0);

    wrapup();
}

/* ---------------------------------------------------------------------------
 * updatefilter - 0x000618 - the 'u' modifier of 'r'                    [V]
 *
 * Drops from the wanted list every name whose archive copy is at least as new
 * as the file on disk.  The comparison is  ar_date >= st_mtime  (blt at
 * 0x00068E), so equal timestamps count as "no update".
 * -------------------------------------------------------------------------*/
void
updatefilter(void)
{
    register int i;
    register char *p;
    struct mwc_stat sb;

    while (getmem()) {
        for (i = 0; i < nfiles; i++) {
            p = files[i];
            if (p == NULL || !match(p))
                continue;
            if (mwc_stat_(p, &sb) < 0)
                error(1, "%s: stat error", p);
            if (arbuf.ar_date < sb.st_mtime)
                continue;
            if (vflag)
                printf("%s: no update.\n", p);
            files[i] = NULL;
            unique(i, p);
        }
        fseek(arfp, arbuf.ar_size, 1);
    }

    for (i = 0; i < nfiles; i++)
        if (files[i] != NULL)
            break;
    if (i >= nfiles)
        error(1, "No work");
}

/* ---------------------------------------------------------------------------
 * move - 0x00072C - verb 'm'                                           [V]
 *
 * Three passes over the archive into one temp file:
 *   1. everything up to the insertion point that is NOT named  (passthru 0)
 *   2. from the top again, only the named members               (passthru 1)
 *   3. from the insertion point on, everything not named        (passthru 0)
 * -------------------------------------------------------------------------*/
void
move(void)
{
    long mark;
    int found;

    setup(1);
    setsym();
    mktemp_archive();

    while ((found = getmem()) != 0) {
        if (posflag == 1 && match(posname))
            break;
        passthru(0);
        if (posflag == 2 && match(posname))
            break;
    }

    if (found == 0 && posflag)
        error(1, "%s: not in archive", posname);

    mark = ftell(arfp);
    if (posflag == 1)
        mark -= 28L;                    /* the header we just read back off */

    fseek(arfp, 2L, 0);
    while (getmem())
        passthru(1);

    if (found) {
        fseek(arfp, mark, 0);
        while (getmem())
            passthru(0);
    }

    wrapup();
}

/* ---------------------------------------------------------------------------
 * passthru - 0x000850                                                  [V]
 *
 * Copies the member now under the read head into the temp file when its
 * "is it one of the named ones" answer equals `want`; otherwise skips it.
 * Does not clear the name from the list - that is matchclear()'s job.
 *
 * NOTE the ar_size is latched into a register (d4, 0x0008A6) BEFORE putmem()
 * byte-swaps the header, and the latched value is what copy() gets.
 * putmem() leaves arbuf in DISK byte order, so the swap has to be undone by
 * the next getmem() - which is exactly what happens: nothing reads arbuf
 * between a putmem() and the following getmem().                       [V]
 * -------------------------------------------------------------------------*/
void
passthru(int want)
{
    register int i;
    long size;
    int found = 0;

    for (i = 0; i < nfiles; i++) {
        if (match(files[i])) {
            found++;
            break;
        }
    }

    if (found == want) {
        if (vflag)
            mesg("copied");
        size = arbuf.ar_size;
        putmem();
        copy(tmpfp, tmpname, arfp, arname, size);
    } else {
        if (vflag)
            mesg("skipped");
        fseek(arfp, arbuf.ar_size, 1);
    }
}

/* ---------------------------------------------------------------------------
 * print - 0x000912 - verb 'p'                                          [V]
 * -------------------------------------------------------------------------*/
void
print(void)
{
    setup(0);
    while (getmem()) {
        if (nfiles == 0 || matchclear())
            pcat();
        else
            fseek(arfp, arbuf.ar_size, 1);
    }
    if (nfiles)
        notfound("found");
}

/* ---------------------------------------------------------------------------
 * pcat - 0x00097A                                                      [V]
 * -------------------------------------------------------------------------*/
void
pcat(void)
{
    if (vflag)
        mesg((char *)0);                /* prints just "name:\n"            */
    copy(stdout, "Stdout", arfp, arname, arbuf.ar_size);
}

/* ---------------------------------------------------------------------------
 * delete - 0x0009C6 - verb 'd'                                         [V]
 * -------------------------------------------------------------------------*/
void
delete(void)
{
    long n;

    if (nfiles == 0)
        error(1, "No work");

    setup(1);
    setsym();
    mktemp_archive();

    while (getmem()) {
        if (matchclear()) {
            if (vflag)
                mesg("deleted");
            fseek(arfp, arbuf.ar_size, 1);
        } else {
            if (vflag)
                mesg("copied");
            n = arbuf.ar_size;
            putmem();
            copy(tmpfp, tmpname, arfp, arname, n);
        }
    }

    if (notfound("deleted"))
        ar_exit(2);

    wrapup();
}

/* ---------------------------------------------------------------------------
 * quick - 0x000AC0 - verb 'q'                                          [V]
 *
 * Appends straight onto the end of the archive.  No temp file, no ranlib
 * update (setsym() is NOT called), no check that the member is already
 * present.  The header swap is open-coded here rather than going through
 * putmem(), because putmem() writes to tmpfp and quick() writes to arfp.
 * -------------------------------------------------------------------------*/
void
quick(void)
{
    register int i;
    register char *p;
    FILE *fp;

    if (nfiles == 0)
        error(1, "No work");

    setup(1);
    fseek(arfp, 0L, 2);

    for (i = 0; i < nfiles; i++) {
        if ((p = files[i]) == NULL)
            continue;
        unique(i, p);
        if ((fp = fopen(p, "rb")) == NULL)
            error(1, "%s: cannot open", p);
        mkhdr(p, fp);
        if (vflag)
            printf("%s: quick insert.\n", p);

        arbuf.ar_date = swapl(arbuf.ar_date);
        arbuf.ar_uid  = swapw(arbuf.ar_uid);
        arbuf.ar_gid  = swapw(arbuf.ar_gid);
        arbuf.ar_mode = swapw(arbuf.ar_mode);
        arbuf.ar_size = swapl(arbuf.ar_size);
        fwrite(&arbuf, 28, 1, arfp);
        if (ferror(arfp))
            ioerr(arname);

        copy(arfp, arname, fp, p, fsize(fp, p));
        fclose(fp);
    }
}

/* ---------------------------------------------------------------------------
 * table - 0x000C68 - verb 't'                                          [V]
 *
 * Plain: the member name, up to 14 characters, then a newline.
 * With v: the name padded with blanks to column 15, then
 *         printf("%5d %5d ", hdr+18, hdr+20)   (see the ar_uid note)
 *         printf("%03o ", ar_mode)
 *         printf("%10ld ", ar_size)
 *         printf("%s", ctime(&ar_date))        (ctime supplies the newline)
 * -------------------------------------------------------------------------*/
void
table(void)
{
    register int i;
    register char *p;
    register int c;

    setup(0);
    while (getmem()) {
        if (nfiles == 0 || matchclear()) {
            p = arbuf.ar_name;
            for (i = 0; i < 14; i++) {
                if ((c = *p++) == '\0')
                    break;
                putc(c, stdout);
            }
            if (vflag) {
                while (i < 15) {
                    putc(' ', stdout);
                    i++;
                }
                printf("%5d %5d ", arbuf.ar_uid, arbuf.ar_gid);
                printf("%03o ", arbuf.ar_mode);
                printf("%10ld ", arbuf.ar_size);
                printf("%s", mwc_ctime(&arbuf.ar_date));
            } else
                putc('\n', stdout);
        }
        fseek(arfp, arbuf.ar_size, 1);
    }
    if (nfiles)
        notfound("found");
}

/* ---------------------------------------------------------------------------
 * extract - 0x000D9E - verb 'x'                                        [V]
 *
 * "cannot create" and "Unable to set time" are error(0, ...) - the only two
 * non-fatal diagnostics in the program.  Everything else is error(1, ...),
 * which exits(2) immediately.
 * -------------------------------------------------------------------------*/
void
extract(void)
{
    register int i;
    register char *q;
    register int c;
    char name[15];
    FILE *fp;
    long tv[2];                         /* struct utimbuf: actime, modtime  */

    setup(0);
    while (getmem()) {
        if (nfiles && !matchclear()) {
            fseek(arfp, arbuf.ar_size, 1);
            continue;
        }
        q = name;
        for (i = 0; i < 14; i++) {
            if ((c = arbuf.ar_name[i]) == '\0')
                break;
            *q++ = c;
        }
        *q = '\0';

        if ((fp = fopen(name, "wb")) == NULL) {
            error(0, "%s: cannot create", name);
            fseek(arfp, arbuf.ar_size, 1);
            continue;
        }
        if (vflag)
            mesg("extracting");
        copy(fp, name, arfp, arname, arbuf.ar_size);
        mwc_chmod(name, arbuf.ar_mode); /* a no-op stub in this libc        */
        fclose(fp);

        if (kflag) {
            mwc_time(&tv[0]);
            tv[1] = arbuf.ar_date;
            if (mwc_utime(name, tv) < 0) {
                error(0, "Unable to set time for %s", name);
                fseek(arfp, arbuf.ar_size, 1);  /* joins the skip tail      */
            }
        }
    }
    if (nfiles)
        notfound("found");
}

/* ---------------------------------------------------------------------------
 * mkhdr - 0x000EFC                                                     [V]
 *
 * Fills arbuf from a file on disk.  The name is the basename - everything
 * after the last '\' (0x5C) - truncated to 14 and NUL-padded to 14.  The path
 * scan runs backwards from the terminating NUL, so a trailing '\' yields an
 * empty name.  The FILE * second argument is loaded into a5 at 0x000F04 and
 * then never used.
 *
 * ar_date is time(0) UNLESS the 'k' modifier was given, in which case it is
 * the file's st_mtime.  That is the opposite default from modern ar.
 * -------------------------------------------------------------------------*/
void
mkhdr(char *path, FILE *fp)
{
    register char *p;
    register char *q;
    struct mwc_stat sb;

    (void)fp;

    for (p = path; *p; p++)
        ;
    while (p > path && p[-1] != '\\')
        p--;

    q = arbuf.ar_name;
    while (*p) {
        if (q >= &arbuf.ar_name[14])
            break;                      /* silently truncate to 14         */
        *q++ = *p++;
    }
    while (q < &arbuf.ar_name[14])
        *q++ = '\0';

    if (mwc_stat_(path, &sb) < 0)
        error(1, "%s: stat error", path);

    if (kflag)
        arbuf.ar_date = sb.st_mtime;
    else
        mwc_time(&arbuf.ar_date);

    arbuf.ar_gid  = sb.st_uid;          /* as written; see the ar_uid note  */
    arbuf.ar_uid  = sb.st_gid;
    arbuf.ar_mode = sb.st_mode & 0777;
    arbuf.ar_size = sb.st_size;
}

/* ---------------------------------------------------------------------------
 * matchclear - 0x000FC6                                                [V]
 * Number of listed names the current member matches; each match is removed
 * from the list.  A member can consume more than one identical argument.
 * -------------------------------------------------------------------------*/
int
matchclear(void)
{
    register int i;
    register char *p;
    int n = 0;

    for (i = 0; i < nfiles; i++) {
        if ((p = files[i]) == NULL)
            continue;
        if (!match(p))
            continue;
        n++;
        files[i] = NULL;
    }
    return n;
}

/* ---------------------------------------------------------------------------
 * unique - 0x001022                                                    [V]
 * Removes every LATER argument whose full path string equals this one, so a
 * name repeated on the command line is inserted once.  strcmp, not match():
 * two different paths with the same basename both survive.
 * -------------------------------------------------------------------------*/
void
unique(int i, char *name)
{
    register int j;
    register char *p;

    for (j = i + 1; j < nfiles; j++) {
        if ((p = files[j]) == NULL)
            continue;
        if (strcmp(name, p) == 0)
            files[j] = NULL;
    }
}

/* ---------------------------------------------------------------------------
 * notfound - 0x00107E                                                  [V]
 * "Not <verb>:" then every name still in the list, to stderr, no newline.
 * -------------------------------------------------------------------------*/
int
notfound(char *what)
{
    register int i;
    register char *p;
    int n = 0;

    for (i = 0; i < nfiles; i++) {
        if ((p = files[i]) == NULL)
            continue;
        if (n++ == 0)
            fprintf(stderr, "Not %s:", what);
        fprintf(stderr, "%s", p);
    }
    return n;
}

/* ---------------------------------------------------------------------------
 * copy - 0x0010F2                                                      [V]
 * The single member-body transfer routine.  512 bytes at a time through
 * iobuf; a short read blames iname, a short write blames oname.
 * -------------------------------------------------------------------------*/
void
copy(FILE *ofp, char *oname, FILE *ifp, char *iname, long size)
{
    register int n;

    if (symfp)
        mksym(ofp, ifp);

    while (size) {
        n = (size > 512L) ? 512 : (int)size;
        if ((int)fread(iobuf, 1, n, ifp) != n)
            ioerr(iname);
        if ((int)fwrite(iobuf, 1, n, ofp) != n)
            ioerr(oname);
        size -= n;
    }
}

/* ---------------------------------------------------------------------------
 * getmem - 0x0011A0                                                    [V]
 * Reads one 28-byte header and converts it out of disk byte order.
 * Returns 0 at clean EOF; a read error is reported, then 0 is returned too.
 * -------------------------------------------------------------------------*/
int
getmem(void)
{
    if (fread(&arbuf, 28, 1, arfp) != 1) {
        if (ferror(arfp))
            ioerr(arname);
        return 0;
    }
    arbuf.ar_date = swapl(arbuf.ar_date);
    arbuf.ar_uid  = swapw(arbuf.ar_uid);
    arbuf.ar_gid  = swapw(arbuf.ar_gid);
    arbuf.ar_mode = swapw(arbuf.ar_mode);
    arbuf.ar_size = swapl(arbuf.ar_size);
    return 1;
}

/* ---------------------------------------------------------------------------
 * putmem - 0x001256                                                    [V]
 * The inverse, to tmpfp.  arbuf is left in DISK byte order afterwards.
 * -------------------------------------------------------------------------*/
void
putmem(void)
{
    arbuf.ar_date = swapl(arbuf.ar_date);
    arbuf.ar_uid  = swapw(arbuf.ar_uid);
    arbuf.ar_gid  = swapw(arbuf.ar_gid);
    arbuf.ar_mode = swapw(arbuf.ar_mode);
    arbuf.ar_size = swapl(arbuf.ar_size);
    fwrite(&arbuf, 28, 1, tmpfp);
    if (ferror(tmpfp))
        ioerr(tmpname);
}

/* ---------------------------------------------------------------------------
 * match - 0x001300                                                     [V]
 * Does the path's basename equal the current member's ar_name?  Compares at
 * most 14 characters and treats a 14-character name as matching a path whose
 * basename is exactly 14 long.  match(NULL) is 0, which is why passthru()
 * can call it on empty argv slots.
 * -------------------------------------------------------------------------*/
int
match(char *path)
{
    register char *p;
    register char *q;
    register int n;

    if (path == NULL)
        return 0;

    for (p = path; *p; p++)
        ;
    while (p > path && p[-1] != '\\')
        p--;

    q = arbuf.ar_name;
    for (n = 14; n; n--) {
        if (*q++ != *p)
            return 0;
        if (*p++ == '\0')
            return 1;
    }
    return 1;                           /* 14 characters, both exhausted    */
}

/* ---------------------------------------------------------------------------
 * setup - 0x001360                                                     [V]
 *
 * writable == 0: open "rb"; a missing archive is fatal.
 * writable != 0: open "rb"; if that fails create it with "wb", reopen it
 *                "wrb", announce "%s: new archive." unless 'c', write ARMAG.
 *                If it did exist, close and reopen it "rwb".
 * Then read and check the magic.  The mode strings "wrb" and "rwb" are this
 * libc's spelling of "w+b" and "r+b".
 * -------------------------------------------------------------------------*/
void
setup(int writable)
{
    short mag;

    if ((arfp = fopen(arname, "rb")) == NULL) {
        if (!writable)
            error(1, "%s: cannot open", arname);
        if ((arfp = fopen(arname, "wb")) == NULL ||
            (arfp = freopen(arname, "wrb", arfp)) == NULL)
            error(1, "%s: cannot create", arname);
        if (!cflag)
            printf("%s: new archive.\n", arname);
        mag = swapw(ARMAG);
        fwrite(&mag, 2, 1, arfp);
        if (ferror(arfp))
            ioerr(arname);
        return;
    }

    if (writable) {
        fclose(arfp);
        if ((arfp = fopen(arname, "rwb")) == NULL)
            error(1, "%s: cannot open", arname);
    }

    fread(&mag, 2, 1, arfp);
    if (ferror(arfp))
        ioerr(arname);
    if (swapw(mag) != (short)ARMAG)
        error(1, "%s: not an archive", arname);
}

/* ---------------------------------------------------------------------------
 * mktemp_archive - 0x00152C                                            [V]
 * Temp file in $TMPDIR (or "\tmp"), or in "." if the 'l' modifier was given;
 * prefix "v"; six X's replaced by mktmpname().  Gets its own ARMAG.
 * -------------------------------------------------------------------------*/
void
mktemp_archive(void)
{
    short mag;

    tmpname = mktmpname(lflag ? "." : (char *)0, "v");
    if ((tmpfp = fopen(tmpname, "wb")) == NULL)
        error(1, "%s: cannot create", tmpname);
    mag = swapw(ARMAG);
    fwrite(&mag, 2, 1, tmpfp);
    if (ferror(tmpfp))
        ioerr(tmpname);
}

/* ---------------------------------------------------------------------------
 * wrapup - 0x0015E2                                                    [V]
 *
 * Copies the temp file back over the archive, splicing in the ranlib.sym
 * member if one was built.  Note the archive is reopened "wb", i.e. it is
 * truncated: if the copy fails half way the archive is destroyed.
 *
 * The final layout is
 *      ARMAG | [ranlib.sym member] | temp file from offset 2 to EOF
 * which is what makes the ranlib offsets come out relative to the end of the
 * ranlib.sym member (see the format notes at the top).
 * -------------------------------------------------------------------------*/
void
wrapup(void)
{
    register FILE *fp;
    short mag;

    fclose(tmpfp);
    tmpfp = NULL;
    fclose(arfp);

    if ((fp = fopen(tmpname, "rb")) == NULL)
        error(1, "%s: cannot reopen", tmpname);
    if ((arfp = fopen(arname, "wb")) == NULL)
        error(1, "%s: cannot reopen", arname);
    if (vflag)
        printf("%s: copy back.\n", arname);

    if (fread(&mag, 2, 1, fp) != 1)
        ioerr(tmpname);
    if (fwrite(&mag, 2, 1, arfp) != 1)
        ioerr(arname);

    if (symfp)
        wrsym();

    copy(arfp, arname, fp, tmpname, fsize(fp, tmpname) - 2L);

    tmpfp = fp;                         /* so ar_exit() still unlinks it    */
}

/* ---------------------------------------------------------------------------
 * error - 0x00173E                                                     [V]
 * Uses this libc's %r conversion: "print the format string and argument list
 * addressed by the next argument", i.e. vfprintf() a decade early.  The
 * original is literally
 *      fprintf(stderr, "%r", &fmt);
 *      fprintf(stderr, ".\n");
 * -------------------------------------------------------------------------*/
void
error(int fatal, char *fmt, ...)
{
    fprintf(stderr, "%s", fmt);         /* the original passes &fmt to %r   */
    fprintf(stderr, ".\n");
    if (fatal)
        ar_exit(2);
    status = 1;
}

/* ---------------------------------------------------------------------------
 * mesg - 0x00178E                                                      [V]
 * "<member name>:" then, if what != NULL, " <what>." then a newline.
 * -------------------------------------------------------------------------*/
void
mesg(char *what)
{
    register char *p;
    register int c;

    for (p = arbuf.ar_name; p < &arbuf.ar_name[14]; ) {
        if ((c = *p++) == '\0')
            break;
        putc(c, stdout);
    }
    putc(':', stdout);
    if (what)
        printf(" %s.", what);
    putc('\n', stdout);
}

/* ---------------------------------------------------------------------------
 * ar_exit - 0x001804                                                   [V]
 * -------------------------------------------------------------------------*/
void
ar_exit(int n)
{
    if (tmpfp)
        mwc_unlink(tmpname);
    exit(n);
}

/* 0x00182E [V] */
void
ioerr(char *name)
{
    error(1, "%s: I/O error", name);
}

/* 0x00184E [V] */
void
usage(void)
{
    fprintf(stderr, "Usage: ar options [posname] afile [name ...].\n");
    ar_exit(2);
}

/* ---------------------------------------------------------------------------
 * fsize - 0x001876                                                     [V]
 * st_size of `name`.  The FILE * is loaded into a5 and never used - the
 * register is saved and restored for nothing.
 * -------------------------------------------------------------------------*/
long
fsize(FILE *fp, char *name)
{
    struct mwc_stat sb;

    (void)fp;
    if (mwc_stat_(name, &sb) < 0)
        error(1, "%s: stat error", name);
    return sb.st_size;
}

/* ---------------------------------------------------------------------------
 * setsym - 0x0018BC                                                    [V]
 *
 * Decides whether this run must maintain a symbol directory, and opens the
 * scratch file if so.  Called only by the three rewriting verbs r, m and d.
 *
 *   - If the archive's first member is "ranlib.sym", it is skipped and
 *     sflag is turned on, so an archive that already has a directory keeps
 *     one without the user having to say 's'.
 *   - Except under 'd': "ar d lib.a ranlib.sym" really does delete it.
 *   - If the first member is NOT ranlib.sym the read head is backed up 28
 *     bytes so the caller sees that member; and if 's' was asked for while
 *     deleting, the header name is overwritten with "ranlib.sym" purely so
 *     that matchclear() will consume a "ranlib.sym" argument.
 * -------------------------------------------------------------------------*/
void
setsym(void)
{
    if (getmem()) {
        if (match("ranlib.sym")) {
            fseek(arfp, arbuf.ar_size, 1);
            if (verb == delete && matchclear()) {
                if (vflag)
                    mesg("deleted");
            } else
                sflag++;
        } else {
            fseek(arfp, -28L, 1);
            if (sflag && verb == delete) {
                strcpy(arbuf.ar_name, "ranlib.sym");
                matchclear();
            }
        }
    }

    if (sflag) {
        if ((symfp = fopen("ranlib.sym", "wb")) == NULL)
            error(1, "%s: cannot create", "ranlib.sym");
    }
}

/* ---------------------------------------------------------------------------
 * putsym - 0x0019B6                                                    [V]
 * One 20-byte ranlib entry: 16 name bytes straight out of the l.out symbol
 * buffer, then the pre-swapped 4-byte offset.
 * -------------------------------------------------------------------------*/
void
putsym(void)
{
    if (fwrite(symbuf.s_name, 16, 1, symfp) != 1 ||
        fwrite(&ranoff, 4, 1, symfp) != 1)
        ioerr("ranlib.sym");
}

/* ---------------------------------------------------------------------------
 * getsym - 0x001A14                                                    [V]
 * Reads one l.out symbol entry: 22 bytes with a 32-bit value when
 * (l_flag & 0x10), otherwise 20 bytes with a 16-bit value which is widened
 * to 32 bits unsigned.  Returns fread's item count.
 * -------------------------------------------------------------------------*/
int
getsym(FILE *fp)
{
    int n;

    if (lhdr.l_flag & 0x10) {
        n = (int)fread(&symbuf, 22, 1, fp);
        symbuf.s_value = swapl(symbuf.s_value);
    } else {
        n = (int)fread(&symbuf, 20, 1, fp);
        symbuf.s_value = (unsigned short)swapw(*(short *)&symbuf.s_value);
    }
    symbuf.s_type = swapw(symbuf.s_type);
    return n;
}

/* ---------------------------------------------------------------------------
 * mksym - 0x001AB8                                                     [V]
 *
 * Called from copy() for every member written while a directory is being
 * built, with the read head at the start of the member's data.  Leaves the
 * read head exactly where it found it.
 * -------------------------------------------------------------------------*/
void
mksym(FILE *ofp, FILE *ifp)
{
    long here;
    long off;
    int i, n;

    ranoff = swapl(ftell(ofp) - 28L - 2L);
    here   = ftell(ifp);

    lhdr.l_magic = 0;
    if (fread(&lhdr, 48, 1, ifp) != 1)
        goto out;
    if (swapw(lhdr.l_magic) != 0x0107)          /* not an object module     */
        goto out;
    lhdr.l_magic = 0x0107;
    lhdr.l_flag  = swapw(lhdr.l_flag);

    if (lhdr.l_flag & 0x10)
        lhdr.l_hdrsize = swapw(lhdr.l_hdrsize);
    else
        lhdr.l_hdrsize = 0x2C;                  /* 44 */

    off = lhdr.l_hdrsize - 48;
    for (i = 0; i < 7; i++) {
        if (i == 2 || i == 5)
            continue;
        lhdr.l_size[i] = swapl(lhdr.l_size[i]);
        off += lhdr.l_size[i];
    }
    fseek(ifp, off, 1);                         /* now at the symbol table  */

    lhdr.l_ssize = swapl(lhdr.l_ssize);
    n = (int)ldivide(lhdr.l_ssize, (lhdr.l_flag & 0x10) ? 22L : 20L);

    while (n-- > 0) {
        if (!getsym(ifp))
            error(1, "truncated module %.*s", 14, arbuf.ar_name);
        if (!(symbuf.s_type & 0x10))
            continue;                           /* not external             */
        if ((symbuf.s_type & 0x0F) == 0x0A)
            continue;                           /* excluded class           */
        putsym();
    }

out:
    fseek(ifp, here, 0);
}

/* ---------------------------------------------------------------------------
 * wrsym - 0x001CC2                                                     [V]
 *
 * Turns the scratch ranlib.sym file into the archive's first member and
 * removes it.  The date is stamped 30 seconds into the future so that the
 * directory always looks newer than the archive it describes; LD tolerates a
 * further 150 seconds of drift before it prints "outdated ranlib".
 *
 * Note the temporary reassignment of tmpfp: putmem() writes to tmpfp, and
 * here the header must go to the archive, so arfp is copied into tmpfp
 * across the call and tmpfp is cleared afterwards (which also stops
 * ar_exit() from unlinking a file that no longer exists under that name).
 * -------------------------------------------------------------------------*/
void
wrsym(void)
{
    register FILE *fp;

    fclose(symfp);
    symfp = NULL;

    if ((fp = fopen("ranlib.sym", "rb")) == NULL)
        error(1, "%s: cannot reopen", "ranlib.sym");

    mkhdr("ranlib.sym", fp);
    mwc_time(&arbuf.ar_date);
    arbuf.ar_date += 30;

    tmpfp = arfp;
    putmem();
    tmpfp = NULL;

    copy(arfp, arname, fp, "ranlib.sym", fsize(fp, "ranlib.sym"));
    fclose(fp);
    mwc_unlink("ranlib.sym");
}

/* ===========================================================================
 * ## What is not reconstructed
 * ===========================================================================
 *
 * 1. crt0, TEXT 0x000000 .. 0x000110, 272 bytes.                       [S]
 *    Control flow read, not transcribed.  See the note above.  Identical in
 *    shape to the other binaries in this toolchain; touches DATA 0x004720
 *    (environ), 0x004756 ("ar"), 0x004B4C (ARGV= vector) and 0x004B9E
 *    (stack size / limit).
 *
 * 2. The bundled libc, TEXT 0x001DA2 .. 0x004610, 10,862 bytes,
 *    79 call targets.                                                  [I]
 *    Boundary proven both ways (see the header comment).  The pieces ar
 *    actually uses are listed above with their addresses.  Nothing in it
 *    is ar-specific: it is the same stdio / GEMDOS shim that CPP, CC0..CC3,
 *    AS and LD carry.  Three parts of it are worth knowing about anyway:
 *      - printf 0x0026F4, with a 15-entry conversion dispatch table at DATA
 *        0x004678 (see ar-tables.md) and the non-standard %r conversion that
 *        error() depends on.
 *      - stat 0x003ADC: a GEMDOS Fsfirst/Fsnext emulation that fills a
 *        30-byte V7-shaped struct stat and leaves st_uid/st_gid at 0.
 *      - chmod 0x0036C0: "clr.w d0 ; rts".  A stub.  `ar x` therefore does
 *        not restore permissions; ar_mode is carried but never applied.
 *
 * 3. Inside the ranlib machinery, three things are described but not named:
 *    - struct ldheader fields at +4 (0x004E16), +40 and +44 (0x004E3A,
 *      0x004E3E) are never referenced by ar, so their meaning is unknown
 *      from this binary.
 *    - the seven longs at +8..+35 are summed with indices 2 and 5 omitted;
 *      what each one is must come from LD.PRG or AS.PRG, which build the
 *      header rather than merely stepping over it.  AS writes the 0x0107
 *      magic at its own 0x0037F2 into a buffer at its 0x009C8A.
 *    - the meaning of symbol type bit 0x10 and of low nibble 0x0A is
 *      inferred from what is included and excluded, not read.           [S]
 *
 * 4. BSS 0x004E58 .. 0x004E67, 16 bytes.  Between the 22 bytes of symbuf and
 *    ranoff at 0x004E68.  No instruction anywhere in the binary references
 *    it.  Most likely struct ldsym was declared larger than the 22 bytes ar
 *    actually reads.
 *
 * 5. BSS 0x004E6C .. 0x004F2E, 194 bytes: libc's, not ar's.  Includes the
 *    30-byte zero template used by stat (0x004ED8), the GEMDOS DTA
 *    (0x004EF6, 44 bytes) and its extracted fields (0x004F05..0x004F13).
 *
 * 6. DATA 0x004970 .. 0x004BCC, 604 bytes: libc's.  Time-zone rule string
 *    (0x0049B4), asctime template "AAA AAA DD DD:DD:DD DDDD" (0x0049D8),
 *    day/month names, the days-per-month table (0x004A2E), the _iob array
 *    (0x004A60) and the three FILE structures, printf's floating-point
 *    apology (0x004AFC), the GEMDOS drive table (0x004B44/0x004B50), and
 *    malloc's arena head (0x004B70..0x004BA0) and "Bad pointer in free."
 * ===========================================================================
 */
