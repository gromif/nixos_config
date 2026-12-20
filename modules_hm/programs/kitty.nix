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
      ".cache/kitty"
      ".config/kitty"
    ];
    programs.kitty = {
      enable = true;
      enableGitIntegration = true;
      extraConfig = ''
        scrollback_lines 20000
      '';
      font = {
        name = "0xProto Nerd Font";
        size = 12;
      };
      autoThemeFiles = {
        light = "Catppuccin-Frappe";
        dark = "Catppuccin-Frappe";
        noPreference = "Catppuccin-Latte";
      };
    };
  };
}
