{ config, lib, ... }:

let
  _gpuVendor = config.nixfiles.hardware.graphics.vendor;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      linux-firmware = prev.linux-firmware.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          cd $out/lib/firmware

          # CPU-specific
          rm -rf ti
          ${lib.optionalString config.hardware.cpu.amd.updateMicrocode ''
            rm -rf intel
          ''}

          # GPU-specific
          ${lib.optionalString (_gpuVendor == "amd") ''
            rm -rf xe i915
          ''}
          ${lib.optionalString (_gpuVendor == "intel") ''
            rm -rf amdgpu
          ''}

          # Vendor-specific
          rm -rf LENOVO dell HP yamaha

          # ARM SoC / embedded platforms
          rm -rf \
            qcom mrvl airoha amlogic amphion arm cadence cnm dpaa2 \
            imx meson microchip nxp powervr rockchip ti-keystone \
            ti-connectivity inside-secure cypress

          # Atheros (Qualcomm) WiFi
          rm -rf qca ath6k ath9k_htc ath10k ath11k ath12k

          # Mediatek
          rm -rf mediatek

          # NVIDIA GPU firmware
          rm -rf nvidia nouveau

          # Mellanox / ConnectX server NICs / Netronome NIC...
          rm -rf mellanox netronome liquidio qed cxgb4 bnx2x brcm libertas

          # Delete broken symlinks
          find "$out" -xtype l -delete
        '';
      });
    })
  ];
}
