# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }: let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "purple_leaves";
    themeConfig = {
      HeaderTextColor = "#d5c4a1";
      Background = "Backgrounds/alley-w-bike.jpg";
    };
  }).overrideAttrs (old: {
    installPhase = old.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
      cp ${./wallpapers/alley-w-bike.jpg} \
        $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/alley-w-bike.jpg
    '';
  });
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  console = {
    packages = [ pkgs.terminus_font ];
    font = "ter-v32n";
    earlySetup = true;
  };

  # Use the limine EFI boot loader.
  boot.loader = {
    limine = {
      enable = true;
      maxGenerations = 5;
      style = {
        wallpapers = [];
        interface.branding = "NixOS";

        graphicalTerminal = {
          palette       = "16161d;c34043;76946a;c0a36e;7e9cd8;957fb8;6a9589;c8c093";
          brightPalette = "727169;e82424;98bb6c;e6c384;7fb4ca;938aa9;7aa89f;dcd7ba";

          background       = "001f1f28";
          foreground       = "dcd7ba";
          brightBackground = "002a2a37";
          brightForeground = "dcd7ba";

          margin = 32;
          marginGradient = 0;
          font.scale = "2x2";
        };
      };
    };

    efi.canTouchEfiVariables = true;
    efi.efiSysMountPoint = "/boot";
  };

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Chicago";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "";
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."matthew" = {
    isNormalUser = true;
    description = "Matthew";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    git
    vim
    neovim
    clang
    clang-tools
    sddm-astronaut
    adwaita-icon-theme
  ];

  programs.zsh.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
  ];

  programs.hyprland.enable = true;

  # for hyprland
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  security.polkit.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  services.displayManager.sddm = {
    enable = true;
    wayland = {
      enable = true;
      compositorCommand = let
        westonIni = (pkgs.formats.ini {}).generate "weston.ini" {
          output = {
            name = "HDMI-A-2";
            mode = "off";
          };
          shell = {
            cursor-theme = "Adwaita";
            cursor-size = 24;
          };
          keyboard.keymap_layout = "us";
          libinput.enable-tap = true;
        };
      in "${pkgs.weston}/bin/weston --shell=kiosk -c ${westonIni}";
    };
    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia # Required for video backgrounds/audio
    ];
    theme = "sddm-astronaut-theme";
    settings = {
      Theme = {
        CursorTheme = "Adwaita";
        CursorSize = 24;
      };
      General.GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell,XCURSOR_THEME=Adwaita,XCURSOR_SIZE=24,XCURSOR_PATH=/run/current-system/sw/share/icons";
    };
  };

  fileSystems."/home/matthew/games" = {
    device = "/dev/disk/by-uuid/54a4ae75-61c6-497f-aa66-f47b6eb88d02";
    fsType = "ext4";
    options = [ "nofail" ];
  };

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}
