{
  pkgs,
  unstable,
  ...
}:

{
  nixpkgs.config = {
    allowUnfree = true;

    # problems.handlers = {
    #   # because sublime text 4 relies on unsupported ssl
    #   sublimetext4.broken = "warn";
    # };

    # permittedInsecurePackages = [
    #   # required by sublime text https://github.com/sublimehq/sublime_text/issues/5984
    #   "openssl-1.1.1w"
    #   #   "ventoy-gtk3-1.1.10"
    # ];
  };

  # gtk = {
  #   enable = true;
  #   gtk4.theme = null;
  #   font = {
  #     name = "Lexend";
  #     size = 11;
  #   };
  # };

  # programs with no additional configuration do not need their
  # own dedicated files, instead we can just list them here
  programs = {
    obsidian.enable = true;
    # thunderbird.enable = true; # crashing
    # distrobox.enable = true;
    # zoom-us.enable = true;
    # element-desktop.enable = true;
    # cava.enable = true;
    # cavalier.enable = true;
    # onlyoffice.enable = true;

  };

  qt = {
    enable = true;
    platformTheme.name = "kde"; # sets QT_QPA_PLATFORMTHEME
    style.name = "breeze";
  };

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    brave
    # drawing
    # blueman
    bs-manager
    mongodb-compass
    brightnessctl # laptop change screen brightness
    pinentry-all # for gpg to work nicely
    # slack # crashes on notification receive
    telegram-desktop
    opencode-desktop
    # discord # crashes
    # handbrake
    pinta
    sqlitebrowser
    audacity
    # gparted-full
    warpinator
    # xfce4-terminal
    kitty
    # alacritty
    # parted
    lmstudio
    # nemo
    rclone # actually good nextcloud/megasync alternative
    sublime4
    qbittorrent
    zip
    libreoffice
    # chromium
    # librewolf
    gnome-calculator
    gnome-calendar
    calc
    # liquidsoap
    # openai-whisper
    imv # sxiv alternative
    satty # flameshot alternative
    slurp # "select a region in wayland and print it to stdout" used by grim/satty
    grim # required by flameshot and satty on wayland systems
    hyprpicker # color picker
    wl-clipboard # required by hyprpicker
    yt-dlp
    kdePackages.ark # gui zip extractor
    newsflash # rss reader
    lm_sensors # see pc temps
    openssl
    super-productivity

    #development
    dig
    just # pretty comfy package.json script alternative for gleam
    just-lsp
    nodejs_24
    pnpm
    lovr
    lua
    luarocks
    # nimble
    # nim
    # mongodb-atlas-cli
    # qpdf # decrypt pdfs
    mongodb-tools
    gcc
    python312
    pdm
    # uv # comfyui
    # python314Packages.virtualenv
    # python314Packages.numpy
    # libGL # sparking zero irl
    typescript
    # websocat # testing web sockets `websocat ws://localhost:4000/ws`
    gleam
    # ---- needed by gleam ----
    inotify-tools
    beam28Packages.elixir
    beam28Packages.erlang
    # the beam29Packages compile seems to fail for rebar3
    beam28Packages.rebar3
    # ---- needed by gleam ----
    mkcert # make certs locally (wildduck)
    claude-code

    # inputs.comfyui-nix.packages.${pkgs.system}.comfyui-cuda
    # unstable packages
    unstable.fresh-editor

    # YOUTUBE
    vivaldi
    vivaldi-ffmpeg-codecs
    kdePackages.kdenlive
    gimp-with-plugins

    # gaming
    # heroic # crashes
    # lsfg-vk # lossless scaling
    # lsfg-vk-ui
    # for mod organizer 2
    # xdg-utils
    # procps
    # cabextract
    # protontricks
    # winetricks

    # virtualization https://www.youtube.com/watch?v=T68CTiudCVI
    # ovmf

    # gnome-disk-utility

    # dolphin fix weird dark mode
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.qqc2-desktop-style
    # once installed, run qt6ct and set the theme to darker
    kdePackages.qt6ct
  ];
}
