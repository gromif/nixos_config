{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  _users = filterAttrs (_: user: user.games.minecraft.enable) config.users.users;
  _impermanentUsers = filterAttrs (_: user: user.impermanence.homeOnTmpfs) _users;

  _prismlauncher = pkgs.prismlauncher.override {
    jdks = with pkgs; [
      temurin-bin-25
    ];
  };

  tmpFilesRules = map (f: "R \"%h/.local/share/PrismLauncher/${f}\" - - - - -") [
    "logs/*"
    "instances/*/minecraft/logs/*"
  ];
in
{
  options.users.users = mkOption {
    type = types.attrsOf (
      types.submodule (
        { _, config, ... }: {
          options.games.minecraft = {
            enable = mkEnableOption "environment for Minecraft";
          };

          config = mkIf config.games.minecraft.enable {
            packages = [ _prismlauncher ];
          };
        }
      )
    );
  };

  config = mkIf (_users != { }) (mkMerge [
    {
      # enable transparent hugepages with deferred defragmentaion
      boot.kernel.sysfs = {
        kernel.mm.transparent_hugepage = {
          enabled = "madvise";
          defrag = "defer";
          shmem_enabled = "advise";
        };
      };
      systemd.user.tmpfiles.rules = tmpFilesRules;
    }
    (mkIf config.nixfiles.impermanence.enable {
      nixfiles.impermanence.users = mapAttrs' (
        name: user:
        nameValuePair "${name}" {
          directories = [
            ".local/share/PrismLauncher"
          ];
        }
      ) _impermanentUsers;
    })
  ]);
}

# Optimised JVM flags (18GiB):
# -XX:+UseZGC -XX:+UseStringDeduplication -XX:+UseCompactObjectHeaders -XX:+AlwaysPreTouch -XX:TrimNativeHeapInterval=5000 -XX:+UseTransparentHugePages

# nixpkgs.overlays = [
#   (final: prev: {
#     prismlauncher-unwrapped = prev.prismlauncher-unwrapped.overrideAttrs {
#       version = "11.1.1";
#       src = prev.fetchFromGitHub {
#         owner = "Diegiwg";
#         repo = "PrismLauncher-Cracked";
#         tag = "11.1.1";
#         hash = "sha256-sf7jDftikgpu3++Og2M7sFyYgHEk6c5MCIwWj0pF0CE=";
#       };
#     };
#   })
# ];
