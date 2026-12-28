{
  ...
}:

{
  networking = {
    hostName = "nixos"; # Define your hostname.

    hosts = {
      # for wildduck
      "127.0.0.1" = [ "mail.teacher.com" ];
    };

    # hosts = {
    #   # this is for local wildduck server, feel free to remove later
    #   "127.0.0.1" = [
    #     "teacher.com"
    #     "mail.teacher.com"
    #   ];
    # };

    # Enable networking
    networkmanager.enable = true;

    # Open ports in the firewall.
    firewall = {
      enable = true;
      # Warpinator uses 42000 for transfers and 42001 for authentication
      allowedTCPPorts = [
        # 42000 # warpinator
        # 42001 # warpinator
        # 9999 # i2pd
        # 8080
        # 4000
        # 3000
        # 9757 # wivrn
        # 22 # openssh
        # 1234 # lm-studio
      ];
      allowedUDPPorts = [
        # 42000 # warpinator
        # 42001 # warpinator
        # 9999 # i2pd
        # 8080
        # 4000
        # 3000
        # 9757 # wivrn
        # 5353 # wivrn
        # 1234 # lm-studio
      ];
    };
  };
}
