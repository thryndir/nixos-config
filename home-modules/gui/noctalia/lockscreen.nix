{...}:
let
  screen_width = 2560;
  screen_height = 1600;
  screen_scale = 1.33;
  logic_width = builtins.div screen_width screen_scale;
  logic_height = builtins.div screen_height screen_scale;
  x = builtins.div logic_width  2;
  y = builtins.div logic_height 2;
in
{
  programs.noctalia.settings =
  {
      lockscreen =
      {
        monitors = ["DP-2"];
        transition = [ "stripes" ];
      };
      lockscreen_widgets.widget."DP-2" =
      {
        type = "login_box";
        output = "DP-2";
        cx = x;
        cy = y;
        settings =
        {
          show_media_controls = false;
          show_media = false;
        };
      };
  };
}
