{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
  cfg = config.hrndz;
  brewPrefix = config.homebrew.prefix;
  freshclamConf = pkgs.writeText "freshclam.conf" ''
    DatabaseDirectory ${brewPrefix}/var/lib/clamav
    DatabaseMirror database.clamav.net
  '';
in
{
  config = mkIf cfg.tooling.macAdmin.enable {
    homebrew.brews = [
      "carthage"
      "clamav"
      "libmagic"
      "makensis"
      "msitools"
      "osslsigncode"
    ];
    homebrew.casks = [
      "apparency"
      # "suspicious-package" # disable - causing install issues
    ];

    launchd.user.agents.freshclam.serviceConfig = {
      ProgramArguments = [
        "${brewPrefix}/bin/freshclam"
        "--config-file=${freshclamConf}"
      ];
      RunAtLoad = true;
      StartInterval = 86400;
      StandardOutPath = "/tmp/freshclam.log";
      StandardErrorPath = "/tmp/freshclam.log";
    };
  };
}
