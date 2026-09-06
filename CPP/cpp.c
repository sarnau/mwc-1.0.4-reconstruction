/*
 * cpp.c - reconstruction of CPP.PRG, the C preprocessor of
 *         Mark Williams C 1.0.4 for the Atari ST (1986).
 *
 * Reconstructed by disassembly analysis.  The binary carries no symbol
 * table, so every identifier in this file is ours.
 *
 * ---------------------------------------------------------------------------
 * Binary
 * ---------------------------------------------------------------------------
 *   CPP.PRG, GEMDOS 0x601A executable
 *   TEXT   0x004992  = 18,834 bytes   (load address 0x000000 here)
 *   DATA   0x0009E2  =  2,530 bytes   (0x004992 .. 0x005374)
 *   BSS    0x00000E3C = 3,644 bytes   (0x005374 .. 0x0061B0)
 *   5,730 instructions, 105 functions (102 call targets in funcmap.txt plus
 *   three functions that nothing calls: 0x0024A2, 0x002652, 0x0029AA).
 *
 *   Build stamp, DATA 0x004BD4 (the standard Mark Williams stamp, obfuscated
 *   head and tail stripped):
 *       /usr/src/c/m68000/st/cpp/cpp   1986/6/10 21:11
 *   The path level "cpp/cpp" matches CC.TTP's ".../st/cc/cc" convention;
 *   cc0 and cc3 use "n0" and "n3".
 *
 * ---------------------------------------------------------------------------
 * What is reconstructed
 * ---------------------------------------------------------------------------
 *   Everything cpp itself does.  cpp's own code is 0x000110 .. 0x002652
 *   (~9.5 KB, 46 functions); ALL 46 have real bodies below and every one was
 *   read instruction by instruction.  The bundled libc is 0x002652 .. 0x004992
 *   (~9.0 KB, ~56 functions) and is only declared, not transcribed - see
 *   "What is not reconstructed" at the foot of this file and cpp-tables.md.
 *
 * Confidence marking (per the project brief)
 *   [V] read instruction by instruction
 *   [S] layout and control flow verified, code paraphrased
 *   [I] identified from strings/call graph, body NOT transcribed
 *
 * Every function below that has a body is [V] unless its comment says
 * otherwise.  evalexpr() is [S]: its shunting-yard bookkeeping is
 * transcribed but re-expressed as structured C.
 *
 * ---------------------------------------------------------------------------
 * How cpp behaves, in one paragraph
 * ---------------------------------------------------------------------------
 *   Character-at-a-time, no token buffer.  getch() is the whole input engine:
 *   it pops a per-level pushback stack, then a macro-expansion buffer stack,
 *   then the real file, popping the #include stack at EOF; on the way out it
 *   swallows comments.  Macros are expanded by *pushing their body onto that
 *   same stack*, so expansion is re-scanned for free.  Output is a plain
 *   character stream with "#<line> [<file>]" markers, and putch() - not the
 *   parser - keeps a running brace/quote/comment balance over the output and
 *   complains at each ';' and '}'.
 * ---------------------------------------------------------------------------
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ===========================================================================
 * Types
 * ======================================================================== */

/*
 * The symbol table entry.  One table holds BOTH macros and the ten "#..."
 * directive keywords; m_type tells them apart.  [V] proven by install()
 * (0x001162), which mallocs strlen(name)+13, and by every access site.
 *
 *   +0x0  m_next     struct macro *
 *   +0x4  m_hash     short          full hash; bucket is m_hash & 63
 *   +0x6  m_type     char           see MT_* below
 *   +0x7  m_nargs    char           parameter count for MT_FUNC
 *   +0x8  m_body     char *         replacement text, or a function pointer
 *                                   when m_type == MT_BUILTIN
 *   +0xC  m_name[]   char           NUL-terminated, allocated in-line
 */
struct macro {
	struct macro *m_next;
	short         m_hash;
	char          m_type;
	char          m_nargs;
	char         *m_body;
	char          m_name[1];
};

#define MT_OBJECT   0	/* #define NAME body                                */
#define MT_FUNC     1	/* #define NAME(a,b) body                           */
#define MT_BUILTIN  2	/* __FILE__ / __LINE__; m_body is a void (*)(void)  */
/* 3..24 are directive codes; see the DIR_* list.  m_type > 2 is never
 * expanded in ordinary text - that is what stops "#define" being a macro. */

#define DIR_DEFINE   3
#define DIR_INCLUDE  4
#define DIR_UNDEF    5
#define DIR_LINE     6
#define DIR_ASSERT   7
#define DIR_IF      20
#define DIR_IFDEF   21
#define DIR_IFNDEF  22
#define DIR_ELSE    23
#define DIR_ENDIF   24
/* Codes 8..19 exist in the dispatch table but every slot points at the
 * "illegal control line" arm.  [V] table 0x0049EC, entries 5..16. */

/*
 * The #include stack entry, malloc'd as strlen(curfile)+11 bytes.
 * [V] doinclude() 0x000FA8 and popistack() 0x001BD0.
 */
struct istk {
	struct istk *i_next;	/* +0x0 */
	FILE        *i_fp;	/* +0x4 */
	short        i_line;	/* +0x8 */
	char         i_name[1];	/* +0xA */
};

/*
 * One level of the macro-expansion stack.  20 bytes, 30 slots at BSS 0x005D40.
 * i_back is written by ungetch() and read by getch(); depth is never checked,
 * so a long pushback run would overflow into the next level (latent bug).
 * [V] pushc() 0x00147C, ungetch() 0x001916, getch() 0x00195A.
 */
struct estk {
	char  *e_ptr;		/* +0x0  read/write cursor into e_buf     */
	char  *e_buf;		/* +0x4  malloc(200), lazily allocated    */
	short  e_nback;		/* +0x8  chars in e_back                  */
	char   e_back[10];	/* +0xA                                   */
};

/* ===========================================================================
 * Sizes, all confirmed by adjacency of the next global in BSS
 * ======================================================================== */

#define NAMEMAX    202	/* namebuf 0x0053D8 .. 0x0054A2                     */
#define BODYMAX    200	/* bodybuf 0x0054A6 .. 0x00556E, cap in putbody()   */
#define NARGS       10	/* argbuf  0x00556E .. 0x005D3E = 10 * 200          */
#define ARGMAX     200
#define NESTMAX     30	/* estack  0x005D40 .. 0x005F98 = 30 * 20           */
#define NDIRS       10	/* enforced by adddir(); the array has room for 13  */
#define NHASH       64	/* symtab  0x005FD2 .. 0x0060D2 = 64 * 4            */
#define MAXFILES    19	/* main()'s local file list, bound at 0x0002C6      */

/* ===========================================================================
 * Static tables.  Decoded from the code that indexes them; see cpp-tables.md.
 * ======================================================================== */

/*
 * cclass[128] - DATA 0x004C38 .. 0x004CB8.  [V]
 * One byte per ASCII code.  For an operator character the value IS the
 * #if operator code (see the OP_* list); otherwise it is a lexical class.
 *
 * NOTE the table is only 128 bytes but getch() can return 128..255 from an
 * 8-bit source file, and the index is sign-extended from a word, so
 * cclass[0x80..0xFF] reads off the end into the string pool.  Latent bug,
 * harmless for 7-bit input.
 */
#define C_BAD    0x04
#define C_IDENT  0x32
#define C_DIGIT  0x33
#define C_SPACE  0x34

static const unsigned char cclass[128] = {
/*00*/	0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x34,0x04,0x04,0x34,0x04,0x04,0x04,
/*10*/	0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,
/*20*/	0x34,0x15,0x04,0x04,0x04,0x0e,0x11,0x04,0x01,0x02,0x0c,0x0a,0x1c,0x0b,0x04,0x0d,
/*30*/	0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x1e,0x04,0x17,0x14,0x19,0x1d,
/*40*/	0x04,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,
/*50*/	0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x04,0x04,0x04,0x13,0x32,
/*60*/	0x04,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,
/*70*/	0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x32,0x04,0x12,0x04,0x08,0x04
};

/*
 * #if operator codes.  Codes 0..2 and 7..30 are what evalexpr()/fold() use;
 * codes 3,4,6 are unused and 5 is the bottom-of-stack sentinel.
 */
#define OP_END     0	/* end of expression                                */
#define OP_LPAREN  1
#define OP_RPAREN  2
#define OP_MARK    5	/* stack sentinel pushed by evalexpr()              */
#define OP_CONST   6	/* a constant; its value is in ifval                */
#define OP_NEG     7	/* unary -                                          */
#define OP_COMPL   8	/* ~                                                */
#define OP_NOT     9	/* !                                                */
#define OP_ADD    10
#define OP_SUB    11
#define OP_MUL    12
#define OP_DIV    13
#define OP_MOD    14
#define OP_LSH    15
#define OP_RSH    16
#define OP_BAND   17
#define OP_BOR    18
#define OP_BXOR   19
#define OP_EQ     20
#define OP_NE     21
#define OP_LE     22
#define OP_LT     23
#define OP_GE     24
#define OP_GT     25
#define OP_LAND   26
#define OP_LOR    27
#define OP_COMMA  28
#define OP_QUEST  29
#define OP_COLON  30

