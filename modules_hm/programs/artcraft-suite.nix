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
      ".config/filmcraft"
      ".config/photocraft"
      ".config/vectorcraft"
      ".config/lightcraft"
      ".config/pdfcraft"
      ".config/wordcraft"
      ".config/deckcraft"
      ".config/gridcraft"

      ".local/share/filmcraft"
      ".local/share/photocraft"
      ".local/share/vectorcraft"
      ".local/share/lightcraft"
      ".local/share/pdfcraft"
      ".local/share/wordcraft"
      ".local/share/deckcraft"
      ".local/share/gridcraft"
    ];
    home.packages = with pkgs; [
      photocraft
      vectorcraft
      lightcraft
      filmcraft
      pdfcraft
      wordcraft
      deckcraft
      gridcraft
    ];
  };
}
