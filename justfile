# Run with `devenv shell` then `just <recipe>`.

compile-cv:
  typst compile --root . --font-path ./fonts ./template/cv.typ ./output/cv.pdf

compile-letter:
  typst compile --root . --font-path ./fonts ./template/letter.typ ./output/letter.pdf

watch-cv:
  typst watch --root . --font-path ./fonts ./template/cv.typ ./output/cv.pdf

watch-letter:
  typst watch --root . --font-path ./fonts ./template/letter.typ ./output/letter.pdf

check:
  typst compile --root . --font-path ./fonts ./template/cv.typ /tmp/typcv-cv.pdf
  typst compile --root . --font-path ./fonts ./template/letter.typ /tmp/typcv-letter.pdf
