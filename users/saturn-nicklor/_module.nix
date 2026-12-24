{
  config,
  lib,
  ...
}:

with lib;

let
  users = config.nixfiles.users;
  id = "nicklor";
in
{
  options.nixfiles.user."${id}" = {
    id = mkOption {
      type = types.str;
      default = id;
    };
  };
  config = mkIf (elem (baseNameOf ./.) users) {
    users.users."${id}" = {
      isNormalUser = true;
      description = id;
      home = "/home/${id}";
      createHome = true;
      hashedPasswordFile = config.sops.secrets.user_nicklor_passwordHash.path;
      extraGroups = [
        "wheel"
        "networkmanager"
        "nix"
        "kvm"
      ];
      programs = {
        # Media
        epic-games-launcher.enable = true;
      };
    };

    home-manager.users."${id}" = {
      imports = [ ./hm ];
      home.username = id;
    };
  };
}
