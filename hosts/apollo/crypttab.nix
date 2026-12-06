# crypttab

{ config, ... }:

{
  environment.etc.crypttab = {
    mode = "0600";
    text = ''
      # <volume-name> <encrypted-device> [key-file] [options]
      crypto-drive-a UUID=85ba2d4f-b797-4d9a-9b6b-43dc51033737 ${
        config.sops.secrets."luks/drive_a".path
      } nofail,noauto
      crypto-drive-f UUID=d7107227-1e74-4854-84c8-2f2b37b6fc0f ${
        config.sops.secrets."luks/drive_f".path
      } nofail,noauto
      crypto-drive-e UUID=0c5d8beb-43a1-4f93-8a6b-2a20ff4d0126 ${
        config.sops.secrets."luks/drive_e".path
      } nofail,noauto
      crypto-usb-a UUID=280aceb1-9123-460b-9535-1260dbfed1fc ${
        config.sops.secrets."luks/usb_a".path
      } nofail,noauto
      crypto-usb-apacer_red UUID=0b6777b6-2853-42cf-962b-cc355e0a6000 ${
        config.sops.secrets."luks/usb_apacer_red".path
      } nofail,noauto
      crypto-sd-a UUID=3055b8b1-b7bd-46e5-87f8-5178a35dfd7d ${
        config.sops.secrets."luks/sd_a".path
      } nofail,noauto
      crypto-usb-GFD-8GB UUID=32738ff9-d6d1-496d-8304-364ad0b49a16 ${
        config.sops.secrets."luks/usb_GFD_8GB".path
      } nofail,noauto
      crypto-sd-b UUID=11f510a7-076c-40cc-81a6-87fcd3cc1294 ${
        config.sops.secrets."luks/sd_b".path
      } nofail,noauto
    '';
  };
}
