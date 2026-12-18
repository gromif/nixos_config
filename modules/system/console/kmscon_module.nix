{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  cfg = config.nixfiles.system.console.kmscon;
in
{
  options.nixfiles.system.console.kmscon = {
    enable = mkEnableOption "KMScon";
  };

  config = mkMerge [
    (mkIf cfg.enable {
      services.kmscon = {
        enable = true;
        config = {
          font-name = "0xProto Nerd Font Mono";
          font-size = 24;
          palette = "nord";
        };
      };
    })
  ];
}
