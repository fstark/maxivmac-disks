# Disks for maxivmac

Original Apple System software for [maxivmac](https://github.com/fstark/maxivmac),
the classic Mac emulator: the floppies, and disks ready to boot. All in US English.

| System | Floppies | Ready to boot | Boots to the Finder on |
|--------|----------|---------------|------------------------|
| 1.1 (May 1984) | | `1.1.dsk` | 128K, 512Ke, Plus, SE |
| 2.0 (June 1985) | | `2.0.dsk` | 128K, 512Ke, Plus |
| 3.2 (June 1986) | | `3.2.dsk` | 512Ke, Plus, SE |
| 6.0.8 (1991) | `6.0.8/` | `6.0.8.hfs` | 512Ke, Plus, SE, Classic, Mac II |
| 7.0.1.1 (February 1992) | `7.0.1.1/` | `7.0.1.1.hfs` | Plus, SE, Classic, Mac II |
| 7.1 (August 1992) | `7.1/` | `7.1.hfs` | Plus, SE, Classic, Mac II |
| 7.5.3 Revision 2 (1996) | `7.5.3/` | `7.5.3.hfs` | Mac II; Plus, SE and Classic after two messages at startup |

The `.dsk` files are Disk Copy 4.2 images. The `.hfs` files are 100 MB hard disks,
installed from the floppies for any Macintosh, without printer drivers.

## Use a disk

The Mac writes to its disks, so start from a copy:

    cp 7.1.hfs my-disk.hfs
    maxivmac --model=MacII my-disk.hfs

## Build a disk

`build.sh` makes a disk from the floppies. maxivmac runs Apple's Installer by itself,
from the scripts in `build/`:

    EMU=path/to/maxivmac ./build.sh 7.1 my-disk.hfs

It knows 6.0.8, 7.0.1.1 and 7.1, takes about a minute, and needs `hformat` from
hfsutils. 7.5.3 needs its 16 floppies in at once, and maxivmac has
[6 drives](https://github.com/fstark/maxivmac/issues/44).

To install something else, or to add printers, start from the first floppy of a set
with a blank disk and the other floppies beside it.

## Tools

[`tools/`](tools/README.md) has other companies' software, for testing: hard disk formatting tools
for now, each on its own floppy.

## Where they come from

- **1.1, 2.0 and 3.2:** <https://earlymacintosh.org/disk_images.html>. These Systems
  have no installer: the floppy is the system.
- **7.1:** the install floppies are from the "Disk Images" folder of Apple's CD
  691-0074-A. `Disk Tools.dsk` is from a set stamped "7.1 SEED", because the one on
  the CD doesn't start on a Plus or a Mac II.
- **7.0.1.1:** stamped "SS-7.0.1.1".
- **7.5.3:** `Disk Tools 2.dsk` is for PowerPC Macs and those with IDE disks. The Plus
  can't start from these floppies.

The maxivmac repository has its own copy of `6.0.8.hfs` and `7.1.hfs`: its tests need
that exact 6.0.8, and the application installs both.

The System software belongs to Apple.
