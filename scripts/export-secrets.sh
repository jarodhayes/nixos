#!/usr/bin/env bash
# Print a self-contained restore script with every secret from SECRETS.md embedded.
#
#   sudo ./scripts/export-secrets.sh > /somewhere/safe/restore-secrets.sh
#   sudo bash restore-secrets.sh            # on the new machine
#
# The output CONTAINS SECRETS in plain base64. Keep it out of this repo and
# store it somewhere encrypted (e.g. as a KeePass attachment).
set -euo pipefail

user=jarod

if [[ $EUID -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi
home=$(getent passwd "$user" | cut -d: -f6)

files=(
  /etc/secrets/cloudflared/token
  /etc/secrets/containers/quay.io-token
  /etc/secrets/containers/caddy.env
  /etc/secrets/containers/unifi.env
  /etc/secrets/containers/unifi-db.env
  /etc/netbird/setup-key
  /etc/wireguard/home.key
  "$home/.config/syncthing-gui-password"
  "$home/.config/rclone/rclone.conf"
)

missing=()
for f in "${files[@]}"; do
  [[ -f $f ]] || missing+=("$f")
done
if ((${#missing[@]})); then
  printf 'Missing, not exporting:\n' >&2
  printf '  %s\n' "${missing[@]}" >&2
  exit 1
fi

# Parent directories, parents before children, so they are recreated with the
# same mode and owner. /etc/secrets is included since it is two levels up.
mapfile -t dirs < <(
  { echo /etc/secrets; for f in "${files[@]}"; do dirname "$f"; done; } | sort -u
)

cat <<HEADER
#!/usr/bin/env bash
# Secrets restore for $(hostname), generated $(date -Is).
# CONTAINS SECRETS. Run as root on the target machine: sudo bash <this file>
set -euo pipefail
[[ \$EUID -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
umask 077

# Create a directory (mode, owner) only if it does not exist yet.
dir() { [[ -d \$1 ]] || install -d -m "\$2" -o "\${3%:*}" -g "\${3#*:}" "\$1"; }

# Write stdin (base64) to a file atomically with the given mode and owner.
put() {
  local tmp
  tmp=\$(mktemp "\$1.XXXXXX")
  base64 -d > "\$tmp"
  chmod "\$2" "\$tmp"
  chown "\$3" "\$tmp"
  mv -f "\$tmp" "\$1"
  echo "restored \$1" >&2
}

HEADER

for d in "${dirs[@]}"; do
  printf 'dir %q %s %s\n' "$d" "$(stat -c '%a' "$d")" "$(stat -c '%U:%G' "$d")"
done
echo

for f in "${files[@]}"; do
  printf "put %q %s %s <<'__SECRET__'\n" "$f" "$(stat -c '%a' "$f")" "$(stat -c '%U:%G' "$f")"
  base64 -w 76 "$f"
  printf '__SECRET__\n\n'
done

echo "echo 'All secrets restored.' >&2"
