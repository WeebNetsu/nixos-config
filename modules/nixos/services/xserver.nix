{
  lib,
  config,
  host,
  ...
}:

{
  services.xserver = {
    # Add open source nvidia drivers
    enable = true;
    # include nvidia drivers, but only if the host is desktop
    videoDrivers = if host == "desktop" then [ "nvidia" ] else [ ];

    # Configure keymap in X11
    xkb = {
      layout = "za";
      variant = "";
    };
  };
}
