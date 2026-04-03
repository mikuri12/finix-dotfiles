{ pkgs, ... }:

{
  xdg.portal = {
    enable  = true;
    portals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
      kdePackages.xdg-desktop-portal-kde
    ];
  };
}
