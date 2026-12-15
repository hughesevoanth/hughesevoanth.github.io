# Plot colours and theme for lab book figures.
lab_colours <- c(slate = "#3f6286", plum = "#8a5478", ochre = "#a8741a", grey = "#8794a1")

theme_labbook <- function(base_size = 12) {
  ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "#f5f7f9", colour = NA),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(colour = "#dde3e8", linewidth = 0.3),
      text = ggplot2::element_text(colour = "#222b36"),
      axis.text = ggplot2::element_text(colour = "#566474"),
      plot.margin = ggplot2::margin(10, 14, 10, 10)
    )
}
