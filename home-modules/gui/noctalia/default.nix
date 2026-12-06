{ inputs, pkgs, ... }:
let
  icon_path = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
in
{
  imports =
  [
    inputs.noctalia.homeModules.default
    ./theme.nix
    ./bar.nix
    ./widgets.nix
    ./lockscreen.nix
  ];

  home.packages = with pkgs;
  [
    libqalculate
    nixos-icons
    libsecret
  ];

  programs.noctalia =
  {
    enable = true;
    systemd.enable = false;

    settings =
    {
      location.auto_locate = true;
      shell =
      {
        avatar_path = icon_path;
        circular_avatar = true;
        screen_time_enabled = true;
        launcher =
        {
          layout = "simple";
          search_position = "bottom";
          default_view = "recent";
          ignore_mouse = true;
          categories = false;
        };
      };
    };
  };
}
