{inputs, pkgs, ...}:
{
  imports = [ inputs.umbriel.homeModules.default ];
  
  programs.umbriel =
  {
    enable = true;
    settings =
    {
      keybinds =
      {
        "Mod+Return" = "spawn alacritty";
        "Mod+Q" = "window-close";
        "Mod+H" = "window-focus-left";
        "Mod+L" = "window-focus-right";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
      };
    };
  };
}
