/*
 * ld.c - reconstruction of LD.PRG, the Mark Williams C 1.0.4 linker
 *        for the Atari ST.
 *
 * ---------------------------------------------------------------------------
 * BINARY
 *   File          LD.PRG, GEMDOS 0x601A, 27,553 bytes, no symbol table
 *   TEXT          0x000000-0x005A20   23,072 bytes
 *   DATA          0x005A20-0x006718    3,320 bytes
 *   BSS           0x006718-0x006A88      880 bytes
 *   File offset   = 28 + address
 *   Build stamp   DATA 0x005B84:
 *                 "#:-);-)8-)/usr/src/cmd/nld/ld/1986/6/17/22/51#(-8(-;(-:"
 *
 * PROVENANCE
 *   Every other binary in this toolchain stamps /usr/src/c/m68000/st/<pass>/.
 *   This one stamps /usr/src/cmd/nld/ld/ - the COHERENT command tree, not the
 *   ST compiler project.  The code confirms it throughout: a 12-entry machine
 *   table (PDP-11 ... NS16000), Coherent's ar magic 0177535, 14-character
 *   archive member names, "ranlib.sym", "/coherent" as the default -k system
 *   name, LIBPATH, separate I/D, shared/private text, and Z8001 segmented
 *   pointer conversion (ptov/vtop).  See ld-tables.md, "Provenance".
 *
 * FUNCTION COUNT
 *   135 call targets.  54 lie below 0x00311C and are the linker proper;
 *   81 lie at or above it and are the statically linked Mark Williams libc.
 *   LIBC BOUNDARY: 0x00311C (calloc).  The last linker function is vtop at
 *   0x0030C6.  Linker code 12,572 bytes, libc 10,500 bytes.
 *
 * WHAT IS RECONSTRUCTED
 *   All 53 C functions of the linker proper have real bodies here (the 54th,
 *   at 0x000000, is the assembler crt0 and is described in a comment).
 *   The 81 libc routines are declarations with addresses only.
 *
 * CONFIDENCE MARKING (per BRIEF.md)
 *   [V] read instruction by instruction
 *   [S] layout and control flow verified, code paraphrased
 *   [I] identified from strings/call graph, body NOT transcribed
 *
 * Compiles clean with:
 *   gcc -fsyntax-only -Wall -Wno-implicit-function-declaration ld.c
 * ---------------------------------------------------------------------------
 */

/*
 * No system header: the names below are the 1986 Mark Williams libc, and a
 * trailing underscore keeps them from colliding with the host's builtins so
 * that this file compiles cleanly on a modern toolchain.  The address in the
 * comment beside each declaration is the real one in LD.PRG.
 */
#define NULL 0
typedef struct _iobuf FILE;     /* libc FILE, 26 bytes; see ld-tables.md */
extern FILE *errfp;             /* DATA 0x006584 (_iob[2], stderr)       */
extern FILE *outfp_;            /* DATA 0x00656A (_iob[1], stdout)       */

typedef long            LONG;
typedef unsigned short  UWORD;

/* ======================================================================
 * 1.  THE l.out OBJECT FORMAT, AS THIS LINKER READS IT
 *
 * Cross-checked against CC2/cc2-tables.md, which documents the same format
 * from cc2's *writer*.  Agreements and one disagreement are recorded in
 * ld-tables.md, section "Object format: agreement with cc2".
 * ====================================================================== */

/*
 * Nine segments.  The names come from the pointer table at DATA 0x005F84,
 * which the diagnostics index by segment number.                      [V]
 */
#define SEG_SHRI    0           /* shared instruction (text)            */
#define SEG_PRVI    1           /* private instruction                  */
#define SEG_BSSI    2           /* bss, instruction space  - no image   */
#define SEG_SHRD    3           /* shared data                          */
#define SEG_PRVD    4           /* private data                         */
#define SEG_BSSD    5           /* bss, data space         - no image   */
#define SEG_DEBUG   6           /* debug                                */
#define SEG_SYM     7           /* symbol table                         */
#define SEG_REL     8           /* relocation records                   */
#define NSEG        9

/*
 * Symbol / relocation "segment" codes 0..6 are the segments above.
 * 7 is illegal for a symbol ("references symbol segment", 0x0003CC) and
 * illegal for a relocation opcode.  9 and 10 are pseudo-segments:      [V]
 */
#define SEG_ABS     9           /* absolute, no relocation needed       */
#define SEG_UNDEF   10          /* undefined / common                   */

#define S_EXT       0x10        /* symbol/reloc type bit: global        */
#define T_UNDEF     0x1A        /* S_EXT|SEG_UNDEF - undefined external */
#define T_ABS       0x19        /* S_EXT|SEG_ABS   - absolute external  */
#define T_BSSD      0x15        /* S_EXT|SEG_BSSD  - a placed common    */

/* l.out header, 48 bytes.  Read by fread_(,0x30,1,) at 0x000F22.       [V] */
struct lhdr {
    UWORD   l_magic;            /* +0x00  0x0107                        */
    UWORD   l_flag;             /* +0x02  see LF_* below                */
    UWORD   l_mach;             /* +0x04  machine, 1..11; 68000 == 10   */
    UWORD   l_hdrlen;           /* +0x06  0x0030                        */
    LONG    l_size[NSEG];       /* +0x08  one size per segment          */
    LONG    l_entry;            /* +0x2C  entry point                   */
};                              /*        = 48 bytes                    */

#define LF_SEPSD    0x0001      /* separate shared/private   (-n)   [V] */
#define LF_SEPID    0x0002      /* separate I and D          (-i)   [V] */
#define LF_NOREL    0x0004      /* relocation discarded             [S] */
#define LF_KERNEL   0x0008      /* driver/kernel image       (-k)   [V] */
#define LF_32BIT    0x0010      /* 32-bit values; required          [V] */
#define LF_SHLIB    0x0020      /* uses a shared library            [S] */
#define LF_SHARED   0x0040      /* IS a shared library              [V] */
#define LF_D        0x0080      /* set by -D; meaning not decoded   [I] */

/* Symbol record on disk, 22 bytes.  Read at 0x00116E, written at 0x000A44 */
struct lsym {                                                       /* [V] */
    char    ls_name[16];        /* +0x00  NUL padded, truncated at 16   */
    UWORD   ls_type;            /* +0x10  S_EXT | segment code          */
    LONG    ls_value;           /* +0x12                                */
};                              /*        = 22 bytes                    */

/*
 * Relocation record, 5 or 7 bytes, read at 0x001ADE.                 [V]
 *
 *      byte    type
 *      long    address being patched   (written as two little-endian
 *                                       words, high word first)
 *      word    symbol index            only when (type & 0x0F) == 7
 *
 * type bits:  0x0F  relocation class: 0..5 a segment, 7 external,
 *                                     9 absolute; 6, 8 and >9 are
 *                                     "bad relocation opcode %03o"
 *             0x10  the item was pc-relative
 *             0x20  the item is a word
 *             0x40  the item is a long
 *             (neither 0x20 nor 0x40 -> the item is a byte)
 */
#define R_CLASS     0x0F
#define R_PCREL     0x10
#define R_WORD      0x20
#define R_LONG      0x40
#define R_EXTERN    7

/* ---------------------------------------------------------------------
 * Coherent ar(1) archive, as read by ldfile() at 0x000A8A            [V]
 * ------------------------------------------------------------------- */
#define ARMAG       0xFF5D      /* 0177535, after swab_()                */

struct ar_hdr {                 /* 28 bytes                             */
    char    ar_name[14];        /* +0x00                                */
    LONG    ar_date;            /* +0x0E                                */
    UWORD   ar_uid;             /* +0x12   \                            */
    UWORD   ar_gid;             /* +0x14    > not read by the linker    */
    UWORD   ar_mode;            /* +0x16   /                            */
    LONG    ar_size;            /* +0x18                                */
};

struct ranlib {                 /* one "ranlib.sym" entry, 20 bytes     */
    char    ran_name[16];       /* +0x00                                */
    LONG    ran_off;            /* +0x10  offset from end of ranlib.sym */
};

/* ======================================================================
 * 2.  IN-CORE STRUCTURES
 * ====================================================================== */

/*
 * struct area, 16 bytes.  There is one array of nine of these for the
 * output (BSS 0x006850) and one embedded in every struct file.
 *
 * During pass 2 the first field is reused as a running *position* and the
 * third as a running *remaining count*; getb()/putb() drive both.      [V]
 */
struct area {
    LONG    a_base;             /* +0x00 virtual base; pass 2: position */
    LONG    a_off;              /* +0x04 offset of the image in a file  */
    LONG    a_len;              /* +0x08 length; pass 2: bytes left     */
    LONG    a_delta;            /* +0x0C this file's offset within the
                                 *       combined output segment        */
};

/*
 * struct sym, 32 bytes, malloc_'d at 0x001440.  ls_name..ls_value are laid
 * out so that &s->s_name is a valid struct lsym: putsym() fwrites 22 bytes
 * straight from there.                                                [V]
 */
