{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  cfg = config.nixfiles.system.console.customisation;
in
{
  options.nixfiles.system.console.customisation = {
    kmscon = {
      enable = mkEnableOption "KMScon";
    };
  };

  config = mkMerge [
    (mkIf cfg.kmscon.enable {
      services.kmscon = {
        enable = true;
        config = {
          font-name = "0xProto Nerd Font Mono";
          font-size = 24;
        };
      };
    })
  ];
}
