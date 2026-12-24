{
  config,
  lib,
  ...
}:

with lib;

let
  users = config.nixfiles.users;
  id = "alex";
in
{
  options.nixfiles.user."${id}" = {
    id = mkOption {
      type = types.str;
      default = id;
    };
  };
  config = mkIf (elem id users) {
    users.users."${id}" = {
      isNormalUser = true;
      description = id;
      home = "/home/${id}";
      impermanence.homeOnTmpfs = true;
      hashedPasswordFile = config.sops.secrets.user_root_passwordHash.path;
      extraGroups = [
        "nix"
        "networkmanager"
        "wheel"
        "kvm"
      ];
      programs = {
        # Media
        epic-games-launcher.enable = true;
        freetube.enable = true;
      };
      games = {
        minecraft.enable = true;
      };
    };

    home-manager.users."${id}" = {
      imports = [ ./hm ];
      home.username = id;
    };

    # Accept Android Studio's license
    nixpkgs.config.android_sdk.accept_license = true;
  };
}