struct sym {
    struct sym  *s_next;        /* +0x00 hash chain                     */
    char         s_name[16];    /* +0x04                                */
    UWORD        s_type;        /* +0x14                                */
    LONG         s_value;       /* +0x16                                */
    struct file *s_file;        /* +0x1A defining/first-referencing file */
    UWORD        s_index;       /* +0x1E index in the output symbol tab  */
};

/*
 * struct file, 0xA8 + 4*nsym bytes, malloc_'d at 0x001032.
 * One per object module actually linked in (archive members included),
 * plus the zero-filled padding modules place() inserts.                [V]
 */
struct file {
    struct file *f_next;        /* +0x00                                */
    char        *f_name;        /* +0x04 NULL for a padding module      */
    char         f_mod[14];     /* +0x08 archive member name, "" if not */
    struct area  f_area[NSEG];  /* +0x16 .. +0xA5                       */
    UWORD        f_nsym;        /* +0xA6                                */
    struct sym  *f_sym[1];      /* +0xA8 index -> symbol, NULL if the
                                 *       symbol was discarded by -x/-X  */
};

#define NHASH   64              /* hash() % 64, table at BSS 0x006748   */

/* ======================================================================
 * 3.  GLOBALS  (BSS/DATA addresses given; every one was located by
 *     reading a reference, never by scanning)                        [V]
 * ====================================================================== */

/* -- the output header, DATA 0x005BF8, initialised { 0x0107,0x0010,0,0x30 } */
struct lhdr objhdr = { 0x0107, LF_32BIT, 0, 0x30 };

char   *outname   = "l.out";    /* DATA 0x005BC0 -> 0x005C28            */
char   *progname  = "ld";       /* DATA 0x005BBC                        */
long    _stksize  = 0x2000;     /* DATA 0x005BC4, read by crt0          */
char  **environ;                /* DATA 0x005B80, set by crt0           */

static char *segname[NSEG] = {  /* DATA 0x005F84                        */
    "SHRI", "PRVI", "BSSI", "SHRD", "PRVD", "BSSD", "DEBUG", "SYM", "REL"
};
static char *lastopen;          /* DATA 0x005FA8, adjacent to segname   */

int   mflag;                    /* 0x006718  -m   WRITTEN, NEVER READ   */
int   dflag;                    /* 0x00671A  -d   define commons        */
int   sflag;                    /* 0x00671C  -s   strip symbols         */
int   rflag;                    /* 0x00671E  -r   relocatable output    */
int   Lflag;                    /* 0x006720  -L   allow wraparound      */
char *relocbase;                /* 0x006722  -R argument, unparsed      */
char *entryname;                /* 0x006726  -e argument, unparsed      */
char  outstat[30];              /* 0x00672A  stat_ buf; +4 = st_mode     */

struct sym  *htab[NHASH];       /* 0x006748 .. 0x006848                 */
struct file *filelist;          /* 0x006848                             */
struct file *filetail;          /* 0x00684C                             */
struct area  area[NSEG];        /* 0x006850 .. 0x0068E0                 */

int   nundef;                   /* 0x0068E0                             */
long  commonsize;               /* 0x0068E2                             */
int   machine;                  /* 0x0068E6  0 until the first object   */
struct sym *etextsym;           /* 0x0068E8                             */
struct sym *edatasym;           /* 0x0068EC                             */
struct sym *endsym;             /* 0x0068F0                             */
int   Xflag;                    /* 0x0068F4  -X  drop 'L' locals        */
int   xflag;                    /* 0x0068F6  -x  drop all locals        */
int   wflag;                    /* 0x0068F8  -w  "watch!"               */
int   bigend;                   /* 0x0068FA  object is big-endian       */
int   hiwordfirst;              /* 0x0068FC  long = high word first     */
char *driver;                   /* 0x0068FE  NEVER WRITTEN in this
                                 *           build - see notes          */
FILE *segfp[NSEG];              /* 0x006902  output handle per segment  */
FILE *infp[NSEG];               /* 0x006926  input handle per segment   */
char  pathbuf[128];             /* 0x00694A .. 0x0069CA, pathfind_()     */

/*
 * area[7].a_base (0x0068C0) doubles as the symbol-table write counter and
 * area[8].a_base (0x0068D0) as the relocation write counter; area[8].a_len
 * (0x0068D8) is the relocation byte count that reaches the header.     [V]
 */

/* -- machine-parameter tables, all 12 longs indexed by `machine`     [V] --
 * The values are tabulated in ld-tables.md; only the 68000 column matters
 * on the ST.  Declared, not spelled out, to keep this file readable.
 */
extern char *machname[12];      /* DATA 0x0061EA */
extern long  defbase[12];       /* DATA 0x00621A  default load address  */
extern long  segsize[12];       /* DATA 0x00624A  wraparound granularity */
extern long  pagesize[12];      /* DATA 0x00627A  round-up granularity  */
extern long  maxseg[12];        /* DATA 0x0062AA  maximum segment size  */
extern long  drvbase[12];       /* DATA 0x0062DA  driver window base    */
extern long  drvtop[12];        /* DATA 0x00630A  driver window limit   */

/* ======================================================================
 * 4.  FORWARD DECLARATIONS - the linker proper
 * ====================================================================== */

int   main(int argc, char **argv, char **envp);         /* 0x000110 */
FILE *mkoutput(long size);                              /* 0x000774 */
long  filesize(struct area *a);                         /* 0x000854 */
long  layout(struct area *a, long off);                 /* 0x000878 */
void  docommon(struct sym *s);                          /* 0x0008E6 */
void  defbuiltin(struct sym *s, int seg, int quiet);    /* 0x000996 */
void  putsym(struct lsym *ls);                          /* 0x0009F8 */
int   ldfile(char *name);                               /* 0x000A8A */
int   armember(FILE *fp, long pos, char *nm, char *md); /* 0x000DAA */
int   ldobj(FILE *fp, long pos, char *nm, char *md);    /* 0x000EEE */
struct sym *symenter(struct lsym *ls, struct file *f);  /* 0x001300 */
void  redefined(struct sym *s, struct file *f);         /* 0x001544 */
int   comconflict(struct file *of, struct file *nf, char *nm); /* 0x0015A6 */
void  ldsyms(char *name);                               /* 0x00163C */
struct sym *findundef(char *name);                      /* 0x0017B6 */
int   hash(char *name);                                 /* 0x001816 */
long  symoffset(struct lhdr *h);                        /* 0x00184E */
void  swaphdr(struct lhdr *h);                          /* 0x00189C */
void  pass2(struct file *f);                            /* 0x00190A */
void  padout(struct file *f);                           /* 0x001FBC */
void  putbytes(char *p, int n, FILE *fp, struct area *a);/* 0x002060 */
int   getword(FILE *fp, struct area *a);                /* 0x0020A0 */
long  getlong(FILE *fp, struct area *a);                /* 0x0020D0 */
int   getlew(FILE *fp, struct area *a);                 /* 0x00212E */
int   getbew(FILE *fp, struct area *a);                 /* 0x00216C */
int   getb(FILE *fp, struct area *a);                   /* 0x0021AA */
void  putword(int w, FILE *fp, struct area *a);         /* 0x0021DA */
void  putlong(long v, FILE *fp, struct area *a);        /* 0x002214 */
void  putlew(int w, FILE *fp, struct area *a);          /* 0x00228A */
void  putbew(int w, FILE *fp, struct area *a);          /* 0x0022C8 */
void  putb(int c, FILE *fp, struct area *a);            /* 0x002306 */
long  getl(FILE *fp, struct area *a);                   /* 0x002324 */
void  note(char *fmt, ...);                             /* 0x002368 */
void  fatal(char *fmt, ...);                            /* 0x002382 */
void  usage(char *fmt, ...);                            /* 0x0023B0 */
void  filerr(char *file, char *fmt, ...);               /* 0x0023CA */
void  moderr(char *file, char *mod, char *fmt, ...);    /* 0x0023EA */
void  ferr(struct file *f, char *fmt, ...);             /* 0x002434 */
void  symerr(struct sym *s, char *fmt, ...);            /* 0x00246A */
void  setoutbases(long addr);                           /* 0x0024DA */
long  place(int seg, long addr);                        /* 0x0025E8 */
long  segtrunc(long v);                                    /* 0x002800 */
void  setdeltas(void);                                  /* 0x002834 */
void  getargs(int argc, char **argv);                   /* 0x0028B2 */
void  adduflag(char *name);                             /* 0x002BB4 */
long  getaddr(char *s, char *what);                     /* 0x002C00 */
int   digit(int c);                                     /* 0x002D4A */
void  setfilebases(struct area *a, struct lhdr *h);     /* 0x002D9E */
long  setbase(struct area *a, struct lhdr *h, long ad); /* 0x002F02 */
long  datastart(struct lhdr *h, long addr);             /* 0x002FEA */
long  roundup(long v);                                  /* 0x00303A */
long  ptov(long v);                                     /* 0x003070 */
long  vtop(long v);                                     /* 0x0030C6 */

/* ======================================================================
 * 5.  THE BUNDLED LIBC - identified only, bodies NOT transcribed.  [I]
 *     TEXT 0x00311C-0x005A20, 81 functions, 10,500 bytes.
 *     Signatures are from the call sites, which were read.
 * ====================================================================== */

