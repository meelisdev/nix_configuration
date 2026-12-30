{ config, pkgs, ... }:

{

  programs.firefox.enable = true;
  
  programs.xwayland.enable = true;

  programs.niri.enable = true;

  services.displayManager.noctalia-greeter.enable = true;

  programs.yazi = {
    enable = true;
    };

#  services.flatpak = {
#    enable = true;
#    packages = [
#      ];
#  };

    fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono   
  ];

  programs.nm-applet.enable = true;
  services.gnome.gnome-keyring.enable = true;


  environment.systemPackages = with pkgs; [

    neovim
    wget
    htop
    pulseaudio
    maim
    xclip
    xdotool
    feh
    tumbler
    tree
    networkmanager-openvpn
    networkmanager-openconnect
    openconnect
    htop
    fastfetch
    gh
    freerdp
    ripgrep
    inkscape
    mpv
    busybox
    fuzzel
    grim
    slurp
    satty
    wl-clipboard
    xwayland-satellite
    kitty
    rsync
  ];

}
