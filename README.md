# DigiSpot

**DigiSpot** is a multi-mode digital-voice hotspot and gateway for the
Raspberry Pi. It turns a Pi and an MMDVM-type modem board into a complete
hotspot, configured from a web page on your phone or PC. No Linux knowledge
is needed.

**[Quick download](#quick-download)** · [Supported hardware](HARDWARE.md)
· [Changelog](CHANGELOG.md) · [Licence](NOTICE.md) · [Credits](CREDITS.md)

## Quick download

These links always fetch the newest release. You need **one writer** for
your PC and **one image** for your Raspberry Pi.

**1. The SD card writer**

| Your PC | Download |
|---|---|
| Windows (most PCs) | [digispot-flasher-windows.exe](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flasher-windows.exe) |
| Windows on ARM (e.g. Snapdragon laptops) | [digispot-flasher-windows-arm64.exe](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flasher-windows-arm64.exe) |
| Linux | [digispot-flash-linux.sh](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-flash-linux.sh) |

**2. The DigiSpot image for your Pi** (about 60 MB; do not unpack it)

| Raspberry Pi | Download |
|---|---|
| Pi 1, Zero, Zero W | [digispot-armv6.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-armv6.tar.zst) |
| Pi 2 | [digispot-armv7.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-armv7.tar.zst) |
| Pi 3, Zero 2 W | [digispot-aarch64.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-aarch64.tar.zst) |
| Pi 4, Pi 400, Compute Module 4 | [digispot-pi4.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-pi4.tar.zst) |
| Pi 5 | [digispot-pi5.tar.zst](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/digispot-pi5.tar.zst) |

[SHA256SUMS](https://github.com/sappsys/DigiSpot-Release/releases/latest/download/SHA256SUMS) lets you check the downloads. Not
sure which Pi you have, or which modem boards work? See
[HARDWARE.md](HARDWARE.md). Then follow [Install](#install) below.
Older versions are on the
[releases page](https://github.com/sappsys/DigiSpot-Release/releases).

## What it does

- **Modes:** DMR, D-STAR, YSF (System Fusion), P25, NXDN and M17, plus
  EchoLink.
- **Networks:** BrandMeister, FreeDMR, TGIF, DMR+, XLX, YSF/FCS reflectors
  and Wires-X rooms, D-STAR reflectors and ircDDB, P25 / NXDN / M17
  reflectors.
- **SpotToSpot:** link two DigiSpots directly, like a private network.
- **Cross-mode:** talk between modes. DMR, D-STAR, YSF, P25 and NXDN
  transcoding needs a USB AMBE stick (ThumbDV, DVstick 30 or similar);
  M17 (Codec 2) needs no extra hardware.
- **EchoLink:** with a DMR, D-STAR, YSF, P25 or NXDN radio, EchoLink also
  needs the USB AMBE stick; with an M17 radio it does not.
- **APRS:** a hotspot beacon on APRS-IS, forwarding of your radio's GPS
  position (DMR, D-STAR, YSF, M17, NXDN), and an optional receive-only
  RTL-SDR iGate on 144.800 MHz.
- **Web interface:** a dashboard with last heard, links and status. It also
  has themes and eight languages.
- **Safe updates:** two system slots. A new version is trial-booted and
  falls back to the old one by itself if it does not come up.
- **Wi-Fi setup:** with no network, DigiSpot starts its own Wi-Fi access
  point so you can set it up from your phone.

## Hardware

DigiSpot runs on every Raspberry Pi from the Pi 1 to the Pi 5, including
the Pi Zero, Zero W, Zero 2 W, Pi 400 and Compute Modules.

**Modem boards:** MMDVM_HS_Hat and its dual-band variants, ZUMspot,
Nano hotSPOT, MMDVM repeater hats, DV-Mega, DVAP, DV-RPTR, OpenGD77 and
others. There are 46 board profiles in all, and DigiSpot detects the board
at boot.

[HARDWARE.md](HARDWARE.md) lists every supported Pi, modem board and
extra (AMBE stick, RTL-SDR, GPS, displays), and the hardware that may be
supported soon.

## Install

You need a Raspberry Pi, a modem board, a micro-SD card of **4 GB or
larger**, and a PC to write the card.

### 1. Download

Use the [Quick download](#quick-download) links above, or open the
[latest release](https://github.com/sappsys/DigiSpot-Release/releases/latest)
and download the DigiSpot image for your Pi:

| Raspberry Pi | DigiSpot image |
|---|---|
| Pi 1, Zero, Zero W | `digispot-armv6.tar.zst` |
| Pi 2 | `digispot-armv7.tar.zst` |
| Pi 3, Zero 2 W | `digispot-aarch64.tar.zst` |
| Pi 4, Pi 400, Compute Module 4 | `digispot-pi4.tar.zst` |
| Pi 5 | `digispot-pi5.tar.zst` |

`SHA256SUMS` in the release lets you check the download.

The download is small (about 60 MB); the DigiSpot writers below set up
the whole card from it.

### 2. Write the SD card

- **Windows:** run [digispot-flasher-windows.exe](tools/digispot-flasher-windows.exe)
  from [tools/](tools/) or the release
  ([digispot-flasher-windows-arm64.exe](tools/digispot-flasher-windows-arm64.exe) on Windows on ARM). Pick
  the image and the SD card. You can also enter your Wi-Fi name, password
  and callsign, so the hotspot joins your network on first boot.
  See [tools/README-flash-windows.md](tools/README-flash-windows.md).
- **Linux:** run `sudo ./digispot-flash-linux.sh` from the release (or
  [tools/](tools/)). It writes the card and can add your Wi-Fi and
  callsign too. See [tools/README-flash-linux.md](tools/README-flash-linux.md).

Raspberry Pi Imager and balenaEtcher cannot write a DigiSpot image: use
one of the DigiSpot writers.

### 3. First boot

1. Fit the modem board, put the card in the Pi and power it on.
2. If you gave Wi-Fi details when writing the card, or the Pi has a
   network cable, DigiSpot joins your network. Open `http://digispot.local`
   (or the Pi's address from your router).
3. A Pi with no Wi-Fi (Pi 1, Pi 2 and the Pi Zero without W, unless
   a USB Wi-Fi adapter is fitted) needs a network cable: it never
   starts an access point.
4. With no network after about 30 seconds, DigiSpot starts its own Wi-Fi
   access point **`DigiSpot`** (password `digispot`). Join it from a
   phone or PC and open **http://192.168.4.1** (many phones open it by
   themselves). Pick your Wi-Fi network, enter its password and tap
   **Save & connect**; DigiSpot then joins your network.
5. Set your **callsign** and **DMR ID**, choose a web password, enable the
   modes you want, and pick your networks. The modem board is detected
   by itself.

Already have a DigiSpot configuration? Once the new card has booted, open
**Backup & restore → Import config** and upload your saved export to
restore it.

## Updating

**Updates & plugins** on the hotspot installs new versions: turn on online
updates, or upload the update files from a release. A new version is
tried first and the hotspot goes back to the old one by itself if it does
not start. Your settings are kept.

Updates are signed: the hotspot only accepts files from DigiSpot.

## Some features need a USB AMBE stick

DigiSpot uses a USB AMBE stick (ThumbDV, DVstick 30 or similar) to turn
DMR, D-STAR, YSF, P25 and NXDN voice into sound and back. You need one to:

- talk between DMR, D-STAR, YSF, P25 and NXDN (cross-mode);
- use EchoLink with a DMR, D-STAR, YSF, P25 or NXDN radio;
- listen to DMR, D-STAR, YSF, P25 and NXDN in the web interface.

DigiSpot has no software replacement for the stick. For P25 it must be a
USB-3000 P25 model; a standard stick does DMR, D-STAR, YSF and NXDN but not
P25. DigiSpot uses the stick only while it is plugged in.

M17 uses Codec 2, which DigiSpot does in software: M17 needs no stick for
any of these.

## APRS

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
