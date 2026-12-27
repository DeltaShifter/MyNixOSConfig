{ config, pkgs, inputs, lib, pkgs-stable, ... }:

{
  programs.dux-shell = {
    enable = true;

    systemd = {
      enable = true; # Systemd service for auto-start
      restartIfChanged = true; # Auto-restart dms.service when dms-shell changes
    };
  };

  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri"; # Or "hyprland" or "sway"
  };

  services.upower.enable = true;

}
