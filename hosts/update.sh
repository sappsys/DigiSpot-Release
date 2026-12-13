#!/usr/bin/env bash
# Refresh the host lists in this folder from their upstream sources. Run
# daily by .github/workflows/hosts.yml; safe to run by hand.
#
#   hosts/update.sh            (from the repository root)
#
# A list is replaced only when its entries changed (header time stamps are
# ignored), so a day without changes commits nothing. A source that fails,
# or answers with something unusable, keeps the last good file; the script
# then exits 1 after updating everything else.
#
# DVRef asks anonymous API clients to identify themselves:
#   DVREF_CALLSIGN  amateur callsign of the maintainer (required)
#   DVREF_CONTACT   contact URL or e-mail (required)
set -uo pipefail

cd "$(dirname "$0")" || exit 1
UA="DigiSpot-hostfiles/2 (+https://github.com/sappsys/DigiSpot-Release)"
: "${DVREF_CALLSIGN:?set DVREF_CALLSIGN}" "${DVREF_CONTACT:?set DVREF_CONTACT}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
failed=0

# same FILE NEW: true when NEW has the same entries as FILE (comment lines,
# which carry the upstream time stamp, are ignored).
same() {
	[[ -f "$1" ]] && cmp -s <(grep -v '^#' "$1") <(grep -v '^#' "$2")
}

install_list() { # FILE NEW
	if same "$1" "$2"; then
		echo "    $1: unchanged"
	else
		mv "$2" "$1"
		echo "    $1: updated ($(grep -vc '^#' "$1") entries)"
	fi
}

fetch() { # URL OUT [curl args...]
	local url="$1" out="$2"
	shift 2
	curl -sSfL --retry 2 --retry-delay 20 --max-time 120 -A "$UA" "$@" -o "$out" "$url"
}

# DVRef (CC BY 4.0): YSF, P25, NXDN and M17 reflectors, reformatted.
for pair in ysf:ysf p25:p25 nxdn:nxdn m17:mrefd; do
	mode="${pair%%:*}" api="${pair##*:}"
	case "$mode" in
	ysf) file=YSFHosts.txt ;;
	p25) file=P25Hosts.txt ;;
	nxdn) file=NXDNHosts.txt ;;
	m17) file=M17Hosts.txt ;;
	esac
	echo "==> $file (DVRef $api)"
	if fetch "https://dvref.com/api/v2/$api/reflectors/" "$TMP/$api.json" \
		-H 'Accept: application/json' -H "X-DVRef-Callsign: $DVREF_CALLSIGN" -H "X-DVRef-Contact: $DVREF_CONTACT" &&
		python3 -I convert.py "$mode" "$TMP/$api.json" "$TMP/$file"; then
		install_list "$file" "$TMP/$file"
	else
		echo "    $file: FAILED, last good copy kept" >&2
		failed=1
	fi
	sleep 10 # be gentle: DVRef rate-limits bursts
done

# G4KLX (GPL-2.0): CCS and FCS lists, copied unchanged.
for pair in "CCS_Hosts.txt:https://raw.githubusercontent.com/g4klx/ircDDBGateway/master/Data/CCS_Hosts.txt" \
	"FCSRooms.txt:https://raw.githubusercontent.com/g4klx/YSFClients/master/YSFGateway/FCSRooms.txt"; do
	file="${pair%%:*}" url="${pair#*:}"
	echo "==> $file (G4KLX)"
	if fetch "$url" "$TMP/$file" && [[ $(grep -vc '^#' "$TMP/$file") -ge 5 ]]; then
		install_list "$file" "$TMP/$file"
	else
		echo "    $file: FAILED, last good copy kept" >&2
		failed=1
	fi
done

exit "$failed"
