#' Compare Player Performance Across Games
#'
#' Aggregates a numeric statistic by player (games played, average, high game,
#' and standard deviation) and returns an S3 object of class
#' \code{"player_profile"}.
#'
#' @param df A data frame of player game logs.
#' @param stat_col Character string naming the numeric column to compare
#' (e.g., \code{"points"} or \code{"efficiency"}).
#' @param player_col Character string naming the player column (defaults to
#' \code{"player"}).
#'
#' @return An object of class \code{"player_profile"} containing ranked summary
#' metrics.
#' @export
#'
#' @examples
#' prof <- compare_players(player_stats, stat_col = "points")
#' print(prof)
compare_players <- function(df, stat_col = "points", player_col = "player") {
  if (!is.data.frame(df)) {
    stop("Input 'df' must be a data frame.")
  }
  if (!player_col %in% names(df)) {
    stop("'player_col' must be a valid column in 'df'.")
  }
  if (!stat_col %in% names(df) || !is.numeric(df[[stat_col]])) {
    stop("'stat_col' must be a numeric column in 'df'.")
  }

  clean_df <- stats::na.omit(df)
  split_vals <- split(clean_df[[stat_col]], clean_df[[player_col]])

  summary_tbl <- do.call(rbind, lapply(names(split_vals), function(p) {
    vals <- split_vals[[p]]
    data.frame(
      player = p,
      games = length(vals),
      avg = round(mean(vals), 2),
      max_game = max(vals),
      sd = round(stats::sd(vals), 2),
      stringsAsFactors = FALSE
    )
  }))

  summary_tbl <- summary_tbl[order(-summary_tbl$avg), ]
  rownames(summary_tbl) <- NULL

  res <- list(
    stat = stat_col,
    leaderboard = summary_tbl
  )
  class(res) <- "player_profile"
  res
}

#' Print Method for player_profile Objects
#'
#' Displays a formatted player comparison leaderboard in the R console.
#'
#' @param x An object of class \code{"player_profile"}.
#' @param ... Additional arguments passed to \code{print}.
#'
#' @return Invisibly returns \code{x}.
#' @export
#'
#' @examples
#' prof <- compare_players(player_stats, stat_col = "points")
#' print(prof)
print.player_profile <- function(x, ...) {
  cat("Friedman Player Leaderboard | Stat:", x$stat, "\n")
  cat("---------------------------------------------\n")
  print(x$leaderboard, row.names = FALSE, ...)
  invisible(x)
}
