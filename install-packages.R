# Only skip source installs on macOS/Windows; Ubuntu needs source fallback if a binary isn't cached
if (Sys.info()[["sysname"]] != "Linux") {
  options(install.packages.check.source = "no")
}

pkgs <- c(
  "tidyverse",
  "rio",
  "lubridate",
  "imputeTS",
  "httr",
  "httr2",
  "zoo",
  "gt",
  "RColorBrewer",
  "ggforce",
  "htmltools",
  "cowplot",
  "fredr",
  "rvest",
  "xml2",
  "rtoot",
  "janitor",
  "tidyRSS",
  "svglite",
  "htmlwidgets",
  "highcharter",
  "gtExtras",
  "jsonlite",
  "waldo",
  "baseballr",
  "magick",
  "txtplot",
  "hoopR",
  "remotes"
)

# Install all CRAN packages in a single vectorized call (much faster & resolves shared dependencies once)
install.packages(pkgs)

remotes::install_github("rstudio/webshot2")

# Restrict updates to the writable user library (.libPaths()[1]) so Ubuntu ignores /opt/R/
update.packages(
  lib.loc = .libPaths()[1],
  instlib = .libPaths()[1],
  ask = FALSE,
  checkBuilt = TRUE
)
