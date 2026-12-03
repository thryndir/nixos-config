{ ... }:
let
  icon_color = "primary";
in
{
  programs.noctalia.settings.bar = {
    order = [ "default" ];
    default = {
      margin_ends = 0;
      compositor_blur = true;
      capsule = true;

      start = [ "control-center" "group:cpu" "group:connection" "audio_visualizer" ];
      center = [ "group:central" ];
      end = [ "tray" "group:interface" "group:gpu" "screenshot" ];

      capsule_group = [
        { id = "cpu"; members = [ "cpu-temp" "cpu-usage" "cpu-ram" ]; }
        { id = "gpu"; members = [ "gpu-temp" "gpu-usage" "gpu-vram" ]; }
        { id = "connection"; members = [ "network" "bluetooth" ]; foreground = icon_color; }
        { id = "interface"; members = [ "notifications" "volume" ]; }
        { id = "central"; members = [ "workspaces" "session" "clock" "battery" ]; }
      ];
    };
  };
}
