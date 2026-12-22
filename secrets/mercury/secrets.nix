{ config, lib, ... }:

with lib;

{
  config = mkIf (config.nixfiles.sops.enable && config.nixfiles.network.hostName == "mercury") {
    sops.defaultSopsFile = ./.secrets.yaml;
    sops.secrets = {
      "network/wireguard/key" = {
        sopsFile = ./network/wireguard/.private;
        format = "binary";
        owner = "systemd-network";
        group = "systemd-network";
      };
      "network/wireguard/preshared_apollo" = {
        sopsFile = ./network/wireguard/.preshared_apollo;
        format = "binary";
        owner = "systemd-network";
        group = "systemd-network";
      };
      "network/wireguard/preshared_saturn" = {
        sopsFile = ./network/wireguard/.preshared_saturn;
        format = "binary";
        owner = "systemd-network";
        group = "systemd-network";
      };
      "ssh/ed25519" = {
        sopsFile = ./.ssh.yaml;
        path = "/etc/ssh/ssh_host_ed25519_key";
      };
      "ssh/ed25519_pub" = {
        sopsFile = ./.ssh.yaml;
        path = "/etc/ssh/ssh_host_ed25519_key.pub";
      };
      "ssh/rsa" = {
        sopsFile = ./.ssh.yaml;
        path = "/etc/ssh/ssh_host_rsa_key";
      };
      "ssh/rsa_pub" = {
        sopsFile = ./.ssh.yaml;
        path = "/etc/ssh/ssh_host_rsa_key.pub";
      };
      "ssh/initrd" = {
        sopsFile = ./.ssh.yaml;
      };
      "ssh/initrd_pub" = {
        sopsFile = ./.ssh.yaml;
      };
      "users/root/hashedPassword" = {
        sopsFile = ./.users.yaml;
        neededForUsers = true;
      };
      "users/warden/hashedPassword" = {
        sopsFile = ./.users.yaml;
        neededForUsers = true;
      };
    };
  };
}
