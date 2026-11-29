{ inputs, pkgs, username, ... }:
{
  environment.systemPackages = with pkgs; [
    egl-wayland
    dconf
    papirus-icon-theme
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

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      icon-theme = "Papirus-Dark";
    };
  }
}
