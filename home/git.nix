{ ... }:

{
  programs.git = {
    enable = true;
    ignores = [ "/.claude" ];
    settings = {
      user = {
        email = "jarod@jarodhayes.net";
        name = "Jarod Hayes";
      };
    };
  };
}
