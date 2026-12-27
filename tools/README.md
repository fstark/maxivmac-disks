# Tools

Old Mac software that is useful for testing [maxivmac](https://github.com/fstark/maxivmac), one
floppy each. `originals/` has the files exactly as they were downloaded.

## Hard disk formatting

These write their own SCSI driver on the disks they format. Apple's own tool, Apple HD SC
Setup, is on the System floppies: `6.0.8/Utilities 1.dsk`, `7.0.1.1/Disk Tools.dsk`,
`7.1/Disk Tools.dsk` and `7.5.3/Disk Tools 1.dsk`.

| Disk | What it is | Original | From |
|------|------------|----------|------|
| `fwb-hdt-1.0.dsk` | FWB Hard Disk ToolKit 1.0 (1991). No serial number needed | `HDT1_0.sit_.hqx` | Macintosh Repository |
| `fwb-hdt-1.3.1-1.dsk`, `-2.dsk` | Hard Disk ToolKit 1.3.1 (1993). HDT Primer, on the first, does the formatting | `HDT_1.3.1.sit` | Macintosh Repository |
| `fwb-hdt-1.8.dsk` | Hard Disk ToolKit 1.8 (1995). To be installed, which takes a few minutes | `FWB_HD_Toolkit_1.8.sit` | Macintosh Repository |
| `lido-7.56.dsk` | Lido 7.56, with PMount and Lido INIT (Surf City Software, 1996) | `lido7.56.sit` | [Macintosh Garden](https://macintoshgarden.org/apps/lido-756) |
| `silverlining-5.31.dsk` | Silverlining 5.31, with Silver Init and Time Drive (La Cie, 1991) | `silver_lining.sit` | Macintosh Repository |
| `silverlining-5.6.3.dsk` | Silverlining 5.6.3, the application only (La Cie, 1995) | `Silverlining-5-6-3.sit` | Macintosh Repository |
| `silverlining-5.7.dsk` | La Cie Storage Utilities, the complete floppy, with Silverlining 5.7 (1996) | `LaCie_Storage_Utilities_5.7.img_.zip` | Macintosh Repository |
| `silverlining-5.8.3.dsk` | Silverlining 5.8.3, with Silverlining Lite 2.2.1 (La Cie, 1998) | `Silverlining-5-8-3.sit` | Macintosh Repository |

All of them start on maxivmac with a SCSI disk attached: Lido, Silverlining 5.31 and Hard Disk
ToolKit 1.3.1 on a Plus with System 6.0.8, the others on a Mac II with 6.0.8 or 7.1. Formatting is
not tested yet.

Hard Disk ToolKit 1.8 also installs HDT Diagnostic, which tests the SCSI disks when the Mac starts.

**Name and company:** when a program asks for them, type `fred` and `maxivmac`. Silverlining 5.7
accepts anything. Hard Disk ToolKit also wants a serial number: see
[originals/serials.md](originals/serials.md).

## The images

`silverlining-5.7.dsk` and `fwb-hdt-1.8.dsk` are the original Disk Copy 4.2 images. The others are
raw images, 800K or 1.44 MB.

Those of Hard Disk ToolKit 1.3.1 were compressed by Disk Copy 6, which macOS can't read any more.
Unpack the archive with `unar`, then:

    ./ndif2raw.py "HDT1.3.1/HDT™DiskOne.img" fwb-hdt-1.3.1-1.dsk

The rest were made from the archives:

    ./make-disk.sh originals/lido7.56.sit "Lido 7.56" lido.dsk

Then the Finder of System 6.0.8 opened each of these once, to add its Desktop file. The only
things left out are the custom icons of folders.
