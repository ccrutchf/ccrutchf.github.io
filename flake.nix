{
  description = "ccrutchf.github.io: Jekyll site and publications page generator";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        # generate_publications.py needs bibtexparser 1.x (pyproject: ^1.4.0).
        python = pkgs.python3.withPackages (ps: [ ps.bibtexparser ]);

        ruby = pkgs.ruby;

        generatePublications = pkgs.writeShellApplication {
          name = "generate-publications";
          runtimeInputs = [ python ];
          text = ''
            python3 ./generate_publications.py
          '';
        };

        # Just the TeX packages the moderncv CV in cv/ needs.
        tex = pkgs.texliveSmall.withPackages (ps: with ps; [
          latexmk etoolbox xargs xcolor fancyhdr microtype url xkeyval
          fontawesome marvosym standalone collection-fontsrecommended bigfoot svn-prov
        ]);

        buildCv = pkgs.writeShellApplication {
          name = "build-cv";
          runtimeInputs = [ python tex ];
          text = ''
            python3 ./generate_publications.py > /dev/null
            mkdir -p assets/pdfs
            (cd cv && latexmk -g -pdf -interaction=nonstopmode -halt-on-error main.tex)
            cp cv/main.pdf assets/pdfs/Crutchfield_CV.pdf
          '';
        };

        serve = pkgs.writeShellApplication {
          name = "serve";
          runtimeInputs = [ python ruby pkgs.bundler ];
          text = ''
            export BUNDLE_PATH="$PWD/.bundle/gems"
            python3 ./generate_publications.py > /dev/null
            bundle install --quiet
            bundle exec jekyll serve --future --livereload "$@"
          '';
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            python
            ruby
            pkgs.bundler
            pkgs.gcc
            pkgs.gnumake
            pkgs.pkg-config
            generatePublications
            buildCv
            serve
          ];

          shellHook = ''
            export BUNDLE_PATH="$PWD/.bundle/gems"
          '';
        };

        apps = {
          generate-publications = flake-utils.lib.mkApp { drv = generatePublications; };
          build-cv = flake-utils.lib.mkApp { drv = buildCv; };
          serve = flake-utils.lib.mkApp { drv = serve; };
          default = flake-utils.lib.mkApp { drv = serve; };
        };
      });
}
