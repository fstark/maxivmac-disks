#!/bin/sh
# Make a floppy from an archive of old Mac software (.sit, .cpt, .hqx, .zip...)
#
# Usage:  ./make-disk.sh ARCHIVE VOLUME OUTPUT.dsk
#
# The files keep their resource forks, types, creators, dates and folders.  The size is
# 800K, or 1440K if they don't fit.  The image is raw: no Disk Copy header.
#
# Needs unar, hfsutils and macOS (for macbinary).

set -eu

[ $# = 3 ] || { sed -n '4p' "$0" | cut -c3- >&2; exit 2; }
ARCHIVE=$1 VOLUME=$2 OUT=$3
for tool in unar hformat macbinary; do
	command -v $tool >/dev/null || { echo "ERROR: $tool not found" >&2; exit 1; }
done
[ ! -e "$OUT" ] || { echo "ERROR: $OUT exists" >&2; exit 1; }

WORK="$(mktemp -d "${TMPDIR:-/tmp}/make-disk.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
trap 'exit 1' INT TERM
export HOME="$WORK" # hfsutils keep the current volume there
unar -q -D -o "$WORK/files" "$ARCHIVE"

# An archive with a single folder: its contents go to the top of the disk
TOP="$WORK/files"
if [ "$(ls "$TOP" | wc -l)" -eq 1 ] && [ -d "$TOP/$(ls "$TOP")" ]; then TOP="$TOP/$(ls "$TOP")"; fi

# copy_folder FOLDER: its contents, to the current folder of the disk.  Fails at the first
# file that can't be copied ("set -e" does nothing in here, as it's called from an "if").
copy_folder() {
	for file in "$1"/*; do
		name="$(basename "$file")"
		case "$name" in
			Icon?) continue ;; # the icon of the folder: Icon and a return
		esac
		# macOS shows the / of a Mac name as :
		mac="$(printf %s "$name" | tr : / | iconv -f UTF-8-MAC -t MACROMAN)" || return 1
		if [ -d "$file" ]; then
			hmkdir ":$mac" && hcd ":$mac" || return 1
			copy_folder "$file" || return 1
			hcd :: || return 1
		else
			# Under a short name, as a long one doesn't fit in the header
			cp -p "$file" "$WORK/file" || return 1
			macbinary encode -o "$WORK/file.bin" "$WORK/file" || return 1
			hcopy -m "$WORK/file.bin" ":$mac" || return 1
			rm -f "$WORK/file.bin" "$WORK/file"
		fi
	done
}

for size in 800 1440; do
	rm -f "$WORK/disk"
	dd if=/dev/zero of="$WORK/disk" bs=1024 count=$size 2>/dev/null
	hformat -l "$VOLUME" "$WORK/disk" >/dev/null
	rm -f "$WORK/file.bin" "$WORK/file"
	hmount "$WORK/disk" >/dev/null
	if (copy_folder "$TOP") 2>"$WORK/errors"; then
		humount
		mv "$WORK/disk" "$OUT"
		echo "Done: $OUT, ${size}K"
		exit 0
	fi
	humount
done
cat "$WORK/errors" >&2
echo "ERROR: the files don't fit on a floppy, or can't be copied" >&2
exit 1
