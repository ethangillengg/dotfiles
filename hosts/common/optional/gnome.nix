{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gnomeExtensions.blur-my-shell
    gnomeExtensions.just-perfection
    gnomeExtensions.arc-menu
    gnomeExtensions.forge
    gnomeExtensions.vicinae
    gnomeExtensions.user-themes
    vicinae
    # xdg-desktop-portal-wlr # wlroots-only portal, not used on GNOME
    # rofi # replaced by vicinae
    # gtk-engine-murrine
    sassc
    gnome-themes-extra
    gruvbox-gtk-theme
    refine
  ];
  # Run the Vicinae server in the background so `vicinae open` works
  systemd.packages = [pkgs.vicinae];
  systemd.user.services.vicinae.wantedBy = ["graphical-session.target"];

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };

  # services.xserver = {
  #   enable = true;
  #   xkb.layout = "us";
  #   xkb.variant = "";
  # };

  services.displayManager.gdm.enable = true;
  services.displayManager.gdm.autoSuspend = false;
  services.desktopManager.gnome.enable = true;
}