char *calloc2_(long n, long size);       /* 0x00311C  calloc, long args  */
char *calloc16_(int n, int size);        /* 0x003160  calloc, int args   */
char *getenv_(char *name);               /* 0x003180                     */
char *xmalloc_(long n);                  /* 0x003272  the real malloc    */
char *malloc_(unsigned n);               /* 0x00336E  int-arg wrapper    */
void  free_(void *p);                    /* 0x003386  "Bad pointer in free." */
char *pathfind_(char *path, char *nm, int mode); /* 0x0033EC  ',' list, '\' sep */
char *strcpyn_(char *d, int n);         /* 0x003490  [I]                */
char *sbrk2_(long n);                    /* 0x0034B8  [I] heap extend    */
char *strdup2_(char *s, int n);          /* 0x0035BA  [I] alloc+copy     */
char *strcat2_(char *d, char *s);        /* 0x0035D6  [I]                */
int   strlen_(char *s);                  /* 0x0035F8                     */
int   strncmp_(char *a, char *b, int n); /* 0x00361A                     */
void  printf_(char *fmt, ...);           /* 0x003660  -> stdout          */
void  fprintf_(FILE *fp, char *f, ...);  /* 0x00367A                     */
void  sprintf_(char *b, char *f, ...);   /* 0x003692                     */
void  doprnt_(FILE *fp, char **ap);     /* 0x0036CE  the %-engine       */
int   fgetc_(FILE *fp);                 /* 0x003B1A                     */
int   fputc_(int c, FILE *fp);          /* 0x003B60  adds CR in text mode */
FILE *fopen_(char *nm, char *mode);      /* 0x003BB6                     */
FILE *freopen_(char *nm, char *md, FILE *f); /* 0x003C0A                 */
void  setbuf_(FILE *fp, char *buf);      /* 0x003C38                     */
int   fread_(void *p, int sz, int n, FILE *f);  /* 0x003C62              */
int   fwrite_(void *p, int sz, int n, FILE *f); /* 0x003D1E              */
void  rewind_(FILE *fp);                 /* 0x003DB8                     */
int   fseek_(FILE *fp, long off, int wh);/* 0x003DDE                     */
int   fextend_(FILE *fp, long sz, int w);/* 0x003E4C  grow file to sz    */
int   fclose_(FILE *fp);                 /* 0x0042EA                     */
int   fileno2_(FILE *fp);                /* 0x004678                     */
void  exit_(int n);                      /* 0x0046EC                     */
long  swabl_(long v);                    /* 0x0047A2  swap/ror8/swap/rol8 */
int   swab_(int v);                      /* 0x0047B0  ror.w #8           */
int   chmod_(char *nm, int mode);        /* 0x0047B8  stub: returns 0    */
int   stat_(char *nm, char *buf);        /* 0x004C42  via Fsfirst        */
int   unlink_(char *nm);                 /* 0x004DDC  via Fdelete        */
long  lseek2_(int fd, long off, int wh); /* 0x004974                     */
int   write2_(int fd, char *b, int n);   /* 0x004DFE                     */
long  gemdos_(int fn, ...);              /* 0x0050AC  trap #1 thunk      */
long  udiv_(long a, long b);             /* 0x0050D2                     */
long  lmul_(long a, long b);             /* 0x00515E                     */
/* ... 40 further libc routines (printf_ %e/%f/%g, time, GEMDOS file I/O,
 *     buffer management) are not enumerated; see ld-tables.md.        */

/* ======================================================================
 * 6.  crt0 - TEXT 0x000000, 272 bytes, hand-written assembler.       [V]
 *
 * Reads the basepage from 4(sp).  Builds argv from the environment block
 * at bp+0x2C, honouring an "ARGV=" entry (the Mimimum/extended-argument
 * convention: when the environment carries ARGV=, the real argv strings
 * follow it and the command tail is ignored); otherwise it splits the
 * 128-byte command tail at bp+0x80 on spaces and uses "ld" as argv[0].
 * Stores the environment pointer in `environ` (0x005B80), Mshrink()s to
 * the end of BSS + _stksize (0x005BC4 = 0x2000), then
 *      main(argc, argv, envp);
 *      exit_(that);
 * When the command tail was used (no ARGV=) it also does
 *      dup2(fdopen-ish 2 -> 0)   [0x00489A / 0x0048F2]
 * to make the console usable.  Not expressible in C; not transcribed.
 * ====================================================================== */

/* ======================================================================
 * 7.  MAIN                                                           [V]
 * ====================================================================== */

int
main(int argc, char **argv, char **envp)
{
    struct sym  *s;
    struct file *f;
    FILE        *ofp;
    long         base, size;
    int          i, nsymout;

    getargs(argc, argv);        /* loads every object as it is seen */

    if (machine == 0)           /* nothing set the machine word */
        fatal("no input found");

    if (nundef != 0) {
        sflag = 0;                              /* must keep symbols */
        objhdr.l_flag &= ~LF_SEPID;
    } else if (!rflag) {
        dflag++;                                /* force -d */
        if (area[SEG_REL].a_len != 0) {
            objhdr.l_flag |= LF_NOREL;
            area[SEG_REL].a_len = 0;
        }
    }

    if (dflag)
        area[SEG_BSSD].a_len += commonsize;
    if (sflag)
        area[SEG_SYM].a_len = 0;
    if (wflag)
        note("# undefined=%d", nundef);

    if (relocbase)
        base = getaddr(relocbase, "relocation base");
    else if (objhdr.l_flag & LF_KERNEL)
        base = drvbase[machine];
    else
        base = defbase[machine];

    setoutbases(base);          /* area[0..5].a_base                    */
    setdeltas();                /* every file's a_delta per segment     */

    size = filesize(area);      /* area[i].a_off, and the total         */
    ofp  = mkoutput(size);

    if (wflag)
        note("size: %ld", size);

    /* one output handle per segment, pre-positioned */
    for (i = 0; i < NSEG; i++) {
        if (i == SEG_BSSI || i == SEG_BSSD)
            continue;
        if (area[i].a_len == 0)
            continue;
        if ((segfp[i] = fopen_(outname, "rwb")) == NULL)
            fatal("cannot open %s (seg %d)", outname, i);
        fseek_(segfp[i], area[i].a_off, 0);
    }

    if (dflag) {
        defbuiltin(etextsym, SEG_PRVI, objhdr.l_flag & LF_KERNEL);
        defbuiltin(edatasym, SEG_PRVD, objhdr.l_flag & LF_KERNEL);
    }

    /*
     * Relocate every symbol and emit the output symbol table.
     * defbuiltin() left etext_/edata_ holding their segment's *length*;
     * the a_base added here is what turns that into an address.
     */
    nsymout = 0;
    for (i = 0; i < NHASH; i++) {
        for (s = htab[i]; s != NULL; s = s->s_next) {
            int seg = s->s_type & ~S_EXT;

            if (seg < SEG_SYM) {
                s->s_value += area[seg].a_base
                            + s->s_file->f_area[seg].a_delta;
            } else if (seg == SEG_SYM) {
                symerr(s, "references symbol segment");
            } else if (s->s_type == T_UNDEF) {
                if (s->s_value != 0) {          /* a common */
                    if (dflag)
                        docommon(s);
                } else if (strncmp_(s->s_name, "end_", 16) != 0 && !rflag) {
                    symerr(s, "undefined");
                }
            }
            s->s_index = nsymout++;
            if (!sflag)
                putsym((struct lsym *)s->s_name);
        }
    }

    if (dflag) {
        defbuiltin(endsym, SEG_BSSD, objhdr.l_flag & LF_KERNEL);
        if (endsym != NULL) {
            endsym->s_index = nsymout++;
            if (endsym->s_type == T_BSSD)
                endsym->s_value += area[SEG_BSSD].a_base;
            putsym((struct lsym *)endsym->s_name);
        }
    }

    if (entryname)
        objhdr.l_entry = getaddr(entryname, "entry point");
    else if (objhdr.l_flag & LF_KERNEL)
        objhdr.l_entry = drvbase[machine];
    else
        objhdr.l_entry = defbase[machine];
    objhdr.l_entry = ptov(objhdr.l_entry);

    for (f = filelist; f != NULL; f = f->f_next)
        pass2(f);

    /* the header goes out last, byte-swapped in place */
    objhdr.l_magic  = swab_(objhdr.l_magic);
    objhdr.l_flag   = swab_(objhdr.l_flag);
    objhdr.l_mach   = swab_(objhdr.l_mach);
    objhdr.l_hdrlen = swab_(objhdr.l_hdrlen);
    objhdr.l_entry  = swabl_(objhdr.l_entry);
    for (i = 0; i < NSEG; i++)
        objhdr.l_size[i] = swabl_(area[i].a_len);

    if (driver == NULL) {
        fwrite_(&objhdr, 0x30, 1, ofp);
        fclose_(ofp);
        for (i = 0; i < NSEG; i++) {
            if (i == SEG_BSSI || i == SEG_BSSD)
                continue;
            if (area[i].a_len == 0)
                continue;
            fclose_(segfp[i]);
        }
    } else {
        /*
         * DEAD CODE in this build: `driver` (BSS 0x0068FE) is read at
         * 0x00066C, 0x0006FA and 0x000724 and written NOWHERE.  In the
         * Coherent original -k presumably loads a driver image here and
         * the header is stamped into its front.                     [V]
         */
        for (i = 0; i < 0x30; i++)
            driver[i] = ((char *)&objhdr)[i];
        fwrite_(driver, 1, /* driver length */ 0, ofp);
    }

    if (nundef == 0 || dflag) {
        chmod_(outname, *(UWORD *)(outstat + 4));
        return 0;
    }
    if (rflag)
        return 0;
    return nundef;
}

