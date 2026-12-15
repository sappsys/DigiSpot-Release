# DigiSpot hardware

What DigiSpot runs on today, the extras it can use, and what is being
looked at for the future.

**[Download the latest DigiSpot](README.md#download)** ·
[First boot](README.md#first-boot)

## Raspberry Pi

| Raspberry Pi | DigiSpot image | Wi-Fi |
|---|---|---|
| Pi 1 B, B+ | `digispot-armv6.tar.zst` | no (network cable) |
| Pi 1 A, A+, Compute Module 1 | `digispot-armv6.tar.zst` | no (USB Wi-Fi or USB network adapter) |
| Pi Zero | `digispot-armv6.tar.zst` | no (USB Wi-Fi or USB network adapter) |
| Pi Zero W | `digispot-armv6.tar.zst` | yes |
| Pi 2 | `digispot-armv7.tar.zst` | no (network cable) |
| Pi 3 B, Pi 3 B+ | `digispot-aarch64.tar.zst` | yes |
| Pi Zero 2 W | `digispot-aarch64.tar.zst` | yes |
| Compute Module 3 / 3+ | `digispot-aarch64.tar.zst` | no (network cable) |
| Pi 4 B, Pi 400 | `digispot-pi4.tar.zst` | yes |
| Compute Module 4 / 4S | `digispot-pi4.tar.zst` | only on Wi-Fi models |
| Pi 5 (all boards, 2 GB to 16 GB) | `digispot-pi5.tar.zst` | yes |
| Pi 500 | `digispot-pi5.tar.zst` | yes |
| Compute Module 5 | `digispot-pi5.tar.zst` | only on Wi-Fi models |

Notes:

- **Pi 3 A+** should work with the Pi 3 image but has not been tested yet.
- **Compute Modules** need a carrier board with an SD card slot and a
  Pi-style 40-pin header for the modem. Modules with built-in eMMC
  storage cannot be written with the DigiSpot writers yet: use a "Lite"
  module (no eMMC) with an SD card.
- **Newer Pi 5 boards** (all 2 GB and 16 GB boards, and later 4 GB / 8 GB
  ones, which use a revised chip), the **Pi 500** and the **Compute
  Module 5** are supported from DS_v2.0.9. They have not been tested on
  real hardware yet: please report how yours does.
- **Pi 400 and Pi 500:** the 40-pin header is at the back, so a modem board fits
  but sits outside the case.
- **No Wi-Fi?** A Pi without Wi-Fi needs a wired network (built in, or a
  USB network adapter), or a USB Wi-Fi adapter. Without Wi-Fi it never
  starts the setup access point and shows no Wi-Fi settings.
- An SD card of **4 GB or larger** is needed (8 GB recommended).

## Modem boards

DigiSpot detects the modem board when it starts. Boards marked
**duplex** can work like a repeater (separate transmit and receive).

**MMDVM hats on the Pi header**

- MMDVM_HS_Hat (DB9MAT & DF2ET)
- MMDVM_HS_Dual_Hat (DB9MAT, DF2ET & DO7EN): duplex
- MMDVM_HS_AMBE (D2RG HS_AMBE)
- MMDVM_RPT_Hat (DB9MAT, DF2ET & DO7EN): duplex
- MMDVM_HS_MDO Hat (BG3MDO)
- MMDVM_HS_Hat Dual (VR2VYE): duplex
- MMDVM_HS_Dual_Band
- STM32-DVM / MMDVM_HS hat
- STM32-DVM v3 and later hat
- MMDVM F4M-GPIO
- Genesis HHDVM_HS_Hat, and Genesis Dual (duplex)
- LoneStar MMDVM_HS_Hat, and LoneStar MMDVM_HS_Dual_Hat (duplex)
- SkyBridge MMDVM_HS_Dual_Hat: duplex
- ZUMspot single band, dual band and duplex (duplex) Pi hats
- ZUM Radio-MMDVM for Pi
- DVMEGA Pi hat, single band (70 cm) and dual band
- MicroNode Nano-Spot (built in)

**USB modems**

- ZUMspot USB stick, ZUMspot Libre
- MMDVM / MMDVM_HS / Teensy / ZUM boards on USB
- MMDVM_HS_Dual_Hat on USB: duplex
- STM32-DVM on USB
- STM32-DVM v3 and later on USB
- MMDVM F4M / F7M (F0DEI) on USB
- LoneStar USB stick
- MicroNode Teensy
- ZUM Radio-MMDVM-Nucleo: duplex
- DVMEGA on Arduino (dual band), DVMEGA on Bluestack (single or dual band)
- OpenGD77 radio as a DMR hotspot

**D-STAR only**

- DVAP
- DV-RPTR V1, V2 and V3
- GMSK modem (USB), and DVMEGA on Arduino as a GMSK modem
- Icom ID-RP2C repeater controller

DigiSpot also has profiles for the MMDVM_HS_NPi hat and MMDVM_NANO_DV,
which were made for NanoPi boards. DigiSpot itself runs on a Raspberry
Pi, so use them only where they fit a Pi.

## Extras

| Extra | What it adds |
|---|---|
| **USB AMBE stick** (ThumbDV, DVstick 30 or similar) | Cross-mode between DMR, D-STAR, YSF, P25 and NXDN; EchoLink with those radios; listening to them in the web page. P25 needs a USB-3000 P25 model. DigiSpot uses the stick only while it is plugged in. |
| **RTL-SDR dongle** (RTL2832U-based) | A receive-only APRS iGate on 144.800 MHz. It runs only while the dongle is plugged in. |
| **USB GPS receiver** (any that sends NMEA, such as u-blox based) | Your hotspot's live position for APRS. Without a fix, the fixed position from the settings is used. |
| **OLED display** (SSD1306, 128×64, I²C) | Status and last heard on a small screen on the Pi header. |
| **Nextion touch display** (serial or USB) | A larger status screen. |
| **USB Wi-Fi adapter** | Wi-Fi for a Pi without it. |

M17 uses Codec 2, which DigiSpot does in software: M17 needs no AMBE
stick for anything.

On a Pi Zero (one USB port), a powered USB hub lets you use more than one
USB extra at a time.

## Coming soon

These are being looked at. There are no dates yet, and none of them is
supported until a release says so.

| Hardware | Status |
|---|---|
| **Compute Modules with eMMC** | Writing DigiSpot to the module's built-in storage. |
| **Banana Pi M2 Zero** | Pi Zero sized with a Pi-style 40-pin header for modem hats. The first non-Raspberry Pi board being looked at. |
| **Libre Computer "Le Potato"** | Pi 3 sized with a Pi-style 40-pin header. It has no Wi-Fi, so it would run with a network cable only. |

## Not planned for now

| Hardware | Why |
|---|---|
| Orange Pi Zero 2W, Radxa Zero 3W | Their Wi-Fi needs drivers that are not yet part of standard Linux. They may follow once that changes. |
| Orange Pi Zero 3, NanoPi NEO and other boards with a small header | Their header has too few pins for an MMDVM hat. |

Have a board you would like supported? Open an
[issue](https://github.com/sappsys/DigiSpot-Release/issues) and say which
board and modem you have.
