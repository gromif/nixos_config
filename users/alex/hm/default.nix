{
  config,
  lib,
  pkgs,
  ...
}:

with lib.hm.gvariant;

let
  dconfConfigs = map (c: ./dconf + "/${c}") (builtins.attrNames (builtins.readDir ./dconf));
in
{
  imports = dconfConfigs;

  hmfiles = {
    gnome = {
      enable = true;
      appfolders = {
        ARTCRAFT.enable = true;
      };
      keybindings = {
        change-brightness.enable = true;
      };
      extensions = {
        appindicator.enable = false;
        gsconnect.enable = false;
      };
    };
    programs = {
      artcraft-suite.enable = true;
      bottles.enable = true;
      euphonica.enable = true;
      mangohud.enable = true;
      megasync.enable = true;
      gapless.enable = true;
      redroid.enable = true;
      scripts = {
        group.audio = true;
      };
    };
    services = {
      mpd = {
        enable = true;
        musicDirectory = "/mnt/drive_a/Music";
      };
      screenshots-optimiser.enable = true;
      random-background.enable = true;
      wallpapers-optimiser.enable = true;
    };
    sound.pipewire.filters.systemd = {
      enable = true;
      integration = "gnome";
    };
  };

  programs = {
    kitty = {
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

  home.packages = with pkgs; [
    # Terminal
    yt-dlp
    tldr

    # Misc
    freetube
    blanket
    memorado
    # megasync

    # Communication
    telegram-desktop

    # Media
    epic-games-launcher
    gimp3
    inkscape
    libreoffice
    folio
    smplayer
    mpv

    # Desktop
    gnome-extension-manager
    refine
    gnome-tweaks
    dconf-editor
    papers

    # Tools
    identity
    eartag
    mission-center
    eyedropper
  ];

  # Favourite applications
  dconf.settings = {
    "org/gnome/shell" = {
      favorite-apps = [
        "org.gnome.Nautilus.desktop"
        "firefox.desktop"
        "kitty.desktop"
        "io.github.htkhiem.Euphonica.desktop"
        "org.telegram.desktop.desktop"
        "com.usebottles.bottles.desktop"
        "org.gnome.TextEditor.desktop"
      ];
    };
  };

  # Start menu folders
  dconf.settings = {
    "org/gnome/desktop/app-folders".folder-children = [
      "System"
      "Utilities"
      "debc1815-8f93-41f6-8252-8a22e5f522dc"
      "9da94c53-050d-44e4-9210-cf797dceba74"
      "d578561a-14ef-4860-8ce3-c918b19e2f6a"
    ];

    "org/gnome/desktop/app-folders/folders/9da94c53-050d-44e4-9210-cf797dceba74" = {
      apps = [
        "com.toolstack.Folio.desktop"
        "startcenter.desktop"
        "base.desktop"
        "calc.desktop"
        "draw.desktop"
        "impress.desktop"
        "math.desktop"
        "writer.desktop"
        "org.gnome.Papers.desktop"
        "Helix.desktop"
      ];
      name = "Office";
    };

    "org/gnome/desktop/app-folders/folders/System" = {
      apps = [
        "org.gnome.baobab.desktop"
        "org.gnome.DiskUtility.desktop"
        "org.gnome.Logs.desktop"
        "nixos-manual.desktop"
        "org.gnome.tweaks.desktop"
        "com.mattjakeman.ExtensionManager.desktop"
        "page.tesk.Refine.desktop"
        "io.github.ilya_zlobintsev.LACT.desktop"
        "ca.desrt.dconf-editor.desktop"
        "org.gnome.Console.desktop"
        "org.gnome.Extensions.desktop"
        "qt5ct.desktop"
        "qt6ct.desktop"
        "kvantummanager.desktop"
      ];
      name = "X-GNOME-Shell-System.directory";
      translate = true;
    };

    "org/gnome/desktop/app-folders/folders/Utilities" = {
      apps = [
        "LocalSend.desktop"
        "OpenRGB.desktop"
        "htop.desktop"
        "org.gnome.seahorse.Application.desktop"
        "org.gnome.font-viewer.desktop"
        "org.gnome.Loupe.desktop"
        "scrcpy.desktop"
        "scrcpy-console.desktop"
        "org.gnome.Characters.desktop"
      ];
      name = "X-GNOME-Shell-Utilities.directory";
      translate = true;
    };

    "org/gnome/desktop/app-folders/folders/d578561a-14ef-4860-8ce3-c918b19e2f6a" = {
      apps = [
        "steam.desktop"
        "vesktop.desktop"
      ];
      name = "Games";
      translate = false;
    };

    "org/gnome/desktop/app-folders/folders/debc1815-8f93-41f6-8252-8a22e5f522dc" = {
      apps = [
        "gimp.desktop"
        "org.inkscape.Inkscape.desktop"
        "megasync.desktop"
        "app.drey.EarTag.desktop"
        "com.github.neithern.g4music.desktop"
        "com.github.finefindus.eyedropper.desktop"
        "com.rafaelmardojai.Blanket.desktop"
        "org.gnome.gitlab.YaLTeR.Identity.desktop"
        "smplayer.desktop"
        "org.gnome.Showtime.desktop"
        "mpv.desktop"
      ];
      name = "Media";
      translate = false;
    };
  };
}