/*
 * prectab[32] - DATA 0x004C18 .. 0x004C38.  [V]
 * Indexed by operator code.  Higher binds tighter.  Two quirks:
 *   - '(' arrives with 0x1E (so it always pushes) and is *stored* with
 *     prectab[2] = 0x02, so only ')' can reduce past it.
 *   - '|' and '^' share precedence 0x0F; in C, ^ binds tighter than |.
 *     That is a real deviation of this preprocessor from C.
 *   - ':' (0x0C) binds tighter than '?' (0x0B), which is how ?: reduces.
 * Entry 31 is a zero pad; the dispatch bound is 30.
 */
static const unsigned char prectab[32] = {
	0x00,0x1e,0x02,0x00,0x00,0x06,0x00,0x1c,
	0x1c,0x1c,0x18,0x18,0x1a,0x1a,0x1a,0x16,
	0x16,0x10,0x0f,0x0f,0x12,0x12,0x14,0x14,
	0x14,0x14,0x0e,0x0d,0x07,0x0b,0x0c,0x00
};

/* ===========================================================================
 * Globals.  Address after each name is where it lives in the binary.
 * ======================================================================== */

/* --- DATA --------------------------------------------------------------- */
static int   nerrors;			/* 0x0050C6 word                    */
static char *progname;			/* 0x0050C8, set to "cpp" by init() */
char *environ_;			/* 0x004BD0, filled in by crt0      */
/*
 * rawmode - 0x004D40, a word constant 0.  putch() tests it and skips the
 * whole balance checker when it is non-zero.  NOTHING in TEXT writes it, so
 * the checker is always on.  [V] the only reference is 0x0022D8.
 */
static const int rawmode = 0;

/* --- BSS ---------------------------------------------------------------- */
static FILE *infile;			/* 0x005374                         */
static FILE *outfile;			/* 0x005378                         */
static char *filename;			/* 0x00537C  name of the argv file  */
static short lineno;			/* 0x005380                         */
static char  curfile[81];		/* 0x005382 .. 0x0053D2             */
/*
 * diagflags - 0x0053D3, one byte.  -Q sets bit 0x40 and diag() then returns
 * immediately, i.e. -Q silences every message.  No other bit is ever set or
 * tested.  (0x0053D4..0x0053D7 are four unused bytes before namebuf.)
 */
static unsigned char diagflags;

static char  namebuf[NAMEMAX];		/* 0x0053D8 .. 0x0054A2             */
static char *bodyp;			/* 0x0054A2  cursor into bodybuf    */
static char  bodybuf[BODYMAX];		/* 0x0054A6 .. 0x00556E             */
static char  argbuf[NARGS][ARGMAX];	/* 0x00556E .. 0x005D3E             */
static short mlevel;			/* 0x005D3E  macro nesting depth    */
static struct estk estack[NESTMAX];	/* 0x005D40 .. 0x005F98             */
static struct istk *istack;		/* 0x005F98                         */
static short ndirs;			/* 0x005F9C                         */
static char *dirs[13];			/* 0x005F9E .. 0x005FD2             */
static struct macro *symtab[NHASH];	/* 0x005FD2 .. 0x0060D2             */
static short ifval;			/* 0x0060D2  value from iflex()     */
static short skipping;			/* 0x0060D4  depth of FALSE #ifs    */
static short iftrue;			/* 0x0060D6  depth of TRUE  #ifs    */
static short elseseen;			/* 0x0060D8                         */
static short instring;			/* 0x0060DA                         */
static short needline;			/* 0x0060DC  emit a # marker next   */
static short Cflag;			/* 0x0060DE  -C  nested comments    */
static short Eflag;			/* 0x0060E0  -E  no line markers    */
static short qflag;			/* 0x0060E2  -Q  quiet              */
static short cmtlevel;			/* 0x0060E4                         */
/* putch()'s output-balance state: */
static short lastc;			/* 0x0060E6  previous char emitted  */
static short parendepth;		/* 0x0060E8  see note in putch()    */
static short bracedepth;		/* 0x0060EA                         */
static short brackdepth;		/* 0x0060EC                         */
static short incomment;			/* 0x0060EE                         */
static short inquote;			/* 0x0060F0                         */

/* ===========================================================================
 * Forward declarations
 * ======================================================================== */
static void  init(void);		/* 0x0003D0 */
static void  dashU(char *);		/* 0x000576 */
static void  adddir(char *);		/* 0x0005D0 */
static void  process(void);		/* 0x00060C */
static void  control(void);		/* 0x000782 */
static void  dodefine(void);		/* 0x0009FA */
static void  putnumber(int);		/* 0x000D70 */
static void  doinclude(void);		/* 0x000E70 */
static void  savestr(char *, char **);	/* 0x00103E */
static int   skipblank(void);		/* 0x00108C */
static struct macro *getid(char *, int);/* 0x0010B4 */
static struct macro *install(char *, int);/* 0x001162 */
static void  copyquoted(int, void (*)(int));/* 0x0011FE */
static void  number(int);		/* 0x00127A */
static void  putarg(int, int);		/* 0x0013C4 */
static void  putbody(int);		/* 0x001448 */
static void  pushc(int);		/* 0x00147C */
static struct macro *define(char *, char *);/* 0x0014F6 */
static void  undefine(struct macro *);	/* 0x00152A */
static int   hash(char *);		/* 0x0015A0 */
static void  putstr(char *);		/* 0x0015C6 */
static void  expand(struct macro *);	/* 0x0015F0 */
static void  dolineno(void);		/* 0x001878 */
static void  pushnum(int);		/* 0x00188E */
static void  dofilename(void);		/* 0x0018D2 */
static void  ungetch(int);		/* 0x001916 */
static int   getch(void);		/* 0x00195A */
static void  popistack(void);		/* 0x001BD0 */
static int   evalexpr(void);		/* 0x001C3A */
static short *fold(short *, int);	/* 0x001DFA */
static int   iflex(void);		/* 0x001F2C */
static int   charconst(void);		/* 0x002146 */
static void  experror(char *);		/* 0x002208 */
static int   lowerch(void);		/* 0x002222 */
static void  lineout(int);		/* 0x00224E */
static void  putch1(int);		/* 0x0022B8 */
static void  putch(int);		/* 0x0022CC */
static void  error(char *, ...);	/* 0x00245C */
static void  warning(char *, ...);	/* 0x002480 */
void         strict(char *, ...);	/* 0x0024A2 - never called */
static void  fatal(char *, ...);	/* 0x0024C4 */
static void  diag(char *, short *, char *, int);/* 0x0024F4 */
static void  internalerror(void *);	/* 0x00262E */
void         nospace(void);		/* 0x002652 - never called */

/* Bundled libc, all [I] - see the table at the foot of this file. */
/* getenv() is at 0x002668 - declared by <stdlib.h> above. */

/* ===========================================================================
 * main - 0x000110  [V]
 * ======================================================================== */
int
main(int argc, char **argv)
{
	char *files[MAXFILES];	/* -0x50(a6), 19 slots                      */
	int   nfiles = 0;	/* d6                                       */
	int   i;		/* d7                                       */
	char *p;		/* a5                                       */

	init();
	outfile = stdout;

	/*
	 * Option dispatch is a 15-entry (key,handler) table at DATA 0x004992
	 * scanned with cmp.w (a0)+ / dbeq, so the LAST entry is the default
	 * arm and its key is never examined.  Only argv[i][1] is looked at;
	 * upper and lower case are separate table entries.  A '-' with an
	 * unrecognised second letter is fatal.  See cpp-tables.md.
	 */
	for (i = 1; i < argc; i++) {
		if (argv[i][0] != '-') {
			/* silently drop input files past the 19th */
			if (nfiles < MAXFILES)
				files[nfiles++] = argv[i];
			continue;
		}
		switch (argv[i][1]) {

		case 'C': case 'c':		/* 0x00017A */
			Cflag = 1;
			break;

		case 'E': case 'e':		/* 0x000186 */
			Eflag = 1;
			break;

		case 'Q': case 'q':		/* 0x000192 */
			qflag = 1;
			diagflags |= 0x40;
			break;

		case 'D': case 'd':		/* 0x0001A6 */
			p = argv[i] + 2;
			while (*p != '\0' && *p != '=')
				p++;
			if (*p == '=') {
				*p++ = '\0';
				define(argv[i] + 2, p);
			} else
				define(argv[i] + 2, "1");
			break;

		case 'U': case 'u':		/* 0x00020A */
			dashU(argv[i] + 2);
			break;

		case 'I': case 'i':		/* 0x000232 */
			adddir(argv[i] + 2);
			break;

		case 'O': case 'o':		/* 0x000256 - takes a SEPARATE arg */
			if (++i >= argc)
				fatal("missing output file");
			if ((outfile = fopen(argv[i], "w")) == NULL)
				fatal("%s: cannot create", argv[i]);
			break;

		default:			/* 0x0002B0 */
			fatal("%s: unknown option", argv[i]);
			break;
		}
	}

	/*
	 * "\include" goes on the tail of the search list, after $INCDIR and
	 * after every -I.  Note this append is NOT bounds-checked, unlike
	 * adddir(); adddir caps at 10 so this can only ever write slot 10.
	 */
	dirs[ndirs++] = "\\include";

	if (nfiles != 0) {
		for (i = 0; i < nfiles; i++) {
			filename = files[i];
			if ((infile = fopen(filename, "r")) == NULL)
				fatal("%s: cannot open", filename);
			process();
			fclose(infile);
		}
	} else {
		filename = "";
		infile = stdin;
		process();
	}

	if (skipping != 0 || iftrue != 0)
		error("missing #endif");

	putch(EOF);		/* flushes putch()'s balance checks */
	return nerrors ? 1 : 0;
}

