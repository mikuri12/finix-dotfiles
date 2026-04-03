{ config, pkgs, inputs, ... }:

{
  programs.limine = {
    enable = true;
  #  maxGenerations = 5;
  };

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };
 
  finit.runlevel = 3;
  
  networking.hostName = "nixos";

  time.timeZone = "America/Guatemala";

  i18n.defaultLocale = "es_GT.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS        = "es_GT.UTF-8";
    LC_IDENTIFICATION = "es_GT.UTF-8";
    LC_MEASUREMENT    = "es_GT.UTF-8";
    LC_MONETARY       = "es_GT.UTF-8";
    LC_NAME           = "es_GT.UTF-8";
    LC_NUMERIC        = "es_GT.UTF-8";
    LC_PAPER          = "es_GT.UTF-8";
    LC_TELEPHONE      = "es_GT.UTF-8";
    LC_TIME           = "es_GT.UTF-8";
  };

  users.groups = {
    netdev  = { };
    power   = { };
    scanner = { };
  };

  users.users.mikuri = {
    isNormalUser = true;
    description  = "mikuri";
    group        = "users";
    home         = "/home/mikuri";
    createHome   = true;
    extraGroups  = [
      "wheel"
      "networkmanager"
      "lp"
      "scanner"
      "gamemode"
      "podman"
      "video"
      "audio"
      "netdev"
      "render"
      "input"
    ];
    shell = pkgs.fish;
  };
 
  fonts.fontconfig.enable = true;

  fonts.enableDefaultPackages = true;
  
  fonts.packages = with pkgs; [
    maple-mono.NF
    maple-mono.NF-unhinted
  ];

  
  security.pam.environment = {
    QT_QPA_PLATFORMTHEME.default                = "qt6ct";
    LIBVA_DRIVER_NAME.default                   = "iHD";
    QT_QPA_PLATFORM.default                     = "wayland";
    QT_WAYLAND_DISABLE_WINDOWDECORATION.default = "1";
    XDG_SESSION_TYPE.default                    = "wayland";
    XCURSOR_THEME.default                        = "Hatsune-Miku";
    XCURSOR_SIZE.default                        = "24";
  };

  environment.pathsToLink = [
   "/share/icons"
   "/share/pixmaps"
   ];

  environment.systemPackages = [
    inputs.noctalia-shell.packages.x86_64-linux.default
  ];
}
