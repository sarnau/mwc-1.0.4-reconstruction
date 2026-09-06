/* L1: GUIDE claims cc0 picks the segment: readonly -> pure(2),
   initialised -> data(4), otherwise -> bss(5). */
readonly int rotab[4] = { 1, 2, 3, 4 };
int          rwtab[4] = { 5, 6, 7, 8 };
int          bsstab[4];

/* L2: GUIDE claims a LOCAL initialiser becomes a plain assignment,
   and only a STATIC one keeps an Init node. */
int l2a() { int x = 7; return x; }
int l2b() { static int y = 7; return y; }

/* control: a readonly local static */
int l2c() { static readonly int z = 9; return z; }