/* ======================================================================
 * 8.  OUTPUT FILE CREATION                                           [V]
 * ====================================================================== */

/* mkoutput - 0x000774.  Creates l.out, pre-grows it to its final size and
 * reopens it "rwb" so the nine per-segment handles can seek and write in
 * place.  fextend_()'s filler comes from an uninitialised 512-byte stack
 * buffer, so anything never overwritten is stack garbage - harmless here
 * because layout() leaves no holes.                                  [V/S] */
FILE *
mkoutput(long size)
{
    FILE *fp;

    if ((fp = fopen_(outname, "wb")) == NULL) {
        if (unlink_(outname) != 0 || (fp = fopen_(outname, "wb")) == NULL)
            fatal("cannot create %s", outname);
    }
    stat_(outname, outstat);
    chmod_(outname, *(UWORD *)(outstat + 4));    /* a stub on GEMDOS */

    setbuf_(fp, NULL);
    fextend_(fp, size, 0);
    fp = freopen_(outname, "rwb", fp);
    setbuf_(fp, NULL);
    return fp;
}

/* filesize - 0x000854 */
long
filesize(struct area *a)
{
    return layout(a, 0L);
}

/*
 * layout - 0x000878.  Assigns each segment's image offset, starting at
 * off + 48 (the header) and skipping the two bss segments, which have no
 * image.  Returns the total.  Used both for the output file and, from
 * ldobj(), to locate the segments inside an input object.            [V]
 */
long
layout(struct area *a, long off)
{
    struct area *p;
    long         cur = off + 0x30;

    for (p = a; p < a + NSEG; p++) {
        if (p == a + SEG_BSSI || p == a + SEG_BSSD)
            continue;
        p->a_off = cur;
        cur += p->a_len;
    }
    return cur;
}

/* ======================================================================
 * 9.  COMMONS AND THE THREE BUILTIN SYMBOLS                          [V]
 * ====================================================================== */

/*
 * docommon - 0x0008E6.  Gives one common symbol storage at the end of
 * BSSD.  If the block would straddle a machine "segment" boundary the
 * whole of BSSD is bumped to the next boundary first.
 * The argument is &s->s_name, so the offsets here are lsym offsets.   [V]
 */
void
docommon(struct sym *s)
{
    long size = s->s_value;
    long addr, end;

    if (size >= segsize[machine])
        fatal("symbol %s has length larger than segment size", s);

    addr = area[SEG_BSSD].a_base + area[SEG_BSSD].a_len - commonsize;
    if (segtrunc(addr) != segtrunc(addr + size)) {
        end = roundup(addr);
        area[SEG_BSSD].a_len += end - addr;
        printf_("padding BSSD by %D bytes for commons.", end - addr);
        addr = end;
    }
    s->s_value = addr;
    commonsize -= size;
    s->s_type = T_BSSD;
}

/*
 * defbuiltin - 0x000996.  etext_ / edata_ / end_.  Note the value stored
 * is the segment's *length*, not its address: main's relocation loop adds
 * area[seg].a_base afterwards, which is what makes it an address.     [V]
 */
void
defbuiltin(struct sym *s, int seg, int quiet)
{
    if (s == NULL)
        return;
    if (s->s_type == T_UNDEF && s->s_value == 0) {
        s->s_type  = seg | S_EXT;
        s->s_value = area[seg].a_len;
    } else if (!quiet) {
        symerr(s, "redefines builtin");
    }
}

/*
 * putsym - 0x0009F8.  22 bytes, byte-swapped on the way out and swapped
 * back afterwards so the in-core value stays usable.                  [V]
 */
void
putsym(struct lsym *ls)
{
    ls->ls_value = ptov(ls->ls_value);
    ls->ls_type  = swab_(ls->ls_type);
    ls->ls_value = swabl_(ls->ls_value);

    putbytes((char *)ls, 22, segfp[SEG_SYM], &area[SEG_SYM]);

    ls->ls_type  = swab_(ls->ls_type);
    ls->ls_value = swabl_(ls->ls_value);
    ls->ls_value = vtop(ls->ls_value);
}

/* ======================================================================
 * 10.  READING INPUT: PLAIN OBJECTS AND ARCHIVES                     [V]
 * ====================================================================== */

/*
 * ldfile - 0x000A8A.  One command-line file.  Returns 0 if it could not
 * be opened at all (so getargs() can report "can't open %s"), 1 otherwise.
 *
 * Archive handling, in full:
 *   - the 2-byte magic decides archive vs object;
 *   - if the FIRST member is "ranlib.sym" and its date is within 150
 *     seconds of the archive's mtime, drive the link from the ranlib
 *     index: each 20-byte entry is a symbol name plus an offset measured
 *     from the END of the ranlib.sym member;
 *   - otherwise scan every member sequentially, and repeat the whole scan
 *     as long as a pass pulled something in and symbols are still
 *     undefined.  (The ranlib path re-scans the index the same way.)  [V]
 */
int
ldfile(char *name)
{
    FILE            *fp, *fp2;
    char             sbuf[30];
    struct ar_hdr    ah;
    struct ranlib    rl;
    long             pos, first;
    int              magic, added;

    if ((fp = fopen_(name, "rb")) == NULL)
        return 0;
    stat_(name, sbuf);

    if (fread_(&magic, 2, 1, fp) != 1)
        fatal("can't read %s", name);
    magic = swab_(magic);

    if (magic != (int)ARMAG) {          /* a plain object file */
        rewind_(fp);
        ldobj(fp, 0L, name, "");
        fclose_(fp);
        return 1;
    }

    if (fread_(&ah, 0x1C, 1, fp) != 1) { fclose_(fp); return 1; }
    ah.ar_date = swabl_(ah.ar_date);
    ah.ar_size = swabl_(ah.ar_size);
    first = ah.ar_size + 0x1E;          /* 2 magic + 28 header */

    if (strncmp_(ah.ar_name, "ranlib.sym", 14) != 0) {
        first = 2;
        goto sequential;
    }

    /* ---- ranlib index ---- */
    if (ah.ar_date + 0x96 < *(long *)(sbuf + 22)) {     /* st_mtime */
        filerr(name, "outdated ranlib");
        goto sequential;
    }
    fp2 = fopen_(name, "rb");
    if (wflag)
        filerr(name, "ranlib");
    do {
        added = 0;
        for (pos = 0x1E; pos < first; pos += 0x14) {
            fseek_(fp2, pos, 0);
            if (fread_(&rl, 0x14, 1, fp2) != 1)
                break;
            if (findundef(rl.ran_name) == NULL)
                continue;
            rl.ran_off = swabl_(rl.ran_off) + first;
            fseek_(fp, rl.ran_off, 0);
            if (fread_(&ah, 0x1C, 1, fp) != 1)
                break;
            added |= ldobj(fp, rl.ran_off + 0x1C, name, ah.ar_name);
        }
    } while (nundef != 0 && added);
    fclose_(fp2);
    fclose_(fp);
    return 1;

    /* ---- sequential scan ---- */
sequential:
    do {
        added = 0;
        for (pos = first; pos < *(long *)(sbuf + 14); ) {  /* st_size */
            fseek_(fp, pos, 0);
            if (fread_(&ah, 0x1C, 1, fp) != 1)
                break;
            ah.ar_size = swabl_(ah.ar_size);
            pos += 0x1C;
            added |= armember(fp, pos, name, ah.ar_name);
            pos += ah.ar_size;
        }
    } while (nundef != 0 && added);

    fclose_(fp);
    return 1;
}

/*
 * armember - 0x000DAA.  Decides whether one archive member is wanted: read
 * its header and symbol table, and take it if it *defines* a symbol that
 * is currently undefined-with-zero-value.  Note the test excludes commons
 * (findundef requires value == 0), so a common never drags a member in. [V]
 */
int
armember(FILE *fp, long pos, char *nm, char *md)
{
    struct lhdr  h;
    struct lsym  ls;
    int          n;

    if (fread_(&h, 0x30, 1, fp) != 1) { moderr(nm, md, "can't read");   return 0; }
    swaphdr(&h);
    if (h.l_magic != 0x0107)         { moderr(nm, md, "bad header");   return 0; }
    if (!(h.l_flag & LF_32BIT))      { moderr(nm, md, "not a 32-bit l.out"); return 0; }

    fseek_(fp, symoffset(&h), 1);
    for (n = (int)udiv_(h.l_size[SEG_SYM], 22L); n > 0; n--) {
        if (fread_(&ls, 22, 1, fp) != 1) {
            moderr(nm, md, "bad symbol segment");
            return 0;
        }
        ls.ls_type = swab_(ls.ls_type);
        if (!(ls.ls_type & S_EXT) || ls.ls_type == T_UNDEF)
            continue;
        if (findundef(ls.ls_name) == NULL)
            continue;
        fseek_(fp, pos, 0);
        ldobj(fp, pos, nm, md);
        return 1;
    }
    return 0;
}

