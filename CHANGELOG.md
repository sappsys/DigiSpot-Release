# DigiSpot changelog

Every official DigiSpot release, newest first. Development builds
(`DS_vX.Y.Z-dev.<commit>`) are not listed on their own: their changes are
part of the release that follows them. Changes made since the last release
are collected in `CHANGES.txt` and moved here by `release.sh`.

From DS_v2.0.4 each release has one section per component: `### DigiSpot`
for core, `### Name (id)` for a plugin or feature (its Features.ini key).
Every image carries this file, and a node shows only the sections for
features it has. Older releases have no component sections and count as
core.

<!-- releases: release.sh inserts each new version below this line -->

## DS_v2.0.11 — 2026-12-16

### DigiSpot

- New releases show up sooner in the System panel: the automatic update
  check runs 2 minutes after start and then every 6 hours, and a check that
  failed is tried again after 15 minutes.
- The switch on the Updates page is now called "Automatic update check".

## DS_v2.0.10 — 2026-12-16

### DigiSpot

- Online update: the update no longer restarts the plugins by itself. When
  everything is installed you choose: Reboot now, or OK to reboot later.
  Updating a linked DigiSpot works the same way, with a Reboot button for it
  in the update window.

### SpotToSpot (spottospot)

- Corrected the security notes: the link is password-protected and remote
  admin over it is encrypted, but voice, talker names and GPS positions are
  not. SpotToSpot itself has not changed.

## DS_v2.0.9 — 2026-12-15

### DigiSpot

- Pi 5: new kernel (Linux 6.12) with support for the newer Pi 5 boards (all
  2 GB and 16 GB boards, and later 4 GB / 8 GB ones), the Pi 500 and the
  Compute Module 5. The original Pi 5 boards stay supported.
- Remote DigiSpot: when the linked DigiSpot is the one that dials, you can
  now switch its SpotToSpot off from here. Its SpotToSpot is turned off,
  this DigiSpot's address is removed there, and the change is saved. Remote
  admin must be turned on there.
- Network: the wired port and Wi-Fi can each have a fixed IP address
  (Network page). If the gateway does not answer, DigiSpot goes back to an
  automatic address, so you can always reach it.
- Tools → Terminal: a command line on your DigiSpot in the web page. It logs
  in over SSH with the admin password, and needs SSH to be switched on.
- Parrot: M17 joins the modes that can play your calls back.

### Modems (modem)

- Newer modem boards are found automatically, including boards that only
  answer at a higher serial speed. New board choices: STM32-DVM v3, on the
  GPIO header and as a USB stick.
- Hang times can be set for each mode, for calls from the radio and from the
  network. A general network hang time now applies to DMR too.
- YSF low deviation is now a setting.
- Fixed: one byte lost on the serial line, for example while a Pi Zero was
  starting up, could leave the radio dead until a restart although the modem
  was shown as active. The radio program now recovers by itself, and is
  restarted if it ever hangs while starting.

### DMR (dmr)

- Routing rules now work both ways: when a rule changes the talkgroup, the
  replies come back to the talkgroup you called. A rule can also move a
  whole range of talkgroups, change the time slot, and turn a private call
  into a group call or the other way round.

### D-STAR (dstar)

- The public reflector on your DigiSpot now also takes DExtra and DPlus
  links, next to DCS. Stations on all three hear each other.
- A station that dropped out in the middle of a call no longer blocks its
  module.

### P25 (p25)

- Spoken announcements on the radio when the reflector link changes, in
  seven languages. They can be switched off, and "Announce on the radio"
  plays the current link.

### NXDN (nxdn)

- Spoken announcements on the radio when the reflector link changes, in
  seven languages. They can be switched off, and "Announce on the radio"
  plays the current link.

### M17 (m17)

- Echo test: call ECHO and your own call is played back, even with no
  reflector linked.
- Parrot for M17: every call is played back while it is on.
- Spoken announcements on the radio when the reflector link changes, in
  seven languages. They can be switched off, and "Announce on the radio"
  plays the current link.

## DS_v2.0.8 — 2026-12-14

### DigiSpot

- Online update popup (this node and Remote DigiSpot): lists every step — system image, each plugin pack, plugin restart — as waiting, downloading, installing, done or failed, says how many plugins each pack updated, and when finished lists every updated plugin with its old and new version.
- Remote DigiSpot: every feature of the linked DigiSpot is listed with its exact state: Running, Not running (and why: waiting for its USB AMBE stick or RTL-SDR dongle, or a DMR network that is connecting, not connected, waiting for the other DigiSpot, not in use, or whose DMR plugin is not running), No feature (not turned on) or No plugin (turned on, but the plugin that does it is not installed). A DMR network counts as running only while it is connected; options such as Parrot, DMRRules, ircDDB and FM follow the plugin that does them.
- EchoLink to D-STAR, YSF, P25, NXDN and M17: link audio is encoded in the background, several frames per USB AMBE stick request, so a slow encode no longer loses the audio that arrives meanwhile; transmissions start after 360 ms of audio (was 120 ms) to ride out stick and link delays, and an over shorter than that is still sent.
- One-click update: when free memory is too low for the all-in-one plugin pack, the update installs this node's single plugin packs instead of failing (checked before the download, and again if installing the pack is refused); the popup shows the all-in-one pack as skipped and the single packs that replace it.

### USB AMBE Vocoder (vocoder)

