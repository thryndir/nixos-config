{ pkgs, inputs, ...}:
{
  imports =
  [
    inputs.qylock.nixosModules.default
  ];
  environment.systemPackages = with pkgs;
  [
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
  ];

  services.displayManager.sddm =
  {
    enable = true;
    wayland.enable = true;
  };

  programs.qylock =
  {
    enable = true;
    theme = "sword";
    themeOptions =
    {
      
    };
  };
}
