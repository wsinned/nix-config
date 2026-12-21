{ lib, pkgs, ... }:

{
  nix.daemonIOSchedClass = "idle";
  systemd.services.nix-daemon.serviceConfig.IOWriteBandwidthMax =
    "/dev/disk/by-path/pci-0000:00:17.0-ata-3 20M";

  zramSwap = {
    enable = true;
    memoryPercent = 25;
  };

  powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

  services = {
    fstrim.enable = true;
    thermald.enable = true;
    power-profiles-daemon.enable = true;
  };
}
