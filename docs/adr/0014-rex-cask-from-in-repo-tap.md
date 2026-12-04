# 14. Terminal: Rex as a cask from an in-repo tap

Status: Accepted

Files: homebrew-local/Casks/rex.rb, modules/homebrew.nix, modules/home/rex.nix

Rex has no nixpkgs package and no upstream cask, and its only macOS
download is a DMG behind a "latest" URL with no version in it. A Nix
derivation would need a pinned hash that breaks on every release, and a
read-only store install would stop Rex's Sparkle updater. So Rex is a
cask in a one-cask tap kept in this repo (`homebrew-local/`), not a
separate tap repository for one file. The app owns its updates, the
reverse of Ghostty (0003), where nixpkgs bumps deliver updates and the
in-app updater is off. The cask sets `auto_updates`, so the activation
`brew upgrade` leaves Rex alone.

The `rex` CLI comes from Rex itself: each Rex terminal gets the running
server's copy in `REX_BIN_DIR` and at the front of `PATH`, but
nix-darwin resets `PATH` at shell startup. `modules/home/rex.nix` puts
`REX_BIN_DIR` back in front as the last step of interactive zsh and bash
init, as Rex's docs advise. It stays out of `home.sessionPath`, which
would add an empty `PATH` entry outside Rex, and there is no
`~/.local/bin` link, which could shadow the copy matching the server.
So `rex` is on `PATH` only inside Rex terminals.

Rex settings are pinned in its `com.superlogical.rex` preferences domain
until `init.lua`'s `rex.set` covers general settings, then move to a
managed `init.lua`. The pinned settings reproduce the Ghostty setup
(bash login shell, Nerd Font, Option as Alt), and the theme stays on
Rex's default Merino themes, pinned explicitly.

nix-homebrew registers the tap (`nix-homebrew.taps`, mixed mode) from a
fixed-name store path of the folder. There is no `homebrew.taps` entry,
since that would imply a GitHub repo to clone. Trust comes only from
nix-darwin's per-cask `trusted` default, which trusts exactly
`anindyasarup/local/rex` in the Brewfile; nix-homebrew's `trust` option
is unused so the two can't drift. With `sha256 :no_check` there is no
integrity check, and Gatekeeper only proves "some notarized developer", so
a `postflight_steps` `codesign --verify --deep --strict` against a
requirement pinning Superlogical's Developer ID team (`AG92C3PT77`)
stands in for the checksum: a mismatch fails the install and Homebrew
reverts the app. Revisit if Superlogical publishes versioned or stable
release URLs (`latest.dmg` already redirects to a versioned file): then a
`ghostty-bin`-style package with CI version bumps becomes viable.
