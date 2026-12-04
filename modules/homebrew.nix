_:

{
  nix-homebrew.taps."anindyasarup/homebrew-local" = builtins.path {
    path = ../homebrew-local;
    name = "homebrew-local";
  };

  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "check";
      autoUpdate = true;
      upgrade = true;
    };
    taps = [ "can1357/tap" ];
    brews = [ "can1357/tap/omp" ];
    casks = [
      "focusrite-control"
      "claude"
      "whatsapp"
      "brave-browser"
      "zed"
      "anindyasarup/local/rex"
    ];
  };
}
