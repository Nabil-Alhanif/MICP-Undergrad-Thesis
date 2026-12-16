{
  description = "Python environment for the thesis and SeaSlides tooling";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system:
          f (import nixpkgs { inherit system; }));
    in
    {
      devShells = forAllSystems (pkgs:
        let
          py = pkgs.python313Packages;
          typ2pptx = py.buildPythonPackage {
            pname = "typ2pptx";
            version = "0.2.3";
            format = "pyproject";
            src = py.fetchPypi {
              pname = "typ2pptx";
              version = "0.2.3";
              hash = "sha256-zqCoyHsUV56UoB3Ebjo5q7Fgv1O1hwkTEggkhwLajgc=";
            };
            build-system = [ py.setuptools py.wheel ];
            dependencies = with py; [
              cssselect
              lxml
              pillow
              python-pptx
              typst
            ];
          };
          python = pkgs.python313.withPackages (ps: [
            ps.typst
            typ2pptx
            ps.pymupdf
            ps.aiohttp
            ps.python-pptx
            ps.mammoth
            ps.markdownify
            ps.ebooklib
            ps.nbconvert
            ps.openpyxl
            ps.requests
            ps.beautifulsoup4
            ps.curl-cffi
            ps.pillow
            ps.numpy
            ps.opencv4
            ps.pandas
            ps.matplotlib
            ps.edge-tts
          ]);
        in
        {
          default = pkgs.mkShell {
            packages = [
              python
              pkgs.typst
            ];
          };
        });
    };
}
