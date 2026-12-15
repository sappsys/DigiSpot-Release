# DigiSpot – third-party licences and source code

DigiSpot images contain third-party software. Most of it is free software
under the GNU GPL, the GNU LGPL or other open-source licences. This folder,
together with the **[gpl-sources release](https://github.com/sappsys/DigiSpot-Release/releases/tag/gpl-sources)**,
provides what those licences require:

- `manifest.csv` – every third-party package in the images, with its version,
  licence, the Pi families it is in, and its source archive (with SHA-256).
- `licenses/` – the licence texts of every package.
- `configs/<family>/` – the Buildroot configuration, the Linux kernel
  `.config` and the BusyBox `.config` used to build each family's image.
- Source code: each `<package>-<version>.tar` asset of the
  [gpl-sources release](https://github.com/sappsys/DigiSpot-Release/releases/tag/gpl-sources) holds the
  original upstream source archive plus every patch applied when building
  DigiSpot (including DigiSpot's own patches to GPL programs such as
  MMDVMHost and Dire Wolf).

These files cover every DigiSpot release that points here; archives are
added when a package changes and are never removed, so the source for
older releases stays available.

**Rebuilding / installing modified versions:** DigiSpot runs from a normal
SD card. You can replace any of these components on your own card, either by
writing the card yourself or over SSH (root login, password = the web
password). DigiSpot does not use Raspberry Pi secure boot.

DigiSpot's own programs (`digispotd` and the `digispot-plugin-*` plugins) are
not covered by these licences; see `NOTICE.md` in the repository root.

| Package | Version | Licence | Source |
|---|---|---|---|
| alsa-lib | 1.2.15.3 | LGPL-2.1+ (library), GPL-2.0+ (aserver) | [alsa-lib-1.2.15.3.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/alsa-lib-1.2.15.3.tar) |
| arduiPi_oled | 4119148b051a6975816de2319eb6d11f6769499d | BSD-2-Clause (Adafruit), GPL-2.0 (bcm2835) | [arduiPi_oled-4119148b051a6975816de2319eb6d11f6769499d.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/arduiPi_oled-4119148b051a6975816de2319eb6d11f6769499d.tar) |
| argp-standalone | 1.4.1 | LGPL-2.1+ | [argp-standalone-1.4.1.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/argp-standalone-1.4.1.tar) |
| avrdude | 8.1 | GPL-2.0+ | [avrdude-8.1.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/avrdude-8.1.tar) |
| brcmfmac_sdio-firmware-rpi | 6596d332eaadd63e2413e3937715a084f61c39e2 | PROPRIETARY | [brcmfmac_sdio-firmware-rpi-6596d332eaadd63e2413e3937715a084f61c39e2.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/brcmfmac_sdio-firmware-rpi-6596d332eaadd63e2413e3937715a084f61c39e2.tar) |
| busybox | 1.37.0 | GPL-2.0, bzip2-1.0.4 | [busybox-1.37.0.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/busybox-1.37.0.tar) |
| dfu-util | 0.11 | GPL-2.0+, LGPL-3.0 | [dfu-util-0.11.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/dfu-util-0.11.tar) |
| direwolf | 1.8.1 | GPL-2.0+ | [direwolf-1.8.1.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/direwolf-1.8.1.tar) |
| dnsmasq | 2.92rel2 | GPL-2.0 or GPL-3.0 | [dnsmasq-2.92rel2.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/dnsmasq-2.92rel2.tar) |
| dropbear | 2026.91 | MIT, BSD-2-Clause, Public domain, Unlicense, WTFPL | [dropbear-2026.91.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/dropbear-2026.91.tar) |
| dstarrepeater | 6f2550b92d48a2e2fd2a1ab6408d7aca733457c2 | GPL-2.0+ | [dstarrepeater-6f2550b92d48a2e2fd2a1ab6408d7aca733457c2.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/dstarrepeater-6f2550b92d48a2e2fd2a1ab6408d7aca733457c2.tar) |
| elfutils | 0.194 | GPL-2.0+ or LGPL-3.0+ (library) | [elfutils-0.194.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/elfutils-0.194.tar) |
| gcc-final | 14.3.0 | GPL-3.0-with-GCC-exception | [gcc-final-14.3.0.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/gcc-final-14.3.0.tar) |
| hostapd | 2.11 | BSD-3-Clause | [hostapd-2.11.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/hostapd-2.11.tar) |
| i2c-tools | 4.4 | GPL-2.0+, GPL-2.0 (py-smbus), LGPL-2.1+ (libi2c) | [i2c-tools-4.4.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/i2c-tools-4.4.tar) |
| iw | 6.17 | ISC | [iw-6.17.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/iw-6.17.tar) |
| json-for-modern-cpp | 3.12.0 | MIT | [json-for-modern-cpp-3.12.0.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/json-for-modern-cpp-3.12.0.tar) |
| kmod | 33 | LGPL-2.1+ (library), GPL-2.0+ (tools) | [kmod-33.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/kmod-33.tar) |
| libcodec2 | 1.2.0 | LGPL-2.1 | [libcodec2-1.2.0.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/libcodec2-1.2.0.tar) |
| libnl | 3.11.0 | LGPL-2.1+ | [libnl-3.11.0.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/libnl-3.11.0.tar) |
| librtlsdr | ed0317e6a58c098874ac58b769cf2e609c18d9a5 | GPL-2.0+ | [librtlsdr-ed0317e6a58c098874ac58b769cf2e609c18d9a5.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/librtlsdr-ed0317e6a58c098874ac58b769cf2e609c18d9a5.tar) |
| libusb | 1.0.30 | LGPL-2.1+ | [libusb-1.0.30.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/libusb-1.0.30.tar) |
| libusb-compat | 0.1.8 | LGPL-2.1+ | [libusb-compat-0.1.8.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/libusb-compat-0.1.8.tar) |
| libzlib | 1.3.2 | Zlib | [libzlib-1.3.2.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/libzlib-1.3.2.tar) |
| linux | custom | GPL-2.0 | [linux-custom-136c5ca2bfca.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/linux-custom-136c5ca2bfca.tar) |
| linux | custom | GPL-2.0 | [linux-custom-84ba30f9a01d.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/linux-custom-84ba30f9a01d.tar) |
| linux-headers | custom | GPL-2.0 | [linux-headers-custom-0b012fa16ad8.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/linux-headers-custom-0b012fa16ad8.tar) |
| linux-headers | custom | GPL-2.0 | [linux-headers-custom-a3d477990be2.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/linux-headers-custom-a3d477990be2.tar) |
| mmdvmhost | 0ecf2dec39bcedf9b30d512f7646c4bd54113512 | GPL-2.0+ | [mmdvmhost-0ecf2dec39bcedf9b30d512f7646c4bd54113512.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/mmdvmhost-0ecf2dec39bcedf9b30d512f7646c4bd54113512.tar) |
| mosquitto | 2.0.22 | EPL-2.0 or EDLv1.0 | [mosquitto-2.0.22.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/mosquitto-2.0.22.tar) |
| musl | 1.2.6 | MIT | [musl-1.2.6.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/musl-1.2.6.tar) |
| musl-fts | 1.2.7 | BSD-3-Clause | [musl-fts-1.2.7.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/musl-fts-1.2.7.tar) |
| ncurses | 6.6-20251231 | MIT with advertising clause | [ncurses-6.6-20251231.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/ncurses-6.6-20251231.tar) |
| rpi-firmware | 063bcab6c8a90efb0d19f69d88cbbc7ec79cab68 | BSD-3-Clause | [rpi-firmware-063bcab6c8a90efb0d19f69d88cbbc7ec79cab68.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/rpi-firmware-063bcab6c8a90efb0d19f69d88cbbc7ec79cab68.tar) |
| rtl-fm-lowrate | ed0317e6a58c098874ac58b769cf2e609c18d9a5 | GPL-2.0+ | [rtl-fm-lowrate-ed0317e6a58c098874ac58b769cf2e609c18d9a5.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/rtl-fm-lowrate-ed0317e6a58c098874ac58b769cf2e609c18d9a5.tar) |
| stm32flash | 0.7 | GPL-2.0+ | [stm32flash-0.7.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/stm32flash-0.7.tar) |
| tzdata | 2026b | Public domain | [tzdata-2026b.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/tzdata-2026b.tar) |
| wireless-regdb | 2026.05.30 | ISC | [wireless-regdb-2026.05.30.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/wireless-regdb-2026.05.30.tar) |
| wpa_supplicant | 2.11 | BSD-3-Clause | [wpa_supplicant-2.11.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/wpa_supplicant-2.11.tar) |
| xz | 5.8.3 | Public Domain, BSD-0-Clause, GPL-2.0+, GPL-3.0+, LGPL-2.1+ | [xz-5.8.3.tar](https://github.com/sappsys/DigiSpot-Release/releases/download/gpl-sources/xz-5.8.3.tar) |
