# Google Drive mounted at ~/Drive via rclone (needs `rclone` on the system PATH, see core/shell.nix).
{ ... }:

{
  fileSystems."/home/jarod/Drive" = {
    device = "google-drive:/";
    fsType = "rclone";
    options = [
      "nodev"
      "nofail"
      "allow_other"
      "args2env"
      "config=/home/jarod/.config/rclone/rclone.conf"
    ];
  };
}
