# The agent itself runs from home-manager (home/ssh-agent.nix). home-manager only
# exports SSH_AUTH_SOCK in shell startup files, so also set it via /etc/profile
# for the graphical session and apps launched from it.
{ ... }:

{
  # Only set SSH_AUTH_SOCK when not already provided (e.g. by ForwardAgent)
  environment.extraInit = ''
    if [ -z "$SSH_AUTH_SOCK" ]; then
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
    fi
  '';
}
