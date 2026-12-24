{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  _name = replaceStrings [ "_module.nix" ] [ "" ] (baseNameOf __curPos.file);
  _pkg = pkgs.${_name};
  _users = filterAttrs (_: user: user.programs.${_name}.enable) config.users.users;
in
{
  options.users.users = mkOption {
    type = types.attrsOf (
      types.submodule (
        { _, config, ... }: {
          options.programs.${_name} = {
            enable = mkEnableOption "${_name}";
          };

          config = mkIf config.programs.${_name}.enable {
            packages = [ _pkg ];
          };
        }
      )
    );
  };

  config = {
    nixfiles.impermanence.users = mapAttrs' (
      name: config:
      nameValuePair "${name}" {
        directories = mkIf config.impermanence.homeOnTmpfs [
          ".local/share/com.epicgames.eglv2"
        ];
      }
    ) _users;
  };
}
