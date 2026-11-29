{ pkgs, ... }:
{
  # Icon themes
  home.packages = with pkgs; [
    adwaita-icon-theme
  ];

  gtk = {
    enable = true;
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
}