/* ===========================================================================
 * init - 0x0003D0  [V]
 *
 * Establishes the include search list and the symbol table.  The order here
 * IS the include search order:
 *      dirs[0] = ""             (the current directory)
 *      dirs[1] = $INCDIR        (only if the variable exists)
 *      dirs[..] = each -Idir    in command-line order
 *      dirs[n] = "\include"     appended by main()
 * doinclude() starts at dirs[0] for #include "..." and at dirs[1] for
 * #include <...>, so <> skips the current directory - and only that.
 * ======================================================================== */
static void
init(void)
{
	char *p;
	struct macro *m;

	progname = "cpp";
	ndirs = 0;
	skipping = 0;
	iftrue = 0;
	mlevel = 0;
	elseseen = 0;
	instring = 0;

	adddir("");				/* 0x004DAC, a lone NUL */
	if ((p = getenv("INCDIR")) != NULL)
		adddir(p);

	/* The ten directives live in the same hash table as macros. */
	install("#define",  DIR_DEFINE);
	install("#include", DIR_INCLUDE);
	install("#ifdef",   DIR_IFDEF);
	install("#ifndef",  DIR_IFNDEF);
	install("#else",    DIR_ELSE);
	install("#endif",   DIR_ENDIF);
	install("#undef",   DIR_UNDEF);
	install("#line",    DIR_LINE);
	install("#if",      DIR_IF);
	install("#assert",  DIR_ASSERT);

	/* Two built-ins: m_body holds a function pointer, not text. */
	m = define("__FILE__", "");
	m->m_type = MT_BUILTIN;
	m->m_body = (char *)dofilename;		/* 0x0018D2 */

	m = define("__LINE__", "0");
	m->m_type = MT_BUILTIN;
	m->m_body = (char *)dolineno;		/* 0x001878 */

	/* Three ordinary predefines, all with the body "1". */
	define("GEMDOS", "1");
	define("M68000", "1");
	define("ST",     "1");
}

/* ===========================================================================
 * dashU - 0x000576  [V]   the -U option
 * Note it walks one bucket comparing names only; unlike getid() it does not
 * pre-filter on the stored hash.
 * ======================================================================== */
static void
dashU(char *name)
{
	struct macro *m;

	for (m = symtab[hash(name) & (NHASH - 1)]; m != NULL; m = m->m_next) {
		if (strcmp(m->m_name, name) == 0) {
			undefine(m);
			break;
		}
	}
}

/* ===========================================================================
 * adddir - 0x0005D0  [V]
 * ======================================================================== */
static void
adddir(char *path)
{
	if (ndirs >= NDIRS)
		fatal("too many directories in include list");
	dirs[ndirs++] = path;
}

/* ===========================================================================
 * process - 0x00060C  [V]   the main character loop, one call per input file
 * ======================================================================== */
static void
process(void)
{
	int c, cl;
	struct macro *m;

	lineno = 1;
	strcpy(curfile, filename);
	lineout(1);			/* "#1 <file>"            */
	strcpy(curfile, "");
	lineout(qflag);			/* "#1" (or "#1 " if -Q)  */

	while ((c = getch()) != EOF) {
		if (needline) {
			needline = 0;
			lineout(qflag);
		}
		if (c == '#') {
			control();
			goto eol;
		}
		for (;;) {
			if (c == EOF || c == '\n')
				break;
			if (skipping)
				goto next;
			cl = cclass[c];
			if (cl == C_IDENT) {
				m = getid(namebuf, c);
				/*
				 * m_type > 2 keeps "#define" and friends from
				 * being expanded, and the strcmp keeps
				 * "#define foo foo" from looping.
				 */
				if (m == NULL || m->m_type > MT_BUILTIN ||
				    strcmp(namebuf, m->m_body) == 0)
					putstr(namebuf);
				else
					expand(m);
			} else if (cl == C_DIGIT) {
				number(c);
			} else if (c == '"' || c == '\'') {
				copyquoted(c, putch1);
			} else {
				putch(c);
			}
		next:
			c = getch();
		}
	eol:
		/* -E drops the blank lines that skipped regions would leave */
		if (skipping && Eflag)
			continue;
		putch('\n');
	}
}

/* ===========================================================================
 * control - 0x000782  [V]   handle a line that began with '#'
 *
 * The directive name is looked up in the ordinary symbol table, WITH the '#'
 * still attached - getid() is called with c == '#' as its seed character, so
 * "#  define" and "#define" both produce the string "#define".  The 22-entry
 * dispatch table at 0x0049EC is indexed by m_type - 3.
 * ======================================================================== */
static void
control(void)
{
	int c, wantdef;
	struct macro *m;

	c = skipblank();
	ungetch(c);
	if (c == EOF || c == '\n')
		return;			/* a bare '#' line is legal */

	if ((m = getid(namebuf, '#')) == NULL)
		goto illegal;

	/*
	 * While skipping, only the conditional directives (code >= 20) run.
	 * #define / #include / #undef / #line / #assert are swallowed.
	 */
	if (skipping != 0 && m->m_type < DIR_IF) {
		while ((c = getch()) != '\n')
			;
		return;
	}

	switch (m->m_type) {

	case DIR_DEFINE:		/* 0x00080C */
		dodefine();
		return;

	case DIR_INCLUDE:		/* 0x000816 */
		doinclude();
		return;

	case DIR_ASSERT:		/* 0x000820 */
		if (skipping)
			goto skiprest;
		if (evalexpr() != 0)
			goto skiprest;
		warning("preprocessor assertion failure");
		goto skiprest;

	case DIR_IFDEF:			/* 0x000846 */
		wantdef = 1;
		goto ifdef;
	case DIR_IFNDEF:		/* 0x000848 */
		wantdef = 0;
	ifdef:
		elseseen = 0;
		c = skipblank();
		if (c == EOF || c == '\n')
			goto illegal;
		if (cclass[c] != C_IDENT)
			goto illegal;
		m = getid(namebuf, c);
		if (skipping)
			goto pushfalse;
		if (wantdef ? (m != NULL) : (m == NULL))
			goto pushtrue;
		goto pushfalse;

	case DIR_IF:			/* 0x0008B4 */
		elseseen = 0;
		if (skipping)
			goto pushfalse;
		if (evalexpr() == 0)
			goto pushfalse;
	pushtrue:
		iftrue++;
		goto skiprest;
	pushfalse:
		skipping++;
		goto skiprest;

	case DIR_ELSE:			/* 0x0008CE */
		if (elseseen++ != 0)
			warning("multiple #else's");
		if (skipping == 1) {
			skipping = 0;		/* the false arm ends here */
			goto pushtrue;
		}
		if (skipping != 0)
			goto skiprest;		/* nested inside a false arm */
		if (iftrue != 0) {
			iftrue--;
			goto pushfalse;
		}
		error("if-less #else");
		goto skiprest;

	case DIR_ENDIF:			/* 0x000922 */
		if (skipping)
			skipping--;
		else if (iftrue)
			iftrue--;
		else
			error("if-less #endif");
		elseseen = 0;
		goto skiprest;

	case DIR_UNDEF:			/* 0x00095A */
		c = skipblank();
		if (c == EOF)
			goto illegal;
		if (cclass[c] != C_IDENT)
			goto illegal;
		if ((m = getid(namebuf, c)) != NULL)
			undefine(m);
		goto skiprest;

	case DIR_LINE:			/* 0x000996 */
		/*
		 * Passed straight through, but as cpp's own marker syntax:
		 * the leading '#' is emitted, the rest of the line is copied
		 * verbatim and every '"' is dropped.  So
		 *      #line 5 "foo.c"     becomes     #5 foo.c
		 * which is exactly the marker lineout() writes.
		 */
		putch('#');
		for (;;) {
			c = skipblank();
			if (c == EOF || c == '\n')
				return;
			if (c != '"')
				putch(c);
			c = getch();
			while (c != EOF && c != '\n') {
				if (c != '"')
					putch(c);
				c = getch();
			}
			return;
		}

	default:			/* 0x0009CE, codes 8..19 land here */
	illegal:
		error("illegal control line");
		goto skiprest;
	}

skiprest:
	while ((c = getch()) != '\n' && c != EOF)
		;
}

