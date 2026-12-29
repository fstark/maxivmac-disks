# Tools

Old Mac software that is useful for testing [maxivmac](https://github.com/fstark/maxivmac), one
floppy for each version. `originals/` has the files exactly as they were downloaded.

## Hard disk formatting

These write their own SCSI driver on the disks they format. Apple's own tool, Apple HD SC
Setup, is on the System floppies: `6.0.8/Utilities 1.dsk`, `7.0.1.1/Disk Tools.dsk`,
`7.1/Disk Tools.dsk` and `7.5.3/Disk Tools 1.dsk`.

| Disk | What it is | Serial number | Original | From |
|------|------------|---------------|----------|------|
| `fwb-hdt-1.0.dsk` | FWB Hard Disk ToolKit 1.0 (1991) | Not needed | `HDT1_0.sit_.hqx` | Macintosh Repository |
| `fwb-hdt-1.3.1-1.dsk`, `-2.dsk` | Hard Disk ToolKit 1.3.1 (1993). HDT Primer, on the first, does the formatting | `10112B1A` | `HDT_1.3.1.sit` | Macintosh Repository |
| `fwb-hdt-1.8.dsk` | Hard Disk ToolKit 1.8 (1995). To be installed, which takes a few minutes | `10112B1A` | `FWB_HD_Toolkit_1.8.sit` | Macintosh Repository |
| `lido-7.56.dsk` | Lido 7.56, with PMount and Lido INIT (Surf City Software, 1996) | Not needed | `lido7.56.sit` | [Macintosh Garden](https://macintoshgarden.org/apps/lido-756) |
| `silverlining-5.31.dsk` | Silverlining 5.31, with Silver Init and Time Drive (La Cie, 1991) | Not needed | `silver_lining.sit` | Macintosh Repository |
| `silverlining-5.7.dsk` | La Cie Storage Utilities, the complete floppy, with Silverlining 5.7 (1996) | Not needed | `LaCie_Storage_Utilities_5.7.img_.zip` | Macintosh Repository |
| `silverlining-5.8.3.dsk` | Silverlining 5.8.3, with Silverlining Lite 2.2.1 (La Cie, 1998) | Not needed | `Silverlining-5-8-3.sit` | Macintosh Repository |

All of them open on Systems 6.0.8, 7.0.1.1, 7.1 and 7.5.3, on a Plus and on a Mac II. From System
7.1 on a Plus, each one formatted a blank disk, which then started a Plus and a Mac II with a 7.1
System Folder. The latest of each brand is enough: the older ones are here because they write older
drivers.

On a Plus, skip the test of the driver settings that Hard Disk ToolKit 1.8 offers after formatting:
it always runs out of stack. It works on a Mac II.

If a program asks for a name and a company, any will do.

Hard Disk ToolKit 1.8 also installs HDT Diagnostic, which tests the SCSI disks when the Mac starts.

## Other SCSI tools

| Disk | What it is | Original | From |
|------|------------|----------|------|
| `scsiprobe-4.3-5.2.dsk` | SCSIProbe 4.3 and 5.2 (Robert Polic), a control panel that lists the SCSI devices and mounts their volumes | `scsi_probe.img_.sit` | Macintosh Garden |

**Use 4.3** on the Macs that maxivmac emulates: tested like the tools above. 5.2 needs SCSI Manager
4.3, which only later Macs have. In System 6, copy it to the System Folder and open the Control
Panel. In System 7, open it from the floppy.

## Network

| Disk | What it is | Original | From |
|------|------------|----------|------|
| `daynaport-7.7.1.dsk` | DaynaPORT Installer 7.7.1 (Dayna, 1997), 1.44 MB. Has the driver 1.2.5 of the DaynaPORT SCSI/Link, an Ethernet adapter for the SCSI port | `DaynaPORT_Installer.img_.sit` | [archive.org](https://archive.org/details/dayna-port-installer.img) |
| `network.dsk` | MacTCP 2.0.6 (Apple, 1994), MacTCP Ping 2.0.2, and InterSLIP 1.0.2d2, for a serial port | `mactcp206.sit_.bin`, for MacTCP only | Not noted |

**DaynaPORT:** the installer opens on Systems 6.0.8 and 7.1, on a Plus and on a Mac II. maxivmac emulates
the adapter, with `--scsi4=daynaport`.

**MacTCP** goes in the Control Panels folder of System 7, or the System Folder of System 6. Its settings for
each adapter are in maxivmac's
[ETHERNET.md](https://github.com/fstark/maxivmac/blob/master/docs/features/ETHERNET.md). MacTCP Ping needs an
adapter to be chosen first: without one, it says "Cannot open MacTCP driver".

Tested with maxivmac's own Ethernet: MacTCP Ping reaches the host from System 6.0.8 on a Plus, and 7.1 on a
Mac II. InterSLIP isn't tested from this disk.

Netscape is on `apps.hfs`. Its installer, `originals/Netscape_2.01_Installer.bin`, is a MacBinary file: it
also has the version for PowerPC.

## Memory

| Disk | What it is | Original | From |
|------|------------|----------|------|
| `mode32-7.5.dsk` | MODE32 7.5 (Connectix), an extension that lets a Mac II, IIx, IIcx or SE/30 use more than 8 MB in System 7 | `Mode32_v7.5.img_.sit` | Not noted |

The installer works on Systems 7.1 and 7.5.3, on a Mac II with the FDHD ROM. After it, turn on 32-Bit
Addressing in the Memory control panel, and restart. It doesn't work with System 6.

## The images

`silverlining-5.7.dsk`, `fwb-hdt-1.8.dsk` and `scsiprobe-4.3-5.2.dsk` are the original Disk Copy 4.2
images. The others are raw images, 800K or 1.44 MB.

`network.dsk` was made from files that were already installed on a disk, but MacTCP, which is from its archive.

Those of Hard Disk ToolKit 1.3.1, DaynaPORT and MODE32 were compressed by Disk Copy 6, which macOS can't read any more.
Unpack the archive with `unar`, then:

    ./ndif2raw.py "HDT1.3.1/HDT™DiskOne.img" fwb-hdt-1.3.1-1.dsk

The rest were made from the archives:

    ./make-disk.sh originals/lido7.56.sit "Lido 7.56" lido.dsk

Then the Finder of System 6.0.8 opened each of these once, to add its Desktop file. The only
things left out are the custom icons of folders.
