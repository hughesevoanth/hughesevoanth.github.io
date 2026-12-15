# David A. Hughes: personal research site

A Quarto website with a public lab book, published at https://hughesevoanth.github.io by GitHub Pages.
The owner codes in R. This is his personal site, not a Pennington Biomedical or lab site.

**This repository is public.** Anyone can read every committed file and its history, including this one.

## Rules that always apply

1. **Lab book posts use simulated or public data only.** Never use, quote or summarise data from UK Biobank, All of Us, ALSPAC, or any collaborator's or unpublished study. That covers individual-level data, small-cell counts, unpublished estimates and file paths that reveal a project. If you are not sure the data are public, stop and ask David.
2. **Never commit data files or drafts.** `.gitignore` blocks both. Don't use `git add -f` to get round it. A small file that is already public may go in a `data-public/` folder beside the post.
3. **Never invent facts about David.** No made-up talks, courses, papers, awards, dates or quotes. If something is missing, ask him or leave a `TODO (David)` comment.
4. **Ask before every `git push`.** Pushing to `main` publishes the site within minutes.
5. **Don't present this as an official lab page.** The lab is mentioned under Research and links to the Pennington Biomedical page. Keep it that way.

## Commands

| Task | Command |
|---|---|
| Preview the site | `quarto preview` |
| Build everything | `quarto render` |
| Start a lab book draft | `Rscript -e 'new_post("Does X bias Y?")'` |
| List drafts | `Rscript -e 'drafts()'` |
| Preview a draft | `quarto preview lab-book/drafts/<name>/index.qmd` |
| Move a draft into the lab book | `Rscript -e 'publish_post("does-x-bias-y")'` |
| Find unfinished content | `grep -rn "TODO (David)" --include="*.qmd" .` |
| Redraw the home page tree | `Rscript R/home_tree.R` |

Run them from the top folder. `.Rprofile` loads the lab book helpers, so don't use `Rscript --vanilla`.

## Where things are

| Path | What it holds |
|---|---|
| `_quarto.yml` | Menu, footer, theme and build settings |
| `index.qmd`, `about.qmd`, `research.qmd`, `software.qmd`, `data.qmd`, `talks.qmd`, `teaching.qmd` | One file per page |
| `publications.qmd` | Publications page. Its content comes from `data-site/publications.yml` |
| `lab-book/posts/` | Published posts, one folder each |
| `lab-book/drafts/` | Private drafts, ignored by git |
| `lab-book/_template.qmd` | Starting point that `new_post()` copies |
| `R/labbook.R` | The lab book helpers |
| `R/theme.R` | `theme_labbook()` and `lab_colours` for figures |
| `scripts/check-posts.lua` | Stops the build if a post does not declare its data source |
| `assets/light.scss`, `assets/dark.scss` | Colours for each mode |
| `assets/site.scss` | Type and layout for both modes |
| `_freeze/` | Stored R results. **Commit this folder** |
| `_site/` | Built site. Never commit or edit it |

## How publishing works

R runs on David's computer only. Quarto stores the results in `_freeze/`, and GitHub builds the pages from them without R.

So when a post changes:

1. Render it locally, so `_freeze/` is up to date.
2. Commit the post and `_freeze/` together.
3. Ask David, then push.

If the GitHub build fails saying it cannot find R, a post was edited but not rendered. Render it, commit `_freeze/` and push again.

If only an R package or `R/theme.R` changed, Quarto won't notice. Force a rerun by rendering that post by its own path.

Don't use `quarto publish`. It skips the GitHub workflow.

## Writing a lab book post

Start with `new_post()`. Each post needs this at the top:

```yaml
title: "A question, in plain words"
description: "One sentence saying what was asked."
date: "YYYY-MM-DD"
categories: [statistics, simulation]
data-source: simulated      # or public
data-ref: ""                # required if public: dataset name and link
```

The order is Question, Short answer, Data, Analysis, What I would check next, Session.

- Put the answer near the top, in the `.short-answer` block.
- Use inline R for every number in the text, so the words can't drift from the results.
- Call `set.seed()` in the first chunk.
- Give every figure a `fig-cap` and a `fig-alt`, and use `theme_labbook()` with `lab_colours`.
- Reuse existing categories. Check them with `grep -rh "^categories" lab-book/posts`.
- Keep a post to one question. A second question is a second post.
- Say what the analysis can't show. Null and awkward results are worth posting.
- Where theory gives an answer, check the simulation against it.

## Statistics

- Keep exposures continuous. Don't split them into groups unless the post is about splitting.
- Report exact p-values, with estimates and confidence intervals.
- Build models up in steps: minimal adjustment first, then add covariates.

## Adding a publication

Add an entry at the top of its year in `data-site/publications.yml`, following the ones already there.

- Take the details from the DOI or PubMed record, never from memory.
- Check it is the right person. Other people called David Hughes publish in molecular epidemiology. Match the ORCID, 0000-0002-9644-8998, or the co-authors and affiliation, and ask David if unsure.
- When a preprint is published in a journal, replace its entry.

## Writing style

Plain and direct, in the first person. Short sentences, sentence-case headings. No hype, no filler, no em dashes. Show David any new wording that speaks for him before it is committed.

## Before saying a change is done

1. `quarto render` finishes without errors.
2. Look at the changed page in `quarto preview`, in light and dark mode and at phone width.
3. `git status` shows no data files or drafts.
