_:

{
  homebrew = {
    enable = true;
    onActivation.cleanup = "check";
    taps = [ "can1357/tap" ];
    brews = [ "can1357/tap/omp" ];
    casks = [
      "focusrite-control"
      "claude"
      "whatsapp"
      "brave-browser"
      "zed"
    ];
  };
}
