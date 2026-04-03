{ pkgs, ... }:

let
  
  mangoSession = pkgs.writeShellScriptBin "mango-session" ''
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
    mkdir -p "$XDG_RUNTIME_DIR"
    chmod 700 "$XDG_RUNTIME_DIR"

    eval "$(${pkgs.dbus}/bin/dbus-launch --sh-syntax --exit-with-session)"
    export DBUS_SESSION_BUS_ADDRESS

    ${pkgs.pipewire}/bin/pipewire &
    sleep 0.3
    ${pkgs.wireplumber}/bin/wireplumber &
    sleep 0.2

    exec mango
  '';

  niriSession = pkgs.writeShellScriptBin "niri-session" ''
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
    mkdir -p "$XDG_RUNTIME_DIR"
    chmod 700 "$XDG_RUNTIME_DIR"

    eval "$(${pkgs.dbus}/bin/dbus-launch --sh-syntax --exit-with-session)"
    export DBUS_SESSION_BUS_ADDRESS

    ${pkgs.pipewire}/bin/pipewire &
    sleep 0.3
    ${pkgs.wireplumber}/bin/wireplumber &
    sleep 0.2

    exec ${pkgs.niri}/bin/niri --session
  '';
in
{
  programs.regreet = {
    enable = true;
    settings = {
      GTK.application_prefer_dark_theme = true;
    };
  };
}
