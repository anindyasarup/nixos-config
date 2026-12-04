{ lib, pkgs, ... }:

let
  prependRexBinDirToPath = ''
    if [ -n "$REX_BIN_DIR" ]; then
      export PATH="$REX_BIN_DIR:$PATH"
    fi
  '';
in
{
  programs = {
    zsh.initContent = lib.mkOrder 2000 prependRexBinDirToPath;
    bash.initExtra = lib.mkOrder 2000 prependRexBinDirToPath;
  };

  targets.darwin.defaults."com.superlogical.rex" = {
    "Workspace.terminalFontPointSize" = 20.0;
    "Workspace.sidebarTextPointSize" = 14.0;
    "Workspace.tabStyle" = "vertical";
    "Workspace.terminalUseThemePalette" = false;
    "Workspace.darkThemeID" = "merino-dark";
    "Workspace.lightThemeID" = "merino-light";
    "Workspace.interfaceStyle" = "blendTheme";
    "Workspace.terminalStartupCommand" = "${pkgs.bashInteractive}/bin/bash -l";
    "Workspace.terminalFontName" = "JetBrainsMono Nerd Font Mono";
    "Workspace.terminalOptionKeyBehavior" = "actsAsAlt";
    "Workspace.showsProgramActivityNotifications" = true;
    "Workspace.prefersGeneratedTitles" = true;
  };
}
