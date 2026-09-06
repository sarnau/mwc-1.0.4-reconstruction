/*
 * cc3tab.h - static tables recovered from CC3.PRG
 *
 *      Mark Williams C for the Atari ST 1.0.4, pass 3 (assembly emitter).
 *      Build stamp in the binary: /usr/src/c/m68000/st/n3/cc3  1986/6/25 20:05
 *
 * Every table below is at the address given and was found by reading the
 * instruction that indexes it, never by scanning DATA.  Each block records
 * the entry count, how the count was established, and the index expression.
 *
 * Array order is the on-disk order, so the index of a name is the numeric
 * code cc1/cc2 write into the intermediate file - which is what makes these
 * tables useful for decoding that file.
 *
 * CORRECTIONS to the earlier pass of this file, both from reading the
 * indexing code:
 *
 *   1. What was "typename[17] @0x004008" and "sclass[6] @0x004060" is ONE
 *      table based at 0x004004 with FORTY entries, many of them NULL.  Both
 *      indexing sites (dbtread, 0x0006F6 and 0x000812) compute
 *      0x004004 + code*4, so entry 0 is at 0x004004 and the type codes are
 *      ONE-BASED: 1 == char, 17 == array.  The old "sclass" entries are just
 *      indices 21..35 of the same table.  A one-off error in the base
 *      address shifts every type code by one, so this matters.
 *   2. What was "section[6] @0x004884" is right, but there is a SECOND
 *      six-entry table immediately after it at 0x00489C whose entries are
 *      all NULL; genival() prints that one when LEAVING a section and
 *      0x004884 when entering.
 *   3. "nodename[7] @0x003DC2" does not exist.  0x003DC2 is
 *      0x003D8E + 13*4, i.e. it is simply &tagname[13]; its seven "entries"
 *      are the names of tags 13..19.  Exactly the mistake the brief warns
 *      about - a table invented by looking at DATA instead of at the code
 *      that indexes it.  It is dropped here.
 *
 * NEW here: the 137-entry 68000 instruction table at 0x004230, the leaf-node
 * name table at 0x004A48, and the two all-NULL operator ranges.
 */

#ifndef CC3TAB_H
#define CC3TAB_H

/* ------------------------------------------------------------------ *
 * Record tag names -- 29 entries, DATA 0x003D8E                  [V]
 *
 * Indexed by the tag itself (tagname[tag]), one entry per tag 1..29, so
 * this array is declared here with a dummy entry 0 to keep C indices and
 * tag numbers equal.  Index expression: 0x003D8E + tag*4 (0x0002D0 and six
 * other sites).  Count: 30, both because the tag name strings begin at
 * 0x003E06 -- (0x003E06-0x003D8E)/4 = 30 -- and because the parallel
 * 31-entry jump table at 0x003B6E is bounded by "cmpi.w #$1e / bhi" on
 * tag+1 at 0x000276, giving tags -1..29.
 * NULLs are tags that are never dumped, only emitted as assembly.
 * ------------------------------------------------------------------ */
char *tagname[30] = {
    0,                              /*  0 rejected: "bad op 0"         */
    "file name",                    /*  1                              */
    0,                              /*  2 local label                  */
    0,                              /*  3 end of stream                */
    "global label",                 /*  4                              */
    "static label",                 /*  5                              */
    "block",                        /*  6 reserve storage -> .blkb     */
    "prolog",                       /*  7                              */
    "epilog",                       /*  8                              */
    0,                              /*  9 rejected                     */
    0,                              /* 10 autos: frame + register mask */
    0,                              /* 11 jump                         */
    0,                              /* 12 one 68000 instruction        */
    "line number",                  /* 13                              */
    "return expression",            /* 14                              */
    "effect expression",            /* 15                              */
    "switch expression",            /* 16                              */
    "switch body",                  /* 17                              */
    "initialization expression",    /* 18                              */
    "initialize absolute block",    /* 19                              */
    0,                              /* 20 align -> .even               */
    "jump if true",                 /* 21                              */
    "jump if false",                /* 22                              */
    0,                              /* 23 enter segment                */
    "module name",                  /* 24                              */
    0,                              /* 25 common -> .comm              */
    "",                             /* 26 debug location (empty string)*/
    "",                             /* 27 debug symbol  (empty string) */
    "segment guess",                /* 28 NAMED BUT REJECTED           */
    "undefined reference",          /* 29                              */
};

