#' Visualize Player Game Performance
#'
#' Creates a clean \code{ggplot2} chart comparing player statistics across
#' games without requiring manual layer syntax.
#'
#' @param df A data frame of player statistics.
#' @param x_col Character string naming the x-axis column (e.g.,
#' \code{"player"} or \code{"minutes"}).
#' @param y_col Character string naming the numeric y-axis column (e.g.,
#' \code{"points"}).
#' @param type Chart style: \code{"boxplot"} (default) or \code{"scatter"}.
#'
#' @return A \code{ggplot} object.
#' @export
#'
#' @examples
#' plot_performance(player_stats, "player", "points", type = "boxplot")
#' plot_performance(player_stats, "minutes", "points", type = "scatter")
plot_performance <- function(df, x_col, y_col, type = "boxplot") {
  if (!is.data.frame(df)) {
    stop("Input 'df' must be a data frame.")
  }
  if (!all(c(x_col, y_col) %in% names(df))) {
    stop("Both 'x_col' and 'y_col' must exist in 'df'.")
  }

  clean_df <- stats::na.omit(df)
  p <- ggplot2::ggplot(
    clean_df,
    ggplot2::aes(x = .data[[x_col]], y = .data[[y_col]])
  ) +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = paste("Player Performance:", y_col, "vs", x_col),
      x = x_col,
      y = y_col
    )

  if (type == "boxplot") {
    p + ggplot2::geom_boxplot(fill = "blue", alpha = 0.7)
  } else if (type == "scatter") {
    p + ggplot2::geom_point(size = 3, color = "red")
  } else {
    stop("'type' must be either 'boxplot' or 'scatter'.")
  }
}
