#!/usr/bin/env bash
# A patch's HI16/LO16 pair to a game function, in a section of the game's that isn't relocatable, is written into the
# instructions by the patches' run, which makes those relocs NONE (N64Recomp-web's src/elf.cpp). They must then point
# at no section: one that kept the game's section index was looked up among the patch ELF's own sections, a read past
# their end that crashed a recomp's patches' run in about half its runs on Windows and passed where the memory past them
# happened to be mapped. So the game's function here is in its 41st section, past the patch ELF's 16, and CI builds
# N64Recomp with libstdc++'s bounds checks (_GLIBCXX_ASSERTIONS), where such a read aborts every run. Checks the run
# passes and the recompiled patch loads the function's address. Run by CI (the patch-hooks job):
#
#   bash tests/reference_reloc_check.sh <N64Recomp executable>
#
# Needs clang with the MIPS target and ld.lld (or $MIPS_CC and $MIPS_LD).
set -euo pipefail
recomp="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
mips_cc="${MIPS_CC:-clang}"
mips_ld="${MIPS_LD:-$(command -v ld.lld || ls /usr/lib/llvm-*/bin/ld.lld 2>/dev/null | tail -1)}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"

cat > patch.c <<'EOF'
void Target(void);
void* TargetAddress(void) { return (void*)Target; }
EOF
"$mips_cc" --target=mips-unknown-none-elf -march=mips3 -mabi=32 -mno-abicalls -fno-pic -G0 -O1 -ffreestanding \
    -c patch.c -o patch.o
"$mips_ld" -Ttext=0x81000000 -e 0 --emit-relocs --unresolved-symbols=ignore-all patch.o -o patch.elf

# The game's symbols (a recomp's syms.toml): 40 sections of one function each, then Target's at 0x80010000.
for i in $(seq 0 39); do
    printf '[[section]]\nname = ".s%d"\nrom = 0x%X\nvram = 0x%X\nsize = 0x10\nfunctions = [ { name = "f%d", vram = 0x%X, size = 0x10 } ]\n\n' \
        $i $((0x1000 + i * 0x10)) $((0x80000400 + i * 0x10)) $i $((0x80000400 + i * 0x10))
done > game.syms.toml
printf '[[section]]\nname = ".target"\nrom = 0x2000\nvram = 0x80010000\nsize = 0x10\nfunctions = [ { name = "Target", vram = 0x80010000, size = 0x10 } ]\n' \
    >> game.syms.toml
cat > patches.toml <<'EOF'
[input]
elf_path = "patch.elf"
output_func_path = "patches"
single_file_output = true
func_reference_syms_file = "game.syms.toml"
EOF
mkdir -p patches
out="$("$recomp" patches.toml 2>&1)" || { echo "FAIL: the patches' run with a reloc to the game's 41st section failed:"; echo "$out"; exit 1; }
grep -q 'S32(0X8001 << 16)' patches/patch.c || { echo "FAIL: the recompiled patch doesn't load Target's address:"; cat patches/patch.c; exit 1; }
echo "the patches' run passes with a HI16/LO16 to the game's 41st section, and loads its function's address"
