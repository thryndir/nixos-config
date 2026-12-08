{pkgs, ... }:
{
  environment.systemPackages = with pkgs;
  [
    oo7 oo7-portal
  ];

  services.oo7.enable = true;
  security.pam.services."oo7".oo7.enable = true;
}
