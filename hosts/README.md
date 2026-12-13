# Host lists

Reflector lists DigiSpot nodes download (each node fetches only the lists of
the modes it has installed). A GitHub workflow refreshes the generated lists
once a day and commits a list only when its entries changed.

| File | Used by | Source | Licence |
|---|---|---|---|
| `YSFHosts.txt` | YSF | [DVRef](https://dvref.com/) YSF reflectors, reformatted | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `P25Hosts.txt` | P25 | DVRef P25 reflectors, reformatted | CC BY 4.0 |
| `NXDNHosts.txt` | NXDN | DVRef NXDN reflectors, reformatted | CC BY 4.0 |
| `M17Hosts.txt` | M17 | DVRef M17 (mrefd) reflectors, reformatted | CC BY 4.0 |
| `CCS_Hosts.txt` | D-STAR | [G4KLX ircDDBGateway](https://github.com/g4klx/ircDDBGateway), unchanged | GPL-2.0 |
| `FCSRooms.txt` | YSF | [G4KLX YSFClients](https://github.com/g4klx/YSFClients), unchanged | GPL-2.0 |
| `DMR_Hosts.txt` | DMR (DMR+) | DMR+ (IPSC2) masters, maintained by hand (not refreshed by the workflow) | — |

**Reflector data provided by DVRef — https://dvref.com/**, under the
Creative Commons Attribution 4.0 International licence. DigiSpot changed
the format (DVRef's JSON to the text lists above); the data itself is as
DVRef publishes it. DVRef does not endorse DigiSpot. DVRef's acceptable use
policy: https://dvref.com/aup/

`convert.py` turns DVRef's JSON into the text formats; `update.sh` fetches
and installs the lists (a failed source keeps its last good list).
