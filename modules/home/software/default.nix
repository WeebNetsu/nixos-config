{ ... }:

{
  imports = [
    ./vscode.nix
    ./vscodium.nix
    ./git.nix
    ./nh.nix
    ./flatpak.nix
    ./packages.nix
    # ./flutter.nix
    ./bash.nix
    ./gpg.nix
    ./zed-editor.nix
    ./librewolf.nix
  ];
}