/* ===========================================================================
 * dodefine - 0x0009FA  [V]
 *
 * Parameters are gathered into argbuf[][]; in the stored body a reference to
 * parameter i is encoded as the single byte 0x80 + i.  That encoding is what
 * expand() decodes, and it is why the body cannot hold 8-bit characters.
 * ======================================================================== */
static void
dodefine(void)
{
	char oldname[NAMEMAX];		/* -0xD4(a6)                        */
	char *oldbody = NULL;		/* -0x0A(a6)                        */
	int   redefining = 0;		/* -0x06(a6)                        */
	int   nargs;			/* -0x04(a6)                        */
	int   c, c2;			/* d7, -0x02(a6)                    */
	struct macro *m;

	c = skipblank();
	if (c == EOF || cclass[c] != C_IDENT)
		goto syntax;

	if ((m = getid(namebuf, c)) != NULL) {
		redefining = 1;
		strcpy(oldname, namebuf);
		if (m->m_body != NULL && m->m_type < MT_BUILTIN) {
			oldbody = m->m_body;
			m->m_body = NULL;
		}
		m->m_nargs = 0;
		m->m_type = MT_OBJECT;
	} else
		m = install(namebuf, MT_OBJECT);

	nargs = 0;
	c = getch();			/* NOT skipblank: "NAME (" is object-like */
	if (c == '(') {
		m->m_type = MT_FUNC;
		for (;;) {
			if (nargs >= NARGS)
				fatal("too many arguments in a macro");
			c = skipblank();
			if (c == ')')
				break;
			if (c == EOF || cclass[c] != C_IDENT)
				goto syntax;
			getid(argbuf[nargs++], c);
			c = skipblank();
			if (c != ',')
				break;
		}
		if (c != ')')
			goto syntax;
		c = skipblank();
	}
	if (c == ' ' || c == '\t')
		c = skipblank();

	bodyp = bodybuf;
	while (c != EOF && c != '\n') {
		if (cclass[c] == C_IDENT) {
			putarg(c, nargs);
		} else if (cclass[c] == C_DIGIT || c == '.') {
			putnumber(c);
		} else if (c == '\\') {
			c2 = getch();
			if (c2 == '\n') {
				/* line continuation: keep the line count in
				 * step and ask for a fresh # marker */
				putbody('\n');
				needline = 1;
			} else {
				putbody(c);
				putbody(c2);
			}
		} else if (c == '\'' || c == '"') {
			putbody(c);
			instring = 1;
			for (;;) {
				c2 = getch();
				if (c2 == c || c2 == '\n')
					break;
				if (cclass[c2] == C_IDENT) {
					putarg(c2, nargs);	/* !! */
					continue;
				}
				putbody(c2);
				if (c2 == '\\')
					putbody(getch());
			}
			if (c2 == c)
				putbody(c2);
			else
				ungetch(c2);
			instring = 0;
			c = getch();
			continue;
		} else if (cclass[c] == C_SPACE) {
			putbody(' ');		/* tabs collapse to one space */
		} else {
			putbody(c);
		}
		c = getch();
	}

	/*
	 * Trim trailing whitespace.  A byte >= 0x80 (a parameter marker)
	 * stops the scan, because cclass[] would be indexed out of range.
	 */
	for (;;) {
		bodyp--;
		if ((*bodyp & 0xFF) >= 0x80)
			break;
		if (cclass[(unsigned char)*bodyp] != C_SPACE)
			break;
	}
	bodyp++;
	putbody('\0');

	savestr(bodybuf, &m->m_body);
	m->m_nargs = nargs;

	if (redefining && (oldbody == NULL || strcmp(m->m_body, oldbody) != 0))
		warning("macro %s redefined", oldname);
	goto done;

syntax:
	error("#define syntax error");
	while (c != '\n' && c != EOF)
		c = getch();
done:
	if (oldbody != NULL)
		free(oldbody);
}

/*
 * NOTE on the string branch above [V]: inside a quoted string in a macro
 * body, an identifier is still run through putarg(), so a parameter name
 * inside "..." IS substituted.  That is pre-ANSI behaviour and is worth
 * knowing when reading 1986 Mark Williams headers.
 */

/* ===========================================================================
 * putnumber - 0x000D70  [V]   copy a numeric token into the macro body
 * Same shape as number() (0x00127A) but writes with putbody() and does NOT
 * accept the 'L' suffix; a trailing L is left to be scanned as an identifier.
 * ======================================================================== */
static void
putnumber(int c)
{
	putbody(c);
	if (c == '0') {
		c = getch();
		if (c == 'X' || c == 'x') {		/* hexadecimal */
			do {
				putbody(c);
				c = getch();
			} while ((c >= '0' && c <= '9') ||
				 (c >= 'A' && c <= 'F') ||
				 (c >= 'a' && c <= 'f'));
		} else {				/* octal */
			while (c >= '0' && c <= '7') {
				putbody(c);
				c = getch();
			}
		}
	} else {					/* decimal / float */
		c = getch();
		while (c == '.' || cclass[c] == C_DIGIT) {
			putbody(c);
			c = getch();
		}
		if (c == 'E' || c == 'e') {
			do {
				putbody(c);
				c = getch();
			} while (c == '+' || c == '-' || cclass[c] == C_DIGIT);
		}
	}
	ungetch(c);
}

/* ===========================================================================
 * doinclude - 0x000E70  [V]
 * ======================================================================== */
static void
doinclude(void)
{
	char path[80];		/* -0x50(a6) */
	int  c, term, i;
	FILE *fp;
	struct istk *ip;

	c = skipblank();
	if (c != '<' && c != '"')
		goto syntax;

	i = 0;
	term = c;
	if (c == '<') {
		term = '>';
		i = 1;			/* <> skips dirs[0], the current dir */
	}

	bodyp = bodybuf;
	while ((c = getch()) != EOF && c != '\n' && c != term)
		putbody(c);
	putbody('\0');
	if (c != term)
		goto syntax;
	while (c != '\n')
		c = getch();

	fp = NULL;
	for (; i < ndirs; i++) {
		strcpy(path, dirs[i]);
		if (path[0] != '\0' && path[strlen(path) - 1] != '\\')
			strcat(path, "\\");	/* GEMDOS separator */
		strcat(path, bodybuf);
		if ((fp = fopen(path, "r")) != NULL)
			break;
	}
	if (fp == NULL) {
		error("cannot open include file %s", bodybuf);
		return;
	}

	if ((ip = (struct istk *)malloc(strlen(curfile) + 11)) == NULL)
		fatal("out of space");
	ip->i_next = istack;
	istack = ip;
	ip->i_fp = infile;
	ip->i_line = lineno;
	strcpy(ip->i_name, curfile);

	infile = fp;
	lineno = 1;
	strcpy(curfile, path);
	needline = 1;
	return;

syntax:
	error("#include syntax error");
	while (c != '\n')
		c = getch();
}

/* ===========================================================================
 * savestr - 0x00103E  [V]
 * ======================================================================== */
static void
savestr(char *s, char **dst)
{
	if ((*dst = malloc(strlen(s) + 1)) == NULL)
		fatal("out of space");
	strcpy(*dst, s);
}

/* ===========================================================================
 * skipblank - 0x00108C  [V]   next character that is not a space or tab
 * ======================================================================== */
static int
skipblank(void)
{
	int c;

	do {
		c = getch();
	} while (c == ' ' || c == '\t');
	return c;
}

/* ===========================================================================
 * getid - 0x0010B4  [V]
 * Collects an identifier (letters, digits, '_' and, when seeded, '#') into
 * buf, pushes back the terminator, and returns the symbol or NULL.
 * At most 200 characters are stored; the rest are read and dropped.
 * ======================================================================== */
static struct macro *
getid(char *buf, int c)
{
	char *p = buf;
	int   h;
	struct macro *m;

	for (;;) {
		if (p < buf + 200)
			*p++ = c;
		c = getch();
		if (c == EOF)
			break;
		if (cclass[c] != C_IDENT && cclass[c] != C_DIGIT)
			break;
	}
	ungetch(c);
	*p = '\0';

	h = hash(buf);
	for (m = symtab[h & (NHASH - 1)]; m != NULL; m = m->m_next)
		if (m->m_hash == h && strcmp(m->m_name, buf) == 0)
			break;
	return m;
}

