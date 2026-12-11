{ config, pkgs, ... }: {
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
  ];

  xdg.configFile."hypr/hyprland.lua".source = config.lib.file.mkOutOfStoreSymlink "/home/matthew/.config/nixos/hypr/hyprland.lua";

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
    };
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    git = true;
    icons = "always";
    extraOptions = [ "-lah" "--no-permissions" ];
  };

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      font-family = "Iosevka NFM Light";
      font-size = 15;
      theme = "Gruber Darker";
      confirm-close-surface = false;
    };
  };

  programs.home-manager.enable = true;
}
