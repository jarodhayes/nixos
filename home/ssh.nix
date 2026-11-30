{ lib, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      #### Work
      # Workstation
      "jarod-pdxa" = {
        User = "jarod";
        HostName = "10.217.140.25";
        ForwardAgent = true;
        DynamicForward = 30792;
      };

      # Nexcess
      "${lib.concatStringsSep " " [
        "phytoextractum.com"
        "phyto"
        "staging.phytoextractum.com"
        "phyto-staging"
      ]}" =
        {
          HostName = "nexcess.pdxaromatics.cloud";
          MACs = "hmac-sha2-512";
          ForwardAgent = true;
          IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/admin@pdxaromatics.com-2025-05-07.pub";
          IdentitiesOnly = true;
        };
      "phytoextractum.com phyto" = {
        User = "a2e45cbd_7";
      };
      "staging.phytoextractum.com phyto-staging" = {
        User = "aad15e43_7";
      };
      # Liquid Web
      "${lib.concatStringsSep " " [
        "krakenkratom.com"
        "kraken"
        "left-coast-kratom.com"
        "lck"
        "krkn.coffee"
      ]}" =
        {
          HostName = "liquidweb.pdxaromatics.cloud";
          Port = 522;
          IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/admin@pdxaromatics.com-2025-05-07.pub";
          IdentitiesOnly = true;
        };
      "krakenkratom.com kraken" = {
        User = "kraken";
      };
      "left-coast-kratom.com lck" = {
        User = "leftcoastkratom";
      };
      "krkn.coffee" = {
        User = "krkncfe";
      };
      # Linode
      "linode.pdxaromatics.cloud linode linode-vpn" = {
        HostName = "linode.pdxaromatics.cloud";
        User = "pdxa";
        IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/admin@pdxaromatics.com-2025-05-07.pub";
        IdentitiesOnly = true;
      };
      # NAS
      "truenas.pdxaromatics.internal nas truenas" = {
        HostName = "truenas.pdxaromatics.internal";
        User = "jarod";
        IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/jarod@jarodhayes.net-2025-08-31.pub";
        IdentitiesOnly = true;
      };
      # Hetzner
      "${lib.concatStringsSep " " [
        "bastion.pdxaromatics.cloud"
        "bastion"
        "prod*"
        "prod*.pdxaromatics.cloud"
      ]}" =
        {
          User = "jarod";
          IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/jarod@jarodhayes.net-2025-08-31.pub";
          IdentitiesOnly = true;
        };
      "bastion" = {
        HostName = "bastion.pdxaromatics.cloud";
      };
      "prod1" = {
        HostName = "prod1.pdxaromatics.cloud";
      };
      "prod2" = {
        HostName = "prod2.pdxaromatics.cloud";
      };
      "prod3" = {
        HostName = "prod3.pdxaromatics.cloud";
      };

      #### Home
      # Homebot
      "homebot" = {
        HostName = "10.147.17.64";
        User = "jarod";
        IdentityFile = "~/Nextcloud/Documents/KeePass/pubkeys/jarod@jarodhayes.net-2025-08-31.pub";
        DynamicForward = 51080;
        IdentitiesOnly = true;
      };
      ### Defaults
      "*" = {
        ForwardAgent = false;
        AddKeysToAgent = "no";
        Compression = false;
        ServerAliveInterval = 15;
        ServerAliveCountMax = 4;
        HashKnownHosts = false;
        UserKnownHostsFile = "~/.ssh/known_hosts";
        ControlMaster = "no";
        ControlPath = "~/.ssh/master-%r@%n:%p";
        ControlPersist = "no";
        SetEnv = {
          TERM = "xterm-256color";
        };
      };
    };
  };
}
