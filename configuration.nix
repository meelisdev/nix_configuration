# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./battery.nix
      ./generations.nix
      ./snapshots.nix
      ./games.nix
      ./nvidia.nix
      ./packages.nix
      ./audio.nix
      ./displaymanager.nix
    ];

  
  boot.kernelParams = [
    "quiet"
    "udev.log_level=3"
    "systemd.show_status=false"
    "rd.systemd.show_status=false"
  ];
  boot.consoleLogLevel = 0;


  boot.loader.systemd-boot.enable = false;
    
    boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;

      theme = "${pkgs.minimal-grub-theme}";
      gfxmodeEfi = "1920x1080";
      gfxmodeBios = "1920x1080";

      splashImage = null;


      };


  
  boot.plymouth = {
    enable = true;
    };

  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openconnect
    ];
  };
  # Set your time zone.
  time.timeZone = "Europe/Tallinn";

  # Select internationalisation properties.
  i18n.defaultLocale = "et_EE.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "et_EE.UTF-8";
    LC_IDENTIFICATION = "et_EE.UTF-8";
    LC_MEASUREMENT = "et_EE.UTF-8";
    LC_MONETARY = "et_EE.UTF-8";
    LC_NAME = "et_EE.UTF-8";
    LC_NUMERIC = "et_EE.UTF-8";
    LC_PAPER = "et_EE.UTF-8";
    LC_TELEPHONE = "et_EE.UTF-8";
    LC_TIME = "et_EE.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "ee";
    variant = "us";
  };

  # Configure console keymap
  console.keyMap = "et";


  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."meelis" = {
    isNormalUser = true;
    description = "meelis";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

   programs.gnupg.agent = {
     enable = true;
     enableSSHSupport = true;
   };

  system.stateVersion = "26.11"; 
}
