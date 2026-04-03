{ config, lib, pkgs, ... }:

{
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "usbhid"
    "usb_storage"
    "sd_mod"
    "sr_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/50ad5896-12dc-470f-be3c-ff80a9159dac";
    fsType = "ext4";
    options = [ "noatime" "nodiratime" "commit=60" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/0235-170F";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/35667352-592e-4d37-bbcf-01c5ce547b64"; }
  ];

  hardware.firmware = [
    # 'lib/firmware': No such file or directory
    # pkgs.microcode-intel

    pkgs.linux-firmware
    pkgs.sof-firmware
    pkgs.wireless-regdb
  ];
}
