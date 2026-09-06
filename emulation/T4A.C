/* duplicated tail -- GUIDE says PREFER this; the merge passes fold it */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); return 0; }
    if (c == 2) { g(); return 0; }
    return c;
}
