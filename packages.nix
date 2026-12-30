{ config, pkgs, ... }:

{

  programs.firefox.enable = true;
  
  programs.xwayland.enable = true;

  programs.niri = {
    enable = true;
    package = pkgs.niri.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace resources/niri-session \
        --replace-fail "systemctl --user import-environment" \
                       "systemctl --user import-environment 2>/dev/null"
    '';
  });
  };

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
