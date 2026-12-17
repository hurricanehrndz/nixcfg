{
  pkgs,
  lib,
  ...
}:
let
  username = "hurricane";
  homeDir = "/Users/${username}";
in
{
  age = {
    secrets = { };
  };

  # system customization via gated options
  hrndz = {
    roles.developerWorkstation.enable = true;
    roles.vmHost.enable = true;
    tooling.documentTools.enable = true;
    tooling.js.enable = true;
    tooling.ai.enable = true;
    services.syncthing.enable = true;
  };

  users.users.${username} = {
    home = homeDir;
    isHidden = false;
    shell = pkgs.zsh;
  };

  home-manager.users."${username}" = {
    home.stateVersion = "26.05";
  };

  homebrew.casks = [
    "1password"
    "google-chrome"
  ];

  system.primaryUser = "${username}";
  system.stateVersion = lib.mkForce 7;
}
