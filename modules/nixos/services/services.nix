{
  ...
}:

{
  services = {
    # Enable CUPS to print documents.
    printing.enable = true;

    # other services
    playerctld.enable = true; # play pause from anywhere support

    # vpn
    mullvad-vpn.enable = true;

    # enable keyring
    dbus.enable = true;
    gnome.gnome-keyring.enable = true;

    flatpak.enable = true;

    # Enable the KDE Desktop Environment
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    # VR :)
    wivrn.enable = true;
    # monado = {
    #   enable = true;
    #   defaultRuntime = true; # Register as default OpenXR runtime
    # };
  };
}
