/* Each function isolates one needcall guard in xform(). */
long ml(a,b) long a; long b; { return a*b; }        /* 32-bit MUL  */
long dl(a,b) long a; long b; { return a/b; }        /* 32-bit DIV  */
long rl(a,b) long a; long b; { return a%b; }        /* 32-bit REM  */
long al(a,b) long a; long b; { return a+b; }        /* 32-bit ADD  */
long sl(a,b) long a; long b; { return a-b; }        /* 32-bit SUB  */
unsigned long mu(a,b) unsigned long a; unsigned long b; { return a*b; }
unsigned long du(a,b) unsigned long a; unsigned long b; { return a/b; }
long mc(a) long a; { return a * 3; }                /* long * short const */
int  fc(x,y) double x; double y; { return x < y; }  /* float compare */
long fi(x) double x; { return (long)x; }            /* float -> long */
double id(n) long n; { return (double)n; }          /* long -> float */
double ff(x,y) double x; double y; { return x + y; }/* float add */