/* ===========================================================================
 * install - 0x001162  [V]
 * ======================================================================== */
static struct macro *
install(char *name, int type)
{
	struct macro *m;
	int h;

	if ((m = (struct macro *)malloc(strlen(name) + 13)) == NULL)
		fatal("out of space");
	h = hash(name);
	m->m_nargs = 0;
	m->m_type = type;
	m->m_hash = h;
	m->m_body = NULL;
	strcpy(m->m_name, name);
	m->m_next = symtab[h & (NHASH - 1)];
	symtab[h & (NHASH - 1)] = m;
	return m;
}

/* ===========================================================================
 * copyquoted - 0x0011FE  [V]
 * Copies a '...' or "..." literal through the supplied output routine, which
 * is always putch1 in this binary.
 * ======================================================================== */
static void
copyquoted(int q, void (*out)(int))
{
	int c;

	instring = 1;
	(*out)(q);
	for (;;) {
		c = getch();
		if (c == q || c == '\n' || c == EOF)
			break;
		(*out)(c);
		if (c == '\\')
			(*out)(getch());
	}
	if (c == q)
		(*out)(c);
	else
		ungetch(c);		/* an unterminated literal, pushed back */
	instring = 0;
}

/* ===========================================================================
 * number - 0x00127A  [V]   copy a numeric token to the output
 * Identical in shape to putnumber() but writes with putch() and DOES accept
 * a trailing 'L'.
 * ======================================================================== */
static void
number(int c)
{
	putch(c);
	if (c == '0') {
		c = getch();
		if (c == 'X' || c == 'x') {
			do {
				putch(c);
				c = getch();
			} while ((c >= '0' && c <= '9') ||
				 (c >= 'A' && c <= 'F') ||
				 (c >= 'a' && c <= 'f'));
		} else {
			while (c >= '0' && c <= '7') {
				putch(c);
				c = getch();
			}
		}
		if (c == 'L') {
			putch(c);
			return;
		}
	} else {
		c = getch();
		while (cclass[c] == C_DIGIT) {
			putch(c);
			c = getch();
		}
		if (c == 'L') {
			putch(c);
			return;
		}
		if (c == '.') {
			do {
				putch(c);
				c = getch();
			} while (cclass[c] == C_DIGIT);
		}
		if (c == 'E' || c == 'e') {
			do {
				putch(c);
				c = getch();
			} while (c == '+' || c == '-' || cclass[c] == C_DIGIT);
		}
	}
	ungetch(c);
}

/* ===========================================================================
 * putarg - 0x0013C4  [V]
 * Gathers an identifier; if it names parameter i, emit the marker 0x80+i,
 * otherwise emit the text.
 * ======================================================================== */
static void
putarg(int c, int nargs)
{
	int i;
	char *p;

	getid(namebuf, c);
	for (i = 0; i < nargs; i++)
		if (strcmp(argbuf[i], namebuf) == 0)
			break;
	if (i < nargs) {
		putbody(0x80 + i);
	} else {
		for (p = namebuf; *p != '\0'; p++)
			putbody(*p);
	}
}

/* ===========================================================================
 * putbody - 0x001448  [V]
 * ======================================================================== */
static void
putbody(int c)
{
	if (bodyp >= bodybuf + BODYMAX)
		fatal("macro body too long");
	*bodyp++ = c;
}

/* ===========================================================================
 * pushc - 0x00147C  [V]
 * Writes into the PENDING expansion level, mlevel+1; expand() bumps mlevel
 * once the whole replacement has been laid down.  Each level's 200-byte
 * buffer is allocated on first use and freed when getch() drains it.
 * ======================================================================== */
static void
pushc(int c)
{
	struct estk *e = &estack[mlevel + 1];

	if (e->e_buf == NULL) {
		e->e_ptr = e->e_buf = malloc(BODYMAX);
		if (e->e_buf == NULL)
			fatal("out of space");
	}
	if (e->e_ptr >= e->e_buf + BODYMAX)
		fatal("macro expansion overflow");
	*e->e_ptr++ = c;
}

/* ===========================================================================
 * define - 0x0014F6  [V]
 * ======================================================================== */
static struct macro *
define(char *name, char *body)
{
	struct macro *m = install(name, MT_OBJECT);

	savestr(body, &m->m_body);
	return m;
}

/* ===========================================================================
 * undefine - 0x00152A  [V]
 * ======================================================================== */
static void
undefine(struct macro *m)
{
	struct macro *p, *prev;
	int h = m->m_hash & (NHASH - 1);

	if (m->m_body != NULL)
		free(m->m_body);
	prev = NULL;
	for (p = symtab[h]; p != NULL && p != m; p = p->m_next)
		prev = p;
	if (prev == NULL)
		symtab[h] = m->m_next;
	else
		prev->m_next = m->m_next;
	free(m);
}

/* ===========================================================================
 * hash - 0x0015A0  [V]
 * A plain 16-bit sum of the characters.  The full sum is cached in m_hash and
 * compared before strcmp(); only the low 6 bits select the bucket.
 * ======================================================================== */
static int
hash(char *s)
{
	short h = 0;

	while (*s != '\0')
		h += *s++;
	return h;
}

/* ===========================================================================
 * putstr - 0x0015C6  [V]
 * ======================================================================== */
static void
putstr(char *s)
{
	while (*s != '\0')
		putch(*s++);
}

/* ===========================================================================
 * expand - 0x0015F0  [V]
 *
 * Expansion is done by pushing the replacement onto estack[mlevel+1] and then
 * incrementing mlevel; getch() then reads from there, so re-scanning is
 * automatic and recursion is bounded only by the depth check below.
 * ======================================================================== */
static void
expand(struct macro *m)
{
	int   nargs;		/* -0x02(a6) */
	int   instr;		/* -0x06(a6) */
	int   parens;		/* -0x04(a6) */
	int   c, i, ch;
	char *p, *q;

	if (m->m_type == MT_OBJECT) {
		for (p = m->m_body; *p != '\0'; )
			pushc(*p++);
		goto done;
	}
	if (m->m_type == MT_BUILTIN) {
		(*(void (*)(void))m->m_body)();
		goto done;
	}

	/* MT_FUNC: collect the actual arguments into argbuf[][] */
	nargs = 0;
	c = skipblank();
	if (c != '(') {
		error("macro %s requires arguments", m->m_name);
		ungetch(c);
		return;
	}
	for (;;) {
		instr = 0;
		parens = 0;
		q = argbuf[nargs++];
		c = skipblank();
		if (c == ')')
			nargs--;	/* only when ')' is the FIRST char */
		for (;;) {
			if (c == '\n' || c == EOF) {
				warning("%s in macro argument",
					c == EOF ? "EOF" : "newline");
				if (c == EOF)
					return;
			}
			if (instr) {
				if (c == '\\') {
					*q++ = c;
					c = getch();
				} else if (c == instr)
					instr = 0;
			} else if (c == '"' || c == '\'') {
				instr = c;
			} else if (c == '(') {
				parens++;
			} else if (c == ',') {
				if (parens == 0)
					break;
			} else if (c == ')') {
				if (parens == 0)
					break;
				parens--;
			}
			*q++ = c;
			c = getch();
		}
		*q++ = '\0';
		if (c == ')')
			break;
	}
	/* "NAME()" is zero arguments, not one empty one */
	if (nargs == 1 && argbuf[0][0] == '\0')
		nargs = 0;
	if (m->m_nargs != nargs)
		warning("#define argument mismatch");

	for (p = m->m_body; (ch = *p & 0xFF) != 0; p++) {
		if (ch < 0x80) {
			pushc(ch);
			continue;
		}
		if (ch >= 0x80 + nargs)
			continue;		/* argument not supplied */
		for (q = argbuf[ch - 0x80]; *q != '\0'; )
			pushc(*q++);
	}

done:
	pushc('\0');
	mlevel++;
	estack[mlevel].e_ptr = estack[mlevel].e_buf;

	if (mlevel >= NESTMAX - 1) {
		error("macros nested %d deep, loop likely", mlevel);
		putstr(estack[mlevel].e_buf);
		for (i = 1; i <= mlevel; i++) {
			free(estack[i].e_buf);
			estack[i].e_buf = NULL;
		}
		mlevel = 0;
	}
}

/* ===========================================================================
 * dolineno / pushnum / dofilename - 0x001878, 0x00188E, 0x0018D2  [V]
 * The two built-in macros.  They push their text like any other expansion.
 * ======================================================================== */
static void
dolineno(void)
{
	pushnum(lineno);
}

static void
pushnum(int n)
{
	if (n / 10 != 0)
		pushnum(n / 10);
	pushc(n % 10 + '0');
}

static void
dofilename(void)
{
	char *p;

	pushc('"');
	for (p = curfile; *p != '\0'; )
		pushc(*p++);
	pushc('"');
}

