# CV in Typst

These are a minimalistic and modern CV and cover letter written in Typst.

![thumbnail](thumbnail.png)

## Setup

This repo includes its fonts and a reproducible [devenv](https://devenv.sh/) shell.
Install Nix with flakes enabled and devenv, then run:

```sh
devenv shell
```

Available commands (also exposed as devenv scripts):

```sh
just compile-cv
just compile-letter
just watch-cv
just watch-letter
just check
```

`check` compiles both templates to `/tmp` without changing tracked output files. The templates use Typst packages; their first compile may download dependencies, so network access is needed once.

For manual setup, install [Typst](https://typst.app) and run the same `typst` commands using `--font-path ./fonts`.

See docs of [light-cv](https://github.com/AnsgarLichter/light-cv).

## Releases

Releases are managed by semantic-release. Conventional Commits determine the next version (`fix:` = patch, `feat:` = minor, breaking changes = major). On merges to `main`, the workflow updates `typst.toml`, creates a `vX.Y.Z` tag, and publishes GitHub release notes. Do not create release tags manually.

## Inspiration

- [brilliant-CV](https://github.com/mintyfrankie/brilliant-CV) as this project was an inspiration for the CV template.
- [light-cv](https://github.com/AnsgarLichter/light-cv) as this project was an inspiration for the CV template.
- [Awesome CV
](https://github.com/posquit0/Awesome-CV) as this project was an inspiration for the CV template.
- [Ritabh Ranjan's CV](https://www.overleaf.com/articles/ritabh-ranjans-cv/ngtndgryfykt) as this project was an inspiration for the CV template.
- [hipster-cv](https://github.com/latex-ninja/hipster-cv) as this project was an inspiration for the CV template.

## Output

- [CV](./output/cv.pdf)
- [Cover Letter](./output/letter.pdf)