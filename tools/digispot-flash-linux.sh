#!/usr/bin/env bash
# DigiSpot SD card writer for Linux.
#
# Writes a DigiSpot image (digispot-<family>.tar.zst) to an SD card: it
# partitions the card, writes the boot partition and the system to both
# slots, creates the plugins and config filesystems from the image's files
# and, optionally, puts your Wi-Fi network, hostname and callsign (or a whole
# saved config) on the boot partition. DigiSpot imports them on first boot
# and then deletes them from the card. Only the image's real content is
# written (about 800 MB); the rest of the card is left alone.
#
# Usage:
#   sudo digispot-flash.sh [options] <device> <digispot-family.tar.zst>
#
#   device     the WHOLE SD card, e.g. /dev/sdb or /dev/mmcblk0 (not /dev/sdb1)
#              List candidates with:  lsblk -d -o NAME,MODEL,SIZE,TRAN,RM
#
# Options:
#   --wifi-ssid S      Wi-Fi network the node joins on first boot
#   --wifi-psk P       its password (8-63 characters; asked for when --wifi-ssid
#                      is given without it and this runs in a terminal; leave
#                      the answer empty for an open network)
#   --wifi-country CC  2-letter Wi-Fi country code (default GB when --wifi-ssid
#                      is given)
#   --hostname H       node name: http://H.local/ (letters, digits, '-')
#   --callsign C       your amateur callsign (e.g. M0ABC)
#   --dmr-id N         your 7-digit RadioID.net DMR ID
#   --config FILE      a saved DigiSpot config: an export .json (System → Export)
#                      or a full config.ini; the options above are applied on top
#   --no-hosts         do not put the reflector host lists on the card (by default
#                      they are downloaded from DigiSpot-Release now, so the node
#                      has them before it is online; it updates them itself)
#   --verify           read the card back: boot and both system slots compared
#                      with the image (SHA-256), plugins and config checked
#                      with e2fsck
#   --yes              do not ask for confirmation (DANGEROUS: check <device>)
#   --force            allow a disk that does not report itself as removable
#   -h, --help         this text
#
# Examples:
#   sudo ./digispot-flash.sh /dev/sdb digispot-aarch64.tar.zst
#   sudo ./digispot-flash.sh --wifi-ssid "Home Net" --wifi-country GB \
#        --hostname shack --callsign M0ABC /dev/sdb digispot-pi4.tar.zst
#   sudo ./digispot-flash.sh --config digispot-config-M0ABC.json /dev/mmcblk0 digispot-armv6.tar.zst
#
# Without Wi-Fi details the node opens its own "DigiSpot" Wi-Fi access point on
# first boot for setup. Needs (run as root): bash, zstd, tar, python3, dd,
# lsblk, blockdev, sfdisk, mke2fs (e2fsprogs 1.43 or newer), losetup, mount;
# sha256sum and e2fsck for --verify; curl to pre-load the host lists. About
# 1.1 GB of free space in $TMPDIR (default /var/tmp) while it runs.
set -euo pipefail

PROG="$(basename "$0")"
die() { echo "$PROG: ERROR: $*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || die "missing tool: $1"; }
usage() { sed -n '2,/^set -euo/p' "$0" | sed '$d; s/^# \{0,1\}//'; }

SSID="" PSK="" PSK_SET=0 COUNTRY="" HOSTNAME_OPT="" CALLSIGN="" DMRID="" CONFIG=""
VERIFY=0 YES=0 FORCE=0 HOSTS=1 TARGET_FILE="" POS=()
while [[ $# -gt 0 ]]; do
	case "$1" in
		--wifi-ssid) [[ $# -ge 2 ]] || die "$1 needs a value"; SSID="$2"; shift ;;
		--wifi-psk) [[ $# -ge 2 ]] || die "$1 needs a value"; PSK="$2"; PSK_SET=1; shift ;;
		--wifi-country) [[ $# -ge 2 ]] || die "$1 needs a value"; COUNTRY="$2"; shift ;;
		--hostname) [[ $# -ge 2 ]] || die "$1 needs a value"; HOSTNAME_OPT="$2"; shift ;;
		--callsign) [[ $# -ge 2 ]] || die "$1 needs a value"; CALLSIGN="$2"; shift ;;
		--dmr-id) [[ $# -ge 2 ]] || die "$1 needs a value"; DMRID="$2"; shift ;;
		--config) [[ $# -ge 2 ]] || die "$1 needs a value"; CONFIG="$2"; shift ;;
		--wifi-ssid=*) SSID="${1#*=}" ;;
		--wifi-psk=*) PSK="${1#*=}"; PSK_SET=1 ;;
		--wifi-country=*) COUNTRY="${1#*=}" ;;
		--hostname=*) HOSTNAME_OPT="${1#*=}" ;;
		--callsign=*) CALLSIGN="${1#*=}" ;;
		--dmr-id=*) DMRID="${1#*=}" ;;
		--config=*) CONFIG="${1#*=}" ;;
		--verify) VERIFY=1 ;;
		--no-hosts) HOSTS=0 ;;
		--yes) YES=1 ;;
		--force) FORCE=1 ;;
		# Testing only: write to a regular file instead of a card. No device
		# checks, no root, no loop devices or mounts (the boot-partition
		# files go in with mtools' mcopy). Never a block device.
		--target-file) [[ $# -ge 2 ]] || die "$1 needs a value"; TARGET_FILE="$2"; shift ;;
		-h|--help) usage; exit 0 ;;
		--) shift; POS+=("$@"); break ;;
		-*) die "unknown option $1 (see --help)" ;;
		*) POS+=("$1") ;;
	esac
	shift
