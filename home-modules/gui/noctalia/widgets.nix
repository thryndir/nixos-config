{ pkgs, ... }:
let
  icon_color = "primary";
  icon_path = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";

  mkSysmon = stat:
  {
    type = "sysmon";
    inherit stat icon_color;
  };
in
{
  programs.noctalia.settings.widget =
  {
    session.icon_color = "tertiary";
    notifications.icon_color = icon_color;
    volume.icon_color = icon_color;
    screenshot.icon_color = icon_color;
    network.show_label = false;

    control-center =
    {
      custom_image = icon_path;
      scale = 1.2;
      custom_image_colorize = false;
    };

    clock =
    {
      format = "{:%R} {:%a}, {:%b} {:%d}";
      color = "secondary";
    };

    cpu-temp = mkSysmon "cpu_temp";
    cpu-usage = mkSysmon "cpu_usage";
    cpu-ram = mkSysmon "ram_pct";
    gpu-temp = mkSysmon "gpu_temp";
    gpu-usage = mkSysmon "gpu_usage";
    gpu-vram = mkSysmon "gpu_vram";
  };
}
