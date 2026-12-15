# Draws the tree on the home page. Run: Rscript R/home_tree.R
# 90 simulated variables in 9 correlated groups, clustered on 1 - |r|.
# The dot marks the variable in each cluster with the highest summed r^2.
set.seed(2026)
n <- 400; sizes <- c(16, 6, 12, 9, 14, 5, 11, 7, 10)
X <- do.call(cbind, lapply(sizes, function(k) {
  f <- rnorm(n)
  sapply(seq_len(k), function(i) { w <- runif(1, 0.6, 0.95); w * f + sqrt(1 - w^2) * rnorm(n) })
}))
R <- cor(X)
h <- hclust(as.dist(1 - abs(R)), method = "average")
cl <- cutree(h, k = length(sizes))
pv <- sapply(unique(cl), function(k) { i <- which(cl == k); i[which.max(rowSums(R[i, i, drop = FALSE]^2))] })

W <- 1200; H <- 190; p <- ncol(X)
xleaf <- numeric(p); xleaf[h$order] <- (seq_len(p) - 0.5) / p * W
top <- max(h$height) * 1.02
y <- function(v) H * (1 - v / top)
px <- function(j, xs) if (j < 0) xleaf[-j] else xs[j]
ht <- function(j) if (j < 0) 0 else h$height[j]
xs <- numeric(p - 1); d <- character(p - 1)
for (i in seq_len(p - 1)) {
  a <- h$merge[i, 1]; b <- h$merge[i, 2]
  xa <- px(a, xs); xb <- px(b, xs); xs[i] <- (xa + xb) / 2
  d[i] <- sprintf("M%.1f %.1fV%.1fH%.1fV%.1f", xa, y(ht(a)), y(h$height[i]), xb, y(ht(b)))
}
svg <- c("```{=html}",
  '<figure class="tree">',
  sprintf('<svg viewBox="0 0 %d %d" role="img" aria-label="A clustering tree of %d simulated variables. A dot marks one representative variable in each of %d clusters.">', W, H + 14, p, length(pv)),
  sprintf('<path d="%s"/>', paste(d, collapse = "")),
  sprintf('<circle cx="%.1f" cy="%d" r="5.5"/>', xleaf[pv], H + 5),
  "</svg>",
  sprintf('<figcaption>%d simulated variables, clustered by correlation. Each dot marks the one variable that best represents its cluster, the idea behind <a href="https://github.com/hughesevoanth/iPVs">iPVs</a>.</figcaption>', p),
  "</figure>", "```")
writeLines(svg, "assets/_home-tree.html")
cat("clusters:", length(pv), " sizes:", table(cl), "\n")
