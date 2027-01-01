{pkgs, ...}: {
  # Tiling-WM configs are disabled while on GNOME. Files are kept; uncomment to re-enable.
  imports = [
    # ./hyprland
    # ./swaylock.nix
    # ./swayidle.nix

    # ./waybar.nix
    # ./mako.nix
    # ./tofi.nix
  ];

  home.packages = with pkgs; [
    imv
    slurp
    waypipe
    wf-recorder
    wl-clipboard
    # cliphist # clipboard history for Hyprland/Sway; Vicinae handles it on GNOME
  ];
  # Hyprland/wlroots portals; GNOME provides its own.
  # xdg.portal = {
  #   enable = true;
  #   configPackages = with pkgs; [
  #     xdg-desktop-portal
  #     xdg-desktop-portal-hyprland
  #     xdg-desktop-portal-wlr
  #   ];
  #   extraPortals = with pkgs; [
  #     xdg-desktop-portal
  #     xdg-desktop-portal-hyprland
  #     xdg-desktop-portal-wlr
  #   ];
  # };

  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = 1;
    LIBSEAT_BACKEND = "logind";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    XDG_SESSION_TYPE = "wayland";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_CACHE_HOME = "$HOME/.cache";
  };
}
