{
  pkgs,
  ...
}:

{
  programs.librewolf = {
    enable = false;

    # profiles = {
    #   netsu = {
    #     name = "Netsu";
    #     search = {
    #       order = [
    #         "ddg"
    #         "google"
    #       ];
    #       engines = {
    #         nix-packages = {
    #           name = "Nix Packages";
    #           urls = [
    #             {
    #               template = "https://search.nixos.org/packages";
    #               params = [
    #                 {
    #                   name = "type";
    #                   value = "packages";
    #                 }
    #                 {
    #                   name = "query";
    #                   value = "{searchTerms}";
    #                 }
    #               ];
    #             }
    #           ];

    #           # icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
    #           definedAliases = [ "@np" ];
    #         };
    #       };
    #     };
    #   };
    # };
  };
}
