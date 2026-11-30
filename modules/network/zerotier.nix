{ ... }:

{
  # The service also puts zerotier-cli on the PATH
  services.zerotierone = {
    enable = true;
    joinNetworks = [ "9bee8941b5265363" ];
  };
}
