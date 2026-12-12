{ config, pkgs, helium, walker, elephant, ... }: {
  imports = [inputs.walker.homeManagerModules.default];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home.stateVersion = "26.11";

  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.cargo/bin" ];

  home.pointerCursor = {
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
    opencode
    equibop
    btop
    fastfetch
    steam
  ];

  xdg.configFile."hypr".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/hypr";
  xdg.configFile."ghostty".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/ghostty";
  xdg.configFile."waybar".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/waybar";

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

  programs.walker = {
    enable = true;
    runAsService = true;
  };

  programs.home-manager.enable = true;
}
