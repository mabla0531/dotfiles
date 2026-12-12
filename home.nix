{ config, pkgs, helium, walker, elephant, ... }: let
  system = pkgs.stdenv.hostPlatform.system;
  elephantPkg = elephant.packages.${system}.elephant-with-providers;
  elephantWrapped = pkgs.symlinkJoin {
    name = "elephant-wrapped";
    paths = [ elephantPkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/elephant \
        --set ELEPHANT_PROVIDER_DIR ${elephantPkg}/lib/elephant/providers
    '';
  };
in {

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home.stateVersion = "26.11";

  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.cargo/bin" ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  home.packages = with pkgs; [
    ghostty
    hyprland
    hyprpaper
    hyprlock
    hyprshot
    waybar
    mako
    pavucontrol
    networkmanagerapplet
    rustup
    ripgrep
    tree-sitter
    bat
    yazi
    helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    walker.packages.${pkgs.stdenv.hostPlatform.system}.default
    elephantWrapped
    opencode
    equibop
    btop
    fastfetch
    steam
    nmap
    _7zz
    lutris
  ];

  xdg.configFile."hypr".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/hypr";
  xdg.configFile."ghostty".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/ghostty";
  xdg.configFile."waybar".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/waybar";
  xdg.configFile."mako".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/mako";
  xdg.configFile."walker".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/walker";
  xdg.configFile."elephant".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/elephant";

  programs.git = {
    enable = true;
    settings.user.name = "Matthew";
    settings.user.email = "mabla0531@gmail.com";
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      ls = "eza -lah --icons=always --no-permissions";
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "gnzh";
      plugins = [ "git" ];
    };

    shellAliases = {
      ls = "eza";
      cat = "bat";
    };
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    git = true;
    icons = "always";
    extraOptions = [ "-lah" "--no-permissions" ];
  };

  programs.home-manager.enable = true;
}
