/* Different heads, IDENTICAL tails -> should arm cross jump.
   Which copy survives? GUIDE: "cross jump keeps the copy adjacent
   to the target label". */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); g(); return 7; }
    if (c == 2) { g(); return 7; }
    return 0;
}
