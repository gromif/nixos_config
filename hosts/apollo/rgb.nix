{
  pkgs,
  lib,
  ...
}:

with lib;

let
  _pkg = pkgs.openrgb; # The main OpenRGB package
  runtimeInputs = with pkgs; [
    _pkg
    liquidctl
  ];
  _script_setRandom = pkgs.writeShellApplication {
    name = "setRandom";
    inherit runtimeInputs;
    text = ''
      colors=(
        "5E00FF" "2A00FF" "0055FF"
        "00FF19" "FF3C00" "FF0008"
        "FF0044" "FF00E6" "95FF00"
      )
      _color=$(shuf -n 1 -e "''${colors[@]}")

      openrgb --noautoconnect \
        -d "ASUS TUF Radeon RX 9070 XT Gaming OC" -m "Chase Fade" -s 0 --color "$_color" \
        -d "B650 AORUS ELITE AX V2" -m "Breathing" -s 0 --color "$_color" \
        -d "Logitech G213" -m "Direct" --color "$_color"
        
      liquidctl --match "NZXT" set sync color starry-night "$_color"
    '';
  };
  _script_off = pkgs.writeShellApplication {
    name = "rgb-off";
    inherit runtimeInputs;
    text = ''
      openrgb --noautoconnect --mode off       
      liquidctl --match "NZXT" set sync color off
    '';
  };
in
{
  hardware.i2c.enable = true;
  services.udev.packages = [ _pkg ];
  boot.kernelModules = [
    "i2c-dev"
    "i2c-piix4"
  ];

  systemd.services = {
    rgb-random = {
      description = "Picks and sets a random color to RGB devices";
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${getExe _script_setRandom}";

        WorkingDirectory = "/tmp";
        ProtectSystem = "strict";
        ProtectHome = "tmpfs";
        ProtectProc = "invisible";
        PrivateUsers = true;
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectControlGroups = true;
        ProtectClock = true;
        ProtectKernelLogs = true;
        ProtectHostname = "private";
        RestrictSUIDSGID = true;
        PrivateTmp = true;
        PrivateNetwork = true;
        LockPersonality = true;
        SystemCallArchitectures = "native";
        NoNewPrivileges = true;
        CapabilityBoundingSet = [ "" ];
        UMask = "0077";
        ProcSubset = "pid";
        MemoryDenyWriteExecute = true;
        IPAddressDeny = "any";
        IPAddressAllow = "localhost";
        RestrictAddressFamilies = [
          "AF_NETLINK"
        ];
        RestrictNamespaces = [
          "~user"
          "~pid"
          "~net"
          "~uts"
          "~mnt"
          "~ipc"
          "~cgroup"
        ];
        RestrictRealtime = true;
        SystemCallFilter = [
          "~@clock"
          "~@cpu-emulation"
          "~@debug"
          "~@module"
          "~@mount"
          "~@obsolete"
          "~@privileged"
          "~@raw-io"
          "~@reboot"
          "~@resources"
        ];
      };
    };
    rgb-off = {
      description = "Turns off all RGB";
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${getExe _script_off}";

        WorkingDirectory = "/tmp";
        ProtectSystem = "strict";
        ProtectHome = "tmpfs";
        ProtectProc = "invisible";
        PrivateUsers = true;
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectControlGroups = true;
        ProtectClock = true;
        ProtectKernelLogs = true;
        ProtectHostname = "private";
        RestrictSUIDSGID = true;
        PrivateTmp = true;
        PrivateNetwork = true;
        LockPersonality = true;
        SystemCallArchitectures = "native";
        NoNewPrivileges = true;
        CapabilityBoundingSet = [ "" ];
        UMask = "0077";
        ProcSubset = "pid";
        MemoryDenyWriteExecute = true;
        IPAddressDeny = "any";
        IPAddressAllow = "localhost";
        RestrictAddressFamilies = [
          "AF_NETLINK"
        ];
        RestrictNamespaces = [
          "~user"
          "~pid"
          "~net"
          "~uts"
          "~mnt"
          "~ipc"
          "~cgroup"
        ];
        RestrictRealtime = true;
        SystemCallFilter = [
          "~@clock"
          "~@cpu-emulation"
          "~@debug"
          "~@module"
          "~@mount"
          "~@obsolete"
          "~@privileged"
          "~@raw-io"
          "~@reboot"
          "~@resources"
        ];
      };
    };
  };
}
