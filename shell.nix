{
  pkgs ? import <nixpkgs> { },
}:
let
  package = (pkgs.callPackage ./default.nix { }).overrideAttrs (_: {
    # do not care about source changes, only package itself matters
    src = null;
  });
in
pkgs.mkShell {
  src = null;
  inputsFrom = [
    (package.overrideAttrs (_: {
      nativeCheckInputs = [ ];
    }))
  ];
  packages = with pkgs; [
    clippy
    cargo-audit
    rustfmt
    rust-analyzer
  ];
  RUST_BACKTRACE = "full";

  shellHook = ''
    if ! command -v jj; then export PATH="${pkgs.jujutsu}/bin:$PATH"; fi
  '';
}