done

if [[ -n "$TARGET_FILE" ]]; then
	[[ ${#POS[@]} -eq 1 ]] || die "usage: $PROG --target-file <file> [options] <digispot-family.tar.zst>"
	DEV="" IMG="${POS[0]}"
else
	[[ ${#POS[@]} -eq 2 ]] || { usage >&2; exit 2; }
	DEV="${POS[0]}" IMG="${POS[1]}"
fi
[[ -f "$IMG" ]] || die "image not found: $IMG"
[[ "$IMG" == *.tar.zst ]] || die "the image must be a DigiSpot image (digispot-<family>.tar.zst): $IMG"

# ---- validate the first-boot settings (same rules as the node) ----------------
has_ctrl() { [[ "$1" =~ [[:cntrl:]] ]]; }
if [[ -n "$SSID" ]]; then
	(( ${#SSID} <= 32 )) || die "--wifi-ssid is longer than 32 characters"
	has_ctrl "$SSID" && die "--wifi-ssid contains control characters"
	[[ "$SSID" == "${SSID#[[:space:]]}" && "$SSID" == "${SSID%[[:space:]]}" ]] \
		|| die "--wifi-ssid must not start or end with a space"
	if [[ "$PSK_SET" == 0 && -t 0 && -z "$TARGET_FILE" ]]; then
		read -r -s -p "Wi-Fi password for \"$SSID\" (empty for an open network): " PSK
		echo
	fi
	if [[ -n "$PSK" ]]; then
		has_ctrl "$PSK" && die "--wifi-psk contains control characters or line breaks"
		[[ "$PSK" == "${PSK#[[:space:]]}" && "$PSK" == "${PSK%[[:space:]]}" ]] \
			|| die "--wifi-psk must not start or end with a space"
		if ! [[ ${#PSK} -ge 8 && ${#PSK} -le 63 ]] && ! [[ "$PSK" =~ ^[0-9A-Fa-f]{64}$ ]]; then
			die "--wifi-psk must be 8-63 characters (or 64 hex digits)"
		fi
	fi
	COUNTRY="${COUNTRY:-GB}"
elif [[ -n "$PSK" ]]; then
	die "--wifi-psk needs --wifi-ssid"
fi
if [[ -n "$COUNTRY" ]]; then
	COUNTRY="${COUNTRY^^}"
	[[ "$COUNTRY" =~ ^[A-Z]{2}$ ]] || die "--wifi-country must be a 2-letter code such as GB, US, DE"
fi
if [[ -n "$HOSTNAME_OPT" ]]; then
	HOSTNAME_OPT="${HOSTNAME_OPT,,}"
	[[ "$HOSTNAME_OPT" =~ ^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$ ]] \
		|| die "--hostname must be 1-63 letters, digits or '-' (not first or last)"
fi
if [[ -n "$CALLSIGN" ]]; then
	CALLSIGN="${CALLSIGN^^}"
	[[ "$CALLSIGN" =~ ^([A-Z0-9]{1,4}/)?[A-Z0-9]{1,3}[0-9][A-Z0-9]{0,4}[A-Z](/[A-Z0-9]{1,4})?$ ]] \
		|| die "--callsign does not look like an amateur callsign (e.g. M0ABC, 2E0ABC)"
fi
if [[ -n "$DMRID" ]]; then
	[[ "$DMRID" =~ ^[0-9]{7}([0-9]{2})?$ ]] || die "--dmr-id must be your 7-digit DMR ID (or 9 digits)"
fi
CONFIG_NAME=""
if [[ -n "$CONFIG" ]]; then
	[[ -f "$CONFIG" ]] || die "config not found: $CONFIG"
	(( $(stat -c%s "$CONFIG") <= 1048576 )) || die "config is larger than 1 MiB: $CONFIG"
	case "${CONFIG,,}" in
		*.json)
			grep -q '"config_ini"' "$CONFIG" || die "$CONFIG is not a DigiSpot export (no config_ini)"
			CONFIG_NAME="digispot-export.json" ;;
		*)
			grep -qE '^[[:space:]]*\[(Network|Radio)\]' "$CONFIG" \
				|| die "$CONFIG has no [Network] or [Radio] section — not a DigiSpot config.ini"
			CONFIG_NAME="digispot-config.ini" ;;
	esac
fi

# The image is unpacked here (about 800 MB): on disk, not in a RAM /tmp.
TMP="$(mktemp -d "${TMPDIR:-/var/tmp}/digispot-flash.XXXXXX")"
MNT="$TMP/mnt"
cleanup() {
	if mountpoint -q "$MNT" 2>/dev/null; then
		umount "$MNT" 2>/dev/null || umount -l "$MNT" 2>/dev/null || true
	fi
	mountpoint -q "$MNT" 2>/dev/null || rm -rf --one-file-system "$TMP"
}
trap cleanup EXIT

# digispot-setup.ini: only what was given (the node ignores blank values).
SETUP="$TMP/digispot-setup.ini"
{
	if [[ -n "$SSID$COUNTRY$HOSTNAME_OPT" ]]; then
		echo "[Network]"
		if [[ -n "$SSID" ]]; then
			printf 'sta_ssid=%s\n' "$SSID"
			printf 'sta_psk=%s\n' "$PSK"
		fi
		if [[ -n "$COUNTRY" ]]; then printf 'sta_country=%s\n' "$COUNTRY"; fi
		if [[ -n "$HOSTNAME_OPT" ]]; then printf 'hostname=%s\n' "$HOSTNAME_OPT"; fi
	fi
	if [[ -n "$CALLSIGN$DMRID" ]]; then
		echo "[DMR]"
		if [[ -n "$CALLSIGN" ]]; then printf 'callsign=%s\n' "$CALLSIGN"; fi
		if [[ -n "$DMRID" ]]; then printf 'dmr_id=%s\n' "$DMRID"; fi
	fi
} >"$SETUP"
chmod 0600 "$SETUP"
[[ -s "$SETUP" ]] || rm -f "$SETUP"

# ---- reflector host lists (digispot-hosts.tar) --------------------------------
# The lists DigiSpot-Release publishes, put on the boot partition as one tar
# (index.tsv + <plugin>/<file>); the node installs them on first boot. A list
# that cannot be downloaded is left out: the node then fetches it itself.
HOSTS_BASE="https://raw.githubusercontent.com/sappsys/DigiSpot-Release/main/hosts/"
HOSTS_LISTS="ysf:YSFHosts.txt ysf:FCSRooms.txt p25:P25Hosts.txt nxdn:NXDNHosts.txt m17:M17Hosts.txt dstar:CCS_Hosts.txt dmr:DMR_Hosts.txt"
HOSTS_TAR="" HOSTS_COUNT=0
fetch_hosts() {
	local d="$TMP/hosts" pair plugin name hdr etag lm now got=()
	if ! command -v curl >/dev/null 2>&1; then
		echo "  (curl not found: the node downloads its host lists itself)"
		return 0
	fi
	need tar
	mkdir -p "$d"
	now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
	printf '# plugin\tname\turl\tetag\tlast-modified\tdownloaded\n' >"$d/index.tsv"
	echo "==> Downloading the reflector host lists"
	for pair in $HOSTS_LISTS; do
		plugin="${pair%%:*}" name="${pair#*:}"
		mkdir -p "$d/$plugin"
		hdr="$TMP/hosts.hdr"
		if curl -sSfL --max-time 60 -A "DigiSpot-flash (+https://github.com/sappsys/DigiSpot-Release)" \
			-D "$hdr" -o "$d/$plugin/$name" "$HOSTS_BASE$name" 2>/dev/null && [[ -s "$d/$plugin/$name" ]]; then
			etag="$(tr -d '\r' <"$hdr" | awk 'tolower($1)=="etag:" {sub(/^[^:]*:[ \t]*/, ""); v=$0} END {print v}')"
			lm="$(tr -d '\r' <"$hdr" | awk 'tolower($1)=="last-modified:" {sub(/^[^:]*:[ \t]*/, ""); v=$0} END {print v}')"
			printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$plugin" "$name" "$HOSTS_BASE$name" "$etag" "$lm" "$now" >>"$d/index.tsv"
			HOSTS_COUNT=$((HOSTS_COUNT + 1))
			got+=("$plugin/$name")
		else
			rm -f "$d/$plugin/$name"
			echo "    $name: not downloaded (the node will fetch it)"
		fi
	done
	if [[ "$HOSTS_COUNT" -gt 0 ]]; then
		HOSTS_TAR="$TMP/digispot-hosts.tar"
		(cd "$d" && tar -cf "$HOSTS_TAR" --owner=0 --group=0 index.tsv "${got[@]}")
	fi
}
if [[ "$HOSTS" == 1 ]]; then fetch_hosts; fi

describe_settings() {
	local any=0
	if [[ -n "$CONFIG_NAME" ]]; then echo "  config  : $CONFIG (→ $CONFIG_NAME)"; any=1; fi
	if [[ -n "$SSID" ]]; then
		echo "  Wi-Fi   : \"$SSID\" ($([[ -n "$PSK" ]] && echo "password set" || echo "open network")), country $COUNTRY"; any=1
	elif [[ -n "$COUNTRY" ]]; then echo "  country : $COUNTRY"; any=1; fi
	if [[ -n "$HOSTNAME_OPT" ]]; then echo "  hostname: $HOSTNAME_OPT (http://$HOSTNAME_OPT.local/)"; any=1; fi
	if [[ -n "$CALLSIGN" ]]; then echo "  callsign: $CALLSIGN"; any=1; fi
	if [[ -n "$DMRID" ]]; then echo "  DMR ID  : $DMRID"; any=1; fi
	if [[ "$any" == 0 ]]; then echo "  none — the node opens its DigiSpot setup Wi-Fi on first boot"; fi
	if [[ -n "$HOSTS_TAR" ]]; then echo "  host lists: $HOSTS_COUNT reflector lists (→ digispot-hosts.tar)"; fi
}

# unmount_all — unmount every mounted partition of $DEV (by device node, so
# mount points with spaces are no problem).
unmount_all() {
	local name mp rc=0
	while read -r name mp; do
		[[ -n "$mp" ]] || continue
		echo "==> Unmounting $name"
		umount "$name" 2>/dev/null || umount -l "$name" 2>/dev/null || rc=1
	done < <(lsblk -nrpo NAME,MOUNTPOINT "$DEV")
	return "$rc"
}

need zstd; need tar; need python3; need dd; need sfdisk; need mke2fs
if [[ -n "$TARGET_FILE" ]]; then
	[[ "$TARGET_FILE" != /dev/* && ! -b "$TARGET_FILE" && ! -c "$TARGET_FILE" ]] \
		|| die "--target-file must be a regular file, never a device"
	[[ ! -e "$TARGET_FILE" || -f "$TARGET_FILE" ]] || die "--target-file exists and is not a regular file"
	TARGET="$TARGET_FILE"
else
	need lsblk; need blockdev; need losetup; need mount; need umount
	[[ "$(id -u)" == 0 ]] || die "must run as root (sudo $PROG …)"
	[[ -b "$DEV" ]] || die "not a block device: $DEV"
	DTYPE="$(lsblk -dno TYPE "$DEV")"
	[[ "$DTYPE" == disk ]] || die "$DEV is not a whole disk (TYPE=$DTYPE; give e.g. /dev/sdb, not /dev/sdb1)"
	# Never a disk that holds the running system.
	while read -r mp; do
		case "$mp" in
			/|/boot|/boot/*|/usr|/usr/*|/var|/var/*|/home|/home/*|/etc|/opt|/srv|/snap|\[SWAP\])
				die "$DEV holds a system mount ($mp) — refusing" ;;
		esac
	done < <(lsblk -nro MOUNTPOINT "$DEV" | grep -v '^$' || true)
	RM="$(lsblk -dno RM "$DEV" | tr -d ' ')"
	TRAN="$(lsblk -dno TRAN "$DEV" | tr -d ' ')"
	if [[ "$RM" != 1 && "$TRAN" != usb && "$TRAN" != mmc && "$DEV" != /dev/mmcblk* && "$FORCE" != 1 ]]; then
		die "$DEV is not a removable disk (RM=$RM TRAN=${TRAN:-?}) — use --force only if you are sure it is the SD card"
	fi
	TARGET="$DEV"
fi

echo "================ DigiSpot SD card writer ================"
if [[ -n "$DEV" ]]; then
	echo "Card   : $DEV"
	lsblk -o NAME,MODEL,SIZE,TRAN,RM,LABEL,MOUNTPOINT "$DEV" | sed 's/^/         /'
else
	echo "Target : $TARGET (test file)"
fi
echo "Image  : $IMG ($(du -h "$IMG" | cut -f1))"
echo "Settings for first boot:"
describe_settings
if [[ -n "$DEV" ]]; then
	echo "ALL DATA ON $DEV WILL BE DESTROYED."
	echo "========================================================="
	if [[ "$YES" != 1 ]]; then
		read -r -p "Type YES to write the card: " ans
		[[ "$ans" == "YES" ]] || die "aborted (nothing written)"
	fi
	unmount_all || die "cannot unmount every partition of $DEV — close any open files on it and try again"
fi

# ---- unpack the image --------------------------------------------------------------
FREE_KB="$(df -Pk "$TMP" | awk 'NR==2 {print $4}')"
[[ "$FREE_KB" =~ ^[0-9]+$ && "$FREE_KB" -gt 1100000 ]] \
	|| die "not enough free space in $(dirname "$TMP") to unpack the image (needs about 1.1 GB; set TMPDIR to another folder)"
P="$TMP/payload"
mkdir -p "$P"
echo "==> Unpacking $IMG"
zstd -dc "$IMG" | tar -C "$P" --no-same-owner -xf - || die "the image file is damaged or incomplete: download it again"
for f in boot.vfat rootfs.squashfs digispot.layout.json digispot.release config/config.ini; do
	[[ -f "$P/$f" ]] || die "not a DigiSpot image (no $f): $IMG"
done
[[ -d "$P/plugins" ]] || die "not a DigiSpot image (no plugins/): $IMG"
# flash-sd.sh drops loose .sqfs files from /plugins; so do we.
rm -f "$P"/plugins/*.sqfs

# Geometry from digispot.layout.json (same arithmetic as flash-sd.sh and the
# Windows writer): 1 MiB gap, boot, core-a, core-b, then an extended
# partition holding plugins and config (each logical one 1 MiB after its EBR).
GEO="$(python3 - "$P/digispot.layout.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
size = {p["name"]: p.get("size_mib", 0) for p in d["partitions"]}
for n in ("boot", "core-a", "core-b", "plugins"):
    if size.get(n, 0) <= 0:
        sys.exit("layout: no " + n)
s = lambda m: m * 2048
gap = 2048
end = d.get("layout_mib", 4096) * 2048
boot, core, plug = s(size["boot"]), s(size["core-a"]), s(size["plugins"])
ext_start = gap + boot + 2 * core
ext = end - gap - boot - 2 * core
plug_start = ext_start + gap
cfg_start = plug_start + plug + gap
cfg = ext_start + ext - cfg_start
if cfg < 64 * 2048:
    sys.exit("layout too tight for plugins + config")
print(int(d["disk_signature"], 16), d.get("min_disk_bytes", 0), end * 512, boot, core, ext, plug, cfg_start, cfg)
PY
)" || die "the image's digispot.layout.json is not usable"
read -r SIG MIN_BYTES END_BYTES BOOT_S CORE_S EXT_S PLUG_S CFG_START CFG_S <<<"$GEO"
BOOT_OFF=$((2048 * 512)); CORE_A_OFF=$((BOOT_OFF + BOOT_S * 512)); CORE_B_OFF=$((CORE_A_OFF + CORE_S * 512))
EXT_START=$((2048 + BOOT_S + 2 * CORE_S)); PLUG_OFF=$(((EXT_START + 2048) * 512)); CFG_OFF=$((CFG_START * 512))
(( $(stat -c%s "$P/boot.vfat") <= BOOT_S * 512 )) || die "boot.vfat is larger than its partition"
(( $(stat -c%s "$P/rootfs.squashfs") <= CORE_S * 512 )) || die "rootfs.squashfs is larger than its partition"
VERSION_STR="$(sed -n 's/^version=//p' "$P/digispot.release")"

if [[ -n "$TARGET_FILE" ]]; then
	[[ -e "$TARGET" ]] || : >"$TARGET"
	(( $(stat -c%s "$TARGET") >= END_BYTES )) || truncate -s "$END_BYTES" "$TARGET"
	DISK_BYTES="$(stat -c%s "$TARGET")"
else
	DISK_BYTES="$(blockdev --getsize64 "$DEV")"
fi
NEED=$(( END_BYTES > MIN_BYTES ? END_BYTES : MIN_BYTES ))
(( DISK_BYTES >= NEED )) || die "the card is too small: DigiSpot needs at least $((NEED / 1000000)) MB"

mib() { echo "$(( $1 / 2048 )) MiB"; }
echo "    DigiSpot $VERSION_STR"
echo "    boot $(mib "$BOOT_S") · system slots 2 × $(mib "$CORE_S") · plugins $(mib "$PLUG_S") · config $(mib "$CFG_S")"

# ---- write ---------------------------------------------------------------------------
# The partition table goes on LAST: until then the card has no partitions, so
# a desktop cannot auto-mount anything on it half-way.
wr() { # wr <file> <byte offset>
	dd if="$1" of="$TARGET" bs=4M iflag=fullblock oflag=seek_bytes seek="$2" conv=notrunc,fsync status=progress
}
echo "==> [1/7] Clearing the old partition table"
dd if=/dev/zero of="$TARGET" bs=1M count=1 conv=notrunc,fsync status=none
if [[ -n "$DEV" ]]; then blockdev --rereadpt "$DEV" 2>/dev/null || true; fi
echo "==> [2/7] Boot partition ← boot.vfat ($(du -h "$P/boot.vfat" | cut -f1)) at $((BOOT_OFF >> 20)) MiB"
wr "$P/boot.vfat" "$BOOT_OFF"
echo "==> [3/7] System slot A ← rootfs.squashfs ($(du -h "$P/rootfs.squashfs" | cut -f1)) at $((CORE_A_OFF >> 20)) MiB"
wr "$P/rootfs.squashfs" "$CORE_A_OFF"
echo "==> [4/7] System slot B ← rootfs.squashfs at $((CORE_B_OFF >> 20)) MiB"
wr "$P/rootfs.squashfs" "$CORE_B_OFF"
echo "==> [5/7] Plugins partition (ext2) ← $(find "$P/plugins" -type f | wc -l) files, $(du -sh "$P/plugins" | cut -f1), at $((PLUG_OFF >> 20)) MiB"
mke2fs -q -F -t ext2 -L plugins -d "$P/plugins" -E offset="$PLUG_OFF",nodiscard "$TARGET" "$((PLUG_S / 2))k" \
	|| die "could not create the plugins filesystem"
echo "==> [6/7] Config partition (ext2) ← $(find "$P/config" -type f | wc -l) files, at $((CFG_OFF >> 20)) MiB"
mke2fs -q -F -t ext2 -L config -d "$P/config" -E offset="$CFG_OFF",nodiscard "$TARGET" "$((CFG_S / 2))k" \
	|| die "could not create the config filesystem"
sync

# ---- verify --------------------------------------------------------------------------
# fsck_region <byte offset> <bytes> <name>: e2fsck -fn on a region of the card.
fsck_region() {
	local dev rc
	if [[ -n "$DEV" ]]; then
		dev="$(losetup --find --show --read-only --offset "$1" --sizelimit "$2" "$TARGET")" || die "losetup failed"
		rc=0; e2fsck -fn "$dev" >/dev/null 2>&1 || rc=$?
		losetup -d "$dev"
	else
		dd if="$TARGET" of="$TMP/fsck.img" bs=1M iflag=skip_bytes,count_bytes skip="$1" count="$2" status=none
		rc=0; e2fsck -fn "$TMP/fsck.img" >/dev/null 2>&1 || rc=$?
		rm -f "$TMP/fsck.img"
	fi
	[[ "$rc" == 0 ]] || die "verify FAILED: the $3 filesystem on the card is damaged — the card may be faulty"
}
if [[ "$VERIFY" == 1 ]]; then
	need sha256sum; need e2fsck
	echo "==> Verifying"
	if [[ -n "$DEV" ]]; then blockdev --flushbufs "$DEV"; fi
	for chk in "boot.vfat $BOOT_OFF boot" "rootfs.squashfs $CORE_A_OFF slot-A" "rootfs.squashfs $CORE_B_OFF slot-B"; do
		read -r f off name <<<"$chk"
		size="$(stat -c%s "$P/$f")"
		want="$(sha256sum <"$P/$f" | cut -d' ' -f1)"
		have="$(dd if="$TARGET" bs=4M iflag=skip_bytes,count_bytes skip="$off" count="$size" status=none | sha256sum | cut -d' ' -f1)"
		[[ "$have" == "$want" ]] || die "verify FAILED: $name differs from the image — the card may be faulty"
		echo "    $name OK"
	done
	fsck_region "$PLUG_OFF" "$((PLUG_S * 512))" plugins; echo "    plugins OK (e2fsck)"
	fsck_region "$CFG_OFF" "$((CFG_S * 512))" config; echo "    config OK (e2fsck)"
fi

# ---- first-boot files on the FAT boot partition --------------------------------------
FILES=()
if [[ -n "$CONFIG_NAME" ]]; then
	cp "$CONFIG" "$TMP/$CONFIG_NAME"
	chmod 0600 "$TMP/$CONFIG_NAME"
	FILES+=("$TMP/$CONFIG_NAME")
fi
if [[ -f "$SETUP" ]]; then FILES+=("$SETUP"); fi
if [[ -n "$HOSTS_TAR" ]]; then FILES+=("$HOSTS_TAR"); fi
if [[ ${#FILES[@]} -gt 0 ]]; then
	if [[ -n "$TARGET_FILE" ]]; then
		need mcopy
		for f in "${FILES[@]}"; do
			echo "==> Boot partition ← $(basename "$f")"
			MTOOLS_SKIP_CHECK=1 mcopy -o -i "$TARGET@@$BOOT_OFF" "$f" "::/$(basename "$f")"
		done
	else
		LOOP="$(losetup --find --show --offset "$BOOT_OFF" --sizelimit "$((BOOT_S * 512))" "$TARGET")" \
			|| die "losetup failed — the image is written, but the settings are not"
		mkdir -p "$MNT"
		if ! mount -t vfat "$LOOP" "$MNT"; then
			losetup -d "$LOOP"
			die "cannot mount the boot partition — the image is written, but the settings are not"
		fi
		for f in "${FILES[@]}"; do
			echo "==> Boot partition ← $(basename "$f")"
			cp "$f" "$MNT/$(basename "$f")"
		done
		sync
		umount "$MNT"
		losetup -d "$LOOP"
	fi
fi

# ---- partition table (last) ----------------------------------------------------------
echo "==> [7/7] Partition table (MBR, signature $(printf '0x%08x' "$SIG")): boot, slot A, slot B, plugins, config"
# sfdisk's notes ("Partition #N contains a … signature") are expected here: shown only on failure.
if ! sfdisk --quiet --wipe never --wipe-partitions never --no-reread --no-tell-kernel "$TARGET" >/dev/null 2>"$TMP/sfdisk.log" <<PARTS
label: dos
label-id: $(printf '0x%08x' "$SIG")
unit: sectors
sector-size: 512

start=2048, size=${BOOT_S}, type=c, bootable
size=${CORE_S}, type=83
size=${CORE_S}, type=83
size=${EXT_S}, type=5
size=${PLUG_S}, type=83
type=83
PARTS
then
	cat "$TMP/sfdisk.log" >&2
	die "could not write the partition table"
fi
sync
if [[ -n "$DEV" ]]; then
	blockdev --rereadpt "$DEV" 2>/dev/null || { command -v partprobe >/dev/null && partprobe "$DEV"; } || true
fi

echo "==> Done."
if [[ -n "$DEV" ]]; then
	echo "    Remove the card, put it in the Pi and power on."
	if [[ -n "$SSID" ]]; then
		echo "    The node joins \"$SSID\": open http://${HOSTNAME_OPT:-digispot}.local/ (it may take a minute)."
	else
		echo "    Join the Wi-Fi network \"DigiSpot\" from a phone or PC to set it up."
	fi
fi
