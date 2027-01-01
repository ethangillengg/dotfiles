{
  outputs,
  inputs,
}: {
  # For every flake input, aliases 'pkgs.inputs.${flake}' to
  # 'inputs.${flake}.packages.${pkgs.stdenv.hostPlatform.system}' or
  # 'inputs.${flake}.legacyPackages.${pkgs.stdenv.hostPlatform.system}'
  flake-inputs = final: _: {
    inputs =
      builtins.mapAttrs
      (
        _: flake: let
          system = final.stdenv.hostPlatform.system;
          legacyPackages = (flake.legacyPackages or {}).${system} or {};
          packages = (flake.packages or {}).${system} or {};
        in
          if legacyPackages != {}
          then legacyPackages
          else packages
      )
      inputs;
  };

  # Adds my custom packages
  additions = final: prev: import ../pkgs {pkgs = final;};

  modifications = final: prev: {
    # osu! rejects outdated clients, so pin to the latest release (x86_64-linux only)
    osu-lazer-bin = let
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev.stdenv.hostPlatform) system;
        config.allowUnfree = true;
      };
    in
      unstable.osu-lazer-bin.overrideAttrs (old: rec {
        version = "2026.1215.0";
        src = final.fetchurl {
          url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
          hash = "sha256-I3i85Hi2kJf+fJ/dDJZRpQlFUo9x/kn1ePMfWfnmp40=";
        };
      });

    # open-webui = prev.open-webui.overrideAttrs (oldAttrs: rec {
    #   pname = "open-webui";
    #   version = "0.4.7";
    #
    #   src = final.fetchFromGitHub {
    #     owner = "open-webui";
    #     repo = "open-webui";
    #     rev = "v${version}";
    #     hash = "sha256-LQFedDcECmS142tGH9+/7ic+wKTeMuysK2fjGmvYPYQ=";
    #   };
    # });
  };
}
