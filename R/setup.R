# We will run this script at the beginning of our analysis scripts by running source(functions.R)
# This will keep things that you want to run every time from cluttering your other scripts

# Tip: ctr + shift + R lets you add section labels that show up in the navigation pane


# Install and load commonly used packages ---------------------------------

pakgs<-c('readxl', 'sf', 'terra', 'dplyr', 'lubridate',
         'ggplot2', 'ggOceanMaps', 'ggspatial', 'mapview')

loadPak <- function(pkg){
  new.pkg <- pkg[!(pkg %in% installed.packages()[, "Package"])]
  if (length(new.pkg)){
    install.packages(new.pkg, dependencies = TRUE, repos = "http://cran.us.r-project.org")
  }
  sapply(pkg, require, character.only = TRUE)
}

loadPak(pakgs)


# Create directories and key objects/values -------------------------------

dir.create(here::here('R'), showWarnings = FALSE)
dir.create(here::here('output_data/output_csv'), showWarnings = FALSE)
dir.create(here::here('output_data/output_rds'), showWarnings = FALSE)
dir.create(here::here('output_data/output_png/AllBurrowUse_returnLight'), showWarnings = FALSE)
dir.create(here::here('output_data/output_png/ReturnBurrowUse_incubation'), showWarnings = FALSE)
dir.create(here::here('output_png/tripID-draft'), showWarnings = FALSE)
dir.create(here::here('output_data/output_html'), showWarnings = FALSE)
dir.create(here::here('notes'), showWarnings = FALSE)


# Useful objects ----------------------------------------------------------

loc.date <- format(Sys.Date(), "%Y%b%d")
colonyCoord <- here::here("input_data/metadata/colony.csv")

