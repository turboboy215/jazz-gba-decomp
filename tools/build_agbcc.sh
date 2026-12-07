#!/bin/sh
# Build pret/agbcc with tools/agbcc-jazz.patch and install it into tools/agbcc.
# Usage: sh tools/build_agbcc.sh [agbcc source dir, default /tmp/agbcc]
# The patch only adds thirteen flags, used for Jazz C (see docs/STRATEGY.md):
#   -fno-merge-blocks           skip the Cygnus merge_blocks pass (flow.c)
#   -fdelete-dead-after-reload  let jump.c's delete_computation delete dead feeder insns after
#                               reload, i.e. undo the Cygnus gcc/13233 change (vsprintf)
#   -fgcse-no-const             keep gcse (PRE) away from constant pool loads except symbol+offset ones;
#                               game code only, see docs/STRATEGY.md
#   -fcombine-givs-fix          loop.c combine_givs: use the right index when it updates its benefit
#                               table (game code only, Link_Exchange)
#   -fgcse-insert-before-copy   gcse.c insert_insn_end_bb: put a PRE copy in front of a block's final
#                               register copy, not after it (game code only, MultiSioRecvDataCheck)
#   -fgiv-keep-after-exit       loop.c strength_reduce: givs found past a jump out of the loop (and not
#                               run every iteration) keep their own insns (game code only, Sprite_Init)
#   -fgcse-const-in-loops       with -fgcse-no-const, still PRE constant pool loads whose redundant
#                               occurrence and insertion points are all inside loops (game code only, Link_Main)
#   -fold-base-reg-class        reload QImode/HImode addresses into BASE_REGS like other modes, i.e. no
#                               MODE_BASE_REG_CLASS split in thumb.h (game code only, Link_Main)
#   -fcprop-const-fix           gcse.c cprop: constant (not copy) propagation uses a correct availability
#                               solution, so a constant set in one block reaches uses several blocks later
#                               (stock: the "altered" sets start full, so only direct successors see it);
#                               game code only, Menu_ChangeCharacter
#   -fcprop-single-set          with -fcprop-const-fix, only for registers set once in the function
#                               (Text_ParsePaletteTag needs this)
#   -fgcse-coarse-mem           gcse.c: every memory store kills every load that is not from the constant
#                               pool, without alias analysis (egcs 1.1 before modify_mem_list); a stack
#                               slot is reloaded after a store through a parameter (game code, 082F9444)
#   -fnarrow-call-args          ignore PROMOTE_PROTOTYPES at calls (c-typeck.c): char/short prototype
#                               args keep their mode, so stack args are stored with strb/strh
#   -fnarrow-parms              the same for parameters (c-decl.c): stack params read with ldrb/ldrh
#                               (game code only; the Nintendo SDK libs promote: splits.txt o1/sdk)
# Without the flags the compilers behave exactly as pret's.
set -e
J=$(cd "$(dirname "$0")/.." && pwd)
SRC=${1:-/tmp/agbcc}
[ -d "$SRC" ] || git clone --depth 1 https://github.com/pret/agbcc "$SRC"
cd "$SRC"
if ! grep -q flag_delete_dead_after_reload gcc/jump.c; then patch -p1 < "$J/tools/agbcc-jazz.patch"; fi
./build.sh
./install.sh "$J"
