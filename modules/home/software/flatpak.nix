{
  inputs,
  ...
}:

{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  services.flatpak.packages = [
    "com.actualbudget.actual"
    "net.ankiweb.Anki"
    "org.signal.Signal"
    "com.slack.Slack"
    "com.heroicgameslauncher.hgl"
    "com.discordapp.Discord"
    "org.mozilla.thunderbird"
    # "https://chrisdkn.github.io/Amethyst-Mod-Manager/amethyst.flatpakref"
    # "com.google.AndroidStudio"
  ];
}