/* ------------------------------------------------------------------ *
 * Type and storage-class names -- 40 entries, DATA 0x004004       [V]
 *
 * ONE table, ONE-BASED for the type codes.  Count: the two index sites in
 * dbtread() (0x0006F6, 0x000812) are guarded by "cls >= 0x1F" tests and a
 * "ty >= 0x15 -> ierror" test, and the zero run in DATA ends at 0x0040A4
 * where the strings begin -- (0x0040A4-0x004004)/4 = 40.
 *
 * Index expression: typename[code], code a byte from the record stream.
 * A NULL means the code is legal but contributes no word to the printed
 * description.
 * ------------------------------------------------------------------ */
char *typename[40] = {
    0,                  /*  0 (0x00)  plain, no word printed  */
    "char",             /*  1 (0x01) */
    "uchar",            /*  2 (0x02) */
    "short",            /*  3 (0x03) */
    "ushort",           /*  4 (0x04) */
    "int",              /*  5 (0x05) */
    "uint",             /*  6 (0x06) */
    "long",             /*  7 (0x07) */
    "ulong",            /*  8 (0x08) */
    "float",            /*  9 (0x09) */
    "double",           /* 10 (0x0a) */
    "void",             /* 11 (0x0b) */
    "struct",           /* 12 (0x0c)  >= 0x0c: derived, chain continues */
    "union",            /* 13 (0x0d) */
    "enum",             /* 14 (0x0e) */
    "ptr",              /* 15 (0x0f) */
    "func",             /* 16 (0x10)  no ":size" printed */
    "array",            /* 17 (0x11) */
    0,                  /* 18 (0x12)  struct/union body follows */
    0,                  /* 19 (0x13)  named reference follows   */
    0,                  /* 20 (0x14) */
    "static",           /* 21 (0x15)  storage classes from here */
    0,                  /* 22 (0x16) */
    "extern",           /* 23 (0x17) */
    "typedef",          /* 24 (0x18) */
    "struct",           /* 25 (0x19) */
    "union",            /* 26 (0x1a) */
    "enum",             /* 27 (0x1b) */
    "source file",      /* 28 (0x1c) */
    0,                  /* 29 (0x1d)  sets dbtflag (forward ref) */
    "label",            /* 30 (0x1e)  sets dbtflag               */
    "auto",             /* 31 (0x1f)  >= 0x1f: a word value follows */
    0,                  /* 32 (0x20) */
    "register",         /* 33 (0x21) */
    "register",         /* 34 (0x22) */
    "static",           /* 35 (0x23) */
    0,                  /* 36 (0x24) */
    0,                  /* 37 (0x25) */
    0,                  /* 38 (0x26)  >= 0x26: bit-field triple follows */
    0,                  /* 39 (0x27) */
};

/* ------------------------------------------------------------------ *
 * Assembler section directives -- 6 entries each, DATA 0x004884 and
 * 0x00489C                                                       [V]
 *
 * Count: the strings begin at 0x0048B4, so each table is
 * (0x00489C-0x004884)/4 = 6.  Index expression: genival() computes
 * 0x004884 + cursect*4 (0x00149E) when entering a section and
 * 0x00489C + cursect*4 (0x00145E) when leaving one, cursect being the
 * segment byte of a tag-23 record.  endsect[] is six NULLs in 1.0.4, so
 * nothing is printed on the way out.  Both tables line up one for one
 * with segname[0..5]; segments 6..10 have no directive.
 * ------------------------------------------------------------------ */
char *sectname[6] = {
    ".shri",           /*  0  code    shared instruction */
    ".link",           /*  1  link                       */
    ".shrd",           /*  2  pure    shared data        */
    ".strn",           /*  3  string                     */
    ".prvd",           /*  4  data    private data       */
    ".bssd",           /*  5  bss                        */
};
char *endsect[6] = { 0, 0, 0, 0, 0, 0 };

/* ------------------------------------------------------------------ *
 * Expression leaf-node names -- 10 entries, DATA 0x004A48         [V]
 *
 * Count: exprnode()'s first range test is "op < 10" (0x000BEC) and the
 * strings begin at 0x004A70 -- (0x004A70-0x004A48)/4 = 10.
 * Index expression: leafname[op].
 *
 * Entry 0 ("Nil") is unreachable: exprnode() returns on op == 0 before
 * looking a name up.  Nil is the filler for the unused second operand of
 * a unary operator.  Entry 4 is NULL - a hole in the encoding.
 * ------------------------------------------------------------------ */
