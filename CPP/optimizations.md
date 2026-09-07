# cpp: no optimisation, one 16-bit constant folder, and the toolchain's biggest information loss

Read out of `CPP.PRG`. Last of five; see `CC0/`, `CC1/`, `CC2/`, `CC3/`.

cpp optimises nothing — it is a character-at-a-time text filter. But it
belongs in this series for two reasons: it has **its own constant folder**,
whose arithmetic differs from cc0's in a way that can change which code gets
compiled at all; and it is **where reconstruction loses the most**, permanently.

---

## 1. The `#if` evaluator — `evalexpr` 0x001C3A, `fold` 0x001DFA

Operator-precedence (shunting-yard) evaluation over two stacks held in the
frame: a **value stack of 19 `short`s** at `-0x50(a6)` and 19 `(op, prec)`
pairs at `-0x28(a6)`. `OP_MARK` is pushed first with `prectab[OP_MARK] = 6`;
`(` is pushed with `prectab[OP_RPAREN] = 2` so only `)` can reduce past it.
Overflow is `experror("expression overflow")`.

`fold()` applies one operator through a 31-entry jump table at DATA 0x004A5C,
bounded `cmpi.w #$1E`. It implements `- ~ ! + - * / % << >> & | ^ == != <= <
>= > && || , ?:` — with `>>` arithmetic (`asr`), `,` yielding the right
operand, and `/` or `%` by zero diagnosed (`"divide by zero"`,
`"zero modulus"`) and evaluated as 0.

### Everything is 16-bit signed — and cc0's folder is 32-bit

This is the finding worth carrying away. `fold`'s operands and result are
`short`, and the value stack is `short[19]`. Compare `CC0/optimizations.md`
§1: cc0's `fold()` computes **everything in 32 bits**.

So the same arithmetic means different things either side of the `#`:

| expression | in `#if` (16-bit) | in C code (cc0, 32-bit) |
|---|---|---|
| `40000 > 0` | **false** — 40000 wraps to −25536 | true |
| `1 << 16` | **0** | 65536 |
| `100000 / 10` | garbage — 100000 does not fit | 10000 |
| `0xFFFF == -1` | **true** | false |

`ifval` itself (BSS 0x0060D2) is a `short`, so a literal is truncated on the
way in — the wrap happens at lexing, not just at folding. There is **no
unsigned and no `long`** anywhere in the `#if` evaluator. A
header that guards a size with `#if BUFSIZ > 32767` is testing something
other than what it appears to test.

### Undefined names are zero

`iflex()` (0x001F2C) expands macros, and an identifier that is *not* a macro
yields `OP_CONST` with `ifval == 0` — the classic rule. So a misspelled
feature macro silently takes the `#else` branch.

## 2. The directive set — ten, and two notable absences

Installed into the **same hash table as macros**, with the `#` included in the
key (`install("#define", DIR_DEFINE)` and so on):

    #define  #include  #ifdef  #ifndef  #else  #endif  #undef  #line  #if
    #assert

- **No `#elif`.** Chains must be written as nested `#if`/`#else`.
- **No `defined()` operator.** `#ifdef`/`#ifndef` only, so a compound test
  like `#if defined(A) && defined(B)` cannot be written at all.
- **`#assert <expr>`** is non-standard: it evaluates the expression and, if
  it is zero, issues `warning("preprocessor assertion failure")`. A warning,
  not an error — compilation continues.

While skipping a false conditional, only directives with code >= 20 run
(`#if #ifdef #ifndef #else #endif`), which is what makes unbalanced
`#define`s inside dead branches harmless.

## 3. Predefines and built-ins

    __FILE__   MT_BUILTIN, m_body is a function pointer -> dofilename 0x0018D2
    __LINE__   MT_BUILTIN, m_body is a function pointer -> dolineno   0x001878
    GEMDOS     ordinary macro, body "1"
    M68000     ordinary macro, body "1"
    ST         ordinary macro, body "1"

The two built-ins are macros whose `m_body` holds code rather than text —
that is what `m_type == MT_BUILTIN` selects for. There is no `__DATE__`,
`__TIME__` or `__STDC__`; this predates all of them.

`-U` (`dashU`, 0x000576) removes a predefine, and note it walks one bucket
comparing names only — unlike `getid()` it does not check the type, so
`-U#define` would find the *directive*.

---

## 4. What reconstruction loses here, and cannot get back

**Macro expansion is total and irreversible.** `getch()` is the whole input
engine: it pops a per-level pushback stack, then a macro-expansion buffer
stack, then the real file. **Macros are expanded by pushing their body onto
that same stack**, so expansion is re-scanned for free — and by the time cc0
sees anything, a macro invocation and the equivalent hand-written text are
*the same characters*.

Nothing downstream can distinguish them, so nothing in this project can
recover them. Not the object, not the debug records, not `strings.txt`. If
the original source said

    #define MAXPARTY 6
    for (i = 0; i < MAXPARTY; i++)

the binary contains `6`, and a reconstruction that writes `6` is **byte-exact
and still not the original source.** The same applies to every function-like
macro, every conditional-compilation choice, and every `#include` boundary.

This is the largest single irrecoverable loss in the toolchain, and it is
worth stating in any reconstruction's own notes: a byte-exact result is
evidence about the *compiler's* behaviour, never proof that the source text
matched.

**What does survive:** cpp writes `#<line> [<file>]` markers into its output,
cc0 turns those into line numbers, and cc1/cc2 carry them into the debug
records. So *file and line provenance survives even though macro identity does
not* — which is why a reconstruction can place code in the right file and the
right order while being unable to tell which constants were named.

## 5. cpp diagnoses unterminated constructs itself

Not an optimisation, but easy to misattribute to cc0. **`putch()` — not the
parser — keeps a running brace, quote and comment balance over the output
stream** and complains at each `;` and `}`. So an unterminated string or
comment is reported by the *preprocessor*, with cpp's line numbering, before
any parsing happens. If you are hunting a diagnostic and cannot find it in
cc0, look here.

Comments are swallowed in `getch()` on the way out, so cc0 never sees one.