/*
 * ldobj - 0x000EEE.  THE OBJECT FILE READER.  Reads one l.out header,
 * builds a struct file, reads the symbol segment, and accumulates the
 * segment lengths into the global area table.  Returns 1 if the module
 * was taken.                                                          [V]
 */
int
ldobj(FILE *fp, long pos, char *nm, char *md)
{
    struct lhdr  h;
    struct lsym  ls;
    struct file *f;
    int          i, n, seg;

    if (wflag)
        moderr(nm, md, "adding");

    if (fread_(&h, 0x30, 1, fp) != 1) { moderr(nm, md, "can't read");  return 0; }
    swaphdr(&h);
    if (h.l_magic != 0x0107)         { moderr(nm, md, "bad header");  return 0; }
    if (!(h.l_flag & LF_32BIT))      { moderr(nm, md, "not 32-bit load module"); return 0; }

    if (h.l_flag & LF_SHARED) {                 /* a shared library */
        objhdr.l_flag |= LF_SHLIB;
        if (wflag)
            moderr(nm, md, "shared library adding");
        ldsyms(nm);                             /* symbols only, no code */
        return 0;
    }
    if (h.l_flag & LF_SEPID) { moderr(nm, md, "cannot load separated I/D"); return 0; }
    if (h.l_flag & LF_SEPSD) { moderr(nm, md, "cannot load separated shared/private"); return 0; }

    if (objhdr.l_mach == 0) {
        machine = h.l_mach;
        objhdr.l_mach = machine;
        switch (machine) {                      /* jump table DATA 0x5A20 */
        case 1:  case 6:                        /* PDP-11, iAPX 86        */
            bigend = 0; hiwordfirst = 1; break;
        case 4:  case 5:  case 10:              /* Z8001, Z8002, 68000    */
            bigend = 1; hiwordfirst = 1; break;
        default:
            moderr(nm, md, "can't load %s code (yet)", machname[machine]);
            exit_(1);
        }
    } else if (h.l_mach != machine) {
        moderr(nm, md, "inconsistent machine");
        return 0;
    }

    n = (int)udiv_(h.l_size[SEG_SYM], 22L);
    f = (struct file *)malloc_(4 * n + 0xA8);
    if (f == NULL)
        fatal("out of space");

    if (filelist == NULL)
        filelist = f;
    else
        filetail->f_next = f;
    filetail  = f;
    f->f_next = NULL;
    f->f_name = nm;
    for (i = 0; i < 14; i++)
        f->f_mod[i] = md[0] ? md[i] : 0;

    for (i = 0; i < NSEG; i++)
        f->f_area[i].a_len = h.l_size[i];
    setfilebases(f->f_area, &h);        /* this module's own bases  */
    layout(f->f_area, pos);             /* image offsets in the file */
    f->f_nsym = n;

    fseek_(fp, symoffset(&h), 1);
    for (i = 0; i < n; i++) {
        if (fread_(&ls, 22, 1, fp) != 1) {
            moderr(nm, md, "bad symbol segment");
            f->f_nsym = i;
            break;
        }
        ls.ls_type  = swab_(ls.ls_type);
        ls.ls_value = swabl_(ls.ls_value);
        seg = ls.ls_type & ~S_EXT;
        if (seg < SEG_SYM)                      /* make it segment-relative */
            ls.ls_value -= f->f_area[seg].a_base;
        else if (seg == SEG_ABS)
            ls.ls_value = vtop(ls.ls_value);
        f->f_sym[i] = symenter(&ls, f);
    }

    for (i = 0; i < NSEG; i++)
        if (i != SEG_SYM)
            area[i].a_len += h.l_size[i];
    return 1;
}

/* ======================================================================
 * 11.  THE SYMBOL TABLE                                              [V]
 * ====================================================================== */

/*
 * hash - 0x001816.  Sum of up to 16 name bytes (stopping at NUL) taken as
 * a 16-bit quantity, then the *signed* remainder mod 64.               [V]
 */
int
hash(char *name)
{
    int i, sum;

    for (i = 0, sum = 0; *name && i < 16; i++)
        sum += *name++;
    return (short)sum % NHASH;
}

/*
 * symenter - 0x001300.  Enter or merge one symbol record.  Returns the
 * in-core symbol, or NULL when -x/-X discarded it (pass 2 then reports
 * "symbol %d not kept" if a relocation still refers to it).
 *
 * The resolution rules, exactly as coded:
 *   new undefined, old defined     : the new record is a common -> check
 *                                    it against the definition; a plain
 *                                    reference is simply dropped
 *   new undefined, old undefined   : keep the larger common size
 *   new defined,   old defined     : "redefined in file %s"
 *   new defined,   old undefined   : take the definition, having first
 *                                    checked any pending common
 *
 * The 22-byte name/type/value copy at 0x001490 is written with
 * `move.w #$16,d0 ... dbra`, i.e. 23 bytes.  The 23rd lands on the first
 * byte of s_file, which the next statement overwrites.  Harmless, but it
 * is in the binary.                                                    [V]
 */
struct sym *
symenter(struct lsym *ls, struct file *f)
{
    struct sym *s;
    int         h, i;

    h = hash(ls->ls_name);

    if (!(ls->ls_type & S_EXT)) {               /* a local symbol */
        if (xflag)
            return NULL;
        if (Xflag && ls->ls_name[0] == 'L')
            return NULL;
        goto create;                            /* kept, but never matched */
    }

    for (s = htab[h]; s != NULL; s = s->s_next) {
        if (!(s->s_type & S_EXT))
            continue;
        if (strncmp_(s->s_name, ls->ls_name, 16) != 0)
            continue;

        if (ls->ls_type == T_UNDEF) {
            if (s->s_type != T_UNDEF) {         /* old is a definition */
                if (ls->ls_value == 0)
                    return s;                   /* just a reference */
                comconflict(s->s_file, f, s->s_name);
                return s;
            }
            if (s->s_value >= ls->ls_value)     /* keep the bigger common */
                return s;
            if (s->s_value == 0)
                nundef--;
            commonsize += ls->ls_value - s->s_value;
        } else {
            if (s->s_type != T_UNDEF) {
                redefined(s, f);
                return s;
            }
            if (s->s_value != 0 &&
                comconflict(f, s->s_file, s->s_name) == 0)
                return s;
            if (s->s_value == 0)
                nundef--;
            s->s_type = ls->ls_type;
        }
        s->s_value = ls->ls_value;
        s->s_file  = f;
        return s;
    }

create:
    if ((s = (struct sym *)malloc_(32)) == NULL)
        fatal("out of space");
    area[SEG_SYM].a_len += 22;          /* the output symbol table grows */
    s->s_next = htab[h];
    htab[h]   = s;
    for (i = 0; i <= 22; i++)                   /* 23 bytes - see above */
        ((char *)s->s_name)[i] = ((char *)ls)[i];
    s->s_file = f;

    if (strncmp_(s->s_name, "etext_", 16) == 0)      { etextsym = s; return s; }
    if (strncmp_(s->s_name, "edata_", 16) == 0)      { edatasym = s; return s; }
    if (strncmp_(s->s_name, "end_",   16) == 0)      { endsym   = s; return s; }

    if (s->s_type == T_UNDEF) {
        if (s->s_value == 0)
            nundef++;
        else
            commonsize += s->s_value;
    }
    return s;
}

/* redefined - 0x001544 */
void
redefined(struct sym *s, struct file *f)
{
    if (f->f_mod[0] == 0)
        symerr(s, "redefined in file %s", f->f_name);
    else
        symerr(s, "redefined in file %s: module %.*s", f->f_name, 14, f->f_mod);
}

/*
 * comconflict - 0x0015A6.  A common may coexist with a definition in a
 * data segment, but not with one in SHRI or PRVI.  Returns 1 if it is
 * allowed, 0 after reporting.                                          [V]
 */
int
comconflict(struct file *of, struct file *nf, char *nm)
{
    int seg = ((struct sym *)(nm - 4))->s_type & ~S_EXT;

    if (seg != SEG_SHRI && seg != SEG_PRVI)
        return 1;
    if (nf->f_mod[0] == 0)
        ferr(of, "common %.*s: conflicts with code in file %s",
             16, nm, nf->f_name);
    else
        ferr(of, "common %.*s: conflicts with code in file %s: module %.*s",
             16, nm, nf->f_name, 14, nf->f_mod);
    return 0;
}

/*
 * ldsyms - 0x00163C.  -k, and any object flagged LF_SHARED.  Imports
 * *definitions only* from an already-linked l.out: each defined global
 * whose name matches a currently-undefined symbol becomes an ABSOLUTE
 * definition (type 0x19).  No code, no relocation, no struct file.    [V]
 */
