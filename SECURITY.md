# Security

## Reporting a security problem

Please report security problems privately, not in a public issue:
open the **Security** tab of this repository and choose **Report a
vulnerability**. Say which DigiSpot version you run (Info, time & power
page), what you found and how to see it happen. You will get a reply, and
the fix will go into the next release.

For anything that is not a security problem,
[open an issue](https://github.com/sappsys/DigiSpot-Release/issues).

Only the latest DigiSpot release gets security fixes. Keep your hotspot
up to date (Updates & plugins).

## How DigiSpot protects your hotspot

| Area | What DigiSpot does | What you should do |
|---|---|---|
| Admin password | Every settings page needs it. The first start asks you to set one. Repeated wrong guesses are slowed down. | Set a password as soon as the hotspot first starts, and use a long one. |
| Setup Wi-Fi | Starts only when the hotspot finds no network after about 30 seconds. Its password is `digispot`, as the README says. Once an admin password is set, the setup Wi-Fi still needs it. | Set the admin password on first start, before anyone else in Wi-Fi range can. |
| Web page | Made for your home network. It uses plain `http://`, so it is not encrypted. | Never make the web page (port 80) or SSH (port 22) reachable from the internet with router port forwarding. |
| SSH | Uses the admin password. It can be switched off (Access & login). | Switch it off if you never use it. |
| Terminal in the web page | Logs in over SSH, so it asks for the admin password again, and it stops working when SSH is switched off. It closes when you log out or after 30 minutes without typing. | Use it on your own network only: what you type is not encrypted. |
| Updates and plugins | Every system update and plugin pack is signed by DigiSpot. The hotspot refuses anything else, whether uploaded or downloaded. | Install updates only from this repository. |
| Exports | An export leaves out every password and key unless you ask for them, so it is safe to share. An export with passwords holds them as plain text. | Share only exports without passwords; keep any export with passwords private. |
| SpotToSpot and remote admin | Both are off until you switch them on. The link is password-protected. Remote admin over it is encrypted; voice, talker names and GPS positions are not. Remote admin works only from addresses you allow, can never read a password, and lists everything it changes on your dashboard. | Use a long SpotToSpot password, and allow only DigiSpots you trust. |
| Public dashboard | Off unless you switch it on. Visitors can then only look; they cannot change anything. | — |
| RF remote commands | Off unless you switch them on. They act only for the callsigns or IDs you allow. | Remember that anyone can transmit using your callsign: allow only harmless commands, such as reboot. |
| SD card | Holds your settings, including your Wi-Fi password. Wi-Fi details entered in a DigiSpot writer are moved off the card's boot area at first start. | Keep the card safe: anyone holding it can read your settings and reset the password. |

## Router ports

DigiSpot needs no incoming ports for normal use.

- **SpotToSpot:** forward UDP 62050 only on the DigiSpot the other one dials into. A DigiSpot that dials out needs nothing forwarded, and accepts a link only from the DigiSpot it dials.
- **EchoLink:** EchoLink itself needs UDP 5198–5199 and TCP 5200 forwarded.

## Open-source parts

DigiSpot images contain open-source programs. Their source code is
published with every release ([GPL_Info](GPL_Info/)). Because the licence
lets you install changed versions, DigiSpot never locks the SD card or
SSH: anyone with the card can change what runs on it.
