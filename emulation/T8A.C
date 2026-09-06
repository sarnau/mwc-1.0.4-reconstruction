/* shared tail FALLS INTO the epilogue */
extern int g();
int f(c) int c;
{
    if (c == 1) { g(); g(); return 7; }
    if (c == 2) { g(); g(); return 7; }
    return 0;
}