/* ===========================================================================
 * ungetch - 0x001916  [V]
 * Pushback belongs to the CURRENT level, not the pending one.  There is no
 * overflow check on e_back[10].
 * ======================================================================== */
static void
ungetch(int c)
{
	struct estk *e = &estack[mlevel];

	e->e_back[e->e_nback++] = c;
	if (c == '\n')
		lineno--;
}

/* ===========================================================================
 * getch - 0x00195A  [V]   the input engine
 *
 * Priority: this level's pushback, then this level's expansion buffer (when
 * mlevel > 0), then the file, popping the #include stack at EOF.  Comments
 * are removed here, not by the caller.
 *
 * Two behaviours worth recording:
 *  - -C (Cflag) makes comments NEST.  Without it, an opening comment delimiter inside a comment is
 *    warned about and then ignored; with it, cmtlevel stays raised so the
 *    comment must be closed as many times as it was opened.  Nested comments
 *    were a documented Mark Williams extension.
 *  - A comment whose first token is an ALL-UPPER-CASE identifier is COPIED to
 *    the output, delimiters and all.  That is how lint-style directives such
 *    as NOTREACHED and VARARGS (written as whole-word upper-case comments)
 *    reach the compiler proper.  Any other comment becomes a single
 *    space.  -E turns this off.
 * ======================================================================== */
static int
getch(void)
{
	char idbuf[NAMEMAX];	/* -0xCA(a6) */
	char *p;
	int  c;
	int  slash = 0;		/* d5 */
	int  keep;		/* d6: this comment is being echoed */
	struct estk *e;

again:
	e = &estack[mlevel];
	if (e->e_nback != 0) {
		c = e->e_back[--e->e_nback];
	} else if (mlevel != 0) {
		c = *e->e_ptr++;
		if (c == '\0') {
			free(e->e_buf);
			e->e_buf = NULL;
			mlevel--;
			goto again;
		}
		if (c == '\n') {
			lineno--;
			needline = 1;
		}
	} else {
		c = getc(infile);
		if (c == EOF && istack != NULL) {
			popistack();
			lineout(qflag);
			goto again;
		}
	}

	if (c == '\n')
		lineno++;
	else if (c == '/' && !instring && !slash) {
		slash = 1;
		goto again;
	}

	if (!slash)
		return c;

	slash = 0;
	if (c != '*') {
		ungetch(c);
		return '/';
	}

	/* --- a comment --------------------------------------------------- */
	if (cmtlevel++ != 0) {
		warning("nested comment");
		if (!Cflag)
			cmtlevel--;	/* -C makes the nesting real */
		return ' ';
	}

	keep = 0;
	for (;;) {			/* skip leading white space */
		c = getch();
		if (c != ' ' && c != '\t' && c != '\n')
			break;
		if (!Eflag && c == '\n')
			putch('\n');	/* keep the output line count in step */
	}

	if (!Eflag && cclass[c] == C_IDENT && c >= 'A' && c <= 'Z') {
		getid(idbuf, c);
		for (p = idbuf; *p != '\0'; p++) {
			if (cclass[(unsigned char)*p] == C_IDENT &&
			    *p >= 'A' && *p <= 'Z')
				continue;
			if (cclass[(unsigned char)*p] == C_DIGIT)
				continue;
			break;
		}
		if (*p == '\0') {	/* wholly upper case + digits */
			keep = 1;
			putstr("/*");
			putstr(idbuf);
		}
	}

	for (;;) {
		c = getch();
		if (c == '*') {
			c = getch();
			if (c == '/' && --cmtlevel == 0)
				break;
			ungetch(c);
			continue;
		}
		if (c == EOF) {
			error("EOF in comment");
			return EOF;
		}
		if (c == '\n' && !Eflag) {
			putch('\n');
			continue;
		}
		if (keep)
			putch(c);
	}
	if (keep)
		putstr("*/");
	return ' ';
}

/* ===========================================================================
 * popistack - 0x001BD0  [V]
 * ======================================================================== */
static void
popistack(void)
{
	struct istk *ip = istack;

	if (ip == NULL)
		internalerror("botch in popistack");
	istack = ip->i_next;
	fclose(infile);
	infile = ip->i_fp;
	lineno = ip->i_line;
	strcpy(curfile, ip->i_name);
	free(ip);
}

/* ===========================================================================
 * evalexpr - 0x001C3A  [S]
 *
 * Operator-precedence evaluation over two stacks held in the frame:
 *   value stack   short[19]  at -0x50(a6)
 *   operator stack (op,prec) pairs, 19 of them, at -0x28(a6)
 * The sentinel OP_MARK is pushed first with prectab[OP_MARK] = 6.  A token
 * pushes while its precedence is GREATER than the top's, and reduces (via
 * fold()) otherwise.  '(' is pushed with prectab[OP_RPAREN] = 2 so that only
 * ')' can reduce past it.
 *
 * Control flow and every diagnostic below were read from the listing; the
 * loop is re-expressed as structured C rather than transcribed branch for
 * branch, hence [S].
 * ======================================================================== */
static int
evalexpr(void)
{
	short  vstack[19];		/* -0x50(a6) */
	struct { char op, prec; } ostack[19];	/* -0x28(a6) */
	short *vp = vstack;
	int    sp = 0;
	int    haveval = 0;		/* -0x52(a6): last token was a value */
	int    op, prec;

	ostack[0].op = OP_MARK;
	ostack[0].prec = prectab[OP_MARK];

	for (;;) {
		op = iflex();

		/* a '-' with no value in front of it is a unary minus */
		if (op == OP_SUB && !haveval)
			op = OP_NEG;

		if (op == OP_CONST) {
			if (vp >= vstack + 19) {
				experror("expression overflow");
				return 0;
			}
			if (haveval) {
				experror("misplaced constant");
				return 0;
			}
			*vp++ = ifval;
			haveval = 1;
			continue;
		}
		if (op == OP_END) {
			if (!haveval) {
				experror("dangling operator");
				return 0;
			}
		} else if (op >= OP_ADD) {		/* binary */
			if (!haveval) {
				experror("misplaced operator");
				return 0;
			}
			haveval = 0;
		} else if (op >= OP_NEG && op <= OP_NOT) {	/* unary */
			if (haveval) {
				experror("misplaced operator");
				return 0;
			}
		} else if (op == OP_LPAREN) {
			if (haveval) {
				experror("misplaced '('");
				return 0;
			}
		} else if (op == OP_RPAREN) {
			if (!haveval) {
				experror("misplaced ')'");
				return 0;
			}
			haveval = 1;
		}

		prec = prectab[op];
		for (;;) {
			if (prec > ostack[sp].prec) {	/* shift */
				if (op == OP_LPAREN)
					prec = prectab[OP_RPAREN];
				if (sp >= 18) {
					experror("expression overflow");
					return 0;
				}
				sp++;
				ostack[sp].op = op;
				ostack[sp].prec = prec;
				break;
			}
			/* reduce: table 0x004A44, four (key,arm) pairs */
			switch (ostack[sp--].op) {
			case OP_MARK:			/* 0x001DA8 */
				if (op == OP_END)
					return *--vp;
				sp++;			/* put it back */
				goto next;
			case OP_LPAREN:			/* 0x001DB6 */
				if (op != OP_RPAREN) {
					experror("unbalanced parentheses");
					return 0;
				}
				goto next;
			case OP_COLON:			/* 0x001DC8 */
				if (ostack[sp--].op != OP_QUEST) {
					experror("mismatched conditional");
					return 0;
				}
				vp = fold(vp, OP_COLON);
				break;
			default:			/* 0x001DDC */
				vp = fold(vp, ostack[sp + 1].op);
				break;
			}
		}
	next:	;
	}
}

/* ===========================================================================
 * fold - 0x001DFA  [V]
 * Applies one operator.  31-entry jump table at DATA 0x004A5C, index = op,
 * bound cmpi.w #$1E.  Everything is 16-bit signed.
 * ======================================================================== */
static short *
fold(short *sp, int op)
{
	short l, r = 0;		/* d7, d6 */
	short v;

	if (op >= OP_ADD)
		r = *--sp;
	l = *--sp;

	switch (op) {
	case OP_END:    v = l;            break;	/* 0x001F1E */
	case OP_NEG:    v = -l;           break;
	case OP_COMPL:  v = ~l;           break;
	case OP_NOT:    v = !l;           break;
	case OP_ADD:    v = l + r;        break;
	case OP_SUB:    v = l - r;        break;
	case OP_MUL:    v = l * r;        break;
	case OP_DIV:
		if (r == 0) { experror("divide by zero"); v = 0; break; }
		v = l / r; break;
	case OP_MOD:
		if (r == 0) { experror("zero modulus"); v = 0; break; }
		v = l % r; break;
	case OP_LSH:    v = l << r;       break;
	case OP_RSH:    v = l >> r;       break;	/* arithmetic (asr) */
	case OP_BAND:   v = l & r;        break;
	case OP_BOR:    v = l | r;        break;
	case OP_BXOR:   v = l ^ r;        break;
	case OP_EQ:     v = (l == r);     break;
	case OP_NE:     v = (l != r);     break;
	case OP_LE:     v = (l <= r);     break;
	case OP_LT:     v = (l <  r);     break;
	case OP_GE:     v = (l >= r);     break;
	case OP_GT:     v = (l >  r);     break;
	case OP_LAND:   v = (l && r);     break;
	case OP_LOR:    v = (l || r);     break;
	case OP_COMMA:  v = r;            break;	/* yields the right */
	case OP_COLON:  v = *--sp ? l : r; break;	/* the whole ?:  */
	default:					/* 0x001EFE */
		if (op == OP_QUEST)
			experror("mismatched conditional");
		else
			experror("fold botch");
		v = 0;
		break;
	}
	*sp++ = v;
	return sp;
}

