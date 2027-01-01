{
  lib,
  appimageTools,
  fetchurl,
  makeWrapper,
  pname ? "fastecu",
  desktopName ? "FastECU",
  version ? "0.1.0-beta.7",
  hash ? "sha256-g32qaxqjoDdAIaPx+W+cXacDZxGGaSn6sjK3bx7iCA8=",
}: let
  src = fetchurl {
    url = "https://github.com/miikasyvanen/FastECU/releases/download/${version}/FastECU-${version}-linux-x86_64.AppImage";
    inherit hash;
  };

  contents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;

    nativeBuildInputs = [makeWrapper];

    extraPkgs = pkgs: [pkgs.libusb1 pkgs.libftdi1];

    extraInstallCommands = ''
      wrapProgram $out/bin/${pname} --set QT_QPA_PLATFORM xcb

      # Desktop entry + icons, if the AppImage ships them
      # Not named fastecu.desktop: ~/.local/share/applications/fastecu.desktop
      # (NoDisplay=true, from the FastECU NextGen AppImage) would hide it
      install -Dm444 ${contents}/fastecu.desktop $out/share/applications/${pname}-nix.desktop
      substituteInPlace $out/share/applications/*.desktop \
        --replace-quiet 'Exec=AppRun' 'Exec=${pname}' \
        --replace-quiet 'Exec=FastECU' 'Exec=${pname}' \
        --replace-fail 'Name=FastECU' 'Name=${desktopName}' \
        --replace-fail 'Icon=fastecu' 'Icon=${pname}'
      if [ -d ${contents}/usr/share/icons ]; then
        cp -r --no-preserve=mode ${contents}/usr/share/icons $out/share/icons
        # Icon named after pname so versions can be installed side by side
        if [ "${pname}" != fastecu ]; then
          find $out/share/icons -name fastecu.png -execdir mv {} ${pname}.png \;
        fi
      fi
    '';

    meta = {
      description = "Open-source ECU flashing and tuning tool";
      homepage = "https://github.com/miikasyvanen/FastECU";
      mainProgram = pname;
      platforms = ["x86_64-linux"];
    };
  }
