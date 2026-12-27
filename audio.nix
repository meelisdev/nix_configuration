{ pkgs, ... }:
{
 security.rtkit.enable = true;  # lets PipeWire get realtime priority

services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;  # for 32-bit apps, e.g. some games
  pulse.enable = true;       # PulseAudio compatibility
  # jack.enable = true;      # only if you need JACK apps
};

services.pulseaudio.enable = false;
}

 # Make sure PipeWire isn't also trying to run