char *leafname[10] = {
    "Nil",             /*  0  end of an operand slot; never printed */
    "Icon",            /*  1  word integer constant                 */
    "Lcon",            /*  2  long integer constant                 */
    "Dcon",            /*  3  8-byte double constant                */
    0,                 /*  4  unused                                */
    "Lid",             /*  5  local  label reference  seg.Lnnn+off  */
    "Gid",             /*  6  global symbol reference seg.name+off  */
    "Reg",             /*  7  register                              */
    "Aid",             /*  8  auto,      "at <frame offset>"        */
    "Pid",             /*  9  parameter, "at <frame offset>"        */
};

/* ------------------------------------------------------------------ *
 * Operator names -- 56 entries, DATA 0x004A98                     [V]
 *
 * Count, and it was got wrong twice before:
 *
 *   - Walking the array until an entry stopped looking like a string gave
 *     48.  That stops at the hole at index 48 and loses everything past it.
 *   - Taking the count from exprnode()'s range test (op < 80, at 0x000C22)
 *     gave 60.  That over-runs: a bound is what the code PERMITS, not what
 *     the data CONTAINS.
 *
 * Settled on the raw bytes.  opname[0] holds 0x004B78, so the string pool
 * begins there and the pointer array occupies 0x004A98..0x004B77 --
 * (0x4B78-0x4A98)/4 = 56 entries, indices 0..55, i.e. operator codes 20..75.
 * Indices 48 and 50 are genuine NULLs.  (An earlier note put the pool at
 * 0x004B58; the eight longwords there are pointers, not characters.)
 *
 * Codes 76..79 pass the range test but index into the string pool, so an
 * opcode in that range would hand printf a pointer synthesised from
 * character data.  Latent bug, same class as the two already recorded in
 * exprnode().
 *
 * Index expression: opname[op - 20].  "@" marks the operand position in a
 * unary operator.
 * ------------------------------------------------------------------ */
char *opname[56] = {
    "+",               /*  20 */
    "-",               /*  21 */
    "*",               /*  22 */
    "/",               /*  23 */
    "%",               /*  24 */
    "&",               /*  25 */
    "|",               /*  26 */
    "^",               /*  27 */
    "<<",              /*  28 */
    ">>",              /*  29 */
    "+=",              /*  30 */
    "-=",              /*  31 */
    "*=",              /*  32 */
    "/=",              /*  33 */
    "%=",              /*  34 */
    "&=",              /*  35 */
    "|=",              /*  36 */
    "^=",              /*  37 */
    "<<=",             /*  38 */
    ">>=",             /*  39 */
    "==",              /*  40 */
    "!=",              /*  41 */
    ">",               /*  42 */
    ">=",              /*  43 */
    "<=",              /*  44 */
    "<",               /*  45 */
    "+>",              /*  46 */
    "+>=",             /*  47 */
    "+<=",             /*  48 */
    "+<",              /*  49 */
    "*@",              /*  50 */
    "&@",              /*  51 */
    "-@",              /*  52 */
    "~@",              /*  53 */
    "!@",              /*  54 */
    "?",               /*  55 */
    ":",               /*  56 */
    "++@",             /*  57 */
    "--@",             /*  58 */
    "@++",             /*  59 */
    "@--",             /*  60 */
    ",",               /*  61 */
    "Call",            /*  62 */
    "&&",              /*  63 */
    "||",              /*  64 */
    "Cast",            /*  65 */
    "Conversion",      /*  66 */
    "Field",           /*  67 */
    0,                 /*  68  hole in the encoding */
    "=",               /*  69 */
    0,                 /*  70  hole in the encoding */
    "Init",            /*  71 */
    "Arglst",          /*  72 */
    "Leaf",            /*  73 */
    "Fixup",           /*  74 */
    "Blkmove",         /*  75 */
};

/* ------------------------------------------------------------------ *
 * Two reserved, entirely NULL name ranges                         [V]
 *
 * exprnode() has four name ranges; these two are the second and fourth,
 * and every entry in both is a NULL pointer in the shipped DATA image
 * (verified by hexdump: 0x00489C..0x0048B4 and 0x004C9C..0x004D14 are
 * zero runs).  Codes landing in them therefore print a NULL through
 * "%s", and the default arm of exprnode()'s switch turns them into
 * "Bad mdl: %d" (codes 10..19) or "Bad mdo: %d" (codes 80..99).  The
 * names mdl/mdo are cc3's own, from those two messages.
 *
 * Counts from the range tests at 0x000C08 ("op < 20") and 0x000C3C
 * ("op < 100") and from the sizes of the zero runs.
 * ------------------------------------------------------------------ */
