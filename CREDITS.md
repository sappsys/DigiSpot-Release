# Credits

DigiSpot is written and maintained by **Andy, M8NLR**.

DigiSpot builds on the work of many people in the open-source and amateur
radio communities. Our thanks to:

| Project | Author(s) | Used for | Licence |
|---|---|---|---|
| [Linux](https://kernel.org) and the [Raspberry Pi kernel and firmware](https://github.com/raspberrypi) | Linus Torvalds, the kernel developers, Raspberry Pi Ltd | operating system, boot firmware | GPL-2.0, Broadcom firmware licence |
| [Buildroot](https://buildroot.org) | the Buildroot developers | building the system images | GPL-2.0 |
| [BusyBox](https://busybox.net), musl libc and the other system packages | their developers | system tools and libraries | GPL / LGPL and others (see [GPL_Info](GPL_Info/)) |
| [MMDVMHost](https://github.com/g4klx/MMDVMHost) | Jonathan Naylor, G4KLX, and contributors | modem host for the MMDVM-family boards | GPL-2.0+ |
| [MMDVM](https://github.com/g4klx/MMDVM) / [MMDVM_HS](https://github.com/juribeparada/MMDVM_HS) firmware | G4KLX; Andy Uribe, CA6JAU; and contributors | the firmware on the modem boards (not part of DigiSpot) | GPL-2.0+ |
| [DStarRepeater](https://github.com/g4klx/DStarRepeater) | Jonathan Naylor, G4KLX | DVAP, DV-RPTR and GMSK modem support | GPL-2.0+ |
| [Dire Wolf](https://github.com/wb2osz/direwolf) | John Langner, WB2OSZ | APRS decoder for the RTL-SDR iGate | GPL-2.0+ |
| [Codec 2](https://github.com/drowe67/codec2) | David Rowe, VK5DGR | M17 voice codec | LGPL-2.1 |
| [rtl-sdr](https://osmocom.org/projects/rtl-sdr) | Osmocom | RTL-SDR receiver support (rtl_fm, with a DigiSpot patch for a lower sample rate) | GPL-2.0+ |
| [ArduiPi_OLED](https://github.com/hallard/ArduiPi_OLED) | Charles-Henri Hallard | OLED display driver | BSD-2-Clause |
| [xterm.js](https://github.com/xtermjs/xterm.js) | the xterm.js authors, SourceLair, Christopher Jeffrey | the terminal in the web page | MIT |
| [Go](https://go.dev) | The Go Authors | DigiSpot's own programs and the Windows SD card writer are written in Go; the writer includes Go's zstd decoder | BSD-3-Clause |

**Data and services** (fetched by each node at run time, not included in the images):

- DMR user database: [RadioID.net](https://radioid.net).
- Reflector data provided by DVRef — https://dvref.com/ (CC BY 4.0): the
  YSF, P25, NXDN and M17 lists in [hosts/](hosts/), reformatted by DigiSpot
  (DVRef does not endorse DigiSpot).
- CCS and FCS lists: [G4KLX](https://github.com/g4klx) (GPL-2.0), in [hosts/](hosts/) unchanged.
- BrandMeister, FreeDMR, TGIF, XLX, the YSF / FCS reflectors, ircDDB,
  the M17 project, EchoLink and APRS-IS: thank you to the operators who
  run these networks.

**Standards:** ETSI TS 102 361 (DMR), TIA-102 (P25), the JARL D-STAR
specification, the NXDN Forum specifications and the M17 specification.

**Testers:** everyone in the closed test. Thank you for the reports.

The complete list of third-party components and their licences is in
[GPL_Info/manifest.csv](GPL_Info/manifest.csv).
