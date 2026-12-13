#!/usr/bin/env python3
"""Turn DVRef reflector JSON into the text host files DigiSpot nodes read.

    convert.py ysf|p25|nxdn|m17 IN.json OUT.txt

Formats (one reflector per line, sorted by designator):

    YSFHosts.txt   id;CC-name;description;host;port;count;   (CC = country, XX = use_xx_prefix;
                   an empty description repeats the name)
    P25Hosts.txt   designator<TAB>host<TAB>port
    NXDNHosts.txt  designator<TAB>host<TAB>port
    M17Hosts.txt   M17-designator<TAB>host<TAB>port

host (lower case) is the DNS name when DVRef has one (it follows a reflector on a dynamic
address), else the IPv4 address, else the IPv6 address; YSF lists the IPv4 address first, as the
YSF gateways expect. Entries
without a usable host or port are left out. The header credits DVRef (CC BY
4.0) and says the data was reformatted, as the licence and DVRef's
acceptable use policy ask. The output contains no time stamp of its own, so
an unchanged list produces an identical file and the workflow commits
nothing; the "Generated" line carries DVRef's generated_at only in a
comment the workflow ignores when comparing.
"""
import json
import re
import sys

FILES = {"ysf": "YSFHosts.txt", "p25": "P25Hosts.txt", "nxdn": "NXDNHosts.txt", "m17": "M17Hosts.txt"}
HOST_RE = re.compile(r"^[A-Za-z0-9.:-]{1,253}$")


def clean(s):
    """One field: no separators, no control characters, trimmed."""
    s = "" if s is None else str(s)
    return re.sub(r"[;\t\r\n\x00-\x1f\x7f]", " ", s).strip()


def host_of(r, mode):
    for k in (("ipv4", "dns", "ipv6") if mode == "ysf" else ("dns", "ipv4", "ipv6")):
        h = clean(r.get(k)).lower()
        if h and HOST_RE.match(h):
            return h
    return ""


def port_of(r):
    try:
        p = int(r.get("port"))
    except (TypeError, ValueError):
        return 0
    return p if 0 < p < 65536 else 0


def lines(mode, recs):
    out = []
    for r in recs:
        host, port = host_of(r, mode), port_of(r)
        if not host or not port:
            continue
        d = clean(r.get("designator"))
        if mode == "ysf":
            if not re.fullmatch(r"\d{1,5}", d):
                continue
            d = d.zfill(5)
            cc = "XX" if r.get("use_xx_prefix") else (clean(r.get("country")).upper() or "XX")
            name = clean(r.get("name"))
            if not name:
                continue
            count = clean(r.get("user_count"))
            count = count.zfill(3) if count.isdigit() and len(count) <= 3 else "000"
            desc = clean(r.get("description")) or name
            out.append((d, f"{d};{cc}-{name};{desc};{host};{port};{count};"))
        else:
            if not d or " " in d:
                continue
            if mode == "m17" and not d.upper().startswith("M17-"):
                d = "M17-" + d.upper()
            key = d.zfill(8) if d.isdigit() else d
            out.append((key, f"{d}\t{host}\t{port}"))
    out.sort()
    seen, res = set(), []
    for k, line in out:
        if k not in seen:
            seen.add(k)
            res.append(line)
    return res


def main():
    mode, src, dst = sys.argv[1:4]
    doc = json.load(open(src, encoding="utf-8"))
    meta = doc.get("_dvref_metadata") or {}
    lic = (meta.get("license") or {})
    if lic.get("spdx_id") != "CC-BY-4.0":
        sys.exit(f"{mode}: licence is {lic.get('spdx_id')!r}, not CC-BY-4.0: refusing to publish")
    recs = (doc.get("data") or {}).get("reflectors")
    if not isinstance(recs, list):
        sys.exit(f"{mode}: no data.reflectors list")
    body = lines(mode, recs)
    if len(body) < 20:
        sys.exit(f"{mode}: only {len(body)} usable reflectors: refusing to publish")
    attribution = meta.get("attribution") or "Reflector data provided by DVRef — https://dvref.com/"
    head = [
        f"# {FILES[mode]}",
        "#",
        f"# {attribution}",
        f"# Licensed {lic.get('name', 'CC BY 4.0')} ({lic.get('url', 'https://creativecommons.org/licenses/by/4.0/')}).",
        f"# Modified: reformatted from the DVRef {mode if mode != 'm17' else 'mrefd'} API listing by DigiSpot",
        "# (https://github.com/sappsys/DigiSpot-Release). DVRef does not endorse DigiSpot.",
        f"# DVRef acceptable use policy: {meta.get('aup_url', 'https://dvref.com/aup/')}",
        f"# DVRef generated: {clean(doc.get('generated_at'))}",
        "#",
    ]
    with open(dst, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(head + body) + "\n")
    print(f"{FILES[mode]}: {len(body)} reflectors")


if __name__ == "__main__":
    main()
