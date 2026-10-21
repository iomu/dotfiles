{
  config,
  pkgs,
  lib,
  ...
}:
let
  cacertPackage = pkgs.cacert.override {
    blacklist = [
      # Compromised eMudhra intermediates also have Sectigo cross-signs.
      # https://github.com/NixOS/nixpkgs/issues/576485
      "Comodo AAA Services root"
      "emSign ECC Root CA - G3"
      # Retired roots removed alongside the compromise mitigation in NSS 3.131.1.
      # https://bugzilla.mozilla.org/show_bug.cgi?id=2083709
      "emSign Root CA - C1"
      "emSign ECC Root CA - C3"
    ];
  };
in
{
  home.username = config.custom.user;

  imports = [
    ./modules/audio.nix
    ./modules/dev.nix
    ./modules/fonts.nix
    ./modules/helix.nix
    ./modules/git.nix
    ./modules/mise.nix
    ./modules/nix.nix
    ./modules/system-management/index.nix
    ./modules/terminal/default.nix
    ./modules/terminal/fish.nix
    ./modules/terminal/alacritty.nix
    ./modules/terminal/ghostty.nix
    ./modules/terminal/kitty.nix
    ./modules/terminal/nu.nix
    ./modules/terminal/wezterm.nix
    ./modules/terminal/tmux.nix
    ./modules/terminal/zsh.nix
    ./settings.nix
  ];

  programs.bash = {
    enable = false;
    profileExtra = ''
      export XDG_DATA_DIRS="$HOME/.nix-profile/share:$XDG_DATA_DIRS"
    '';
  };

  home.sessionVariables = {
    EDITOR = "${config.programs.helix.package}/bin/hx";
    SSL_CERT_FILE = "${cacertPackage}/etc/ssl/certs/ca-bundle.crt";
    NIX_SSL_CERT_FILE = "${cacertPackage}/etc/ssl/certs/ca-bundle.crt";
  };

  home.sessionPath =
    let
      gfuzzy = pkgs.fetchFromGitHub {
        owner = "bigH";
        repo = "git-fuzzy";
        rev = "6f1354411ddfa27c1162ebed73ee61dfbd71eb1a";
        sha256 = "094p605db42s9xjzbs8akc0yfhwf9l6alzsfimwmil99i8a52sr3";
      };
    in
    [
      "$HOME/Downloads/flutter/bin"
      "$HOME/bin"
      "$HOME/.local/bin"
      "$HOME/Downloads/flutter/bin/cache/dart-sdk/bin"
      "$HOME/.pub-cache/bin"
      "$HOME/go/bin"
      "$HOME/Android/Sdk/platform-tools"
      "$HOME/.cargo/bin"
      "${gfuzzy}/bin"
    ];
}