/* ===========================================================================
 * iflex - 0x001F2C  [V]   the #if lexer
 *
 * Returns an operator code; OP_CONST leaves the value in ifval.  Macros are
 * expanded here, and an identifier that is NOT a macro yields OP_CONST with
 * ifval == 0 - the classic "undefined names are zero" rule.
 * ======================================================================== */
static int
iflex(void)
{
	int c, c2, cl, base, dig;
	struct macro *m;

	ifval = 0;
again:
	c = skipblank();
	if (c == EOF || c == '\n') {
		ungetch(c);
		return OP_END;
	}
	if (c == '\'') {
		ifval = charconst();
		return OP_CONST;
	}

	cl = cclass[c];
	if (cl == C_BAD) {
		experror("bad operator");
		return OP_END;
	}

	if (c == '!') {
		c2 = getch();
		if (c2 == '=')
			return cl;		/* OP_NE  == 21 */
		ungetch(c2);
		return OP_NOT;
	}
	if (c == '=') {
		c2 = getch();
		if (c2 == '=')
			return cl;		/* OP_EQ  == 20 */
		ungetch(c2);
		experror("bad operator");	/* a single '=' is illegal */
		return OP_END;
	}
	if (c == '<' || c == '>') {
		c2 = getch();
		if (c2 == c)
			return (c == '<') ? OP_LSH : OP_RSH;
		if (c2 == '=')
			return (c == '<') ? OP_LE : OP_GE;
		ungetch(c2);
		return cl;			/* OP_LT / OP_GT */
	}
	if (cl == OP_BAND || cl == OP_BOR) {
		c2 = getch();
		if (cclass[c2] == cl)
			return (cl == OP_BAND) ? OP_LAND : OP_LOR;
		ungetch(c2);
		return cl;
	}
	if (cl == C_IDENT) {
		m = getid(namebuf, c);
		if (m == NULL || m->m_type > MT_BUILTIN ||
		    strcmp(namebuf, m->m_body) == 0)
			return OP_CONST;	/* ifval is still 0 */
		expand(m);
		goto again;
	}
	if (cl == C_DIGIT) {
		base = 10;
		if (c == '0') {
			c = lowerch();
			if (c == 'x') {
				base = 16;
				c = lowerch();
			} else
				base = 8;
		}
		for (;;) {
			dig = (c >= 'a') ? c - ('a' - 10) : c - '0';
			if (dig < 0 || dig >= base)
				break;
			ifval = ifval * base + dig;
			c = lowerch();
		}
		ungetch(c);
		return OP_CONST;
	}
	return cl;
}

/* ===========================================================================
 * charconst - 0x002146  [V]
 * The opening quote has already been eaten.  Escape table at DATA 0x004AD8:
 * b f n r t plus a default arm that handles \nnn octal.  \0 is not special;
 * "''" (an empty constant) yields 0.  Everything up to the closing quote or
 * newline is consumed and only the FIRST character contributes.
 * ======================================================================== */
static int
charconst(void)
{
	int c, v, n;

	c = getch();
	if (c == '\\') {
		c = getch();
		switch (c) {
		case 'b': v = '\b'; break;	/* 8  */
		case 'f': v = '\f'; break;	/* 12 */
		case 'n': v = '\n'; break;	/* 10 */
		case 'r': v = '\r'; break;	/* 13 */
		case 't': v = '\t'; break;	/* 9  */
		default:
			if (c < '0' || c > '7') {
				v = c;
				break;
			}
			v = 0;
			for (n = 3; n > 0 && c >= '0' && c <= '7'; n--) {
				v = v * 8 + (c - '0');
				c = getch();
			}
			ungetch(c);
			break;
		}
	} else if (c == '\'') {
		return 0;			/* '' */
	} else
		v = c;

	while ((c = getch()) != '\'' && c != '\n')
		;
	return v;
}

/* ===========================================================================
 * experror - 0x002208, lowerch - 0x002222  [V]
 * ======================================================================== */
static void
experror(char *msg)
{
	error("%s in #if", msg);
}

static int
lowerch(void)
{
	int c = getch();

	if (c >= 'A' && c <= 'Z')
		c |= 0x20;
	return c;
}

/* ===========================================================================
 * lineout - 0x00224E  [V]
 *
 * THE OUTPUT FORMAT handed to cc0.  A line marker is
 *      #<decimal line number>[ <file name>]\n
 * The file name is emitted when force is set (main/process pass 1, and -Q
 * makes every marker forced) or when we are inside an #include.  -E
 * suppresses markers entirely.
 * ======================================================================== */
static void
lineout(int force)
{
	if (Eflag)
		return;
	fprintf(outfile, "#%d", lineno);
	if (curfile[0] != '\0' && (force || istack != NULL))
		fprintf(outfile, " %s", curfile);
	putch('\n');
}

/* ===========================================================================
 * putch1 - 0x0022B8  [V]
 * A one-line thunk so that putch can be passed as a function pointer to
 * copyquoted().  It is the only value that argument ever takes.
 * ======================================================================== */
static void
putch1(int c)
{
	putch(c);
}

/* ===========================================================================
 * putch - 0x0022CC  [V]
 *
 * Not just a putc.  It runs a lightweight balance check over the OUTPUT
 * stream so that an unterminated comment, string or brace is diagnosed here
 * rather than 20,000 tokens later in cc0.  State machine keys are the
 * 8-entry table at DATA 0x004AFC: EOF, '"', '\'', '*', ';', '{', '}',
 * default.
 *
 * Two things the listing shows plainly:
 *  - rawmode (DATA 0x004D40) is a word constant 0 that nothing ever writes,
 *    so the checker is unconditionally on.
 *  - parendepth and brackdepth are TESTED and DECREMENTED but never
 *    incremented: '(' and '[' have no table entry.  So "missing ')'" and
 *    "missing ']'" can never fire.  Dead code from an earlier version.
 * ======================================================================== */
static void
putch(int c)
{
	int last = c;		/* d6: what lastc becomes */

	if (rawmode)
		goto emit;

	if (incomment) {
		if (c == '/' && lastc == '*') {
			last = 0;
			incomment = 0;
		}
		goto emit;
	}
	if (inquote) {
		if (c == inquote && lastc != '\\') {
			inquote = 0;
			goto emit;
		}
		if (c == '\\' && lastc == '\\')
			last = 0;	/* "\\\\" is not an escape */
		goto emit;
	}

	switch (c) {
	case EOF:				/* 0x0023B0 */
		if (incomment)
			error("nonterminated comment");
		if (inquote)
			error("missing closing quote");
		while (bracedepth) {
			error("missing '}'");
			bracedepth--;
		}
		goto parens;		/* 0x0023DC falls into 0x0023FA */

	case '"':
	case '\'':				/* 0x0023A6 */
		inquote = c;
		goto emit;

	case '*':				/* 0x002392 */
		if (lastc != '/')
			goto emit;
		incomment++;
		last = 0;
		goto emit;

	case '{':				/* 0x002368 */
		bracedepth++;
		goto parens;

	case '}':				/* 0x002372 */
		if (bracedepth)
			bracedepth--;
		else
			error("missing '{'");
		goto parens;

	case ';':				/* 0x002418 */
		goto semi;

	default:
		goto emit;
	}

parens:
	while (parendepth) {			/* unreachable, see above */
		error("missing ')'");
		parendepth--;
	}
semi:
	while (brackdepth) {			/* unreachable, see above */
		error("missing ']'");
		brackdepth--;
	}
emit:
	lastc = last;
	if (c != EOF)
		putc(c, outfile);
}

/* ===========================================================================
 * error / warning / strict / fatal - 0x00245C, 0x002480, 0x0024A2, 0x0024C4
 * All four are [V].  Each builds the same call to diag(); the differences are
 * the label and whether the run ends.
 *
 * strict() (0x0024A2, label "Strict") has NO callers anywhere in TEXT.  It
 * is a linked-in remnant of the shared compiler front end.
 * ======================================================================== */
