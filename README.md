# hughesevoanth.github.io

The source for my website and lab book: https://hughesevoanth.github.io

Built with [Quarto](https://quarto.org) and R.

## First-time setup

You need [Quarto](https://quarto.org/docs/get-started/), R, and these packages:

```r
install.packages(c("knitr", "rmarkdown", "ggplot2", "scales"))
```

1. On GitHub, create an empty public repository called `hughesevoanth.github.io`.
2. In that repository, open Settings, then Pages, and set Source to **GitHub Actions**.
3. From this folder, run:

```sh
git init -b main
git add .
git commit -m "First version of the site"
git remote add origin https://github.com/hughesevoanth/hughesevoanth.github.io.git
git push -u origin main
```

The Actions tab shows the build.

## Writing a lab book post

Open R in this folder:

```r
new_post("Does X bias Y?")      # starts a private draft
preview_post("does-x-bias-y")   # shows it in the browser
publish_post("does-x-bias-y")   # moves it into the lab book
```

Then commit and push. Posts use simulated or public data only, and the build stops if a post does not say which.

`CLAUDE.md` explains the rest, for Claude Code and for people.

## Fonts

Gentium Book Plus, Public Sans and Source Code Pro are included under the SIL Open Font License. The licences are in `assets/fonts/`.
