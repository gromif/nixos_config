{
  config,
  lib,
  ...
}:

with lib;

let
  cfg = config.nixfiles.hardware.graphics.lact;
  gpu_clock_offsets = {
    "0" = 300;
  };
  pmfw_options = {
    zero_rpm = true;
  };
  voltage_offset = -110;
  power_cap = 260;
in
{
  config = mkIf (cfg.enable) {
    services.lact.settings.profiles = {
      RX9070XT_POWER.gpus."1002:7550-1043:0613-0000:03:00.0" = {
        fan_control_enabled = false;
        inherit pmfw_options;
        performance_level = "low";
        max_memory_clock = 1350;
        inherit gpu_clock_offsets;
        inherit voltage_offset;
        inherit power_cap;
      };
      RX9070XT.gpus."1002:7550-1043:0613-0000:03:00.0" = {
        fan_control_enabled = false;
        inherit pmfw_options;
        performance_level = "auto";
        max_memory_clock = 1350;
        inherit gpu_clock_offsets;
        inherit voltage_offset;
        inherit power_cap;
      };
    };
  };
}
