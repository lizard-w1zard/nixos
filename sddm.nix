{ pkgs, ... }:
let
  sddm-theme = pkgs.catppuccin-sddm.override {
    flavor = "mocha";
    accent = "blue";
    font = "JetBrainsMono Nerd Font";
    fontSize = "11";
  };
in
{
  # NixOS сам склеит этот список с основным environment.systemPackages из configuration.nix
  environment.systemPackages = [
    sddm-theme
  ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "catppuccin-mocha-blue";
    extraPackages = with pkgs; [
      qt6.qt5compat
      kdePackages.qtsvg
      kdePackages.qtmultimedia
      kdePackages.qtvirtualkeyboard
    ];
  };
}
