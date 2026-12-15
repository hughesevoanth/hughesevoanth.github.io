# Helpers for the lab book. Run them from the top folder of the site.
#
#   new_post("Does X bias Y?")     start a private draft
#   drafts()                       list your drafts
#   preview_post("does-x-bias-y")  look at one in the browser
#   publish_post("does-x-bias-y")  move it into the public lab book
#
# Only base R is used here. Nothing in this file commits or pushes.

.site_root <- function() {
  if (!file.exists("_quarto.yml") || !dir.exists("lab-book"))
    stop("Run this from the top folder of the site (the one with _quarto.yml).", call. = FALSE)
  invisible(TRUE)
}

.slug <- function(title) {
  s <- tolower(iconv(title, to = "ASCII//TRANSLIT", sub = ""))
  s <- gsub("[\"'`^~]", "", s)   # accents become marks on some systems
  s <- gsub("^-+|-+$", "", gsub("[^a-z0-9]+", "-", s))
  if (!nzchar(s)) stop("The title needs at least one letter or number.", call. = FALSE)
  sub("-+$", "", substr(s, 1, 60))
}

.find_draft <- function(slug) {
  all <- list.dirs("lab-book/drafts", recursive = FALSE, full.names = FALSE)
  hit <- all[all == slug | sub("^\\d{4}-\\d{2}-\\d{2}-", "", all) == slug]
  if (length(hit) == 0) stop("No draft called '", slug, "'. Run drafts() to see them.", call. = FALSE)
  if (length(hit) > 1) stop("More than one draft matches. Use the full name: ",
                            paste(hit, collapse = ", "), call. = FALSE)
  hit
}

new_post <- function(title, date = Sys.Date()) {
  .site_root()
  name <- paste0(format(as.Date(date)), "-", .slug(title))
  dir <- file.path("lab-book/drafts", name)
  if (dir.exists(dir) || dir.exists(file.path("lab-book/posts", name)))
    stop("There is already a post called ", name, ".", call. = FALSE)
  dir.create(dir, recursive = TRUE)
  txt <- readLines("lab-book/_template.qmd", encoding = "UTF-8")
  txt <- gsub("{{TITLE}}", gsub('"', '\\"', title, fixed = TRUE), txt, fixed = TRUE)
  txt <- gsub("{{DATE}}", format(as.Date(date)), txt, fixed = TRUE)
  file <- file.path(dir, "index.qmd")
  writeLines(enc2utf8(txt), file, useBytes = TRUE)
  message("Draft started: ", file, "\nDrafts stay on this computer until you run publish_post().")
  invisible(file)
}

drafts <- function() {
  .site_root()
  sort(list.dirs("lab-book/drafts", recursive = FALSE, full.names = FALSE))
}

preview_post <- function(slug) {
  .site_root()
  system2("quarto", c("preview", shQuote(file.path("lab-book/drafts", .find_draft(slug), "index.qmd"))))
}

publish_post <- function(slug) {
  .site_root()
  name <- .find_draft(slug)
  from <- file.path("lab-book/drafts", name)
  to <- file.path("lab-book/posts", name)
  if (dir.exists(to)) stop(to, " already exists.", call. = FALSE)

  # Rendered copies of the draft are left behind, not moved.
  unlink(file.path(from, c("index.html", "index_files")), recursive = TRUE)
  if (!file.rename(from, to)) stop("Could not move the draft.", call. = FALSE)

  # The build checks that the post declares simulated or public data.
  status <- system2("quarto", c("render", shQuote(file.path(to, "index.qmd"))))
  if (status != 0) {
    file.rename(to, from)
    unlink(file.path("_freeze/lab-book/posts", name), recursive = TRUE)
    stop("The post did not build, so it is back in your drafts. The reason is printed above.", call. = FALSE)
  }
  message("\nReady to publish: ", to,
          "\nRead it once more, then run:\n",
          "  git add ", to, " _freeze\n",
          "  git commit -m \"Lab book: ", sub("^\\d{4}-\\d{2}-\\d{2}-", "", name), "\"\n",
          "  git push")
  invisible(to)
}
