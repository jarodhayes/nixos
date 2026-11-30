{ config, ... }:

{
  services.syncthing = {
    enable = true;

    guiCredentials = {
      username = config.home.username;
      passwordFile = "${config.xdg.configHome}/syncthing-gui-password";
    };

    settings = {
      gui = {
        metricsWithoutAuth = false;
        theme = "dark";
      };

      options = {
        globalAnnounceEnabled = true;
        relaysEnabled = false;
        localAnnounceEnabled = true;
        startBrowser = false;
        urAccepted = -1;
        crashReportingEnabled = false;
      };

      devices = {
        "syncthing.jarodhayes.net" = {
          id = "MXUKJ4J-T4ME7HN-KOOFDXE-STG5WJV-2R5W4Y3-K7TXCFX-YKXCL5Q-ETWC5A6";
          name = "syncthing.jarodhayes.net";
          compression = "always";
          autoAcceptFolders = true;
        };

        "jarod-xps" = {
          id = "Y3XVFTB-RZEBTWA-OYDNE5Y-QEEJZK2-V332BRM-NCDF27Z-2PI5OTR-FQ3LWAW";
          name = "jarod-xps";
          compression = "always";
          autoAcceptFolders = true;
        };

        "jarod-laptop" = {
          id = "XOKJ5D4-22PWMTE-PVGCQMH-MERVSW6-FGMYFCP-IZ6ULYS-JULTEFZ-3ZISXQE";
          name = "jarod-laptop";
          compression = "always";
          autoAcceptFolders = true;
        };
      };

      folders = {
        "Desktop" = {
          id = "wnu4a-bmxkk";
          path = "${config.home.homeDirectory}/Sync/Desktop";
          devices = [
            "jarod-laptop"
            "jarod-xps"
            "syncthing.jarodhayes.net"
          ];
          ignorePatterns = [
            "(?d)nohup.out"
            "(?d)desktop.ini"
            "(?d)*.lnk"
          ];
          versioning = {
            type = "trashcan";
            params = {
              cleanoutDays = "2";
            };
          };
        };

        "Work" = {
          id = "baoix-xdvru";
          path = "${config.home.homeDirectory}/Sync/Work";
          devices = [
            "jarod-xps"
          ];
          ignorePatterns = [
            "(?d)nohup.out"
            "(?d)desktop.ini"
            "(?d)*.lnk"
            "(?d)node_modules/"
            "(?d)vendor/"
            "(?d)src-tauri/target/"
            "/dev-site-manager/sites"
            "/dev-site-manager/upstreams"
            "/phytoextractum/magento/pub/static"
            "/phytoextractum/magento/var/*.lock"
            "/phytoextractum/magento/var/cache"
            "/phytoextractum/magento/var/composer_home/cache"
            "/phytoextractum/magento/var/import_history"
            "/phytoextractum/magento/var/log"
            "/phytoextractum/magento/var/page_cache"
            "/phytoextractum/magento/var/report"
            "/phytoextractum/magento/var/session"
            "/phytoextractum/magento/var/tmp"
            "/phytoextractum/magento/var/view_preprocessed"
            "/phytoextractum/volumes"
            "/nixos-hosts/var"
            "/site-manager/sites"
            "/site-manager/upstreams"
          ];
          versioning = {
            type = "trashcan";
            params = {
              cleanoutDays = "2";
            };
          };
        };
      };
    };
  };
}
