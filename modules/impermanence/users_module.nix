{ config, lib, ... }:

with lib;

let
  users = filterAttrs (_: user: user.impermanence.homeOnTmpfs) config.users.users;
in
{
  options.users.users = mkOption {
    type = types.attrsOf (
      types.submodule (
        { name, config, ... }: {
          options.impermanence = {
            homeOnTmpfs = mkEnableOption "TMPFS over the user's home folder";
          };
          config = {
            createHome = mkForce false;
          };
        }
      )
    );
  };

  config = {
    systemd.tmpfiles.settings."10-impermanence-users" = mapAttrs' (
      name: user:
      nameValuePair "${user.home}" {
        z = {
          mode = user.homeMode;
          user = name;
          group = user.group;
        };
      }
    ) users;
    fileSystems = mapAttrs' (
      name: user:
      nameValuePair "${user.home}" {
        enable = mkForce true;
        device = mkForce "none";
        fsType = mkForce "tmpfs";
        neededForBoot = mkForce true;
        options = [
          "nosuid"
          "nodev"
          "size=40%"
          "mode=0700"
        ];
      }
    ) users;
  };
}
