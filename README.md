# DigiSpot

**DigiSpot** is a multi-mode digital-voice hotspot and gateway for the
Raspberry Pi. It turns a Pi and an MMDVM-type modem board into a complete
hotspot, configured from a web page on your phone or PC. No Linux knowledge
is needed.

[Website](https://www.digispot.uk/) · [Supported hardware](HARDWARE.md) · [Changelog](CHANGELOG.md) ·
[Licence](NOTICE.md) · [Credits](CREDITS.md)

## What it does

- **Modes:** DMR, D-STAR, YSF (System Fusion), P25, NXDN and M17, plus
  EchoLink.
- **Networks:** BrandMeister, FreeDMR, TGIF, DMR+, XLX, YSF/FCS reflectors
  and Wires-X rooms, D-STAR reflectors and ircDDB, P25 / NXDN / M17
  reflectors.
- **SpotToSpot:** link two DigiSpots directly, like a private network.
- **Cross-mode:** talk between modes.
- **APRS:** a hotspot beacon, your radio's GPS position forwarded, and an
  optional receive-only iGate.
- **Web interface:** a dashboard with last heard, links and status, with
  themes and eight languages.
- **Safe updates:** a new version is tried first, and the hotspot goes back
  to the old one by itself if it does not start.
- **Easy Wi-Fi setup:** with no network, DigiSpot starts its own Wi-Fi
  access point so you can set it up from your phone.

Cross-mode, and EchoLink with a DMR, D-STAR, YSF, P25 or NXDN radio, need a
USB AMBE stick. [HARDWARE.md](HARDWARE.md) lists the supported Raspberry Pis,
modem boards and extras.

## Download

These links always fetch the latest release. Download the DigiSpot image
for your Pi (about 60 MB; do not unpack it):

| Raspberry Pi | Download |
|---|---|
| Pi 1, Zero, Zero W | [digispot-armv6.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-armv6.tar.zst) |
| Pi 2 | [digispot-armv7.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-armv7.tar.zst) |
| Pi 3, Zero 2 W | [digispot-aarch64.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-aarch64.tar.zst) |
| Pi 4, Pi 400, Compute Module 4 | [digispot-pi4.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-pi4.tar.zst) |
| Pi 5, Pi 500, Compute Module 5 | [digispot-pi5.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-pi5.tar.zst) |

Then write it to a micro-SD card (4 GB or larger) with a DigiSpot writer:

- **Windows:** [digispot-flasher-windows.exe](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flasher-windows.exe)
  ([ARM version](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flasher-windows-arm64.exe)) ·
  [how to use it](tools/README-flash-windows.md)
- **Linux:** [digispot-flash-linux.sh](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flash-linux.sh) ·
  [how to use it](tools/README-flash-linux.md)

Raspberry Pi Imager and balenaEtcher cannot write a DigiSpot image.
[SHA256SUMS](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/SHA256SUMS)
lets you check the downloads; older versions are on the
[releases page](https://github.com/sappsys/DigiSpot-Release/releases).

## First boot

Fit the modem board, put the card in the Pi and power it on. If you gave
your Wi-Fi details when writing the card, or the Pi has a network cable,
open `http://digispot.local`. Otherwise, after about 30 seconds join the
Wi-Fi access point **`DigiSpot`** (password `digispot`) and open
**http://192.168.4.1** to pick your network. Then set your callsign, DMR ID
and web password, and enable the modes and networks you want.

Already have a DigiSpot configuration? Once the new card has booted, open
**Backup & restore → Import config** and upload your saved export to
restore it.

Updates are installed from **Updates & plugins** on the hotspot, and your
settings are kept.

DigiSpot's APRS packets use a temporary device identifier until DigiSpot's
own is registered; an update will switch to it.

## Licence and credits

DigiSpot is free to download and use. It is closed-source freeware; see
[NOTICE.md](NOTICE.md). The images also contain open-source software
(Linux, BusyBox, MMDVMHost, Dire Wolf and others) under their own
licences. Their licence texts and complete source code are in
[GPL_Info](GPL_Info/) and the
[gpl-sources](https://github.com/sappsys/DigiSpot-Release/releases/tag/gpl-sources)
release. Thanks to everyone listed in [CREDITS.md](CREDITS.md).

## Questions and problems

Please open an [issue](https://github.com/sappsys/DigiSpot-Release/issues)
in this repository. Say which Raspberry Pi and modem board you have, and
which DigiSpot version (Info, time & power page).

73, Andy M8NLR