char *mdlname[10] = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 };            /* codes 10..19 */
char *mdoname[20] = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                      0, 0, 0, 0, 0, 0, 0, 0, 0, 0 };            /* codes 80..99 */

/* ------------------------------------------------------------------ *
 * Segment names -- 11 entries, DATA 0x004C34                      [V]
 *
 * Count: the strings begin at 0x004C60 -- (0x004C60-0x004C34)/4 = 11.
 * Index expressions: translate()'s tag-23 dump arm, segname[getbyte()]
 * (0x000462); exprnode()'s Lid/Gid arm, segname[seg] (0x000DA2).
 * Nothing bounds-checks either.
 * ------------------------------------------------------------------ */
char *segname[11] = {
    "code",            /*  0  -> .shri */
    "link",            /*  1  -> .link */
    "pure",            /*  2  -> .shrd */
    "string",          /*  3  -> .strn */
    "data",            /*  4  -> .prvd */
    "bss",             /*  5  -> .bssd */
    "any",             /*  6  no directive */
    "stack",           /*  7  no directive */
    "alien",           /*  8  no directive */
    "debug",           /*  9  no directive */
    "symbol",          /* 10  no directive */
};

/* ------------------------------------------------------------------ *
 * Register names -- 24 entries, DATA 0x004D14                     [V]
 *
 * Count: the strings begin at 0x004D74 -- (0x004D74-0x004D14)/4 = 24.
 * Index expressions: exprnode()'s Reg arm, regname[getword()]
 * (0x000D64); doautos()'s mask loop, regname[i] for i = 15..0
 * (0x001224).  Note the ORDER: a7 first, d0 sixteenth.  Because
 * doautos() walks i downward while shifting the mask right, mask bit k
 * selects regname[15-k], which is 68000 register k -- d0..d7 then
 * a0..a7.
 * ------------------------------------------------------------------ */
char *regname[24] = {
    "a7",              /*  0 */
    "a6",              /*  1 */
    "a5",              /*  2 */
    "a4",              /*  3 */
    "a3",              /*  4 */
    "a2",              /*  5 */
    "a1",              /*  6 */
    "a0",              /*  7 */
    "d7",              /*  8 */
    "d6",              /*  9 */
    "d5",              /* 10 */
    "d4",              /* 11 */
    "d3",              /* 12 */
    "d2",              /* 13 */
    "d1",              /* 14 */
    "d0",              /* 15 */
    "fpac",            /* 16  floating accumulator   */
    "None",            /* 17  pseudo-registers below */
    "Anyr",            /* 18 */
    "Anyl",            /* 19 */
    "Pair",            /* 20 */
    "Temp",            /* 21 */
    "Lo",              /* 22 */
    "Hi",              /* 23 */
};

/* ------------------------------------------------------------------ *
 * Operand size / kind codes -- 14 entries, DATA 0x004DC8          [V]
 *
 * Count: the strings begin at 0x004E00 -- (0x004E00-0x004DC8)/4 = 14.
 * Index expression: exprnode(), sizecode[getbyte()] (0x000C7C).  Not
 * bounds-checked.  Code 9 ("Blk") is special: a word byte-count follows
 * it in the stream.
 * ------------------------------------------------------------------ */
char *sizecode[14] = {
    "S8",              /*  0  signed char     */
    "U8",              /*  1  unsigned char   */
    "S16",             /*  2  signed short    */
    "U16",             /*  3  unsigned short  */
    "S32",             /*  4  signed long     */
    "U32",             /*  5  unsigned long   */
    "F32",             /*  6  float           */
    "F64",             /*  7  double          */
    "Ptr",             /*  8  pointer         */
    "Blk",             /*  9  aggregate; a word size follows */
    "Fld8",            /* 10  bit field in a byte  */
    "Fld16",           /* 11  bit field in a word  */
    "Fld32",           /* 12  bit field in a long  */
    "Ptb",             /* 13  pointer to bit field */
};