void
ldsyms(char *name)
{
    FILE        *fp;
    struct lhdr  h;
    struct lsym  ls;
    struct sym  *s;
    int          n;

    if ((fp = fopen_(name, "rb")) == NULL)
        fatal("can't open %s", name);
    if (fread_(&h, 0x30, 1, fp) != 1)                                 return;
    swaphdr(&h);
    if (h.l_magic != 0x0107)      { filerr(name, "bad header");      return; }
    if (!(h.l_flag & LF_32BIT))   { filerr(name, "not 32-bit load module"); return; }
    if (h.l_mach != machine)      { filerr(name, "inconsistent machine");   return; }

    fseek_(fp, symoffset(&h), 1);
    for (n = (int)udiv_(h.l_size[SEG_SYM], 22L); n > 0; n--) {
        if (fread_(&ls, 22, 1, fp) != 1) {
            filerr(name, "bad symbol segment");
            return;
        }
        ls.ls_type  = swab_(ls.ls_type);
        ls.ls_value = swabl_(ls.ls_value);
        if (!(ls.ls_type & S_EXT) || ls.ls_type == T_UNDEF)
            continue;
        if ((s = findundef(ls.ls_name)) == NULL)
            continue;
        s->s_type  = T_ABS;
        s->s_value = vtop(ls.ls_value);
        nundef--;
    }
}

/* findundef - 0x0017B6.  Genuinely undefined (value 0) symbols only.  [V] */
struct sym *
findundef(char *name)
{
    struct sym *s;

    for (s = htab[hash(name)]; s != NULL; s = s->s_next)
        if (s->s_type == T_UNDEF && s->s_value == 0 &&
            strncmp_(s->s_name, name, 16) == 0)
            break;
    return s;
}

/* ======================================================================
 * 12.  HEADER HELPERS                                                [V]
 * ====================================================================== */

/*
 * symoffset - 0x00184E.  Distance from just past the 48-byte header to
 * the symbol segment: any excess header length, plus the images of
 * segments 0..6 that actually occupy file space.                       [V]
 */
long
symoffset(struct lhdr *h)
{
    long off = h->l_hdrlen - 0x30;
    int  i;

    for (i = 0; i < SEG_SYM; i++)
        if (i != SEG_BSSI && i != SEG_BSSD)
            off += h->l_size[i];
    return off;
}

/*
 * swaphdr - 0x00189C.  The four words and the NINE sizes.  l_entry at
 * +0x2C is deliberately left alone: an input object's entry point is
 * never used.                                                          [V]
 */
void
swaphdr(struct lhdr *h)
{
    long *p;

    h->l_magic  = swab_(h->l_magic);
    h->l_flag   = swab_(h->l_flag);
    h->l_mach   = swab_(h->l_mach);
    h->l_hdrlen = swab_(h->l_hdrlen);
    for (p = h->l_size; p < h->l_size + NSEG; p++)
        *p = swabl_(*p);
}

/* ======================================================================
 * 13.  PASS 2 - COPY AND RELOCATE                                    [V]
 *
 * Nine FILE* are held open on the current input object, one per segment,
 * so that the code image and the relocation stream can be walked in
 * parallel without seeking.  The handles are cached across modules that
 * come from the same file (`lastopen`), which matters for archives.
 *
 * Each struct area doubles as a cursor here: a_base counts *up* through
 * addresses, a_len counts *down* through the bytes that remain, and
 * getb() returns -1 when a_len hits zero.  That is why the loop's
 * end-of-relocations test is `type == 0xFFFF`.
 * ====================================================================== */
void
pass2(struct file *f)
{
    struct area *fa, *ga;
    FILE        *ifp, *ofp, *relfp, *relout;
    struct sym  *s;
    struct area *relarea;
    long         addr, value;
    int          i, type, symno, c;

    if (f->f_name == NULL) {            /* a padding module */
        padout(f);
        return;
    }
    if (wflag)
        ferr(f, "loading");

    for (i = 0; i < NSEG; i++) {
        if (i != SEG_REL && segfp[i] == NULL)
            continue;
        if (lastopen != f->f_name) {
            if (lastopen != NULL)
                fclose_(infp[i]);
            if ((infp[i] = fopen_(f->f_name, "rb")) == NULL) {
                filerr(f->f_name, "can't open (pass 2)");
                exit_(1);
            }
        }
        fseek_(infp[i], f->f_area[i].a_off, 0);
        if (wflag && f->f_area[i].a_len != 0 && i <= SEG_BSSD)
            note("relocating seg#%d[0x%06X]@0x%06X to 0x%06X",
                 i, f->f_area[i].a_len, f->f_area[i].a_base,
                 area[i].a_base);
    }
    lastopen = f->f_name;

    relfp   = infp[SEG_REL];
    relarea = &f->f_area[SEG_REL];
    relout  = segfp[SEG_REL];           /* NULL unless -r */

    while ((type = getb(relfp, relarea)) != 0xFFFF) {
        addr = getl(relfp, relarea);

        /* which segment does the patch address fall in? */
        for (i = 0, fa = f->f_area; i < SEG_SYM; i++, fa++)
            if (addr >= fa->a_base && fa->a_base + fa->a_len > addr)
                break;
        if (i == SEG_BSSI || i == SEG_BSSD || i == SEG_SYM) {
            ferr(f, "bad relocation address 0x%06X", addr);
            continue;
        }

        ifp = infp[i];
        ofp = segfp[i];
        ga  = &area[i];

        while (fa->a_base < addr)               /* copy up to the item */
            putb(getb(ifp, fa), ofp, ga);

        /*
         * The class arms each add their own contribution to `value` and,
         * under -r, emit the outgoing record; then EVERY arm converges on
         * 0x001C22, which applies the pc-relative fix-up and dispatches on
         * the item size.  The convergence matters: the still-undefined
         * external path reaches 0x001C22 too (0x001D40 -> 0x001C96 ->
         * 0x001C22), so its item is pc-adjusted like any other.       [V]
         */
        value = 0;
        switch (type & R_CLASS) {

        case 0: case 1: case 2: case 3: case 4: case 5:         /* 0x001DC8 */
            value += area[type & R_CLASS].a_base
                   - f->f_area[type & R_CLASS].a_base;
            /* fall through to the shared emit tail at 0x001DF0 */
        case SEG_ABS:                                           /* 0x001DF0 */
            if (relout != NULL) {
                putb(type, relout, &area[SEG_REL]);
                putlew((int)(ga->a_base >> 16), relout, &area[SEG_REL]);
                putlew((int)ga->a_base,         relout, &area[SEG_REL]);
            }
            break;

        case R_EXTERN:                                          /* 0x001C60 */
            symno = getlew(relfp, relarea);
            if (symno >= f->f_nsym) {
                ferr(f, "bad reloc. sym. no. %d", symno);
                break;
            }
            if ((s = f->f_sym[symno]) == NULL) {
                ferr(f, "symbol %d not kept", symno);
                break;
            }
            if (s->s_type == T_UNDEF) {
                /* still undefined: pass the external through unchanged,
                 * 7 bytes, and leave `value` at 0                       */
                if (relout != NULL) {
                    putb(type, relout, &area[SEG_REL]);
                    putlew((int)(ga->a_base >> 16), relout, &area[SEG_REL]);
                    putlew((int)ga->a_base,         relout, &area[SEG_REL]);
                    putlew(s->s_index,              relout, &area[SEG_REL]);
                }
                break;
            }
            value += s->s_value;
            if (relout != NULL) {
                /* resolved: rewrite as a segment-relative record, 5 bytes,
                 * and shrink the header's relocation size by the two the
                 * symbol index no longer occupies                       */
                putb((type & 0xFFF0) | (s->s_type & 0x0F),
                     relout, &area[SEG_REL]);
                putlew((int)(ga->a_base >> 16), relout, &area[SEG_REL]);
                putlew((int)ga->a_base,         relout, &area[SEG_REL]);
                area[SEG_REL].a_len -= 2;
            }
            break;

        default:                                                /* 0x001E42 */
            ferr(f, "bad relocation opcode %03o", type);
            continue;
        }

        if (type & R_PCREL)                     /* old pc - new pc, 0x001C22 */
            value += fa->a_base - ga->a_base;

        switch (type & (R_WORD | R_LONG)) {          /* table 0x005A70 */
        case 0:                                 /* byte */
            value += (char)getb(ifp, fa);
            putb((int)value, ofp, ga);
            break;
        case R_WORD:
            value += (UWORD)getword(ifp, fa);
            putword((int)value, ofp, ga);
            break;
        case R_LONG:
            value += vtop(getlong(ifp, fa));
            putlong(ptov(value), ofp, ga);
            break;
        default:
            ferr(f, "bad relocation opcode %03o", type);
            break;
        }
    }

    /* copy each segment's tail */
    for (i = 0; i < SEG_SYM; i++) {
        if ((ofp = segfp[i]) == NULL)
            continue;
        ifp = infp[i];
        fa  = &f->f_area[i];
        ga  = &area[i];
        while ((c = getb(ifp, fa)) != 0xFFFF)
            putb(c, ofp, ga);
    }

    /* the two bss segments have no image, so just advance the cursors */
    area[SEG_BSSD].a_base += f->f_area[SEG_BSSD].a_len;
    area[SEG_BSSI].a_base += f->f_area[SEG_BSSI].a_len;
}

