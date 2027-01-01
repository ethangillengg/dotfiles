{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    # ./network-fs.nix

    ../common
    ../common/optional/gnome.nix
    ../common/optional/steam.nix
    ../common/optional/desktop
    ../common/optional/laptop.nix
    ../common/optional/distributed-builds.nix
    ../common/optional/x11-no-suspend.nix
    # ../common/optional/greetd.nix
    ../common/optional/quietboot.nix
    ../common/optional/wireless.nix
    ../common/optional/touchpad-fix.nix
  ];
  networking.hostName = "thinkpad";
  # nzxt cache: LAN when reachable, otherwise Tailscale
  networking.hosts."127.0.0.3" = ["nix.mignet.duckdns.org"];
  services.nginx = {
    enable = true;
    streamConfig = ''
      upstream nzxt_cache {
        server 192.168.68.255:443 max_fails=1 fail_timeout=30s;
        server 100.113.35.34:443 backup;
      }
      server {
        listen 127.0.0.3:443;
        proxy_connect_timeout 1s;
        proxy_pass nzxt_cache;
      }
    '';
  };
  services.blueman.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.ethan.extraGroups = ["dialout"];

  # Enable CUPS to print documents.
  services.printing.enable = true;

  home-manager.users.ethan = import ../../home/ethan/thinkpad.nix;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "22.11"; # Did you read the comment?
}
