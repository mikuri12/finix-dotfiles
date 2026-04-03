{ config, pkgs, ... }:

{
  services.sysklogd.enable      = true;
  services.dbus.enable          = true;
  services.polkit.enable        = true;
  services.rtkit.enable         = true;
  services.networkmanager.enable = true;
  services.fwupd.enable         = true;
  services.fstrim.enable        = true;
  services.elogind.enable       = true;

  services.udev = {
    enable   = true;
    packages = [ config.services.udev.package  pkgs.via pkgs.hplip ];
  };

  programs.niri.enable  = true;
  programs.fish.enable  = true;
  programs.mangowc.enable = true;

  programs.doas.enable = true;


  environment.etc."doas.conf".text = ''
    permit persist :wheel
  '';

  services.nix-daemon.enable = true;
  services.nix-daemon.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };

  finit.ttys.tty2 = { nowait = true; noclear = true; };
  finit.ttys.tty3 = { nowait = true; noclear = true; };
  finit.ttys.tty4 = { nowait = true; noclear = true; };

  finit.services.cups = {
    description = "CUPS printing daemon";
    runlevels   = "2345";
    conditions  = [ "service/syslogd/ready" "service/dbus/ready" ];
    command     = "${pkgs.cups}/bin/cupsd -f";
    respawn     = true;
  };

  environment.systemPackages = with pkgs; [
    hplip
    gutenprint
    cups-filters
    pipewire
    wireplumber
    alsa-utils
    dconf
    appimage-run
    steam
    steam-run
    gamemode
    mangohud
    gamescope
    nix-ld
  ];

  environment.etc."security/limits.d/99-mikuri.conf".text = ''
    @users    -    rtprio    1
    @users    -    nice      -11
  '';

  services.power-profiles-daemon.enable = false;
  services.bluetooth.enable             = false;
  

  services.polkit.extraConfig = ''
    polkit.addRule(function (action, subject) {
      if (
        subject.isInGroup("users") &&
        [
          "org.freedesktop.login1.reboot",
          "org.freedesktop.login1.reboot-multiple-sessions",
          "org.freedesktop.login1.power-off",
          "org.freedesktop.login1.power-off-multiple-sessions",
        ].indexOf(action.id) !== -1
      ) {
        return polkit.Result.YES;
      }
    });
  '';

}
