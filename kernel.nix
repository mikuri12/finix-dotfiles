{ config, pkgs, lib, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_xanmod;

 boot.kernelParams = [
  "mitigations=off"
  "quiet"
 "tpm_tis.force=0"
  "tpm_crb.force=0"
 ];  


  boot.kernel.sysctl = {
    "vm.swappiness"                    = 10;
    "vm.vfs_cache_pressure"            = 50;
    "kernel.sched_autogroup_enabled"   = 0;
    "vm.dirty_ratio"                   = 10;
    "vm.dirty_background_ratio"        = 5;
    "kernel.sched_latency_ns"          = 4000000;
    "kernel.sched_min_granularity_ns"  = 500000;
    "kernel.sched_migration_cost_ns"   = 5000000;
  };

  hardware.graphics = {
    enable      = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
      libva-vdpau-driver
      libvdpau-va-gl
      mesa
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      intel-media-driver
      intel-vaapi-driver
    ];
  };

  finit.tasks.cpufreq = {
    description = "set CPU governor to performance";
    runlevels   = "2345";
    command     = pkgs.writeShellScript "set-cpufreq.sh" ''
      for cpu in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
        [ -f "$cpu" ] && echo performance > "$cpu"
      done
    '';
  };

  finit.tasks.zram-setup = {
    description = "setup zram swap";
    runlevels   = "S";
    conditions  = [ "run/udevadm:5/success" ];
    command     = pkgs.writeShellScript "zram-setup.sh" ''
      modprobe zram
      RAM_KB=$(grep MemTotal /proc/meminfo | awk '{print $2}')
      SIZE_KB=$(( RAM_KB * 150 / 100 ))
      echo zstd > /sys/block/zram0/comp_algorithm
      echo "$((SIZE_KB * 1024))" > /sys/block/zram0/disksize
      mkswap /dev/zram0
      swapon -p 15 /dev/zram0
    '';
  };
}
