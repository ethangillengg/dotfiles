{config, ...}: let
  wifi = id: ssid: {
    connection = {
      inherit id;
      type = "wifi";
    };
    wifi = {
      inherit ssid;
      mode = "infrastructure";
    };
    wifi-security = {
      key-mgmt = "wpa-psk";
      psk = "$" + id;
    };
    ipv4.method = "auto";
    ipv6.method = "auto";
  };
in {
  # Wireless secrets stored through sops (KEY=passphrase lines)
  sops.secrets.wireless = {
    sopsFile = ../secrets.yaml;
  };

  networking.networkmanager = {
    enable = true;
    ensureProfiles = {
      environmentFiles = [config.sops.secrets.wireless.path];
      profiles = {
        FBI = wifi "FBI" "FBI Recruitment Van";
        MIGNET = wifi "MIGNET" "MIGNET";
        NOKIA7A02 = wifi "NOKIA7A02" "NOKIA-7A02";
        HOTSPOT = wifi "HOTSPOT" "Ethan-OnePlus";
        bill_wi_science_fi = wifi "bill_wi_science_fi" "bill wi the science fi_5G-2";
        eduroam = {
          connection = {
            id = "eduroam";
            type = "wifi";
          };
          wifi = {
            ssid = "eduroam";
            mode = "infrastructure";
          };
          wifi-security.key-mgmt = "wpa-eap";
          "802-1x" = {
            eap = "peap";
            phase2-auth = "mschapv2";
            identity = "ethan.gill@ucalgary.ca";
            password = "$EDUROAM";
          };
          ipv4.method = "auto";
          ipv6.method = "auto";
        };
      };
    };
  };

  users.users.ethan.extraGroups = ["networkmanager"];
}
