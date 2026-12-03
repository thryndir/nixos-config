{ config, ... }:
let
  wallpaper_dir = ".wallpaper";
  palette_dir = "palettes";
  palette_name = "tokyonight";
  h = config.lib.stylix.colors.withHashtag;

  palette =
  {
    version = 2;
    dark =
    {
      primary = h.base0D;            # #7aa2f7 — Helix `blue` (main)
      on_primary = h.base00;         # #1a1b26 — Helix `bg`
      secondary = h.base0C;          # #2ac3de — Helix `aqua` (int, void, char)
      on_secondary = h.base00;       # #1a1b26 — Helix `bg`
      tertiary = h.base09;           # #ff9e64 — Helix `orange` (0)
      on_tertiary = h.base00;        # #1a1b26 — Helix `bg`
      error = h.base0F;              # #db4b4b — Helix `error`
      on_error = h.base00;           # #1a1b26 — Helix `bg`

      surface = h.base00;            # #1a1b26 — Helix `bg`
      on_surface = h.base05;         # #c0caf5 — Helix `fg`
      on_surface_variant = h.base06; # #a9b1d6 — Helix `fg-dark`
      surface_container = h.base10;  # #16161e — Helix `bg-menu`
      outline_variant = h.base03;    # Helix `fg-gutter` (ou h.base03 pour du 100 % Stylix)
      shadow = h.base11;             # #15161e — Helix `border`
      hover = h.base02;              # #283457 — Helix `bg-selection`
      on_hover = h.base05;           # #c0caf5 — Helix `fg`

      terminal = { };
    };
  };
in
{
  home.file."${wallpaper_dir}/${palette_name}.png".source = ../../../assets/tokyonight.png;

  xdg.configFile."noctalia/${palette_dir}/${palette_name}.json".text =
    builtins.toJSON palette;

  programs.noctalia.settings =
  {
    theme =
    {
      mode = "dark";
      shell_mode = "follow";
      source = "custom";
      custom_palette = palette_name;
      templates.enable_builtin_templates = false;
    };

    wallpaper =
    {
      directory = "${config.home.homeDirectory}/${wallpaper_dir}";
      default.path = "${config.home.homeDirectory}/${wallpaper_dir}/${palette_name}.png";
    };
  };
}
