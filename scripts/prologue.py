#!/usr/bin/env python3
"""
prologue.py - read a function's register-variable declarations out of its prologue.

WHY THIS WORKS
--------------
Mark Williams C allocates `register`-declared variables in SOURCE DECLARATION
ORDER, from a fixed supply:

    data registers    d7, d6, d5, d4, d3      (int, char, long, ...)
    address registers a5, a4, a3              (pointers)

Requests beyond the supply are silently spilled to the frame; a denied request
leaves no trace of itself except the absence of a register. So the movem mask
in a prologue is a direct read-out of the author's declaration list: how many
`register` variables, of which kind, in what order.

This was established by reconstructing ME.TOS blind and then diffing against
its surviving 1986 source (24 functions, including three spill cases and one
function mixing register and plain locals). See GUIDE.md section 0.

WHAT IT CANNOT TELL YOU
-----------------------
* Names and types beyond kind. `d7` says "a scalar was declared register";
  it does not say `int` vs `char` vs `long`. Width shows up at the USE sites,
  not here - and signedness shows up in the branch mnemonics (bcs/bhi vs
  blt/bgt), which is recoverable but is not this script's job.
* Whether a plain local was ALSO declared. Non-register locals live in the
  frame and are invisible here; frame size is the hint.
* Anything about a function the compiler inlined or conditionally compiled
  away. See the ceiling discussion in GUIDE.md section 0.

VALIDATED
---------
Against ME.TOS, whose 1986 source survives:

    backchar 0x000132  ->  1 scalar + 1 pointer   source: register int n,
                                                          register LINE *lp   OK
    forwchar 0x0001EA  ->  1 scalar               source: register int n      OK
    lalloc   0x00253E  ->  2 scalars + 1 pointer                              OK
    getccol  0x0035E4  ->  3 scalars + 1 pointer                              OK
    upperword 0x005A3E ->  1 scalar                                           OK
    showcpos 0x003698  ->  5 scalars + 1 pointer, "further scalars SPILLED"
                           source declares 7 register vars, binary grants 6   OK

WHERE THE PREFIX RULE FAILS - READ BEFORE TRUSTING THE ORDER
-----------------------------------------------------------
The six functions above all have contiguous masks and the order reads straight
off. **That is not universal.** Measured over 989 prologues in five binaries,
about 1% have a hole, and holes occur in code that is certainly compiled C:

    CC0 0x0030CC  binop()   saves only  d3          (one scalar, and NOT d7)
    CC1 0x005E86  xform()   saves  d3 d4 a3 a4 a5   (not d7 d6)
    DB  0x004B2A  readobjhdr  saves  d6 d7 a3 a5    (a4 skipped)
    DB  0x001E06  mapreset    address hole
    ME  0x000C26, CC1 0x00022C, AS 0x0039B2         address holes

All of those are below their binary's libc boundary, i.e. compiled by cc1.
So allocation is **not** reliably "highest register first": ME's `backchar`
takes `d7` for its single scalar while cc0's `binop` takes `d3` for its single
scalar.

THE MECHANISM, AND HOW TO READ A HOLE
-------------------------------------
The holes are not noise. cc1 allocates from BOTH ENDS of each pool:

    register variables   from the HIGH end down:   d7 d6 d5 d4 d3 / a5 a4 a3
    call-crossing temps  from the LOW end up:      d3 d4 ...      / a3 a4 ...

and the hole is the gap between the two fronts.

Read at one site [V]: ME's `ltoa` (0x000C26) saves `d6/d7/a3/a5`, and `a3`
holds `&buf[--width]` **across a `jsr`** to the long-division helper. a0-a2 are
scratch and the callee garbages them, so the code generator needed a
callee-saved address register for a temporary and took one from the far end of
the order. Generalisation from that one reading: **[S]**.

This predicts the other examples, which is why it is worth stating:
  * DB `readobjhdr` `d6 d7 a3 a5` -> `a5` is a register variable, `a3` a temp.
  * cc0 `binop` saving only `d3` -> under this reading `binop` declares **no**
    register scalars at all; d3 is a call-crossing temporary.

So when you see a hole, do not read the mask as a declaration list. Read the
HIGH end as register variables and the LOW end as temporaries, and treat the
count of each as uncertain until you check the use sites.

Consequences, and they matter:
  * A hole is **NOT** evidence of hand-written assembly. An earlier version of
    this script said so and was wrong - all five address-register holes found
    are in compiled code.
  * Where a mask has a hole, the count and kind of register variables are
    still right, but the **order** is not trustworthy.
  * The genuinely strong non-MWC signal is a mask touching registers OUTSIDE
    d3-d7/a3-a5 - that is still reported and still reliable.

USAGE
    scripts/prologue.py BIN/text2.asm            # scan every link - RECOMMENDED
    scripts/prologue.py BIN/text2.asm -f funcmap.txt
    scripts/prologue.py BIN/text2.asm -a 003698

Prefer the no-funcmap form. `funcmap.txt` lists only call targets, so it MISSES
functions reached solely through a function pointer - showcpos above is exactly
that case (it is bound in ME's keymap table and never called by name), and it
does not appear in ME/funcmap.txt at all.

A CAVEAT ON ORDER
-----------------
Scalars and pointers are reported as two separate ordered lists, because the
mask cannot recover how they INTERLEAVE in the source. `lalloc` really declares
`used, lp, size` - scalar, pointer, scalar - and no mask can show that.
"""
import re, sys, argparse

DATA_ORDER = ['d7', 'd6', 'd5', 'd4', 'd3']   # allocation order, first declared first
ADDR_ORDER = ['a5', 'a4', 'a3']