- Faster encoding for EchoLink: frames are encoded in batches over a dedicated socket, with the next frame already on its way to the stick while it encodes the last, and the vocoder runs at normal priority while EchoLink is linked or encoding (it stays below the radio otherwise). Stops the choppy EchoLink audio on a Pi Zero.
- The vocoder now raises its priority only while it is actually carrying link audio (EchoLink audio being encoded or decoded), and drops back 60 seconds after the last of it, instead of whenever EchoLink runs.

### DMR (dmr)

- EchoLink to DMR: link audio is encoded in the background in batches on the USB AMBE stick, so it no longer drops audio when an encode is slow; a call starts after 360 ms of audio (was 120 ms), and an over shorter than that is still sent.

## DS_v2.0.7 — 2026-12-14

### DigiSpot

- Remote DigiSpot: shows the linked DigiSpot's callsign, DMR ID and protocols, each with its state: Running, Not running (also saying when it waits for its USB AMBE stick or RTL-SDR dongle), No plugin (turned on but not installed) or No feature (installed but not turned on). A linked DigiSpot older than this version shows them as "Unknown".
- Remote DigiSpot: checks whether the linked DigiSpot has an online update and offers an Update button; its progress shows in a popup, and the linked DigiSpot lists the update and its outcome in its dashboard's Remote admin history. The linked DigiSpot needs this version or later.
- Fixed: a mode, APRS, iGate or EchoLink switched off in its settings could keep running after an earlier save had left it on the list of plugins to start. Switched off now always means not running; the stale list entry is removed at start.
- Dashboard: a mode or service switched off in its settings no longer shows its dashboard cards; switching it off removes them within 15 seconds.
- Less load on small Pis: DigiSpot no longer asks plugins that carry no radio (APRS, iGate, EchoLink, vocoders) for radio frames twice a second, and keeps its connections to plugins open between calls instead of opening a new one each time.
- The USB AMBE vocoder runs only while a USB AMBE stick is plugged in, and the RX iGate only while an RTL-SDR dongle is plugged in. Switched on without one, its settings page says it is waiting for it; it starts by itself within seconds of plugging the stick or dongle in and stops when it is pulled out, keeping its settings.

### APRS iGate (igate)

- Fixed: right after the receiver started, the RX iGate panel could show no input sample rate for up to 30 seconds.
- Keeps its connection to the APRS plugin open between calls.

### Modems (modem)

- Fixed: an OLED that does not answer (not connected, badly seated or a stuck I2C bus) no longer stops DMR from being received or makes the modem take minutes to start. At start the modem checks for the OLED; if none answers, the display is turned off and the dashboard's Modem card says why.

### DMR (dmr)

- Keeps its connection to the APRS plugin open when passing on radio GPS positions.

### Cross-mode (crossmode)

- Keeps its connection to the vocoder plugin open between status checks.

### USB AMBE Vocoder (vocoder)

- Runs only while a USB AMBE stick is plugged in (see DigiSpot); recognises the same sticks as before.

## DS_v2.0.6 — 2026-12-13

### DigiSpot

- Licences & credits: the lists of host-list publishers and credits are updated.

## DS_v2.0.5 — 2026-12-13

### DigiSpot