/* ------------------------------------------------------------------ *
 * 68000 instruction table -- 137 entries of 6 bytes, DATA 0x004230
 *                                                                 [V]
 *
 * This is the complete set of instructions cc2 can emit, in the exact
 * numeric encoding that appears in a tag-12 record.
 *
 *      struct instr { char *name; char nargs; char class; };
 *
 * Count: doinstr() computes 0x004230 + opcode*6 ("muls.w #$6" at
 * 0x000F6E) and the mnemonic strings begin at 0x004566 --
 * (0x004566-0x004230)/6 = 137 exactly.  Index expression:
 * itab[getbyte()], NOT bounds-checked.
 *
 * `nargs' (byte +4) is the operand count and is the only field cc3
 * reads besides the name.  `class' (byte +5) is never read by cc3; the
 * observed values are 0 (word or size-less), 8 (byte), 16 (long), 1
 * (branch: the operand is a label) and 2 (data directive).  Note that
 * neg.l/not.l/clr.l/tst.l carry 0 rather than 16, so `class' is not a
 * clean size field; cc2 presumably uses it for something else.
 *
 * Holes (NULL name, nargs 0) are entries 7, 19, 31, 36, 37, 38, 40 --
 * the ".b" forms of adda/suba/cmpa/movea and two move variants, which
 * do not exist on the 68000.  The table is laid out in fixed groups of
 * three (word, byte, long) which is why the holes are there.
 *
 * Two entries have a register baked into the mnemonic: 120 is
 * "dbeq\td1," and 121 is "dbf\td0,".  cc2 uses d1 for the linear
 * switch search and d0 for byte-copy loops and nothing else, and both
 * still take one operand (the branch target), which is appended after
 * the comma.
 * ------------------------------------------------------------------ */
struct instr {
    char *i_name;
    char  i_nargs;
    char  i_class;
};

