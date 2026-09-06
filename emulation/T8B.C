/* shared tail ENDS IN A JUMP (continue inside a loop) */
extern int g();
int f(c, n) int c; int n;
{
    int i; int s;
    s = 0;
    for (i = 0; i < n; i++) {
        if (c == 1) { g(); g(); s++; continue; }
        if (c == 2) { g(); g(); s++; continue; }
        s = s + 2;
    }
    return s;
}
