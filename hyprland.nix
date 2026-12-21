{ config, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true; # soovituslik NixOS 24.11+ puhul systemd-sessiooniks
  };
}
