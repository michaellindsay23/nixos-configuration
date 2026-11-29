{ inputs, pkgs, username, ... }:
{
  environment.systemPackages = with pkgs; [
    egl-wayland
  ];

  #services.xserver.enable = false;

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    package = inputs.hyprland.packages."${pkgs.system}".hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.system}.xdg-desktop-portal-hyprland;
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    config = {
      common.default = [ "*" ];
    };
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  }; 

  programs.dconf.enable = true;
}
