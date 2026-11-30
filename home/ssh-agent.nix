{ ... }:

{
  services.ssh-agent = {
    enable = true;
    socket = "ssh-agent.socket";
  };
}
