# The website is static files: this shell only brings what's needed to preview
# it and to re-export the app's screenshots. nixpkgs is pinned to the same
# commit as ../server/shell.nix; bump both together.
{ pkgs ? import (builtins.fetchTarball {
    # nixos-26.11, 2026-12-06
    url = "https://github.com/NixOS/nixpkgs/archive/dd3cfcafd3168dacca0c76edcb40f60247041ade.tar.gz";
    sha256 = "10nsp2fbam3imvd36mb2h47ma0ysj963z0ipgvyv0k18pl3r9hjg";
  }) {}
}:

pkgs.mkShell {
  packages = with pkgs; [
    # `python3 -m http.server`: preview the page at http://localhost:8000
    python3
    # cwebp: turns ../application/design/current/screens/*.png into assets/img/*.webp
    libwebp
  ];
}
