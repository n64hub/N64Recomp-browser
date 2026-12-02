#!/usr/bin/env bash
# A recomp whose patch replaces a function its config hooks fails to link, naming the function: N64Recomp-web's two
# runs, the game's config and the patches', each define recomp_hooked_function_replaced_by_a_patch_<name> beside such a
# function (its src/main.cpp, write_hook_check). Recompiles a small MIPS game, with a hook in DataRead, and a patch
# over DataRead, links the two outputs, and checks the link fails naming DataRead, then that it links with the hook in
# another function, and that two payloads with their functions renamed by macros link into one program. Then that the
# patches' run, which needs no ROM, fails by itself naming DataRead where its config names the game's (hook_configs,
# N64Recomp-web's src/config.cpp), and runs with the hook in another function. Run by CI (the patch-hooks job):
#
#   bash tests/patch_hook_check.sh <N64Recomp executable> <N64Recomp's include/>
#
# Needs clang with the MIPS target and ld.lld (or $MIPS_CC and $MIPS_LD), and clang (or $CC) linking ELF: a recomp's
# compiler, the one RECOMP_FUNC makes weak for, so a patch replaces the game's function (gcc's two would clash).
set -euo pipefail
recomp="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
include="$(cd "$2" && pwd)"
mips_cc="${MIPS_CC:-clang}"
mips_ld="${MIPS_LD:-$(command -v ld.lld || ls /usr/lib/llvm-*/bin/ld.lld 2>/dev/null | tail -1)}"
cc="${CC:-clang}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"

cat > game.c <<'EOF'
int counter;
void DataRead(void) { counter += 1; }
void Other(void) { counter += 2; }
void entry(void) { DataRead(); Other(); }
EOF
cat > patch.c <<'EOF'
extern int counter;
__attribute__((section(".recomp_patch"))) void DataRead(void) { counter += 3; }
EOF
mips=(--target=mips-unknown-none-elf -march=mips3 -mabi=32 -mno-abicalls -fno-pic -G0 -O1 -ffreestanding)
"$mips_cc" "${mips[@]}" -c game.c -o game.o
"$mips_ld" -Ttext=0x80000400 -e entry --emit-relocs game.o -o game.elf
"$mips_cc" "${mips[@]}" -c patch.c -o patch.o
counter="$(nm game.elf | awk '$3 == "counter" { print $1 }')"
"$mips_ld" -Ttext=0x81000000 --defsym=counter=0x$counter -e 0 --emit-relocs patch.o -o patch.elf

# The game's symbols, which the patches name (a recomp's syms.toml), dumped from its ELF.
printf '[input]\nelf_path = "game.elf"\noutput_func_path = "game"\n' > dump.toml.in
mkdir -p game patches
"$recomp" dump.toml.in --dump-context > /dev/null
cat > patches.toml <<'EOF'
[input]
elf_path = "patch.elf"
output_func_path = "patches"
single_file_output = true
func_reference_syms_file = "dump.toml"
data_reference_syms_files = [ "data_dump.toml" ]
strict_patch_mode = true
EOF
"$recomp" patches.toml > /dev/null

# What calls the game's code: its other function, so its file is linked as a recomp's section table would.
cat > main.c <<'EOF'
#include "recomp.h"
void hook(uint8_t* rdram, recomp_context* ctx) {}
void Other(uint8_t* rdram, recomp_context* ctx);
int main(void) { Other(0, 0); return 0; }
EOF

link() {   # <hooked function>
    rm -rf game/* && printf '[input]\nelf_path = "game.elf"\noutput_func_path = "game"\n[[patches.hook]]\nfunc = "%s"\ntext = "hook(rdram, ctx);"\n' "$1" > game.toml
    "$recomp" game.toml > /dev/null
    echo 'void hook(uint8_t* rdram, recomp_context* ctx);' > hook.h
    "$cc" -w -c -I"$include" -Igame -include recomp.h -include hook.h game/funcs_0.c -o game.o
    "$cc" -w -c -I"$include" -Ipatches patches/patch.c -o patches.o
    "$cc" -w -c -I"$include" main.c -o main.o
    rm -f libgame.a && ar rc libgame.a game.o
    "$cc" main.o patches.o libgame.a -Wl,--unresolved-symbols=ignore-all -o program 2>&1
}

if out="$(link DataRead)"; then
    echo "FAIL: a patch over DataRead, which the config hooks, linked"; exit 1
fi
grep -q 'recomp_hooked_function_replaced_by_a_patch_DataRead' <<< "$out" || { echo "FAIL: the link failed otherwise:"; echo "$out"; exit 1; }
echo "a hook in DataRead with a patch over it fails the link:"
echo "$out" | head -3
link Other || { echo "FAIL: a hook in Other with a patch over DataRead didn't link"; exit 1; }
echo "a hook in Other with a patch over DataRead links"

# Two payloads in one program, each with its functions renamed by a macro, both hooking Other: one symbol each, so it links.
for p in us eu; do
    printf '#define DataRead %s_DataRead\n#define Other %s_Other\n#define entry %s_entry\n' $p $p $p > ns_$p.h
    "$cc" -w -c -I"$include" -Igame -include recomp.h -include hook.h -include ns_$p.h game/funcs_0.c -o game_$p.o
done
printf '#include "recomp.h"\nvoid hook(uint8_t* rdram, recomp_context* ctx) {}\nvoid us_Other(uint8_t*, recomp_context*);\nvoid eu_Other(uint8_t*, recomp_context*);\nint main(void) { us_Other(0, 0); eu_Other(0, 0); return 0; }\n' > main2.c
"$cc" -w -c -I"$include" main2.c -o main2.o
"$cc" main2.o game_us.o game_eu.o -Wl,--unresolved-symbols=ignore-all -o program2 2>&1 || { echo "FAIL: two renamed payloads hooking Other didn't link"; exit 1; }
echo "two renamed payloads hooking Other link"

# The patches' run with the game's config named (hook_configs): it fails by itself, naming DataRead and the config.
patches_run() {   # <hooked function>
    printf '[input]\nelf_path = "game.elf"\noutput_func_path = "game"\n[[patches.hook]]\nfunc = "%s"\ntext = "hook(rdram, ctx);"\n' "$1" > hooks.toml
    { cat patches.toml; echo 'hook_configs = [ "hooks.toml" ]'; } > patches_hooked.toml   # still in its [input]
    "$recomp" patches_hooked.toml 2>&1
}
if out="$(patches_run DataRead)"; then
    echo "FAIL: the patches' run with a patch over DataRead, which hooks.toml hooks, passed"; exit 1
fi
grep -q 'Function DataRead is a patch, but hooks.toml hooks it' <<< "$out" || { echo "FAIL: the patches' run failed otherwise:"; echo "$out"; exit 1; }
echo "the patches' run naming the game's config fails on a patch over a hooked DataRead:"
grep 'DataRead' <<< "$out"
out="$(patches_run Other)" || { echo "FAIL: the patches' run with a hook in Other failed:"; echo "$out"; exit 1; }
echo "the patches' run naming the game's config passes with the hook in Other"
