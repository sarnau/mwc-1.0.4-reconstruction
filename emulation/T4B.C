/* goto a single copy -- GUIDE says this is the worse spelling */
extern int g();
int f(c) int c;
{
    if (c == 1) goto tail;
    if (c == 2) goto tail;
    return c;
tail:
    g();
    return 0;
}
