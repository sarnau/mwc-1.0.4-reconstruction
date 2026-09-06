/* siblings spelled DIFFERENTLY (return value only) -- GUIDE says these never merge */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); g(); return 0; }
    if (c == 2) { g(); g(); g(); return 9; }
    return c;
}
