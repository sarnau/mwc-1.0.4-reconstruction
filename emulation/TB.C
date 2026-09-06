/* TWO jumps to L, and the code before L does NOT match.
   Only commonseq can fire.  GUIDE: it keeps the EARLIEST copy (A). */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); goto L; }   /* copy A -- earliest */
    if (c == 2) { g(); g(); goto L; }   /* copy B */
    return 1;
L:
    return 5;
}
