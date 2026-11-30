# Secrets

This lists every secret this configuration uses, where it lives and what it does.
No secret values are stored in this repo. Nix refers to secret files by path, as plain
strings, so their contents never get copied into the Nix store. Each file has to be put
in place by hand before running `nixos-rebuild switch`. If one is missing, the build
still succeeds and only the service that needs it fails at runtime.

## Secret files you put in place

| File | Owner / mode | Used by | What it is |
|---|---|---|---|
| `/etc/secrets/cloudflared/token` | root:root 0600 | `cloudflared-tunnel` ([cloudflared.nix](modules/network/cloudflared.nix)) | Cloudflare Tunnel token. systemd passes it in with `LoadCredential`, so the service runs as a throwaway user without reading the file directly. Anyone with it can run the tunnel. |
| `/etc/secrets/containers/quay.io-token` | root:root 0600 | `docker-caddy` ([containers.nix](modules/services/containers.nix)) | Password for the quay.io robot account `jarodpdxa+jarod-workstation`, used by `docker login` before the image is pulled. |
| `/etc/secrets/containers/caddy.env` | root:root 0600 | `caddy` container | Caddy's environment variables. The `use_tls_acme_cloudflare` import suggests it holds a Cloudflare API token for issuing certificates through DNS. |
| `/etc/secrets/containers/unifi.env` | root:root 0600 | `unifi` container | The MongoDB username and password the UniFi controller connects with. |
| `/etc/secrets/containers/unifi-db.env` | root:root 0600 | `unifi-db` container, [init-mongo.sh](containers/unifi/init-mongo.sh) | Mongo root login plus `MONGO_USER`, `MONGO_PASS`, `MONGO_DBNAME` and `MONGO_AUTHSOURCE`. The init script only reads these the first time the database is created, to set up the UniFi user. They must match `unifi.env`. |
| `/etc/netbird/setup-key` | root:root 0400 | `netbird-pdxa` ([netbird.nix](modules/network/netbird.nix)) | NetBird setup key that enrolls this machine in the pdxa network. It's only needed for the first login. |
| `/etc/wireguard/home.key` | root:root (folder is 0700) | `wireguard-wg-home` ([wireguard.nix](modules/network/wireguard.nix)) | This machine's WireGuard private key for the tunnel to the Firewalla. |
| `~/.config/syncthing-gui-password` | jarod:jarod 0600 | `syncthing-init` ([syncthing.nix](home/syncthing.nix)) | Password for the Syncthing web GUI. |
| `~/.config/rclone/rclone.conf` | root:jarod 0600 | `~/Drive` mount ([rclone-drive.nix](modules/services/rclone-drive.nix)) | rclone remote `google-drive:`, with the Google Drive login tokens. The mount runs as root, so the root owner is fine for it, but `rclone config` can't be run on this file as jarod. |

## Setting up a new machine

The files in the first table must exist before `nixos-rebuild switch`.

```sh
sudo install -d -m 0700 /etc/secrets /etc/secrets/cloudflared /etc/secrets/containers
sudo install -m 0600 <token>         /etc/secrets/cloudflared/token
sudo install -m 0600 <quay token>    /etc/secrets/containers/quay.io-token
sudo install -m 0600 <caddy env>     /etc/secrets/containers/caddy.env
sudo install -m 0600 <unifi env>     /etc/secrets/containers/unifi.env
sudo install -m 0600 <unifi-db env>  /etc/secrets/containers/unifi-db.env
sudo install -D -m 0400 <setup key>  /etc/netbird/setup-key
sudo install -D -m 0600 <wg key>     /etc/wireguard/home.key
install -m 0600 <password>           ~/.config/syncthing-gui-password
```

Or restore everything at once from an export made on the old machine (this also
covers `rclone.conf`). The export contains every secret, so keep it somewhere
encrypted and never in this repo:

```sh
sudo ./scripts/export-secrets.sh > /somewhere/safe/restore-secrets.sh   # old machine
sudo bash restore-secrets.sh                                             # new machine
```

The `.gitignore` excludes `secrets/`, `*.env` and `*token*` as a backstop. Still,
keep secret files outside `/etc/nixos`.
