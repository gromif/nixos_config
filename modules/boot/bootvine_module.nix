{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  cfg = config.nixfiles.boot.bootvine;
in
{
  options.nixfiles.boot.bootvine = {
    enable = mkEnableOption "Bootvine boot service";
  };

  config = mkIf cfg.enable {
    services.bootvine = {
      enable = true;
    };
    boot = {
      consoleLogLevel = 3;
      kernelParams = [
        "quiet"
        "rd.udev.log_level=3"
        "rd.systemd.show_status=auto"
      ];
    };
  };
}
