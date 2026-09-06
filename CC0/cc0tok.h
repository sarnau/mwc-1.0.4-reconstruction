/*
 * cc0tok.h - keyword and token table recovered from CC0.PRG
 *
 *      Mark Williams C for the Atari ST 1.0.4, pass 0 (parser).
 *      Build stamp in the binary: /usr/src/c/m68000/st/n0/cc0  1986/6/23 22:53
 *
 * VERIFIED: decoded from the table at DATA 0x00A948, 32 entries of 6 bytes
 * ({ char *name; short token; }), NUL-pointer terminated, with the name
 * strings packed back to back immediately after it at 0x00AA0E.
 *
 * Note what is here and what is not: `entry`, `readonly` and `alien` are
 * Mark Williams extensions, and there is no `const`, `volatile` or `signed`
 * -- this is a pre-ANSI compiler.
 */

#ifndef CC0TOK_H
#define CC0TOK_H

#define T_SIZEOF      68
#define T_INT        150
#define T_CHAR       151
#define T_FLOAT      152
#define T_DOUBLE     153
#define T_VOID       154
#define T_STRUCT     155
#define T_UNION      156
#define T_ENUM       157
#define T_LONG       158
#define T_SHORT      159
#define T_UNSIGNED   160
#define T_EXTERN     161
#define T_STATIC     162
#define T_REGISTER   163
#define T_TYPEDEF    164
#define T_AUTO       165
#define T_DEFAULT    166
#define T_DO         167
#define T_ENTRY      168
#define T_ELSE       169
#define T_GOTO       170
#define T_IF         171
#define T_RETURN     172
#define T_SWITCH     173
#define T_CONTINUE   174
#define T_FOR        175
#define T_WHILE      176
#define T_BREAK      177
#define T_CASE       178
#define T_READONLY   179
#define T_ALIEN      180

struct kw {
    char  *k_name;
    short  k_token;
};

struct kw keywords[] = {
    { "int",        T_INT },
    { "char",       T_CHAR },
    { "float",      T_FLOAT },
    { "double",     T_DOUBLE },
    { "unsigned",   T_UNSIGNED },
    { "register",   T_REGISTER },
    { "long",       T_LONG },
    { "struct",     T_STRUCT },
    { "union",      T_UNION },
    { "enum",       T_ENUM },
    { "auto",       T_AUTO },
    { "void",       T_VOID },
    { "static",     T_STATIC },
    { "extern",     T_EXTERN },
    { "entry",      T_ENTRY },
    { "goto",       T_GOTO },
    { "return",     T_RETURN },
    { "if",         T_IF },
    { "while",      T_WHILE },
    { "for",        T_FOR },
    { "do",         T_DO },
    { "else",       T_ELSE },
    { "switch",     T_SWITCH },
    { "case",       T_CASE },
    { "default",    T_DEFAULT },
    { "break",      T_BREAK },
    { "continue",   T_CONTINUE },
    { "typedef",    T_TYPEDEF },
    { "sizeof",     T_SIZEOF },
    { "short",      T_SHORT },
    { "readonly",   T_READONLY },
    { "alien",      T_ALIEN },
    { 0, 0 }
};

#endif /* CC0TOK_H */