/*
 * padout - 0x001FBC.  A padding module has exactly one non-zero segment
 * length; write that many zero bytes into it.                          [V]
 */
void
padout(struct file *f)
{
    struct area *ga;
    FILE        *fp;
    long         n;
    int          i;

    for (i = 0; i < 6; i++)
        if ((n = f->f_area[i].a_len) != 0)
            break;
    if (wflag)
        note("paddding %s for %D bytes", segname[i], n);
    if ((fp = segfp[i]) == NULL)
        return;
    ga = &area[i];
    while (n-- > 0)
        putb(0, fp, ga);
}

/* ======================================================================
 * 14.  BYTE-LEVEL I/O.  These are what make the l.out byte order what it
 *      is, and they confirm it from the reading side.                [V]
 * ====================================================================== */

void
putbytes(char *p, int n, FILE *fp, struct area *a)
{
    while (n-- > 0)
        putb(*p++, fp, a);
}

/* getb - 0x0021AA.  -1 once the area's byte count is exhausted. */
int
getb(FILE *fp, struct area *a)
{
    if (a->a_len == 0)
        return -1;
    a->a_len--;
    a->a_base++;
    return fgetc_(fp);
}

/* putb - 0x002306 */
void
putb(int c, FILE *fp, struct area *a)
{
    a->a_base++;
    fputc_(c, fp);
}

int  getlew(FILE *fp, struct area *a)   /* 0x00212E  low byte first  */
{ int lo = getb(fp, a); return (lo & 0xFF) | (getb(fp, a) << 8); }

int  getbew(FILE *fp, struct area *a)   /* 0x00216C  high byte first */
{ int hi = getb(fp, a); return ((hi & 0xFF) << 8) | (getb(fp, a) & 0xFF); }

void putlew(int w, FILE *fp, struct area *a)    /* 0x00228A */
{ putb(w & 0xFF, fp, a); putb((w >> 8) & 0xFF, fp, a); }

void putbew(int w, FILE *fp, struct area *a)    /* 0x0022C8 */
{ putb((w >> 8) & 0xFF, fp, a); putb(w & 0xFF, fp, a); }

/* machine-order word: the CODE IMAGE goes through these */
int  getword(FILE *fp, struct area *a)          /* 0x0020A0 */
{ return bigend ? getbew(fp, a) : getlew(fp, a); }

void putword(int w, FILE *fp, struct area *a)   /* 0x0021DA */
{ if (bigend) putbew(w, fp, a); else putlew(w, fp, a); }

long getlong(FILE *fp, struct area *a)          /* 0x0020D0 */
{
    int w1 = getword(fp, a), w2 = getword(fp, a);
    return hiwordfirst ? ((long)(UWORD)w1 << 16) + (UWORD)w2
                       : ((long)(UWORD)w2 << 16) + (UWORD)w1;
}

void putlong(long v, FILE *fp, struct area *a)  /* 0x002214 */
{
    int hi = (int)(v >> 16), lo = (int)v;
    if (hiwordfirst) { putword(hi, fp, a); putword(lo, fp, a); }
    else             { putword(lo, fp, a); putword(hi, fp, a); }
}

/*
 * getl - 0x002324.  The METADATA long: two little-endian words, high word
 * first, unconditionally.  This is the exact inverse of cc2's swabl_(), and
 * it does NOT consult `bigend` - metadata order is fixed by the format,
 * only the code image follows the target machine.                     [V]
 */
long
getl(FILE *fp, struct area *a)
{
    int hi = getlew(fp, a), lo = getlew(fp, a);
    return ((long)(UWORD)hi << 16) + (UWORD)lo;
}

/* ======================================================================
 * 15.  DIAGNOSTICS.  Every one funnels through Coherent's %r conversion,
 *      which takes a (format, arglist) pair - see doprnt_'s table.    [V]
 * ====================================================================== */

void note(char *fmt, ...)   { printf_("Ld: %r\n", fmt, &fmt + 1); }
void fatal(char *fmt, ...)  { fprintf_(errfp, "Ld: %r\n", fmt, &fmt + 1); exit_(1); }

/* usage - 0x0023B0.  The format string at DATA 0x0060AE is
 * "%r\nUsage: ld [-d] [-e entry] [-k[sysnam]] [-i] [-l<name>] [-m] [-n]
 *  [-o file]\\\n\t[-R relocbase] [-L] [-r] [-s] [-u symbol] [-X|x] file ..."
 * i.e. the usage text is the tail of the format, not a separate string. */
void usage(char *fmt, ...)  { fatal("%r\nUsage: ...", fmt, &fmt + 1); }

void filerr(char *file, char *fmt, ...)
{ note("file %s: %r", file, fmt, &fmt + 1); }

void moderr(char *file, char *mod, char *fmt, ...)
{
    if (mod[0] == 0)
        filerr(file, "%r", fmt, &fmt + 1);
    else
        filerr(file, "module %.*s: %r", 14, mod, fmt, &fmt + 1);
}

void ferr(struct file *f, char *fmt, ...)
{ moderr(f->f_name, f->f_mod, "%r", fmt, &fmt + 1); }

void symerr(struct sym *s, char *fmt, ...)
{
    if (s->s_file == NULL)
        note("symbol %.*s: %r", 16, s->s_name, fmt, &fmt + 1);
    else
        ferr(s->s_file, "symbol %.*s: %r", 16, s->s_name, fmt, &fmt + 1);
}

/* ======================================================================
 * 16.  ADDRESS ASSIGNMENT                                            [V]
 *
 * setoutbases() and setfilebases() run the SAME eight-step schedule, one
 * over the global area table and one over a single object's.  The four
 * combinations of LF_SEPSD (-n) and LF_SEPID (-i) select the order.
 * ====================================================================== */

void
setoutbases(long addr)
{
    int fl = objhdr.l_flag;

    addr = place(SEG_SHRI, addr);
    if ((fl & 3) == 1)  addr = place(SEG_SHRD, addr);
    if (fl & 1)         addr = roundup(addr);
    addr = place(SEG_PRVI, addr);
    if ((fl & 3) == 1)  addr = place(SEG_PRVD, addr);
    addr = place(SEG_BSSI, addr);
    if (fl & 2)         addr = datastart(&objhdr, addr);
    if ((fl & 3) != 1)  addr = place(SEG_SHRD, addr);
    if ((fl & 3) == 3)  addr = roundup(addr);
    if ((fl & 3) != 1)  addr = place(SEG_PRVD, addr);
    place(SEG_BSSD, addr);
}

void
setfilebases(struct area *a, struct lhdr *h)
{
    long addr = 0;
    int  fl = h->l_flag;

    if (fl & LF_KERNEL)
        addr = drvbase[h->l_mach];

    addr = setbase(&a[SEG_SHRI], h, addr);
    if ((fl & 3) == 1)  addr = setbase(&a[SEG_SHRD], h, addr);
    if (fl & 1)         addr = roundup(addr);
    addr = setbase(&a[SEG_PRVI], h, addr);
    if ((fl & 3) == 1)  addr = setbase(&a[SEG_PRVD], h, addr);
    addr = setbase(&a[SEG_BSSI], h, addr);
    if (fl & 2)         addr = datastart(h, addr);
    if ((fl & 3) != 1)  addr = setbase(&a[SEG_SHRD], h, addr);
    if ((fl & 3) == 3)  addr = roundup(addr);
    if ((fl & 3) != 1)  addr = setbase(&a[SEG_PRVD], h, addr);
    setbase(&a[SEG_BSSD], h, addr);

    a[SEG_REL].a_base = 0;
    a[SEG_SYM].a_base = 0;
    a[SEG_DEBUG].a_base = 0;
}

/* setbase - 0x002F02 */
long
setbase(struct area *a, struct lhdr *h, long addr)
{
    int m = h->l_mach;

    a->a_base = addr;
    addr += a->a_len;

    if (h != &objhdr && a->a_len > maxseg[m])
        fatal("segment larger than %DKb", maxseg[m] >> 10);
    if (!Lflag && a->a_len > maxseg[m])
        fatal("address wraparound, use `-L'");
    if ((h->l_flag & LF_KERNEL) && addr > drvtop[m])
        fatal("driver larger than %DKb", (drvtop[m] - drvbase[m]) >> 10);
    return addr;
}

/*
 * place - 0x0025E8.  Assigns one OUTPUT segment its base.  If the segment
 * would straddle a machine "segment" boundary (segtrunc()), the file list is
 * walked and zero-filled padding modules are spliced in until every module
 * sits inside one boundary.  Dead on the 68000, whose granularity is 16MB.
 */
