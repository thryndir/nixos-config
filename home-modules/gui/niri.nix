{pkgs, ...}:
{
  wayland.windowManager.niri =
  {
    enable = true;
    systemd.enable = true;
    enableDefaultConfig = true;
    checkConfig = true;
  };
}
