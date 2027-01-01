{
  lib,
  appimageTools,
  fetchurl,
  makeWrapper,
}: let
  pname = "fastecu";
  version = "0.1.0-beta.9";

  src = fetchurl {
    url = "https://github.com/miikasyvanen/FastECU/releases/download/${version}/FastECU-${version}-linux-x86_64.AppImage";
    hash = "sha256-B9aOVhstl/tv8LlLwkb/tTlmiwtzROG1f41Zoiefejk="; # your real hash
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
        --replace-quiet 'Exec=FastECU' 'Exec=${pname}'
      if [ -d ${contents}/usr/share/icons ]; then
        cp -r ${contents}/usr/share/icons $out/share/icons
      fi
    '';

    meta = {
      description = "Open-source ECU flashing and tuning tool";
      homepage = "https://github.com/miikasyvanen/FastECU";
      mainProgram = pname;
      platforms = ["x86_64-linux"];
    };
  }
