{ config, pkgs, ... }:

{

  programs.firefox.enable = true;
  
  services.xserver = {
  	enable = true;

	windowManager.i3 = {
	  enable = true;
	  extraPackages = with pkgs; [
	    dmenu
	    i3lock
	  ];
	};
  };


    fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono   # or any font/icon font you reference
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
    thunar
    tumbler
    tree
    networkmanager-openvpn
    networkmanager-openconnect
    openconnect
    htop
    fastfetch
    alacritty
    rofi
    polybar
    gh
  ];

}
