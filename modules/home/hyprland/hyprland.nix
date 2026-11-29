{ inputs, pkgs, config, ... }:
let
  device = name: config: ''
    hl.device({
      name = "${name}",
      ${config}
    })
  '';
in
{
  home.packages = with pkgs; [
    kitty
    brightnessctl
    wl-clipboard
    hyprshot
    satty
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    xwayland = {
      enable = true;
    };

    systemd.enable = true; 

    settings = {
      /*monitor = [
        "eDP-1, 1920x1200@60, 0x0, 1"
	      #"HDMI-A-2, 1920x1080@60,1920x0,1"
	      #", preferred, auto, 1, mirror, eDP-1"
      ];*/

/*      env = [
        ''GLX_VENDOR_LIBRARY_NAME, nvidia'' 
        ''GBM_BACKEND, nvidia-drm''
      ];*/

      config = {
        decoration = {
          rounding = 5;
        };

        dwindle = {
          preserve_split = true;
        };

        general = {
          gaps_out = 10;
        };

        input = {
          kb_layout = "us";
          touchpad = {
            natural_scroll = true;
            tap_to_click = true;
          };

          exec-once = [
            "exec systemctl --user import-environment PATH && systemctl --user restart xdg-desktop-portal.service"
            "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_DATA_DIRS"
            "caelestia-shell"
            "hyprdynamicmonitors run"
          ];
        };
      };
    };

    extraConfig = (device "steelseries-steelseries-rival-3" "sensitivity=-0.6");
  };
}
