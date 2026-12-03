
# Friedman

<!-- badges: start -->
<!-- badges: end -->

The goal of Friedman is to simple, and beginner level tools to clean sports game logs to compare and convert into clean comparison visualizations

## Installation

You can install the development version of Friedman like so:

``` r
 # Install from GitHub
# install.packages("devtools")

devtools::install_github("kwtrey/Friedman")

library(Friedman)

# 1. Load the builtin  dataset
data(player_stats)

# 2. Cleans missing rows and calculate player efficiency
eff_data <- calc_efficiency(player_stats)

# 3. Compares the players (returns an S3 'player_profile' object)
leaderboard <- compare_players(eff_data, stat_col = "efficiency")
print(leaderboard)
# 4. plots efficiency across players
plot_performance(eff_data, "player", "efficiency", type = "boxplot")
```
AI use statement: Google Gemini was used during this project to help clean, organize the package directory and walked me through which packages I needed to add to my github repository. I also used google gemini to help me find a dataset already included in R that I could use for my basketball package(param).