long
place(int seg, long addr)
{
    struct file *f, *prev, *pad;
    long         end;

    end = addr + area[seg].a_len;

    if (!Lflag && area[seg].a_len > maxseg[machine])
        fatal("address wraparound, use -L");
    if ((objhdr.l_flag & LF_KERNEL) && end > drvtop[machine])
        fatal("driver larger than %DKb",
              (drvtop[machine] - drvbase[machine]) >> 10);

    area[seg].a_base = addr;
    if (segtrunc(addr) == segtrunc(end))
        return end;

    if (!Lflag)
        printf_("address wraparound, use -L\n");

    prev = NULL;
    for (f = filelist; f != NULL; ) {
        end = addr + f->f_area[seg].a_len;
        if (segtrunc(addr) == segtrunc(end)) {
            addr = end;
            prev = f;
            f = f->f_next;
            continue;
        }
        end = roundup(addr);
        printf_("adding module of %D bytes in %s\n", end - addr, segname[seg]);
        if ((pad = (struct file *)calloc16_(1, 0xA8)) == NULL)
            fatal("out of space");
        pad->f_next = f;
        if (prev != NULL)  prev->f_next = pad;
        else               filelist     = pad;
        pad->f_name = NULL;
        pad->f_nsym = 0;
        pad->f_area[seg].a_len  = end - addr;
        pad->f_area[seg].a_base = 0;
        area[seg].a_len += end - addr;
        addr = end + f->f_area[seg].a_len;
        prev = f;
        f = f->f_next;
    }
    return addr;
}

/* segtrunc - 0x002800.  Round down to a machine segment boundary. */
long segtrunc(long v)   { return v & ~(segsize[machine] - 1); }

/* roundup - 0x00303A.  Round up to a machine page boundary.
 * NOTE: pagesize[68000] is 0, so on the 68000 this returns 0.  It is only
 * reachable via -n / -i, which the ST driver never passes.            [V] */
long roundup(long v) { return (v + pagesize[machine] - 1) & ~(pagesize[machine] - 1); }

/* datastart - 0x002FEA */
long
datastart(struct lhdr *h, long addr)
{
    if (h->l_mach == 4)                         /* Z8001 */
        return roundup(addr);
    if (h->l_flag & LF_KERNEL)
        return drvbase[h->l_mach];
    return 0;
}

/*
 * setdeltas - 0x002834.  For every segment, walk the file list and record
 * where each module's contribution starts within the combined output
 * segment.  main() adds this to every symbol value.                    [V]
 */
void
setdeltas(void)
{
    struct file *f;
    long         acc[NSEG];
    int          i;

    for (i = 0; i < NSEG; i++)
        acc[i] = 0;
    for (f = filelist; f != NULL; f = f->f_next)
        for (i = 0; i < NSEG; i++) {
            f->f_area[i].a_delta = acc[i];
            acc[i] += f->f_area[i].a_len;
        }
}

/*
 * ptov / vtop - 0x003070 / 0x0030C6.  Only machine 4 (Z8001) has a real
 * conversion; everything else is the identity.  Machine 0 is fatal.
 * A Z8001 "virtual" long is  ssssssss:oooooooooooooooo  in bits 30..24
 * and 15..0; the physical form packs the segment into bits 31..24.     [V]
 */
long
ptov(long p)
{
    if (machine == 0)
        fatal("Machine not set in call to ptov()");
    if (machine != 4)
        return p;
    return ((long)(UWORD)((p >> 8) & 0xFF00) << 16) + (UWORD)p;
}

long
vtop(long v)
{
    if (machine == 0)
        fatal("Machine not set in vtop()");
    if (machine != 4)
        return v;
    return ((long)(UWORD)(v >> 24) << 16) + (UWORD)v;
}

/* ======================================================================
 * 17.  COMMAND LINE                                                  [V]
 *
 * Options are dispatched through the 18-entry table at DATA 0x005A88
 * (6 bytes: word key, long handler).  Because a file is loaded the moment
 * it is seen, ORDER MATTERS: -l and -u take effect only on files that
 * follow them, and an archive is scanned against the undefined set as it
 * stood at that point.
 * ====================================================================== */

void
getargs(int argc, char **argv)
{
    char *p, *lp, *lib;
    int   i;

    if (argc <= 1)
        usage("no args");

    for (i = 1; i < argc; i++) {
        if (argv[i][0] != '-') {
            if (!ldfile(argv[i]))
                fatal("can't open %s", argv[i]);
            continue;
        }
        switch (argv[i][1]) {

        case 'd':  dflag++;                     break;  /* 0x00296E */
        case 'm':  mflag++;                     break;  /* 0x002AD8 - unused */
        case 'r':  rflag++;                     break;  /* 0x002B18 */
        case 's':  sflag++;                     break;  /* 0x002B4C */
        case 'L':  Lflag++;                     break;  /* 0x002ACE */
        case 'X':  Xflag++;                     break;  /* 0x002B96 */
        case 'x':  xflag++;                     break;  /* 0x002BA0 */
        case 'i':  objhdr.l_flag |= LF_SEPID;   break;  /* 0x0029A4 */
        case 'n':  objhdr.l_flag |= LF_SEPSD;   break;  /* 0x002AE2 */
        case 'D':  objhdr.l_flag |= LF_D;       break;  /* 0x0029AE */

        case 'w':                                       /* 0x002B80 */
            wflag++;
            note("watch!");
            break;

        case 'e':                                       /* 0x002976 */
            if (++i >= argc) usage("Bad -e option");
            else            entryname = argv[i];
            break;

        case 'o':                                       /* 0x002AEE */
            if (++i >= argc) usage("bad -o option");
            else            outname = argv[i];
            break;

        case 'R':                                       /* 0x002B22 */
            if (++i >= argc) usage("Bad -R option");
            else            relocbase = argv[i];
            break;

        case 'u':                                       /* 0x002B56 */
            if (++i >= argc) usage("bad -u option");
            else            adduflag(argv[i]);
            break;

        case 'k':                                       /* 0x0029B8 */
            objhdr.l_flag |= LF_KERNEL;
            ldsyms(argv[i][2] ? argv[i] + 2 : "/coherent");
            break;

        case 'l':                                       /* 0x0029FC */
            if ((lp = getenv_("LIBPATH")) == NULL)
                lp = "\\lib,,\\usr\\lib";
            lib = malloc_(strlen_(argv[i]) + 6);
            sprintf_(lib, "lib%s.a", argv[i] + 2);
            if ((p = pathfind_(lp, lib, 4)) == NULL)
                fatal("can't find %s", lib);
            lib = strdup2_(lib, strlen_(p) + 1);
            strcat2_(lib, p);
            if (!ldfile(lib))
                fatal("can't open %s", lib);
            break;

        default:                                        /* 0x00294E */
            usage("unknown option %s", argv[i]);
            break;
        }
    }
}

/* adduflag - 0x002BB4.  -u: enter `name` as an undefined external so that
 * a later archive scan will pull in its definition.                    [V] */
void
adduflag(char *name)
{
    struct lsym ls;
    int         i;

    for (i = 0; i < 16; i++) {
        ls.ls_name[i] = *name;
        if (*name)
            name++;
    }
    ls.ls_type  = T_UNDEF;
    ls.ls_value = 0;
    symenter(&ls, NULL);
}

/*
 * getaddr - 0x002C00.  -R and -e.  A leading 0 means octal, 0x hex,
 * otherwise decimal; if any character is not a digit in that base the
 * whole argument is instead taken as a 16-character symbol name and looked
 * up in the (already fully populated) symbol table.                    [V]
 */
long
getaddr(char *s, char *what)
{
    char        name[16];
    char       *np = name;
    struct sym *s2;
    long        val = 0;
    int         base = 10, nonnum = 0, d;

    if (*s == '0') {
        base = 8;
        s++;
        if (*s == 'x') { s++; base = 16; }
    }
    for (; *s; s++) {
        if (np < name + 16)
            *np++ = *s;
        if ((d = digit(*s)) < base)
            val = lmul_(base, val) + d;
        else
            nonnum++;
    }
    if (!nonnum)
        return vtop(val);

    while (np < name + 16)
        *np++ = 0;
    for (s2 = htab[hash(name)]; s2 != NULL; s2 = s2->s_next) {
        if (!(s2->s_type & S_EXT) || s2->s_type == T_UNDEF)
            continue;
        if (strncmp_(s2->s_name, name, 16) == 0)
            return s2->s_value;
    }
    note("%s %.*s undefined", what, 16, name);
    return 0;
}

/* digit - 0x002D4A.  16 for anything that is not a hex digit. */
int
digit(int c)
{
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return 16;
}

/*
 * ---------------------------------------------------------------------------
 * WHAT IS NOT RECONSTRUCTED - see ld-tables.md for the full list with sizes.
 *
 *   0x000000-0x000110   272   crt0, hand assembler, described above
 *   0x00311C-0x005A20 10500   the bundled libc, 81 functions, declared only
 *
 * Within the linker proper, everything has a body.  Four specific things
 * are described but not proven:
 *   - LF_D (0x0080), set by -D and never read here;
 *   - LF_NOREL (0x0004), the name is [S], the condition that sets it [V];
 *   - the a_delta field is [V] as a value but its ROLE for segments other
 *     than the one a symbol lives in was not exercised;
 *   - fextend_() (0x003E4C) is libc; its zero-fill buffer is uninitialised.
 * ---------------------------------------------------------------------------
 */
