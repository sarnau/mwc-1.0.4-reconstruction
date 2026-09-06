/* L: holds a bare jump to an EARLIER label M.
   GUIDE says a conditional targeting L arms jump-to-a-jump. */
extern int g();
int f(c) int c;
{
    if (c) goto L;
    g();
    return 0;
M:
    return 2;
L:
    goto M;
}
