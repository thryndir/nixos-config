{ inputs, pkgs-unstable, ... }:
{
  disabledModules =
  [
    "security/pam.nix"
    "services/security/fprintd.nix"
  ];
  imports =
  [
    "${inputs.nixpkgs-unstable}/nixos/modules/services/desktops/oo7.nix"
    "${inputs.nixpkgs-unstable}/nixos/modules/security/pam.nix"
    "${inputs.nixpkgs-unstable}/nixos/modules/services/security/fprintd.nix"
  ];

  environment.systemPackages = with pkgs-unstable;
  [
    oo7 oo7-portal
  ];

  nixpkgs.overlays =
  [
    (final: prev:
    {
      inherit (pkgs-unstable) oo7-pam oo7;
    }
    )
  ];

  services.oo7.enable = true;
  security.pam.services."oo7".oo7.enable = true;
}
