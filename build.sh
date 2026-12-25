#!/bin/sh
# Build a ready-to-boot disk from the original floppies: maxivmac runs Apple's
# Installer by itself, from a script in build/.
#
# Usage:  EMU=path/to/maxivmac ./build.sh [VERSION] [OUTPUT.hfs]
#         VERSION: 6.0.8, 7.0.1.1 or 7.1 (default)
#         OUTPUT:  default new-VERSION.hfs; must not exist yet
#
# Needs hformat, from hfsutils.  Takes about a minute.

set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
EMU="${EMU:-$DIR/../maxivmac/bld/macos/maxivmac}"
VERSION="${1:-7.1}"
OUT="${2:-new-$VERSION.hfs}"

# The Installer's floppy, then the others: the blank disk goes in between
case "$VERSION" in
	6.0.8) MODEL=MacPlus; set -- "System Tools" "Utilities 1" "Utilities 2" "Printing Tools" ;;
	7.0.1.1) MODEL=MacII; set -- "Install 1" "Install 2" Tidbits Printing Fonts ;;
	7.1) MODEL=MacII; set -- "Install" "Install 2" Tidbits Printing Fonts ;;
	*) echo "ERROR: no build script for $VERSION" >&2; exit 1 ;;
esac

[ -x "$EMU" ] || { echo "ERROR: no maxivmac at $EMU (set EMU)" >&2; exit 1; }
command -v hformat >/dev/null || { echo "ERROR: hformat not found (install hfsutils)" >&2; exit 1; }
[ ! -e "$OUT" ] || { echo "ERROR: $OUT exists" >&2; exit 1; }
EMU="$(cd "$(dirname "$EMU")" && pwd)/$(basename "$EMU")"

WORK="$(mktemp -d "${TMPDIR:-/tmp}/maxivmac-disks.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
trap 'exit 1' INT TERM

# A blank 100 MB disk, formatted
dd if=/dev/zero of="$WORK/disk.hfs" bs=1 count=0 seek=104857600 2>/dev/null
HOME="$WORK" hformat -l Macintosh "$WORK/disk.hfs" >/dev/null

# Locked copies of the floppies
n=0
for floppy in "$@"; do
	n=$((n + 1))
	cp "$DIR/$VERSION/$floppy.dsk" "$WORK/$n.dsk"
	chmod 444 "$WORK/$n.dsk"
done

echo "Installing System $VERSION..."
cd "$WORK"
set -- 1.dsk disk.hfs
i=2
while [ $i -le $n ]; do set -- "$@" $i.dsk; i=$((i + 1)); done
if ! "$EMU" --headless --silent --model=$MODEL --time-limit=300 \
	--dbg-script="$DIR/build/$VERSION.dbg" "$@" </dev/null >log 2>&1; then
	tail -20 log >&2
	echo "ERROR: the installation failed" >&2
	exit 1
fi
cd "$OLDPWD"
mv "$WORK/disk.hfs" "$OUT"
echo "Done: $OUT"
