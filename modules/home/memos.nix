{
  config,
  lib,
  pkgs,
  ...
}:

let
  home = config.home.homeDirectory;
  executable = lib.getExe pkgs.memos;
  address = "127.0.0.1";
  port = 5230;
  dataDirectory = "${home}/Library/Application Support/memos";
  logFile = "${home}/Library/Logs/memos.log";
  logLevel = "warn";
in
{
  launchd.agents.memos = {
    enable = true;
    config = {
      ProgramArguments = [
        executable
        "--addr"
        address
        "--port"
        (toString port)
        "--data"
        dataDirectory
        "--log-level"
        logLevel
      ];
      RunAtLoad = true;
      KeepAlive = true;
      ProcessType = "Background";
      StandardOutPath = logFile;
      StandardErrorPath = logFile;
    };
  };
}
