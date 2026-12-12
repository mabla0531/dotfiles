{ config, pkgs, helium, ... }: {
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home.stateVersion = "26.11";

  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.cargo/bin" ];

  home.packages = with pkgs; [
    ghostty
    hyprland
    noctalia
    noctalia-greeter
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

  xdg.configFile."hypr/hyprland.lua".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/hypr/hyprland.lua";
  xdg.configFile."ghostty/config".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/ghostty/config";
  xdg.configFile."noctalia".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/noctalia";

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
