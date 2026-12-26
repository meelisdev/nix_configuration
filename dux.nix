{ config, pkgs, ...}:
{
programs.dux-shell = {
  enable = true;
  systemd.enable = true;
  };
programs.niri.enable = true;

#services.greetd = {
#  enable = true;
#  settings = {
#    default_session = {
#     command = "${config.programs.niri.package}/bin/niri-session";
#      user = "meelis";
#    };
#  };
#};

# NixOS otherwise injects a stripped PATH via Environment= on the niri.service
# unit which shadows the imported user-manager PATH. Disabling the default
# lets niri inherit the full PATH set up by niri-session.
systemd.user.services.niri.enableDefaultPath = false;

services.displayManager.dux-greeter = {
  compositor = {
    name = "niri"; # Required. Can be also "hyprland" or "sway"
    customConfig = ''
      # Optional custom compositor configuration
    '';
  };

  # Copy your DMS settings, session, and theme colors at greeter startup
  configHome = "/home/yourusername";

  # Custom config files for non-standard config locations
  configFiles = [
    "/home/yourusername/.config/dms/settings.json"
  ];

  # Save the logs to a file
  logs = {
    save = true; 
    path = "/tmp/dms-greeter.log";
  };

  # Optional Quickshell override
  quickshell.package = pkgs.quickshell;
};

}
