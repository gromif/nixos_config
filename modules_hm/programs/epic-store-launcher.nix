{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  _name = replaceStrings [ ".nix" ] [ "" ] (baseNameOf __curPos.file);
  _cfg = config.hmfiles.programs.${_name};
in
{
  options.hmfiles.programs.${_name} = {
    enable = mkEnableOption "${_name}";
  };

  config = mkIf _cfg.enable {
    hmfiles.impermanence.directories = [
      ".local/share/com.epicgames.eglv2"
    ];
    home.packages = with pkgs; [
      epic-games-launcher
    ];
  };
}