- First-boot settings from the SD card's boot partition (the FAT partition Windows and macOS can open): put `digispot-setup.ini` (Wi-Fi network, password and country, hostname, callsign, DMR ID), a saved export as `digispot-export.json` or a full config as `digispot-config.ini` there and DigiSpot imports it on the next boot, then deletes it from the card. A file it cannot use is renamed to `….invalid` and your settings stay as they were. The web admin password is still set on the first visit. See docs/first-boot-import.md.
- New Linux SD card writer `digispot-flash-linux.sh`: writes a DigiSpot image (`digispot-<family>.tar.zst`) to a card, with checks against writing the wrong disk and an optional read-back verify, and can add your Wi-Fi, hostname, callsign and DMR ID or a saved config for first boot.
- First public release, on github.com/sappsys/DigiSpot-Release: DigiSpot images for every Raspberry Pi family, system and plugin updates, Windows and Linux SD card writers, an online update feed, licence (freeware) and credits, and the complete source code of the open-source parts DigiSpot uses (GPL_Info and the gpl-sources release).
- New "Licences & credits" panel under Updates & plugins: the licences and notices of the open-source parts in the image (also in `/usr/share/digispot/NOTICE`), a link to their source code, and thanks to the projects and networks DigiSpot works with.
- The OLED screen's top bar shows the DigiSpot antenna icon with the active mode's name ("DMR", "D-STAR", "YSF", "P25", "NXDN", "M17"), and "DigiSpot" when idle, instead of the MMDVMHost logos.
- Images no longer include host lists or the RadioID station database. A new node downloads them by itself as soon as it is online (first try about a minute after start, then retried every few minutes until every list is there); until then callsigns show without names and reflector lists are empty. Updates & plugins → "Fetch host files now" still fetches them at once.
- Wi-Fi names and passwords are now used exactly as typed: a password containing a `%` followed by two hex digits (for example `ab%41cd`) was wrongly decoded (to `abAcd`) and the node could not join that network. Only settings saved by very old versions are still decoded.
- New Windows SD card writer `digispot-flasher-windows.exe` (and `-arm64.exe`): picks the card safely (never the system disk), writes and verifies a DigiSpot image (`digispot-<family>.tar.zst`), and can add your Wi-Fi, hostname and callsign or a saved config for first boot.
- Automatic updates: opening Updates & plugins checks the official DigiSpot releases on GitHub (now the default update source; enter `off` to turn it off) and offers a newer version. One click updates the system and this node's plugins (the all-in-one pack on a Pi with enough RAM, only the plugins in use on a Pi Zero / Pi 1), with a "Please wait – updating" progress popup. Reboot starts the new version at once; OK starts it at the next reboot, with the usual automatic fallback if it does not come up.
- Radio & modes lists the RTL-SDR RX iGate when it is on; it turns green (RX) while it decodes APRS packets.
- System information and the dashboard System card show CPU use, in total and for each core.
- Customise dashboard: panels added by plugins (APRS, RX iGate and other features) now keep the place and the hidden / shown state you give them.
- RadioID user database (user.csv) is downloaded once on first start and after that only when you press "Fetch host files now" (System → Updates & plugins), no longer every day, following RadioID's data use policy; it is never requested more than once a day, even from the button. The other host lists still refresh daily. Host-file manifests can mark a file `"every": "manual"` for this.
- Host files are only downloaded when they have changed: the node sends the server's ETag / Last-Modified back and keeps its copy on "304 Not Modified". Downloads now identify DigiSpot and its project page in the User-Agent.
- The node checks for a new DigiSpot release once a day (now on by default), and the System panel shows the installed version and any update available (or installed and waiting for a reboot). Visitors to a public dashboard see only the version.
- DigiSpot-Release gains a daily "Host lists" job that publishes the YSF, P25, NXDN and M17 reflector lists from DVRef (CC BY 4.0) and the G4KLX CCS / FCS lists in its hosts/ folder, committing only when a list changes.
- The Linux and Windows SD card writers now download the reflector host lists (YSF, FCS, P25, NXDN, M17, CCS and DMR+) from DigiSpot-Release and put them on the card as `digispot-hosts.tar`; the node installs them on first boot, so its reflector lists work before it is online and it does not download them again until they change. Without internet the writers carry on without them (the Linux writer's `--no-hosts` skips them). The RadioID user database is not included and is still downloaded by the node.
- The Windows SD card writer has the DigiSpot "DS" icon (in Explorer, on the taskbar and in its title bar) instead of the plain Windows program icon.
- Fixed: joining your Wi-Fi from the DigiSpot setup Wi-Fi (Wi-Fi settings, Network or Backup & restore → Import config) could fail with "Could not join a saved network — DigiSpot AP restored … wpa_supplicant: context canceled" although the network and password were right. Switching to your Wi-Fi takes the setup Wi-Fi down, which cut the browser off and cancelled the join half-way; Wi-Fi changes and config imports now always finish.
- A device without Wi-Fi (for example a Raspberry Pi 2 without a USB Wi-Fi adapter) is now wired only: it never starts the DigiSpot setup Wi-Fi (not at boot, after a config import or Wi-Fi change, or after a factory reset) and waits for its ethernet cable instead. Network status no longer shows a Wi-Fi network or setup Wi-Fi on it. Wi-Fi settings in an imported config are kept, for if an adapter is fitted later.
- A DigiSpot image (`digispot-<family>.tar.zst`) is small, about 60–70 MB, because it is not a copy of a whole card. It holds the boot partition, one system image, the plugins and the stock settings. Both SD card writers partition the card themselves, write the system into both slots A and B, build the plugins and config filesystems from the image's files, and write the partition table last. Only about 800 MB is written. Raspberry Pi Imager and balenaEtcher cannot write it.
- Both SD card writers list each section as they write it (partition table cleared, boot, system slots A and B, plugins, config, settings, partition table). The Linux writer prints them; the Windows writer shows them in a small log box above its progress bar.
- Plug-in hardware now gets its driver automatically, at start and when plugged in later, as on a desktop Linux: USB Wi-Fi dongles (for example on a Pi 2), USB ethernet adapters, USB GPS receivers and USB serial chips. Before, only a few fixed drivers ever loaded, so most such devices were never seen. It runs in the background after the web interface is up, so start-up is not slowed.
- The dashboard CPU figure is now a steady average of the last 5 seconds, the same figure `top` shows. Before, it measured only the moment the page asked, when building the page itself made the Pi busy, so it often read about twice too high.
- Every open-source program DigiSpot changes (MMDVMHost, Dire Wolf, rtl_fm, the OLED library) now says so at the top of each changed file, with the date and what changed. Their full source, DigiSpot's changes included, is published with every release.

### YSF (ysf)

- Wires-X rewritten from a clean-room specification; a lost frame mid-command no longer leaves stale bytes, and an all-NUL search term counts as blank.
- The YSF reflector list and the FCS rooms are now downloaded from the DigiSpot-Release hosts folder (YSF: DVRef data, refreshed daily) instead of directly from G4KLX.

### D-STAR (dstar)

- ircDDB, CCS, STARnet and G2 call routing rewritten from clean-room specifications; a session that drops while waiting for a server ping reply no longer makes the next one disconnect straight away.
- The CCS host list is now downloaded from the DigiSpot-Release hosts folder (G4KLX list, refreshed daily).

### NXDN (nxdn)

- The RadioID NXDN ID list (NXDN.csv) is downloaded once on first start and after that only from "Fetch host files now", no longer weekly.
- The NXDN reflector list is now downloaded from the DigiSpot-Release hosts folder (DVRef data, refreshed daily).

### Cross-mode (crossmode)

- The RadioID NXDN ID list (NXDN.csv) is downloaded once on first start and after that only from "Fetch host files now", no longer weekly.

### P25 (p25)

- The P25 reflector list is now downloaded from the DigiSpot-Release hosts folder (DVRef data, refreshed daily).

### M17 (m17)

- The M17 reflector list is now downloaded from the DigiSpot-Release hosts folder (DVRef data, refreshed daily) instead of the M17 Project site.

### DMR (dmr)

- The DMR+ master list (DMR_Hosts.txt) is now downloaded from the DigiSpot-Release hosts folder.

### APRS (aprs)

- GPS set to Auto no longer opens a serial port another device is using, such as the USB AMBE stick or the modem. It used to try the AMBE stick's port every few seconds and switch it to the GPS speed under the vocoder; it then showed "no NMEA within 15s" or "no data" and never found the GPS. When every USB serial port is in use, the GPS status says so and names the ports.
- USB GPS receivers now work: the drivers for the common USB GPS chips are loaded at start (u-blox and other /dev/ttyACM* GPS, Prolific such as the GlobalSat BU-353 and most SiRF GPS mice, CH340, DeLorme Earthmate, FTDI and Silicon Labs). Before, only the AMBE stick drivers were, so most GPS receivers never appeared and the GPS status stayed at "no data". Garmin USB GPS is not supported (it does not send NMEA).

### USB AMBE Vocoder (vocoder)

- With the stick set to Auto and no port named as an AMBE stick, the vocoder no longer takes a USB serial port another device is using (such as a GPS the APRS plugin reads); a port named ThumbDV / DVstick / AMBE still wins.

### APRS iGate (igate)

- When the RTL-SDR dongle cannot be opened (for example because another program has it), the RX iGate now always shows rtl_fm's reason ("Failed to open rtlsdr device …"); before, it often showed only "Dire Wolf stopped (exited)".
- The kernel's DVB-T TV drivers are blocked from ever claiming an RTL-SDR dongle, so it stays free for the iGate.
- The RX iGate's receiver uses much less CPU: the RTL-SDR dongle now samples at 264 kS/s instead of about 1 MS/s (a narrow APRS channel needs no more; this needs the DigiSpot system from this version, older systems keep the old rate), the FM demodulator uses a faster calculation, and the receiver runs at a lower priority than the modem so RF is never kept waiting.
- New iGate setting "Squelch" (Advanced, 0 = off, the default). It saves a little CPU, but can cut the start of weak packets, so leave it off unless CPU is short.

## DS_v2.0.4 — 2026-12-13

### DigiSpot

- CHANGELOG.md with every release so far (newest first), and CHANGES.txt:
  changes are appended here as they are made and become the next version's
  CHANGELOG.md section and GitHub release notes via release.sh.
- **Release notes on the node.** Every image carries the DigiSpot changelog
  (CHANGELOG.md, with a development build's own changes on top). Updates &
  plugins → Release notes lists every release, newest first. After login,
  the running version's notes are shown once, until you close them.
  - Notes for features this DigiSpot does not have (Features.ini) are left
    out; core and modem notes always show.
  - The changelog and CHANGES.txt now have one section per component, so
    each plugin's notes can be shown only to nodes that have it.
- **Pi Zero W / Zero 2 W / Pi 3: USB host works.** The USB controller
  driver (dwc2) is now loaded at boot. Before, nothing loaded it, so USB
  devices (AMBE stick, RTL-SDR dongle, and the Pi 3B's on-board Ethernet)
  were not seen.
- The menu only offers pages that have something on them: Parrot, Mode
  settings (FM), Remote DigiSpot and Listen are hidden when their feature
  (or the modem's FM support, or a vocoder) is not there.
- **Parrot for P25 and NXDN** (talkgroup 10). The Parrot page text now says
  what it does: the parrot is a service like any network; while it is on,
  every other service (EchoLink and APRS-IS included) is held, with links
  kept connected.
- The Listen page says which modes use the AMBE stick and that M17 uses
  Codec2.
- Release notes after an update now show every release since the one you
  last read, not only the newest.
- A plugin started or added after the page loaded (Restart modules, a
  feature switched on, a plugin pack uploaded) gets its menu entry and
  dashboard cards within 15 s, without a reload.
- Saving the Display settings says so when the modem could not apply them.
- Talkgroups are shown on every network's row in the live activity panel,
  not only BrandMeister's.
- Plugin settings: required fields are marked, and a wrong format is shown
  while you type. A group whose switch is elsewhere hides as a whole. When
  the node cannot be reached, the page says so instead of failing silently.
- Plugin panels can be tied to a feature, like settings groups.
- Build tools: the image check also covers the iGate's libraries and checks
  that Dire Wolf for Pi Zero / Pi 1 is the non-NEON build. deploy-node.sh
  no longer turns on features a node had off (it uses per-plugin packs
  then) and survives a slow reboot. A GitHub release also carries each
  family's signed plugin pack. flash-sd.sh never deletes through a card
  that is still mounted after an error.
- Saving the location opens a window with what was saved (latitude,
  longitude, locator, height) that stays until you press OK, instead of a
  line that flashed past. With only a Maidenhead locator entered, the
  centre of that square becomes the latitude / longitude (so the APRS beacon
  and DMR networks get a position); a locator that does not match the
  position is pointed out.
- Last heard marks a call whose radio sent a GPS position to APRS-IS:
  "position sent as G4ABC-7" (DMR, D-STAR, YSF, M17 and NXDN).
- Plugin tools whose answer is worth reading (the APRS passcode and locator
  calculators) show it in a window until you press OK, instead of a
  message that flashed past. Plugin tables can link a column, e.g. a
  callsign to its aprs.fi page.
- New shared aprsreport package: mode plugins hand radio GPS positions to
  the APRS plugin instead of each opening its own APRS-IS connection
  (replaces the aprssent note).
- A plugin result window can offer "Set This Node" and "Cancel": Set This
  Node saves the shown position and locator as the Hotspot location (other
  location fields kept), Cancel drops them.
- Plugin dashboard cards can be double width ("wide" panels), so tables do
  not wrap.

### APRS (aprs)

- **Moving position from a USB GPS.** With the GPS receiver on, its fix is
  the hotspot's position. While moving (5 mph or faster, or 150 m or more
  from the last position sent), the position is sent to APRS-IS every 30 s
  as CALLSIGN-10, with course and speed. -10 is the official APRS SSID for
  internet gateways; the fixed beacon keeps its own SSID setting. After a
  run at speed, one last report is sent when it stops. After that the normal
  hotspot beacon, if on, carries on from the GPS position.
  - The moving reports need only APRS-IS (callsign and passcode), not the
    hotspot beacon.
  - Speed, distance and interval are adjustable (Moving position (GPS)).
  - SmartBeaconing and its sb_* settings are gone; old keys are ignored.
- **Radio GPS as CALL-4.** Positions received over the air are sent to
  APRS-IS as the radio's callsign with SSID -4 (e.g. G4ABC-4), or with the
  SSID the radio set itself (G4ABC-7 stays G4ABC-7), at most every 30 s per station unless it moved 200 m. They
  are igated through the hotspot's login (qAR). DMR radio GPS uses the new
  POST /x/report, switched by "Forward DMR radio GPS" (on by default).
- The status panel shows whether the hotspot is moving and how many radio
  positions were forwarded.

- **RX iGate gating.** New POST /x/igate: packets the APRS iGate plugin
  hears on RF go out through this plugin's APRS-IS login as "…,qAO,<login>" (receive-only iGate)
  (needs a verified passcode). The status panel counts them.
- Radio GPS forwarding needs a verified APRS-IS login, like the iGate; a
  slow APRS-IS connection no longer holds up the status panels.
- The beacon SSID list names each SSID's standard APRS meaning (the aprs.org
  list aprs.fi uses), e.g. "-10: internet, iGate, EchoLink, gateway".
- A fixed location with no height set no longer sends altitude 0 (sea
  level); the beacon then carries no altitude.
- The passcode and locator calculators (APRS tools) show their result in a
  window until OK is pressed.
- Keeps the radio positions every mode sent to APRS-IS in the last 30
  minutes, for Last heard.
- One APRS-IS login for everything: D-STAR, YSF, M17 and NXDN radio GPS now
  goes out through the APRS plugin (POST /x/report, with symbol, radio model
  and comment), like DMR. "Forward DMR radio GPS" switches DMR only; other
  modes use their own switch. Forwarded comment is "<mode> via <comment>".
  Help text corrected (NXDN and DMR forward GPS; P25 has none; DMR GPS must
  come inside the voice call).
- The Maidenhead locator converter (APRS tools) offers "Set This Node" to
  save the converted latitude, longitude and locator as the Hotspot
  location, or "Cancel".

### APRS iGate (igate)

- **New plugin: receive-only APRS iGate with an RTL-SDR dongle.** Plug a
  dongle with a 2 m antenna into a USB port and switch it on under APRS
  iGate. It listens on the regional APRS frequency (presets, or any
  24–1766 MHz) and sends what it hears to APRS-IS through the APRS / GPS
  login. It never transmits.
  - rtl_fm (librtlsdr) and Dire Wolf 1.8.1 run as separate programs in the
    image; Dire Wolf's KISS port only listens on 127.0.0.1.
  - Standard iGate rules: NOGATE, RFONLY, TCPIP/TCPXX and general queries
    are never gated, third-party packets are unwrapped, duplicates within
    30 s are dropped.
  - Settings: frequency, gain, ppm correction, dongle, decoder (light /
    best; auto picks light on a single-core Pi), and a monitor-only switch.
  - The iGate page shows the dongle and tuner, audio levels, CPU used, the
    stations heard and the recent packets; restart button; dashboard card.
  - Built for every Pi family, Pi Zero / Pi 1 included (watch the CPU line
    there). New Features.ini key IGate (on in new images; uploading the
    plugin turns it on).
- The receiver programs stop with the plugin, even when it is killed, so a
  restart never finds the dongle or the KISS port still in use.
- A plugin pack added to an older DigiSpot (without rtl_fm / Dire Wolf)
  says the OS needs an update, instead of retrying forever.
- Packets with a NUL byte are not gated (counted as "contains a NUL byte").
- **Heard on APRS** on the dashboard card: the last 8 stations heard, with
  their type (handheld, car, weather station, digipeater…, from the APRS
  symbol), distance and direction from the hotspot, when last heard and
  whether they were gated (or why not). Each callsign opens its aprs.fi
  page. The iGate page's station list shows the same, for 25 stations.
- The RX iGate dashboard card is double width, so the heard list stays on
  one line per station.

### DMR (dmr)

- **Radio GPS to APRS-IS.** A radio's GPS (GPS Info LC, passed on by
  MMDVMHost as DMRG) is decoded and sent to APRS-IS as CALL-4 through the
  APRS plugin, whatever service is in use.
  - The callsign comes from user.csv or DMRIds.dat (streamed, never loaded
    whole), else from the radio's talker alias.
  - The position still goes to the service in use, as before.
- TGIF works with no master set: it uses tgif.network.
- Saving settings or switching the parrot no longer drops the SpotToSpot
  link; network logins restart only when that network's own settings change.
- SpotToSpot now works like BrandMeister: it carries talker alias and GPS
  while it is the service in use, it is listed in the Networks table with a
  coloured state, and talkgroup traffic that cross-mode has linked is passed
  to cross-mode.
- Panels of a held network say so ("Held: BrandMeister is in use …"); a held
  network stays logged in, only its traffic is held.
- Use and radio codes 1–7 now refuse a network that is not logged in and
  say why, instead of holding everything for nothing.
- DMR text messages: "Via" offers "Active service" and SpotToSpot; a held
  network is refused with the reason.
- Recent calls shows which service each call came in through or went to.
- Every enabled network (BrandMeister, FreeDMR, SpotToSpot too) now has an
  Internet links row, shown as DOWN with the reason when it cannot connect.
- XLX uses port 62030 by default; the SpotToSpot remote address is checked
  (host or IP, port 1–65535); help texts corrected.

### D-STAR (dstar)

- GPS from a radio's slow data now goes to APRS-IS as that station's
  callsign with SSID -4 (CALL-4>APZDSP,DSTAR*,qAR,<gateway>), or the SSID
  the radio set. Before, it
  went out as the hotspot's own callsign. Each station is sent at most every
  30 s unless it moved.
- APRS-IS no longer slows D-STAR start-up: the connection is made in the
  background and retried automatically after a failure or a dropped
  connection. The link panel and dashboard show whether it is connected,
  retrying (with the reason) or not forwarding.
- GPS positions from your radio now reach APRS-IS even while another service
  (a DMR network, EchoLink, another reflector) is in use or the call goes to
  no reflector. Only the parrot stops them.
- Turning a parrot on or off, or changing the access list or APRS settings,
  no longer drops the reflector link.
- A local call that goes to no reflector, G2, STARnet or CCS7 no longer takes
  the radio away from other services.
- Quick link stays available while a parrot is on. Panels say "Held: … is in
  use" instead of showing a green "Linked" while another service has the
  radio.
- Blank APRS-IS server and comment now really use the APRS / GPS settings.
  Positions near a whole degree are no longer sent as "60.00" minutes, and
  the comment is cleaned before sending.
- A radio position sent to APRS-IS is shown on that call in Last heard.
- GPS forwarding goes through the APRS page's login; the D-STAR-only APRS-IS
  passcode and server fields are gone (the comment field stays). The panel
  shows "N sent via APRS page" or why nothing is sent.

### YSF (ysf)

- Radio GPS goes to APRS-IS as the radio's callsign with SSID -4
  (CALL-4>APZDSP,C4FM*,qAR,<gateway>), or the SSID the radio set. Each station is sent at most every
  30 s (was 60 s) unless it moved.
- APRS-IS no longer slows YSF start-up: the connection is made in the
  background and retried automatically after a failure or a dropped
  connection. The link panel and dashboard show whether it is connected,
  retrying (with the reason) or not forwarding.
- Turning a parrot on or off, or saving the access list, TX hang or APRS
  settings, no longer drops the reflector link or the room you picked by
  radio or by hand.
- GPS positions from your radio now reach APRS-IS while another service is
  in use. Only the parrot stops them.
- A start-up reflector or fixed DG-ID room that is not in the host files yet
  links as soon as they are downloaded, instead of never.
- Reflector traffic held while another service is in use no longer switches
  the DG-ID route. Panels say "Held: … is in use" instead of a green
  "linked".
- TX hang now starts at 1 s (0 used to turn silently into 4 s).
- A radio position sent to APRS-IS is shown on that call in Last heard.
- GPS forwarding goes through the APRS page's login instead of its own
  APRS-IS connection; the panel shows "N sent via APRS page" or why nothing
  is sent.

### M17 (m17)

- Radio GPS goes to APRS-IS as the radio's callsign with the SSID it sent,
  or -4 without one. Each station is sent at most every 30 s (was 60 s) unless it
  moved.
- Saving settings, changing the access list or APRS settings, or turning a
  parrot on or off no longer drops your M17 reflector link. Only changing
  the link settings themselves (callsign, startup reflector or module,
  suffix, hang time and similar) reconnects it.
- While any parrot is on (now including the P25 and NXDN parrots), the M17
  reflector stays linked and only its traffic is held.
- The M17 panels now say when the reflector is held and why, and last heard
  marks calls from your radio that were held.
- If the startup reflector is not yet in the host list (for example on first
  boot), it is now linked as soon as the list has it or you add it as a
  custom reflector.
- With "Forward M17 GPS to APRS-IS" on but nothing being sent, the panels
  now say why: APRS is switched off, there is no passcode or callsign, or a
  parrot is on.
- TX hang now starts at 1 second; 0 was silently treated as 5.
- A radio position sent to APRS-IS is shown on that call in Last heard.
- GPS forwarding goes through the APRS page's login instead of its own
  APRS-IS connection; the panel shows "N sent via APRS page" or why nothing
  is sent.

### USB AMBE Vocoder (vocoder)

- Auto never opens the modem's serial port or a Nextion screen's port, and
  prefers a port whose USB name is an AMBE stick (ThumbDV, DVstick, ...).
- An unplugged stick is noticed and reopened when it is plugged back in.
- A failed start no longer leaks the serial port.

### MMDVM (modem-mmdvm)

- Firmware update uses the modem port set now, not the one at plugin start.

### Cross-mode (crossmode)

- Starting or reloading cross-mode no longer makes it the active service for
  60 s; the talkgroup "kerchunk" is resent until the DMR network has really
  received it (needs the DMR plugin from the same build).
- Cross-mode calls are no longer lost when SpotToSpot or EchoLink is first
  in the DMR routing order: they go to the first DMR network or SpotToSpot
  that is up; SpotToSpot can also be chosen as the DMR network.
- DMR2YSF answers on the right talkgroup from start-up, even for a named
  room such as FCS00290.
- A 9-digit DMR ID in the cross-mode settings is cut to the 7-digit radio ID.
- The gateway and dashboard panels show when cross-mode is held by another
  service.

### P25 (p25)

- Saving settings, changing the access list or turning a parrot on or off
  no longer drops your P25 reflector or the talkgroup you picked. Only
  changing the reflector settings themselves (startup or static talkgroups,
  callsign, hang times) reconnects it.
- New P25 parrot: turn on P25 under Parrot, key up on talkgroup 10, and your
  call is played back. The reflector stays connected but is held while the
  parrot is on.
- The P25 panels now say when the reflector is held and why (for example
  "Held: BrandMeister is in use"), and last heard marks calls from your
  radio that were held.
- Last heard now shows the caller's callsign next to the radio ID, from the
  RadioID list.
- A startup or static talkgroup that was missing from the host list is now
  linked as soon as the list, or your custom reflectors, contains it.
  Before, it was never linked.
- TX hang now starts at 1 second; 0 was silently treated as 5.

### NXDN (nxdn)

- Saving settings or turning a parrot on or off no longer drops your NXDN
  reflector or the talkgroup you picked. It is only reconnected when the
  reflector settings change.
- New NXDN parrot: turn on NXDN under Parrot, key up on talkgroup 10, and
  your call is played back. The reflector stays connected but is held while
  the parrot is on.
- The NXDN panels now say when the reflector is held and why, and held calls
  are marked in last heard.
- Last heard and the dashboard now show the caller's callsign from NXDN.csv
  next to the radio ID.
- A startup or static talkgroup that was missing from the host list is
  linked automatically once the list, or your custom reflectors, contains it.
- New option to forward GPS positions from NXDN radios (Icom and Kenwood) to
  APRS-IS as the radio's callsign with SSID -4. The panel says why nothing
  is sent if the APRS login is missing.
- TX hang now starts at 1 second; 0 was silently treated as 5.
- A radio position sent to APRS-IS is shown on that call in Last heard.
- GPS forwarding goes through the APRS page's login instead of its own
  APRS-IS connection; the panel shows "N sent via APRS page" or why nothing
  is sent.

### EchoLink (echolink)

- Saving settings, turning a parrot on or off, or changing the access list
  no longer drops your EchoLink link or takes the node off-line. Only a new
  callsign, name or station info restarts EchoLink.
- With a parrot on (now including the P25 and NXDN parrots), EchoLink stays
  registered and linked and only its audio is held.
- Incoming links are now accepted even while another service or the parrot
  has the radio. Their audio is held until EchoLink may use the radio.
- The EchoLink panels now say when EchoLink is held and why, so "linked" is
  not mistaken for "passing audio".
- "Link at start-up" keeps retrying (after 15 s, backing off to every 5 min)
  until the link is up, and stops as soon as you link or unlink yourself.
- Choosing an RF mode whose feature is off on this node is refused in
  settings and shown on the EchoLink panels.

## DS_v2.0.3 — 2026-12-11

### Added
- **Remote admin over SpotToSpot.** A DigiSpot linked by SpotToSpot can
  administer another one that allows it: upload plugin packs, flash the
  spare OS slot and choose the boot slot, switch features, download and
  upload the configuration, restart modules and reboot (System → Remote
  DigiSpot).
  - It is off by default. The administered node switches it on and lists
    the allowed addresses under Access & login → Remote admin.
  - It runs in an AES-256-GCM tunnel keyed afresh at every login from the
    SpotToSpot password. Only a fixed list of 13 requests is served.
  - Older DigiSpots still link, without remote admin.
- **Remote changes wait for one restart.** Over remote admin, plugin packs,
  config uploads and feature changes are saved to disk. They go live
  together on Restart modules or Reboot, so the link drops only once. The
  Restart panel lists what is waiting.
- **Remote configuration without credentials.** The remote config download
  is readable, indented JSON with no password, hash, API key, Wi-Fi key,
  passcode, token or secret, not even their names. An upload changes only
  the settings it lists; remote admin's own settings are ignored.
- **Features over remote admin.** Features.ini is never editable on a
  node's own web UI. It changes only when a plugin pack is added, at
  SD-write time, or over remote admin.
- **Remote admin card on the dashboard.** The administered node lists the
  last 20 things done to it: time, address, action and detail, newest
  first. It is shown only while remote admin is on.
- **Restart modules** (Info → Time & Power) stops and starts every plugin
  so that each re-reads its configuration.
- **TX/RX on every DMR network row.** SpotToSpot, TGIF, DMR+ and XLX now
  light TX/RX like BrandMeister and FreeDMR.
- **Host lists in every image.** Images carry user.csv and every
  plugin-declared host list (DMR, D-STAR, YSF/Wires-X, P25, NXDN, M17,
  cross-mode). The GPL D-STAR voice files are still fetched by each node.
- **Ordered lists** (Routing for Talkgroups / Private Calls) can be dragged
  any distance, and each row has a Move to top button.
- **Deploy tooling.** `deploy-node.sh` falls back to per-plugin packs when
  a node (Pi Zero) cannot stage `plugins-all`. Builds also write one pack
  per modem board.

### Changed
- **A parrot holds traffic but keeps every link up.** Logins and
  keepalives continue in every mode, so far ends no longer see the node
  vanish. EchoLink stays registered and linked, and refuses new incoming
  links while held.
- **SoftAP after a failed Wi-Fi join.** The access point is held for 2, 4,
  8 and then 10 minutes before a saved network may end it again. It no
  longer drops every 20 seconds.

### Fixed
- DMR+ and XLX chosen from a host list connect on a freshly flashed card.
  An enabled TGIF, DMR+ or XLX without a session shows a DOWN row with the
  reason.
- Restart modules, or a plugin update, over remote admin could leave every
  plugin stopped until a reboot.
- EchoLink audio arriving just after connect went straight out before the
  conference settle time.
- The digispotd source and its Buildroot package were hidden by
  `.gitignore`. They are tracked now.

### Security
- A SpotToSpot initiator answers logins only from the remote it dials.
  Before, anyone with the password who could reach UDP 62050 could take
  its link over.

## DS_v2.0.2 — 2026-12-10

### Added
- **Node-wide service selector.** There is one active service across every
  mode, and every other service is held.
  - Activation by traffic lapses 60 seconds after the last use.
  - Use, or a radio code, holds a service until 99 or Hangup.
  - With none active, the priority order decides.
  - The parrot is a service row.
- **DMR service selector and Routing menu.** BrandMeister, FreeDMR,
  SpotToSpot, EchoLink, TGIF, DMR+ and XLX are connected at once.
  - Private calls 1–7 select a service by hand; Use/Hangup buttons do the
    same.
  - Routing for Talkgroups and Routing for Private Calls set the order when
    nothing is selected.
  - Held rows show a HELD pill.
- **Last heard** shows each call's DMR ID, the service it came through and,
  for EchoLink, the linked station's node.
- **Quick and full builds.** A quick build of all five families takes about
  17 minutes (full: about 2.5 hours). It turns full by itself when
  toolchain or kernel inputs change.

### Changed
- Private calls 1–99 are local control only and reach no network (the 4000
  exception is gone).
- BrandMeister and FreeDMR may both be enabled.
- A parrot holds EchoLink too. Cross-mode is held like any other service,
  and talker alias and GPS go only to the service in use.
- SpotToSpot shows "waiting" on the listening side and "connecting" on the
  initiator.

### Fixed
- **Host lists.**
  - DMR_Hosts.txt is read by its DMR-ID column; the DMR+ list was empty.
  - XLX DCS/XRF/REF and letter-named reflectors are recognised.
  - YSF Wires-X flags with a country prefix are read, and reflectors
    sharing a name are kept.
- Boot slots: confirming a trial that was already made the default no
  longer logs a false failure.
- Tests never touch the host's /run and pass as an unprivileged user (CI).

## DS_v2.0.1 — 2026-12-09

The first tagged release. It includes the earlier untagged builds
DS_v1.0.3 (2026-11-16), DS_v1.0.8 (2026-11-18) and DS_v1.0.13
(2026-12-07), back to the first source tree on 2026-11-10.

### Platform
- A Buildroot appliance for every Raspberry Pi family, with one version for
  all of them:
  - armv6: Pi 1, Zero, Zero W
  - armv7: Pi 2
  - aarch64: Pi 3, Zero 2 W
  - pi4
  - pi5
- A/B boot slots with a trial boot and automatic fallback.
- OS slot images and plugin packs are signed (Ed25519) and refused
  otherwise.
- Read-only filesystem; writes only while saving.
- Logs are on a ramdisk and off by default; the error log is always kept.
- **Networking.**
  - SoftAP fallback when there is no address within 30 seconds; the SoftAP
    never needs a login.
  - Multiple saved Wi-Fi networks.
  - The web UI needs a login.
  - SSH follows the web admin password and has an off switch.
- Images carry only a stock config.ini. A node's own config is written at
  SD-write time (`flash-sd.sh`, also to a remote card reader).

### Modes and plugins
- **Every mode and modem is a plugin**, shown only when enabled in
  Features.ini. Uploading a pack switches its features on.
- **DMR:** BrandMeister, FreeDMR, TGIF, DMR+, XLX and SpotToSpot
  (DigiSpot to DigiSpot); routing rules, SMS, talker alias.
- **YSF:** Wires-X and DG-ID.
- **D-STAR:** reflectors, ircDDB, G2, STARnet and CCS.
- **Other modes and services:** P25, NXDN, M17, EchoLink and APRS.
- **Parrot** in every mode.
- **EchoLink from DMR:** a private call links or moves the link, 4000
  unlinks, and 9990 links ECHOTEST. EchoLink audio goes out on D-STAR, YSF,
  P25, NXDN and M17 too.
- **Cross-mode** between modes, with a USB AMBE stick as the hardware
  vocoder, plus Codec2. The software vocoder is experimental and never part
  of a release.
- **Modems:** 46 boards through MMDVMHost and dstarrepeater, with
  calibration, stm32flash and USB/DVMEGA firmware flashing.

### Web UI
- **Layout.** Task-grouped navigation and a card dashboard, with 18 themes
  and 8 languages.
- **Live activity.** Live Last Heard with talker alias, RSSI, BER, loss and
  duration, and QRZ links. Listen to network audio in the browser.
- **Dashboard and updates.** An optional public read-only dashboard, and an
  online update check that offers signed images and packs and installs
  nothing without a click.
- **Control and access.** RF remote commands, and an [Access] allow/deny
  list.
- **System.** A log viewer, system information (including under-voltage),
  timezone, and OLED, Nextion and TFT serial displays.

### Removed
- POCSAG / DAPNET paging.
- HD44780 and LCDproc displays.

### Build and release tooling
- **`build.sh`** builds every Pi family from the live tree with one
  version. Plugins compile against the live core and carry no vendor
  copies.
- **`release.sh`** cuts a release; `flash-sd.sh` writes cards;
  `pack-plugins.sh` makes signed plugin packs.
- **`check.sh`** runs gofmt, vet, staticcheck and race tests for core and
  every plugin, in CI too.
- **Version scheme.** VERSION always holds the next release number.