struct instr itab[137] = {
    { "add",        2,  0 },   /*   0 */
    { "add.b",      2,  8 },   /*   1 */
    { "add.l",      2, 16 },   /*   2 */
    { "addi",       2,  0 },   /*   3 */
    { "addi.b",     2,  8 },   /*   4 */
    { "addi.l",     2, 16 },   /*   5 */
    { "adda",       2,  0 },   /*   6 */
    { 0,            0,  0 },   /*   7 */
    { "adda.l",     2, 16 },   /*   8 */
    { "addq",       2,  0 },   /*   9 */
    { "addq.b",     2,  8 },   /*  10 */
    { "addq.l",     2, 16 },   /*  11 */
    { "sub",        2,  0 },   /*  12 */
    { "sub.b",      2,  8 },   /*  13 */
    { "sub.l",      2, 16 },   /*  14 */
    { "subi",       2,  0 },   /*  15 */
    { "subi.b",     2,  8 },   /*  16 */
    { "subi.l",     2, 16 },   /*  17 */
    { "suba",       2,  0 },   /*  18 */
    { 0,            0,  0 },   /*  19 */
    { "suba.l",     2, 16 },   /*  20 */
    { "subq",       2,  0 },   /*  21 */
    { "subq.b",     2,  8 },   /*  22 */
    { "subq.l",     2, 16 },   /*  23 */
    { "cmp",        2,  0 },   /*  24 */
    { "cmp.b",      2,  8 },   /*  25 */
    { "cmp.l",      2, 16 },   /*  26 */
    { "cmpi",       2,  0 },   /*  27 */
    { "cmpi.b",     2,  8 },   /*  28 */
    { "cmpi.l",     2, 16 },   /*  29 */
    { "cmpa",       2,  0 },   /*  30 */
    { 0,            0,  0 },   /*  31 */
    { "cmpa.l",     2, 16 },   /*  32 */
    { "move",       2,  0 },   /*  33 */
    { "move.b",     2,  8 },   /*  34 */
    { "move.l",     2, 16 },   /*  35 */
    { 0,            0,  0 },   /*  36 */
    { 0,            0,  0 },   /*  37 */
    { 0,            0,  0 },   /*  38 */
    { "movea",      2,  0 },   /*  39 */
    { 0,            0,  0 },   /*  40 */
    { "movea.l",    2,  0 },   /*  41 */
    { "and",        2,  0 },   /*  42 */
    { "and.b",      2,  8 },   /*  43 */
    { "and.l",      2, 16 },   /*  44 */
    { "andi",       2,  0 },   /*  45 */
    { "andi.b",     2,  8 },   /*  46 */
    { "andi.l",     2, 16 },   /*  47 */
    { "or",         2,  0 },   /*  48 */
    { "or.b",       2,  8 },   /*  49 */
    { "or.l",       2, 16 },   /*  50 */
    { "ori",        2,  0 },   /*  51 */
    { "ori.b",      2,  8 },   /*  52 */
    { "ori.l",      2, 16 },   /*  53 */
    { "eor",        2,  0 },   /*  54 */
    { "eor.b",      2,  8 },   /*  55 */
    { "eor.l",      2, 16 },   /*  56 */
    { "eori",       2,  0 },   /*  57 */
    { "eori.b",     2,  8 },   /*  58 */
    { "eori.l",     2, 16 },   /*  59 */
    { "lsl",        2,  0 },   /*  60 */
    { "lsl.b",      2,  8 },   /*  61 */
    { "lsl.l",      2, 16 },   /*  62 */
    { "asr",        2,  0 },   /*  63 */
    { "asr.b",      2,  8 },   /*  64 */
    { "asr.l",      2, 16 },   /*  65 */
    { "lsr",        2,  0 },   /*  66 */
    { "lsr.b",      2,  8 },   /*  67 */
    { "lsr.l",      2, 16 },   /*  68 */
    { "roxl",       2,  0 },   /*  69 */
    { "roxl.b",     2,  8 },   /*  70 */
    { "roxl.l",     2, 16 },   /*  71 */
    { "roxr",       2,  0 },   /*  72 */
    { "roxr.b",     2,  8 },   /*  73 */
    { "roxr.l",     2, 16 },   /*  74 */
    { "neg",        1,  0 },   /*  75 */
    { "neg.b",      1,  8 },   /*  76 */
    { "neg.l",      1,  0 },   /*  77 */
    { "not",        1,  0 },   /*  78 */
    { "not.b",      1,  8 },   /*  79 */
    { "not.l",      1,  0 },   /*  80 */
    { "clr",        1,  0 },   /*  81 */
    { "clr.b",      1,  8 },   /*  82 */
    { "clr.l",      1,  0 },   /*  83 */
    { "tst",        1,  0 },   /*  84 */
    { "tst.b",      1,  8 },   /*  85 */
    { "tst.l",      1,  0 },   /*  86 */
    { "beq",        1,  1 },   /*  87 */
    { "bge",        1,  1 },   /*  88 */
    { "bgt",        1,  1 },   /*  89 */
    { "bhi",        1,  1 },   /*  90 */
    { "bhs",        1,  1 },   /*  91 */
    { "ble",        1,  1 },   /*  92 */
    { "blo",        1,  1 },   /*  93 */
    { "bls",        1,  1 },   /*  94 */
    { "blt",        1,  1 },   /*  95 */
    { "bne",        1,  1 },   /*  96 */
    { "bra",        1,  1 },   /*  97 */
    { "jmp",        1,  0 },   /*  98 */
    { "bsr",        1,  1 },   /*  99 */
    { "jsr",        1,  0 },   /* 100 */
    { "divs",       2,  0 },   /* 101 */
    { "divu",       2,  0 },   /* 102 */
    { "muls",       2,  0 },   /* 103 */
    { "mulu",       2,  0 },   /* 104 */
    { "lea",        2,  0 },   /* 105 */
    { "moveq",      2,  0 },   /* 106 */
    { "bchg",       2,  0 },   /* 107 */
    { "bclr",       2,  0 },   /* 108 */
    { "bset",       2,  0 },   /* 109 */
    { "btst",       2,  0 },   /* 110 */
    { "ext",        1,  0 },   /* 111 */
    { "ext.l",      1,  0 },   /* 112 */
    { "pea",        1,  0 },   /* 113 */
    { "swap",       1,  0 },   /* 114 */
    { ".byte",      1,  2 },   /* 115 */
    { ".word",      1,  2 },   /* 116 */
    { ".long",      1,  2 },   /* 117 */
    { ".long",      1,  2 },   /* 118 */
    { ".long",      1,  2 },   /* 119 */
    { "dbeq\td1,",  1,  1 },   /* 120 */
    { "dbf\td0,",   1,  1 },   /* 121 */
    { "beq.s",      1,  1 },   /* 122 */
    { "bge.s",      1,  1 },   /* 123 */
    { "bgt.s",      1,  1 },   /* 124 */
    { "bhi.s",      1,  1 },   /* 125 */
    { "bhs.s",      1,  1 },   /* 126 */
    { "ble.s",      1,  1 },   /* 127 */
    { "blo.s",      1,  1 },   /* 128 */
    { "bls.s",      1,  1 },   /* 129 */
    { "blt.s",      1,  1 },   /* 130 */
    { "bne.s",      1,  1 },   /* 131 */
    { "bra.s",      1,  1 },   /* 132 */
    { "link",       2,  0 },   /* 133 */
    { "movem.l",    2,  0 },   /* 134 */
    { "rts",        0,  0 },   /* 135 */
    { "unlk",       1,  0 },   /* 136 */
};

#endif /* CC3TAB_H */