#define VARGS(f)	((short *)((char *)&(f) + sizeof (f)))

static void
error(char *fmt, ...)
{
	diag(fmt, VARGS(fmt), (char *)0, 0);
	nerrors++;
}

static void
warning(char *fmt, ...)
{
	diag(fmt, VARGS(fmt), "Warning", 0);
}

void
strict(char *fmt, ...)
{
	diag(fmt, VARGS(fmt), "Strict", 0);
}

static void
fatal(char *fmt, ...)
{
	diag(fmt, VARGS(fmt), "Fatal error", 1);
	exit(2);
}

/* ===========================================================================
 * diag - 0x0024F4  [V]
 *
 * A private mini-printf, NOT the libc one, understanding exactly %d (short),
 * %s (char *) and %p (long, printed with %lx).  Any other letter after % is
 * dropped.  Four-entry key table at DATA 0x004B2C ('d', 'p', 's', default).
 *
 * Two facts worth recording:
 *  - Everything goes to _iob[1], i.e. STDOUT, not stderr.  DATA has three
 *    26-byte FILE structures at 0x0051A8/0x0051C2/0x0051DC with fd bytes
 *    0/1/2 at offset 0x17, so 0x0051C2 is unambiguously stdout, and that is
 *    the pointer this routine uses.  Since cpp's preprocessed output also
 *    goes to stdout unless -O is given, the driver must always pass -O.
 *  - -Q (diagflags bit 0x40) makes this function return before printing
 *    anything at all, including "Fatal error" - fatal() still exits(2).
 * ======================================================================== */
static void
diag(char *fmt, short *ap, char *kind, int isfatal)
{
	int c;

	if (diagflags & 0x40)
		return;

	if (lineno)
		printf("%d: ", lineno);
	if (curfile[0])
		printf("%s: ", curfile);
	if (isfatal && progname)
		printf("In %s: ", progname);
	if (kind)
		printf("%s: ", kind);

	while ((c = *fmt++) != '\0') {
		if (c != '%') {
			putc(c, stdout);
			continue;
		}
		switch (*fmt++) {
		case 'd':
			printf("%d", *ap);
			ap += 1;		/* one word */
			break;
		case 's':
			printf("%s", *(char **)ap);
			ap += 2;		/* one long */
			break;
		case 'p':
			printf("%lx", *(long *)ap);
			ap += 2;
			break;
		default:
			break;			/* the letter is discarded */
		}
	}
	putc('\n', stdout);
}

/* ===========================================================================
 * internalerror - 0x00262E, nospace - 0x002652   [V]
 * nospace() has no callers; it is the last function of cpp proper, and TEXT
 * from 0x002668 onward is the bundled libc.
 * ======================================================================== */
static void
internalerror(void *p)
{
	fatal("Internal compiler error: %p", p);
}

void
nospace(void)
{
	fatal("Out of space");
}

/*
 * ===========================================================================
 * ## What is not reconstructed
 * ===========================================================================
 *
 * Nothing of cpp itself.  All 46 functions in 0x000110 .. 0x002652 have real
 * bodies above.  What follows is inventory of the parts deliberately left
 * alone, with addresses so the next person can start there.
 *
 * --- crt0, 0x000000 .. 0x000110, 272 bytes -------------------------------
 * [S] Read but not transcribed.  Standard Mark Williams GEMDOS start-up:
 *   - rebuilds argv from the basepage environment block at bp+0x2C, honouring
 *     the "ARGV=" convention (the flattened long command line); the value of
 *     ARGV= is stashed at BSS 0x005246.
 *   - environ is stored at DATA 0x004BD0, where getenv() (0x002668) reads it.
 *   - falls back to splitting the 128-byte basepage command tail at bp+0x80
 *     on spaces, with argv[0] forced to "cpp" (DATA 0x004C14).
 *   - Mshrink()s (GEMDOS 0x4A) to the top of BSS plus the stack size held at
 *     DATA 0x005298, then calls main() and exits via GEMDOS 0x4C.
 *   - When argv came from the command tail it also does a dup/close pair on
 *     handle 2 through libc 0x00382E / 0x003886 before entering main.
 *
 * --- bundled libc, 0x002668 .. 0x004992, ~9,024 bytes, ~56 functions ------
 * [I] Identified from call sites only; no body transcribed.  Do not spend
 * effort here.  The ones cpp actually calls:
 *
 *   0x002668  getenv(name)          walks environ, returns past '='   [V]*
 *   0x0026B4  malloc arena helper   (called only from 0x00275A)
 *   0x00275A  malloc/free core      recursive; owns "Bad pointer in free."
 *   0x002856  malloc(size)          note: takes a WORD size
 *   0x00286E  free(p)
 *   0x0028D4  strcat(d,s)
 *   0x0028FC  strcmp(a,b)
 *   0x002934  strcpy(d,s)
 *   0x002956  strlen(s)             returns a word
 *   0x002978  printf(fmt,...)       hardwired to _iob[1] at 0x0051C2
 *   0x002992  fprintf(fp,fmt,...)
 *   0x0029AA  sprintf-alike         no callers
 *   0x0029E6  _doprnt(fp,ap)        876 bytes; conversion key table at
 *                                   DATA 0x004B4C, 15 entries x 6
 *   0x002E32  getc(fp)
 *   0x002E78  putc(c,fp)
 *   0x002ECE  fopen(name,mode)
 *   0x0032E6  fclose(fp)
 *   0x0036E8  exit(status)
 *   0x00401E  gemdos trap thunk     (trap #1;  saves the return address in
 *                                    BSS 0x006196)
 *   0x00402E  bios/xbios trap thunk (trap #13; return address at 0x00619A)
 *   0x004920  32-bit divide/multiply helpers for the 68000
 *
 *   * getenv is libc but was read in full because the include search order
 *     depends on it.
 *
 * The remaining libc entries (0x002D52, 0x002DC0, 0x002F22, 0x0030BE,
 * 0x003154, 0x00321A, 0x0032B4, 0x00334C, 0x003674, 0x003702, 0x00373E,
 * 0x003756, 0x0037A6, 0x00382E, 0x003886, 0x0038E8, 0x003908, 0x003934,
 * 0x0039C0, 0x003AE0, 0x003B4E, 0x003BD6, 0x003D70, 0x003DA0, 0x003DFA,
 * 0x003E30, 0x003E9C, 0x003EBE, 0x00402E, 0x004044, 0x00406A, 0x00408C,
 * 0x0040AC, 0x004186, 0x00429C, 0x00430E, 0x0044DC, 0x004656, 0x0046E0,
 * 0x0047B4, 0x00482E, 0x004874, 0x0048A8) are stdio buffering, the GEMDOS
 * file layer, floating-point formatting and the time/locale code whose
 * strings sit at DATA 0x005248 .. 0x00536A ("RJCCAP...", "GMT",
 * "SunMonTue...", "JanFebMar...", "TIMEZONE").  None of them is reachable
 * from cpp's own code except through the entries listed above.
 *
 * --- DATA regions not accounted for --------------------------------------
 *   0x004B4C  15 x 6   _doprnt conversion table   (libc)
 *   0x004BB6   3 x 4   libc, dispatch 0x003DC2, index = fd + 3 (fd -3..-1)
 *   0x004BC2   3 x 4   libc, dispatch 0x003E52, same index expression
 *   0x0051A8  78       three 26-byte FILE structures (stdin/stdout/stderr)
 *   0x005248 .. 0x00536A   libc string pool (attribute letters, month and
 *                          day names, TIMEZONE), untouched
 *
 * --- BSS regions not accounted for ---------------------------------------
 *   0x0053D4 .. 0x0053D7   4 bytes between diagflags and namebuf, never
 *                          referenced; probably alignment padding.
 *   0x005246               4 bytes, the ARGV= pointer written by crt0 and
 *                          read by nothing else in TEXT.
 *   0x005298               4 bytes, the stack size crt0 adds to the break.
 *   0x005FCA .. 0x005FD2   the tail of dirs[]; adddir() caps ndirs at 10 and
 *                          main() appends one more, so slots 11 and 12 are
 *                          never written.  The array is sized 13 here only
 *                          because 0x005F9E + 13*4 lands exactly on symtab.
 *   0x0060F2 .. 0x0061B0   libc state (buffered-I/O scratch, time fields).
 *
 * --- Things read but deliberately not "fixed" ----------------------------
 *   - cclass[] is 128 entries; getch() can return 128..255 and the index is
 *     not masked, so 8-bit input reads past the table.
 *   - estk.e_back[10] has no overflow check in ungetch().
 *   - putch()'s parendepth/brackdepth are decrement-only; '(' and '[' have
 *     no entry in the 0x004AFC key table, so those two diagnostics are dead.
 *   - putnumber() accepts no 'L' suffix while number() does.
 *   - Nothing writes rawmode (DATA 0x004D40).
 *   - main() drops the 20th and later input files without a word.
 */
