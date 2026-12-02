{ pkgs, ... }:

{
  # Reproducible local tools for this Typst CV project.
  packages = with pkgs; [
    typst
    just
    git
    nodejs_24
  ];

  env.TYPST_PACKAGE_PATH = "${toString ./.}/.typst/packages";

  scripts = {
    compile-cv.exec = "typst compile --root . --font-path ./fonts ./template/cv.typ ./output/cv.pdf";
    compile-letter.exec = "typst compile --root . --font-path ./fonts ./template/letter.typ ./output/letter.pdf";
    watch-cv.exec = "typst watch --root . --font-path ./fonts ./template/cv.typ ./output/cv.pdf";
    watch-letter.exec = "typst watch --root . --font-path ./fonts ./template/letter.typ ./output/letter.pdf";
    check.exec = ''
      typst compile --root . --font-path ./fonts ./template/cv.typ /tmp/typcv-cv.pdf
      typst compile --root . --font-path ./fonts ./template/letter.typ /tmp/typcv-letter.pdf
    '';
  };

  enterShell = ''
    echo "Typst CV dev environment ready. Run 'just --list' to see available commands."
  '';
}
