/* T1: GUIDE claims cc0 never builds !@ -- it emits x == 0 */
int t1(x) int x; { return !x; }

/* T2: GUIDE claims cc0 SORTS sparse switch keys ascending.
   Source order here is deliberately descending. */
int t2(c) int c;
{
    switch (c) {
    case 90: return 1;
    case 10: return 2;
    case 50: return 3;
    }
    return 0;
}

/* T3: GUIDE claims literals are never pooled, even identical ones */
char *t3a() { return "dup"; }
char *t3b() { return "dup"; }

/* T4: GUIDE claims `for' rotates its increment above the test,
   `while' does not.  Identical bodies. */
int t4f(n) int n;
{ int s; int i; s = 0; for (i = 0; i < n; i++) s += i; return s; }

int t4w(n) int n;
{ int s; int i; s = 0; i = 0; while (i < n) { s += i; i++; } return s; }
