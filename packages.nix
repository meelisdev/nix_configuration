{ config, pkgs, ... }:

{

  programs.firefox.enable = true;
  
  programs.xwayland.enable = true;

#  programs.dwl.enable = true;

#  nixpkgs.overlays = [
#    (final: prev: {
#      dwl = prev.dwl.override { configH = /home/meelis/.config/dwl-config.h; };
#      })
#  ];

#  services.displayManager.ly.enable = true;

 # services.displayManager.sddm = {
  #  enable = true;
   # wayland.enable = true;
    #};
  

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-mocha-mauve";


  };
 
#  services.desktopManager.plasma6.enable = true;

  #services.displayManager.defaultSession = "plasma";
 # greeters.slick.enable = false;   # turn off Cinnamon's greeter
 # greeters.gtk = {
 #   enable = true;
 #   theme.name = "Adwaita-dark";   # optional
    # iconTheme.name = "Papirus";
    # cursorTheme.name = "Adwaita";
 #    extraConfig = ''
 #      background=/etc/nixos/ign_unsplash5.png
   # '';
 # };


 # services.xserver = {
 #   enable = true;
#    windowManager.qtile = {
#      enable = true;

#   };
  
 #   windowManager.dwm = {
 #     enable = true;
 #     package = pkgs.dwm.overrideAttrs (oldAttrs: {
 #   conf = builtins.readFile ./config.h;
 #   postPatch = (oldAttrs.postPatch or "") + ''
 #     cp ${./config.h} config.def.h
 #   '';
 #   });
 #  };

 #   desktopManager.xfce.enable = true;
 #   };

    fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono   # or any font/icon font you reference
  ];

  programs.nm-applet.enable = true;
  services.gnome.gnome-keyring.enable = true;

  environment.systemPackages = with pkgs; [
  (catppuccin-sddm.override {
      flavor = "mocha";
      accent = "mauve";
      font = "Noto Sans";
      fontSize = "9";
 #     background = "${./backgrounds/clearing.png}";
      loginBackground = true;
    })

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
    kdePackages.dolphin
    xwayland-satellite
  ];

}
