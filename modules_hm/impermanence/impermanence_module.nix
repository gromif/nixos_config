{ config, lib, ... }:

with lib;

let
  cfg = config.hmfiles.impermanence;
  persistPath = "/nix/state";
  inAliases = [
    "hmfiles"
    "impermanence"
  ];
  toAliases = [
    "home"
    "persistence"
    persistPath
  ];
  aliases = map (option: mkAliasOptionModule (inAliases ++ [ option ]) (toAliases ++ [ option ])) [
    "directories"
    "files"
    "hideMounts"
    "persistentStoragePath"
  ];
in
{
  imports = aliases;

  options.hmfiles.impermanence = {
    enable = mkEnableOption "enable the Impermanence module";
  };

  config = {
    home.persistence."${persistPath}" = mkIf (cfg.enable) {
      hideMounts = true;
      directories = [
        # "Downloads"
        "Music"
        "Pictures"
        "Documents"
        "Videos"
        "Desktop"
        "Games"
        "Games2"
        ".local/bin"
        ".local/share/applications"
        ".local/share/containers" # Persist Podman data
        ".local/share/org.gnome.TextEditor"
        ".local/share/gnome-shell"
        ".local/share/icc"
        ".local/share/icons"
        ".local/share/keyrings"
        ".local/share/Steam"
        ".local/share/systemd/timers"
        ".local/state/home-manager"
        ".local/state/wireplumber"
        ".config/dconf"
        ".config/evolution"
        ".config/gtk-3.0"
        ".config/gtk-4.0"
        ".config/lsfg-vk"
        ".config/Kvantum"
        ".config/libreoffice"
        ".config/pipewire"
        ".config/zsh"
        ".mozilla"
        ".cache/fastfetch"
        ".cache/gnome-settings-daemon"
        ".cache/thumbnails/normal"
        ".cache/thumbnails/large"
        ".cache/tracker3"
      ];
      files = [
        ".config/background"
        ".config/gnome-initial-setup-done"
        ".config/monitors.xml"
        ".config/user-dirs.locale"
        ".local/share/recently-used.xbel"
      ];
    };
  };
}
