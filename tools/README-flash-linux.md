# Writing a DigiSpot SD card on Linux

`digispot-flash-linux.sh` writes a DigiSpot image to an SD card and can put
your Wi-Fi network, node name and callsign on the card, so the node joins your
Wi-Fi on its first boot instead of opening its setup access point.

A DigiSpot image (`digispot-<family>.tar.zst`, about 60 MB) is not a copy of a
whole card. It holds the boot files, the DigiSpot system, the plugins and the
stock settings. The writer partitions the card and lays these out on it:

| Section | What is written |
|---------|-----------------|
| Boot | the 256 MB FAT boot partition (`boot.vfat`) |
| System slots A and B | the same DigiSpot system (`rootfs.squashfs`) into both 800 MB slots |
| Plugins | a 1600 MB ext2 filesystem made from the image's `plugins/` files |
| Config | an ext2 filesystem with the stock settings from `config/` |
| Partition table | written last, once everything else is on the card |

Only about 800 MB is actually written. The writer prints each section as it
goes.

You need: the image for your Pi (see the release notes for which family fits
your Pi), a card reader of 4 GB or more (8 GB recommended), root (`sudo`) and
about 1.1 GB free in `/var/tmp`. Only standard tools are used: bash, zstd,
tar, python3, dd, lsblk, blockdev, sfdisk, mke2fs (e2fsprogs), losetup, mount,
and sha256sum/e2fsck for `--verify`.

## 1. Find the card

Plug the card in, then:

```bash
lsblk -d -o NAME,MODEL,SIZE,TRAN,RM
```

The card is usually `sdb`/`sdc` (USB reader, `RM` = 1) or `mmcblk0` (built-in
reader). Use the **whole card** (`/dev/sdb`), never a partition (`/dev/sdb1`).
**Everything on that card is erased.**

## 2. Write it

Plain card (set up through the "DigiSpot" Wi-Fi access point on first boot):

```bash
sudo ./digispot-flash-linux.sh /dev/sdb digispot-aarch64.tar.zst
```

Ready to join your Wi-Fi (the password is asked for, so it is not left in your
shell history):

```bash
sudo ./digispot-flash-linux.sh --wifi-ssid "Home Net" --wifi-country GB \
     --hostname shack --callsign M0ABC --dmr-id 2345678 \
     --verify /dev/sdb digispot-pi4.tar.zst
```

From a config you saved earlier (Backup & restore → Export config, or a `config.ini`):

```bash
sudo ./digispot-flash-linux.sh --config digispot-config-M0ABC.json /dev/sdb digispot-armv6.tar.zst
```

| Option | Meaning |
|--------|---------|
| `--wifi-ssid S` | Wi-Fi network to join |
| `--wifi-psk P` | its password (8–63 characters); asked for if left out; empty answer = open network |
| `--wifi-country CC` | 2-letter Wi-Fi country (default `GB` when a network is given) |
| `--hostname H` | node name; the web UI is then `http://H.local/` |
| `--callsign C` | your amateur callsign |
| `--dmr-id N` | your 7-digit RadioID.net DMR ID |
| `--config FILE` | a saved export `.json` or a full `config.ini`; the options above are applied on top |
| `--no-hosts` | do not download the reflector host lists onto the card (by default they are fetched from DigiSpot-Release and added as `digispot-hosts.tar`; without internet the writer carries on without them) |
| `--verify` | read the card back: boot and both system slots compared with the image (SHA-256), plugins and config checked with e2fsck |
| `--yes` | skip the "Type YES" question |
| `--force` | allow a disk that does not report itself as removable (never a system disk) |

The tool refuses partitions, disks that hold your running system, mounted
system paths and (without `--force`) non-removable disks. It shows the card's
model and size and asks you to type `YES` before writing.

## 3. First boot

Put the card in the Pi and power it on. DigiSpot reads the settings from the
card's boot partition, stores them and then **deletes** them from the boot
partition (they contain your Wi-Fi password). Open `http://<hostname>.local/`
(default `http://digispot.local/`) and set the admin password on the first
visit — it is deliberately not set from the flasher.

If the node cannot join your Wi-Fi it opens the "DigiSpot" access point as
usual, so you can fix the settings from a phone.

## Settings by hand

Raspberry Pi Imager and balenaEtcher cannot write a DigiSpot image. If you
wrote the card without settings, you can still add them before the first
boot: open the card's small FAT boot partition and create
`digispot-setup.ini`:

```ini
[Network]
sta_ssid=Home Net
sta_psk=my wifi password
sta_country=GB
hostname=shack

[DMR]
callsign=M0ABC
dmr_id=2345678
```

You can also copy a saved export there as `digispot-export.json`, or a full
`config.ini` as `digispot-config.ini`. A file DigiSpot cannot use is renamed
to `….invalid` on the card and your settings are left unchanged; the log says
why.
