{ pkgs, ... }:
{
  # Make sure PipeWire isn't also trying to run
  services.pipewire.enable = false;

  # On NixOS 25.11+ (older releases: hardware.pulseaudio.enable)
  services.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;  # needed for Bluetooth codecs (A2DP etc.)
    support32Bit = true;            # for Steam/Wine and other 32-bit apps
    extraConfig = ''
      load-module module-switch-on-connect
    '';
  };

  security.rtkit.enable = true;     # realtime scheduling, helps avoid crackling
}
