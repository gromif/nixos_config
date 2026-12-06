let
  deviceId = "nvme-KINGSTON_SA2000M8500G_50026B728269D4F5";
  label = "Drive E";
in
{
  disko.devices = {
    disk = {
      nvme = {
        type = "disk";
        device = "/dev/disk/by-id/${deviceId}";
        content = {
          type = "gpt";
          partitions = {
            luks = {
              inherit label;
              size = "100%";
              content = {
                type = "luks";
                name = "crypto-${deviceId}";
                settings = {
                  allowDiscards = true;
                  keyFile = "/tmp/secret.key";
                };
                content = {
                  type = "btrfs";
                  extraArgs = [ "-f" ];
                };
              };
            };
          };
        };
      };
    };
  };
}
