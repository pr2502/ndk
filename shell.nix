let
  sources = import ./npins;
  pkgs = import sources.nixpkgs {
    overlays = [(import sources.rust-overlay)];
  };

  rustToolchain = pkgs.rust-bin.stable.latest.default.override {
    extensions = ["rust-src" "rust-analyzer"];
  };
in
pkgs.mkShell {
  nativeBuildInputs = [
    rustToolchain
  ];
}