def parse_regs(operand):
    """Expand a movem register list like 'd6-d7/a4-a5' or 'd7,a5'."""
    order = ['d0','d1','d2','d3','d4','d5','d6','d7',
             'a0','a1','a2','a3','a4','a5','a6','a7']
    out = []
    for part in re.split(r'[/,]', operand):
        part = part.strip()
        if not part:
            continue
        m = re.match(r'^([ad]\d)-([ad]\d)$', part)
        if m and m.group(1) in order and m.group(2) in order:
            i, j = order.index(m.group(1)), order.index(m.group(2))
            out += order[i:j+1] if i <= j else order[j:i+1]
        elif part in order:
            out.append(part)
    return out

def load(path):
    insns = []
    for line in open(path):
        line = line.rstrip('\n')
        if not line or '|' not in line:
            continue
        f = line.split('|')
        if len(f) < 2:
            continue
        try:
            addr = int(f[0], 16)
        except ValueError:
            continue
        insns.append((addr, f[1], f[2] if len(f) > 2 else ''))
    return insns

def signed_word(v):
    return v - 0x10000 if v >= 0x8000 else v

def analyse(insns, start_idx):
    """Read the prologue beginning at start_idx. Returns (frame, saved) or None."""
    addr, mn, op = insns[start_idx]
    if not mn.startswith('link'):
        return None
    m = re.search(r'#\$?(-?[0-9a-fA-F]+)', op)
    frame = 0
    if m:
        raw = m.group(1)
        frame = -signed_word(int(raw, 16)) if not raw.startswith('-') else -int(raw, 16)
    saved = []
    # the movem, if any, is the next instruction or two
    for k in range(start_idx + 1, min(start_idx + 3, len(insns))):
        _, mn2, op2 = insns[k]
        # NOTE: MWC does NOT push the save area. It allocates it inside the
        # link frame and writes `movem.l regs,(a7)` with NO predecrement.
        # (Restore is `movem.l -N(a6),regs`.)  Looking for `-(a7)` finds
        # nothing at all - that mistake was made while writing this script.
        if mn2.startswith('movem') and re.search(r',\s*\(a7\)\s*$', op2):
            saved = parse_regs(op2.rsplit(',', 1)[0])
            break
        if mn2.startswith(('link', 'rts', 'jmp')):
            break
    return frame, saved

def declist(saved):
    """Reconstruct the register-variable declaration list, in source order."""
    d = [r for r in DATA_ORDER if r in saved]
    a = [r for r in ADDR_ORDER if r in saved]
    out = []
    for i, r in enumerate(d):
        out.append(f"register <scalar> v{i+1};      /* {r} */")
    for i, r in enumerate(a):
        out.append(f"register <type> *p{i+1};      /* {r} */")
    notes = []
    if len(d) == len(DATA_ORDER):
        notes.append("all 5 data registers used - further scalar requests were SPILLED")
    if len(a) == len(ADDR_ORDER):
        notes.append("all 3 address registers used - further pointer requests were SPILLED")
    for pool, name in ((DATA_ORDER, 'data'), (ADDR_ORDER, 'address')):
        used = [r for r in pool if r in saved]
        if used and used != pool[:len(used)]:
            notes.append(f"{name} mask has a HOLE in {'/'.join(pool)} - the "
                         f"declaration-order reading above is NOT reliable here "
                         f"(this happens in genuine compiled code; see header)")
    odd = [r for r in saved if r not in DATA_ORDER + ADDR_ORDER]
    if odd:
        notes.append(f"saves {' '.join(odd)} - NOT the MWC callee-saved set; "
                     f"hand-written assembler or a different compiler")
    return out, notes

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('asm')
    ap.add_argument('-f', '--funcmap')
    ap.add_argument('-a', '--addr', help='single function, hex')
    args = ap.parse_args()

    insns = load(args.asm)
    byaddr = {a: i for i, (a, _, _) in enumerate(insns)}

    starts = []
    if args.addr:
        starts = [int(args.addr, 16)]
    elif args.funcmap:
        for line in open(args.funcmap):
            f = line.split()
            if f and re.fullmatch(r'[0-9A-Fa-f]{6}', f[0]):
                starts.append(int(f[0], 16))
    else:
        starts = [a for (a, mn, _) in insns if mn.startswith('link')]

    nreg = nplain = 0
    for s in sorted(set(starts)):
        i = byaddr.get(s)
        if i is None:
            continue
        # a function may open with the link, or reach it a couple of insns in
        r = None
        for j in range(i, min(i + 3, len(insns))):
            r = analyse(insns, j)
            if r:
                break
        if not r:
            continue
        frame, saved = r
        decls, notes = declist(saved)
        # the save area lives INSIDE the link frame, so subtract it out
        # NOT "plain locals": this space holds spilled register variables,
        # non-register locals AND compiler temps, indistinguishable here.
        slack = frame - 4 * len(saved)
        if decls:
            nreg += 1
        else:
            nplain += 1
        print(f"\n{s:06X}  frame {frame:>5}   saves {4*len(saved):>3}   "
              f"slack {slack:>5}   [{' '.join(saved) if saved else '-'}]")
        if slack < 0:
            print("          ** frame smaller than save area - not an MWC prologue")
        elif slack == 0 and saved:
            print("          /* frame is entirely save area: no locals, no spills */")
        for d in decls:
            print(f"          {d}")
        if not decls:
            print("          /* no register variables declared */")
        for n in notes:
            print(f"          ** {n}")
    print(f"\n{nreg} functions with register variables, {nplain} without.")

if __name__ == '__main__':
    main()
