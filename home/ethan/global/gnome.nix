{pkgs, ...}: {
  dconf.settings = {
    "org/gnome/desktop/input-sources" = {
      xkb-options = ["caps:escape"];
    };
    "org/gnome/shell" = {
      enabled-extensions = with pkgs; [
        # Put UUIDs of extensions that you want to enable here.
        # If the extension you want to enable is packaged in nixpkgs,
        # you can easily get its UUID by accessing its extensionUuid
        # field (look at the following example).
        # pkgs.gnomeExtensions.gsconnect.extensionUuid

        gnomeExtensions.blur-my-shell.extensionUuid
        gnomeExtensions.just-perfection.extensionUuid
        gnomeExtensions.arc-menu.extensionUuid
        gnomeExtensions.forge.extensionUuid
        gnomeExtensions.vicinae.extensionUuid
        gnomeExtensions.user-themes.extensionUuid

        # ...
      ];
    };
    # Just Perfection animation speed: 0 off, 1 default, 2 almost none, 3 fastest (0.2x), 4 faster (0.6x)
    "org/gnome/shell/extensions/just-perfection" = {
      animation = 2;
    };
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      enable-hot-corners = false;
    };
    "org/gtk/settings/file-chooser" = {
      clock-format = "24h";
    };
    "org/gnome/mutter" = {
      dynamic-workspaces = false;
      overlay-key = ""; # don't open the overview when Super is tapped
    };
    "org/gnome/desktop/wm/preferences" = {
      num-workspaces = 6;
    };
    "org/gnome/desktop/wm/keybindings" = {
      close = ["<Super>w"];
      switch-to-workspace-left = ["<Super>bracketleft" "<Alt>bracketleft"];
      switch-to-workspace-right = ["<Super>bracketright" "<Alt>bracketright"];
      move-to-workspace-left = ["<Shift><Super>bracketleft"];
      move-to-workspace-right = ["<Shift><Super>bracketright"];
      switch-to-workspace-1 = ["<Super>1" "<Alt>1"];
      move-to-workspace-1 = ["<Shift><Super>1"];
      switch-to-workspace-2 = ["<Super>2" "<Alt>2"];
      move-to-workspace-2 = ["<Shift><Super>2"];
      switch-to-workspace-3 = ["<Super>3" "<Alt>3"];
      move-to-workspace-3 = ["<Shift><Super>3"];
      switch-to-workspace-4 = ["<Super>4" "<Alt>4"];
      move-to-workspace-4 = ["<Shift><Super>4"];
      switch-to-workspace-5 = ["<Super>5" "<Alt>5"];
      move-to-workspace-5 = ["<Shift><Super>5"];
      switch-to-workspace-6 = ["<Super>6" "<Alt>6"];
      move-to-workspace-6 = ["<Shift><Super>6"];
      # Alt+Tab cycles individual windows instead of grouped apps
      switch-applications = [];
      switch-applications-backward = [];
      switch-windows = ["<Alt>Tab"];
      switch-windows-backward = ["<Shift><Alt>Tab"];
      # Free Super+Space / Alt+Space for Vicinae (input switching is handled by fcitx5)
      switch-input-source = ["XF86Keyboard"];
      switch-input-source-backward = [];
      activate-window-menu = [];
    };
    # Show windows from all workspaces in the switchers
    "org/gnome/shell/window-switcher" = {
      current-workspace-only = false;
    };
    "org/gnome/shell/app-switcher" = {
      current-workspace-only = false;
    };
    # Free up Super+N (GNOME binds these to launching dash/favorite apps by default)
    "org/gnome/shell/keybindings" = {
      switch-to-application-1 = [];
      switch-to-application-2 = [];
      switch-to-application-3 = [];
      switch-to-application-4 = [];
      switch-to-application-5 = [];
      switch-to-application-6 = [];
      switch-to-application-7 = [];
      switch-to-application-8 = [];
      switch-to-application-9 = [];
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/"
      ];
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding = "<Super>Return";
      command = "wezterm";
      name = "start terminal";
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
      binding = "<Super>space";
      command = "vicinae open";
      name = "Vicinae";
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3" = {
      binding = "<Alt>space";
      command = "vicinae open";
      name = "Vicinae (Alt)";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
      binding = "<Super>y";
      command = "vicinae deeplink vicinae://launch/clipboard/history";
      name = "Vicinae Clipboard History";
    };
  };
}
