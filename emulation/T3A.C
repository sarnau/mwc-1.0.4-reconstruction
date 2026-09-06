/* siblings spelled IDENTICALLY -- GUIDE says these merge */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); g(); return 0; }
    if (c == 2) { g(); g(); g(); return 0; }
    return c;
}
