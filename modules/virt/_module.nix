{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  cfg = config.nixfiles.virtualisation;
  rootfs = config.nixfiles.hardware.rootfs;
  isImperm = config.nixfiles.impermanence.enable;
in
{
  options.nixfiles.virtualisation = {
    docker = {
      enable = mkEnableOption "Docker";
      users = mkOption {
        type = types.listOf types.str;
        default = [ ];
        description = "List of users to include in the docker group";
      };
    };
    podman = {
      enable = mkEnableOption "Podman";
    };
    distrobox = {
      enable = mkEnableOption "Dsitrobox";
    };
    libvirtd = {
      enable = mkEnableOption "libvirtd";
      members = mkOption {
        type = types.listOf types.str;
        default = [ ];
        description = "Include in the libvirtd group";
      };
    };
    qemu = {
      enable = mkEnableOption "qemu";
    };
  };

  config = mkMerge [
    (mkIf (cfg.docker.enable) {
      virtualisation.docker = mkForce {
        enable = true;
        storageDriver = if (rootfs == "btrfs") then "btrfs" else null;
      };

      users.users = builtins.listToAttrs (
        map (u: {
          name = u;
          value = {
            extraGroups = [ "docker" ];
          };
        }) cfg.docker.users
      );

      # Persist data
      nixfiles.impermanence.directories = mkIf isImperm [
        "/var/lib/docker"
      ];
    })
    (mkIf (cfg.podman.enable) {
      virtualisation.podman = {
        enable = true;
        dockerCompat = true;
      };
    })
    (mkIf (cfg.distrobox.enable) {
      environment.systemPackages = [ pkgs.distrobox ];
    })
    (mkIf cfg.libvirtd.enable {
      nixfiles.virtualisation.qemu.enable = mkForce true;
      # Virt Manager
      programs.virt-manager.enable = true;

      users.groups.libvirtd.members = cfg.libvirtd.members;

      virtualisation = {
        libvirtd = {
          enable = true;
          qemu = {
            package = pkgs.qemu_kvm;
            swtpm.enable = true;
          };
        };
        spiceUSBRedirection.enable = true;
      };

      # Other stuff
      environment.systemPackages = with pkgs; [
        virtiofsd
      ];

      # Persist data
      nixfiles.impermanence.directories = mkIf isImperm [
        "/var/lib/libvirt"
      ];

      # Restrict access to /dev/kvm
      services.udev.extraRules = ''
        KERNEL=="kvm", GROUP="kvm", MODE="0660"
      '';
    })
    (mkIf cfg.qemu.enable {
      environment.systemPackages = [ pkgs.qemu_kvm ];
    })
  ];
}
