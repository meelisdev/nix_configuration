{ config, pkgs, ... }:

{

  services.gnome.gnome-keyring.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      appearance = {
        hide_logo = true;
	};

      output = {
        width = 1920;
	height = 1080;
	scale = 1.0;
	};
	appearance.wallpaper.blue = 0.0;
      };
    };

}
