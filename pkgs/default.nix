{pkgs ? import <nixpkgs> {}}: {
  # Packages with an actual source
  wgnord-latest = pkgs.callPackage ./wgnord-latest {};
  shellcolord = pkgs.callPackage ./shellcolord {};

  # Personal scripts
  random-wallpaper = pkgs.callPackage ./random-wallpaper {};
  quote = pkgs.callPackage ./quote {};
  pass-tofi = pkgs.callPackage ./pass-tofi {};
  pdfsearch = pkgs.callPackage ./pdfsearch {};
  ai = pkgs.callPackage ./ai {};
  fastecu = pkgs.callPackage ./fastecu {};
  fastecu-beta9 = pkgs.callPackage ./fastecu {
    pname = "fastecu-beta9";
    desktopName = "FastECU (beta.9)";
    version = "0.1.0-beta.9";
    hash = "sha256-B9aOVhstl/tv8LlLwkb/tTlmiwtzROG1f41Zoiefejk=";
  };
}
