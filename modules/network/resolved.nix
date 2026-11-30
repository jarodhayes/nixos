# systemd-resolved for DNS; required by Netbird and used by the WireGuard split-DNS setup.
{ ... }:

{
  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        FallbackDNS = [
          "1.1.1.1"
          "1.0.0.1"
        ];
      };
    };
  };
}
