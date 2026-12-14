{ config, pkgs, ... }:

{

services.snapper = {
  snapshotInterval = "weekly";
  cleanupInterval = "30d";
  configs.home = {
    SUBVOLUME = "/home";
    ALLOW_USERS = [ "youruser" ];
    TIMELINE_CREATE = true;
    TIMELINE_CLEANUP = true;
    TIMELINE_LIMIT_HOURLY = 10;
    TIMELINE_LIMIT_DAILY = 7;
    TIMELINE_LIMIT_WEEKLY = 4;
  };
};

}
