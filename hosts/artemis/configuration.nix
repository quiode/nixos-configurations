{config, ...}: {
  modules = {
    services = {
      zfs = {
        enable = true;
        pools = ["hdd"];
      };

      nvidia = {
        enable = true;
        branch = "legacy_580"; # GTX 1070 (Pascal)
      };
    };

    bundles = {
      gaming = {
        enable = true;
        users = config.modules.users.main;
      };

      photography.enable = true;
    };

    desktop = {
      enable = true;
      users = config.modules.users.main;
    };

    users.quio = {
      enable = true;
      main = true;
    };
  };

  networking.hostId = "0c861852"; # for zfs
}
