# Writing a DigiSpot SD card on Windows

**DigiSpot SD writer** (`digispot-flasher-windows.exe`) is a small Windows program
that writes a DigiSpot image to an SD card. It can also put your Wi-Fi details,
hostname and callsign on the card, so the hotspot joins your Wi-Fi the first time it
starts.

Works on Windows 10 and 11 (64-bit PCs; there is also an ARM version for Windows on ARM).

## 1. Download

From the DigiSpot release page, download:

1. **`digispot-flasher-windows.exe`**. Use `digispot-flasher-windows-arm64.exe` instead
   if your PC runs Windows on ARM (for example a Snapdragon laptop).
2. **The image for your Raspberry Pi:**

   | Your Raspberry Pi                 | Download                   |
   |-----------------------------------|----------------------------|
   | Pi 1, Pi Zero, Pi Zero W          | `digispot-armv6.tar.zst`   |
   | Pi 2                              | `digispot-armv7.tar.zst`   |
   | Pi 3, Pi Zero 2 W                 | `digispot-aarch64.tar.zst` |
   | Pi 4, Pi 400, Compute Module 4    | `digispot-pi4.tar.zst`     |
   | Pi 5                              | `digispot-pi5.tar.zst`     |

Do not unpack the `.tar.zst` file. The writer reads it as it is.

A DigiSpot image is small (about 60 MB) because it is not a copy of a whole
card. It holds the boot files, the DigiSpot system, the plugins and the stock
settings. The writer partitions the card and lays these out on it, writing
only about 800 MB.

You need a microSD card of **at least 4 GB** and a card reader.

## 2. Start the program

Double-click `digispot-flasher-windows.exe`. You do not need to install it.

**"Windows protected your PC" (SmartScreen).** The program is not code-signed, so
Windows may warn you the first time. Click **More info**, then **Run anyway**.
If you are unsure, compare the file's SHA-256 checksum with the
`digispot-flasher-windows.exe.sha256` file on the release page. In PowerShell:

```powershell
Get-FileHash .\digispot-flasher-windows.exe -Algorithm SHA256
```

**"Do you want to allow this app to make changes to your device?"** Click **Yes**.
Writing directly to an SD card needs administrator rights.

## 3. Write the card

1. **Image file:** click **Browse...** and choose the `.tar.zst` you downloaded.
   The line below the box tells you which Pi models the image is for.
2. **SD card:** put the card in the reader and pick it from the list. Click
   **Refresh** if it is not there yet. The list only shows removable disks
   (card readers and USB sticks). Your PC's own drives are never listed.
3. **Settings (optional).** If you leave these empty, the hotspot starts its own
   Wi-Fi network called **DigiSpot**. Connect to it with a phone or laptop and
   finish the setup in the browser.
   - **Wi-Fi name / password / country:** your home Wi-Fi. The country is the two-letter
     code (GB, US, DE, ...), which sets the right Wi-Fi channels for where you are.
   - **Hostname:** the hotspot's name on your network. For example, `digispot` is
     reached at `http://digispot.local/`.
   - **Callsign:** your amateur radio callsign.
   - **Import config file...:** a `config.ini`, or an export `.json` from another
     DigiSpot (*Backup & restore > Export config*). Use this to copy a whole setup to a new card.
     The fields above are applied on top of it.
4. Keep **Verify after writing** ticked. It reads the card back to catch faulty
   or fake cards.
5. Click **Write**. Check the disk named in the confirmation box: **everything on
   that card is erased.** Then click **OK**.

Before writing, the program downloads the current reflector host lists (YSF,
P25, NXDN, M17, D-STAR CCS, DMR+) and adds them to the card, so the hotspot
has its reflector lists straight away. Without internet it simply writes the
card without them, and the hotspot downloads them once it is online.

The box above the progress bar lists each section as it is written: the boot
partition, the system (written to both system slots A and B), the plugins,
the config, the settings and finally the partition table. The partition table
goes on last, so Windows does not open the card while it is being written.

Writing takes a few minutes, depending on the card and the reader. When it
says **Done**, remove the card and put it in your Pi.

> **Windows may say "You need to format the disk before you can use it".**
> Click **Cancel**. **Do not format.** Windows cannot read the Linux parts of a
> DigiSpot card, but the Pi can.

## 4. First start

Put the card in the Pi and power it up. On its first start, DigiSpot reads the
settings you entered and deletes them from the card, because they include your
Wi-Fi password. Then:

- **If you entered Wi-Fi details,** the hotspot joins your Wi-Fi. Open
  `http://<hostname>.local/` (or find its address in your router).
- **If you did not, or it cannot join your Wi-Fi,** it starts the **DigiSpot**
  Wi-Fi network. Connect to it and open `http://192.168.4.1/`.
- **A Pi with no Wi-Fi** (Pi 1, Pi 2, Pi Zero without W) needs a network
  cable. It never starts the DigiSpot Wi-Fi network.

The first visit in the browser asks you to choose an admin password.

## Troubleshooting

| Message                                         | What to do |
|-------------------------------------------------|------------|
| *No SD card found*                              | Check the card is pushed fully into the reader, then click **Refresh**. Some built-in laptop readers only appear after a card is inserted. |
| *The card is write-protected*                   | Full-size SD adapters have a small lock switch on the side. Slide it up, towards the contacts. |
| *The card's drive X: is in use*                 | Close any Explorer window or program that has the card open, then click **Write** again. |
| *The card is too small*                         | Use a card of at least 4 GB. |
| *Larger than any normal SD card (256 GB)*       | Big disks are blocked so a USB hard disk cannot be wiped by mistake. Tick **Allow disks larger than 256 GB** only if you are sure it is the right disk. |
| *Verify failed*                                 | The card did not keep what was written. It is faulty or a fake-capacity card. Use another card. |
| *The image file is damaged or incomplete*       | The download is broken. Download the `.tar.zst` again. |
| *The disk changed since you confirmed it*       | A card was swapped or a disk was plugged in during the write. Nothing was written. Pick the card again. |

If a write is cancelled or fails, the card will not start. Write it again. You
can always re-write a DigiSpot card.

Raspberry Pi Imager and balenaEtcher cannot write a DigiSpot image: use this
writer (or `digispot-flash-linux.sh` on Linux).

## Licences

The writer is DigiSpot freeware (see `NOTICE.md` in DigiSpot-Release). It is
written in Go and includes the Go runtime and Go's zstd decoder, which carry
this licence:

```
Copyright 2009 The Go Authors.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

   * Redistributions of source code must retain the above copyright
notice, this list of conditions and the following disclaimer.
   * Redistributions in binary form must reproduce the above
copyright notice, this list of conditions and the following disclaimer
in the documentation and/or other materials provided with the
distribution.
   * Neither the name of Google LLC nor the names of its
contributors may be used to endorse or promote products derived from
this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```
