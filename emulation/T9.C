/* arms differ ONLY by a foldable constant expression.
   If folding runs before merging, these become identical and merge. */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); return 4; }
    if (c == 2) { g(); g(); return 2 + 2; }
    return c;
}
