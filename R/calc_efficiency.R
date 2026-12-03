#' Calculate Player Game Efficiency Score
#'
#' Cleans missing game log rows and computes a composite efficiency rating
#' (\code{points + rebounds + assists - turnovers}) as well as efficiency per
#' minute played.
#'
#' @param df A data frame containing numeric columns \code{points},
#' \code{rebounds}, \code{assists}, \code{turnovers}, and optionally
#' \code{minutes}.
#'
#' @return A cleaned data frame with added \code{efficiency} and
#' \code{eff_per_min} columns.
#' @export
#'
#' @examples
#' head(calc_efficiency(player_stats))
calc_efficiency <- function(df) {
  if (!is.data.frame(df)) {
    stop("Input 'df' must be a data frame.")
  }

  req_cols <- c("points", "rebounds", "assists", "turnovers")
  if (!all(req_cols %in% names(df))) {
    stop("Data frame must contain: points, rebounds, assists, and turnovers.")
  }

  clean_df <- stats::na.omit(df)
  clean_df$efficiency <- clean_df$points + clean_df$rebounds +
    clean_df$assists - clean_df$turnovers

  if ("minutes" %in% names(clean_df) && is.numeric(clean_df$minutes)) {
    clean_df$eff_per_min <- round(clean_df$efficiency / clean_df$minutes, 2)
  }

  clean_df
}

