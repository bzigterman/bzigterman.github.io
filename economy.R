library(tidyverse)
library(lubridate)
library(scales)
library(fredr)
library(cowplot)
library(ggforce)
library(gt)
library(gtExtras)
library(zoo)
library(rvest)
library(highcharter)
library(htmlwidgets)
library(httr)
library(jsonlite)
library(txtplot)


fredr_set_key(Sys.getenv("FRED_API_KEY"))
nchar(Sys.getenv("FRED_API_KEY"))

recent_year <- ymd((today() - years(1)))
recent_years <- ymd((today() - years(5)))
less_recent_years <- ymd((today() - years(6)))
past_ten_years <- ymd((today() - years(11)))

# Wrap the original function to always include a 2-second nap
original_fredr <- fredr::fredr
fredr <- function(...) {
  res <- original_fredr(...)
  Sys.sleep(2)
  return(res)
}


# usa ----

## initial unemployment claims ----
data <- fredr(series_id = "ICSA")
recent_data <- data %>%
  filter(date > recent_year) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = TRUE), day(date)))


fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value),
  animation = FALSE,
  name = "Claims"
) %>%
  hc_title(text = "Initial Unemployment Claims") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Census Bureau. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ICSA"
  ) %>%
  hc_yAxis(title = "", min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 0
  )

fig
saveWidget(
  widget = fig,
  file = "interactive/initial_claims.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

# 3. Generate and Save the Plain Text Fallback
# Filter data to the 5-year view matching your default chart zoom
fallback_data <- data %>% filter(date >= (max(date) - years(1)))
numeric_years <- decimal_date(fallback_data$date)

ascii_text <- capture.output(
  txtplot(x = numeric_years, y = fallback_data$value, width = 80, height = 15)
)
ascii_text
# Format a clean fallback snippet
fallback_html <- c(
  "<p>Initial Unemployment Claims</p>
<pre><code style='font-family: monospace;font-size: 0.75em;'>",
  ascii_text,
  "</code></pre>
<p>Source: U.S. Census Bureau.</p>"
)

## unemployment rate ----
data <- fredr(series_id = "UNRATE")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value),
  name = "Rate",
  tooltip = list(valueSuffix = "%")
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Unemployment Rate") %>%
  hc_yAxis(title = "", min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/UNRATE"
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/us_unemployment_rate.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

### employment rate -----
data <- fredr(series_id = "LNS12300060")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value),
  name = "Rate",
  tooltip = list(valueSuffix = "%")
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Employment-Population Ratio - 25-54 Yrs.") %>%
  hc_yAxis(
    title = "",
    #min = 0,
    endOnTick = FALSE
  ) %>%
  hc_xAxis(title = "") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/UNRATE"
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/us_employment_rate.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## employment -----
data <- fredr(series_id = "PAYEMS") %>%
  mutate(change = value - lag(value))
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  type = "line",
  hcaes(x = date, y = value * 1000),
  name = "Total",
  color = "black",
  yAxis = 0
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_yAxis(create_axis(
    naxis = 2,
    heights = c(1, 1),
    crosshair = c(TRUE, FALSE),
    endOnTick = FALSE,
    startOnTick = FALSE,
    title = list(text = NULL)
  )) %>%
  hc_add_series(
    data = data,
    hcaes(x = date, y = change * 1000),
    name = "Change",
    type = "column",
    color = "#199fa8",
    negativeColor = "#b32704",
    yAxis = 1
  ) %>%
  hc_title(text = "Nonfarm Payroll") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/PAYEMS"
  ) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_tooltip(
    shared = TRUE
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )

fig
saveWidget(
  widget = fig,
  file = "interactive/us_employment.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## Disposable Income ----
data <- fredr(series_id = "A229RX0")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(data, "line", hcaes(x = date, y = value), name = "Income") %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Real Disposable Personal Income: Per Capita") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Economic Analysis. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/A229RX0"
  ) %>%
  hc_yAxis(
    title = list(text = ""),
    #min = 0,
    startOnTick = FALSE,
    endOnTick = FALSE
  ) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/disposable_income.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## labor productivity ----
data <- fredr(series_id = "OPHNFB") %>%
  mutate(change = round(100 * (value - lag(value, 40)) / lag(value, 40), 1)) %>%
  mutate(qlabel = paste0("Q", quarter(date), " ", year(date)))
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste0("Q", quarter(date)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = change),
  name = "Change",
  tooltip = list(valueSuffix = "%")
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "10-Year Change in Labor Productivity") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/OPHNFB"
  ) %>%
  hc_yAxis(
    title = list(text = ""),
    softMin = 0,
    endOnTick = FALSE,
    startOnTick = FALSE
  ) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_tooltip(headerFormat = "<b>{point.qlabel}</b><br/>") %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'year', count = 50, text = '50y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/labor_productivity.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## real GDP ----
data <- fredr(series_id = "GDPC1")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

### real gdp growth ----
data <- fredr(series_id = "A191RL1Q225SBEA")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste0("Q", quarter(date)))

gdp_data <- fredr(series_id = "GDPC1")
gdp_growth <- fredr(series_id = "A191RL1Q225SBEA") %>%
  mutate(change = value) %>%
  select(date, change)

gdp_growth_forecast_atl <- fredr(series_id = "GDPNOW") %>%
  mutate(change = value, forecaster = "Atlanta Fed") %>%
  select(date, change, forecaster)
gdp_growth_forecast_stl <- fredr(series_id = "STLENI") %>%
  mutate(change = value, forecaster = "St. Louis Fed") %>%
  select(date, change, forecaster)
nyfed_url <- "https://www.newyorkfed.org/medialibrary/Research/Interactives/Data/NowCast/Downloads/New-York-Fed-Staff-Nowcast_download_data.xlsx"
gdp_growth_forecast_ny <- rio::import(
  nyfed_url,
  format = "xlsx",
  which = "Forecasts By Quarter"
) |>
  janitor::row_to_names(row_number = 3) |>
  janitor::clean_names()
# The NY Fed sometimes ships a new quarter column before its header is
# filled in (Dec 5, 2026: a headerless numeric column after 2026Q4, with a
# value only in the latest forecast row). Keep only quarter-shaped columns
# so the pivot below cannot turn a headerless column into an NA date, and
# warn (not fail) so a dropped column shows in the run log instead of
# going stale silently.
ny_quarter_cols <- grep("^x[0-9]{4}q[1-4]$", names(gdp_growth_forecast_ny), value = TRUE)
ny_dropped_cols <- setdiff(
  names(gdp_growth_forecast_ny),
  c("forecast_date", ny_quarter_cols)
)
if (length(ny_dropped_cols) > 0) {
  warning(paste0(
    "NY Fed nowcast: dropping non-quarter column(s) from 'Forecasts By Quarter': ",
    paste(ny_dropped_cols, collapse = ", ")
  ))
}
gdp_growth_forecast_ny <- gdp_growth_forecast_ny |>
  select(!forecast_date) |>
  select(all_of(ny_quarter_cols))
gdp_growth_forecast_ny <-
  gdp_growth_forecast_ny[
    !(rowSums(is.na(
      gdp_growth_forecast_ny
    )) ==
      ncol(gdp_growth_forecast_ny)),
  ]

gdp_growth_forecast_ny <- gdp_growth_forecast_ny |>
  tail(1) |> # remove_empty()  |>
  pivot_longer(cols = everything(), values_transform = as.character) |> # tolerate mixed column types from the NY Fed sheet
  mutate(date = str_replace(name, "x", "")) |>
  mutate(date = yq(date)) |>
  mutate(change = as.numeric(value), forecaster = "NY Fed") |>
  select(date, change, forecaster)

# Philadelphia Fed Survey of Professional Forecasters, median real GDP
# growth (quarterly, seasonally adjusted annual rate, like the BEA series
# above). The download URL carries a hash that changes, so resolve the
# current MedianGrowth link from the median-forecasts page instead of
# hard-coding it. Like the IGPA and NY Fed fetches, a failure here warns
# in the run log and falls back to the remaining forecasters rather than
# breaking the whole run or going stale silently.
fetch_spf_gdp <- function() {
  page <- "https://www.philadelphiafed.org/surveys-and-data/real-time-data-research/median-forecasts"
  hrefs <- read_html(page) |>
    html_elements("a") |>
    html_attr("href")
  hrefs <- hrefs[!is.na(hrefs) & grepl("medianGrowth\\.xlsx", hrefs, ignore.case = TRUE)]
  if (length(hrefs) == 0) {
    stop("no MedianGrowth.xlsx link on the median-forecasts page")
  }
  hrefs <- unique(hrefs)[1]
  spf <- rio::import(
    xml2::url_absolute(hrefs, page),
    format = "xlsx",
    which = "RGDP"
  )
  needed <- c("YEAR", "QUARTER", paste0("drgdp", 2:6))
  if (!all(needed %in% names(spf))) {
    stop("RGDP sheet is missing column(s): ",
         paste(setdiff(needed, names(spf)), collapse = ", "))
  }
  spf <- spf |>
    select(all_of(needed)) |>
    mutate(across(everything(), ~ suppressWarnings(as.numeric(.x)))) |>
    filter(!is.na(YEAR), QUARTER %in% 1:4, !is.na(drgdp2)) |>
    arrange(YEAR, QUARTER) |>
    tail(1)
  if (nrow(spf) != 1) {
    stop("no usable SPF survey row")
  }
  # drgdp2 is the survey quarter itself; drgdp3-drgdp6 are the next four.
  survey_date <- yq(paste0(spf$YEAR, "Q", spf$QUARTER))
  values <- unlist(spf[paste0("drgdp", 2:6)], use.names = FALSE)
  if (is.na(survey_date) || any(is.na(values)) ||
      any(values < -50 | values > 50)) {
    stop("implausible SPF values for survey quarter ", spf$YEAR, "Q", spf$QUARTER)
  }
  if (survey_date < floor_date(today(), "quarter") %m-% months(3)) {
    warning("Philadelphia Fed SPF: latest survey is ", spf$YEAR, "Q",
            spf$QUARTER, ", older than expected; using it anyway")
  }
  tibble(
    date = survey_date %m+% months(3 * 0:4),
    change = values,
    forecaster = "Philadelphia Fed SPF"
  )
}
gdp_growth_forecast_spf <- tryCatch(
  fetch_spf_gdp(),
  error = function(e) {
    warning("Philadelphia Fed SPF fetch/parse failed, ",
            "GDP forecast band uses the remaining forecasters: ",
            conditionMessage(e))
    tibble(date = as.Date(character()), change = numeric(),
           forecaster = character())
  }
)

# One row per forecaster per quarter: the band is the min/max across all
# of them, and each row also becomes a dot inside the band.
gdp_forecast_points <- bind_rows(
  gdp_growth_forecast_atl,
  gdp_growth_forecast_stl,
  gdp_growth_forecast_ny,
  gdp_growth_forecast_spf
) |>
  drop_na(date, change)

gdp_growth_forecasts <- gdp_forecast_points |>
  group_by(date) |>
  summarise(min = min(change), max = max(change), .groups = "drop")

gdp_growth_data <- full_join(gdp_growth_forecasts, gdp_growth, join_by(date)) |>
  mutate(min = if_else(is.na(change), min, NA)) |>
  mutate(max = if_else(is.na(change), max, NA)) |>
  # Round outward to one decimal so no forecaster dot falls outside the band.
  mutate(min = floor((min + 1e-9) * 10) / 10) |>
  mutate(max = ceiling((max - 1e-9) * 10) / 10) |>
  select(date, change, min, max)

data <- full_join(gdp_data, gdp_growth_data) %>%
  select(date, value, change, min, max) %>%
  mutate(short_date = paste0("Q", quarter(date))) %>%
  mutate(qlabel = paste0("Q", quarter(date), " ", year(date))) %>%
  mutate(actual_value = value * 1000000000)

# Dots only where the forecast band is drawn (no BEA actual yet).
gdp_forecast_points <- gdp_forecast_points |>
  filter(date %in% data$date[!is.na(data$min)]) |>
  mutate(
    change = round(change, digits = 2),
    qlabel = paste0("Q", quarter(date), " ", year(date))
  )

fig <- hchart(
  data,
  type = "line",
  hcaes(x = date, y = actual_value),
  name = "Total",
  #tooltip = list(pointFormat = "{point.actual_value:,.0f}"),
  color = "black",
  yAxis = 0
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_yAxis(create_axis(
    naxis = 2,
    heights = c(1, 1),
    endOnTick = FALSE,
    startOnTick = FALSE,
    title = list(text = NULL)
  )) %>%
  hc_add_series(
    data = data,
    grouping = FALSE,
    hcaes(x = date, y = change),
    name = "Change",
    states = list(
      inactive = list(
        enabled = FALSE
      )
    ),
    type = "column",
    tooltip = list(valueSuffix = "%"),
    color = "#199fa8",
    negativeColor = "#b32704",
    yAxis = 1
  ) %>%
  hc_add_series(
    data = data,
    grouping = FALSE,
    hcaes(x = date, low = min, high = max),
    states = list(
      inactive = list(
        enabled = FALSE
      )
    ),
    borderWidth = 0,
    name = "Forecast",
    type = "columnrange",
    minPointLength = 3,
    tooltip = list(valueSuffix = "%"),
    color = "#8ccfd3",
    negativeColor = "#d99381",
    yAxis = 1
  ) %>%
  hc_add_series(
    data = data,
    grouping = FALSE,
    hcaes(x = date, y = max),
    states = list(
      inactive = list(
        enabled = FALSE
      )
    ),
    name = "Forecast",
    type = "column",
    enableMouseTracking = FALSE,
    borderWidth = 0,
    #minPointLength = 3,
    tooltip = list(valueSuffix = "%"),
    color = "#e8f5f6",
    negativeColor = "#f7e9e5",
    zIndex = -1,
    yAxis = 1
  ) %>%
  hc_title(text = "Real GDP") %>%
  hc_credits(
    enabled = TRUE,
    text = "Source: U.S. BEA, St. Louis Fed, Atlanta Fed, NY Fed, Philadelphia Fed",
    href = "https://fred.stlouisfed.org/series/GDPC1"
  ) %>%
  hc_xAxis(title = list(text = NULL), type = "datetime") %>%
  hc_tooltip(
    shared = TRUE,
    headerFormat = "<b>{point.qlabel}</b><br/>",
    # Highcharts shared tooltips only include ordered series, so the
    # scatter forecast dots never appear in the default tooltip. Keep
    # the default text (quarter, actuals, forecast band) and append a
    # line for each forecaster with a dot in the hovered quarter.
    formatter = htmlwidgets::JS(
      "function(tooltip) {
        function dotLine(series, y) {
          return '<span style=\"color:' + series.color + '\">●</span> ' +
            series.name + ': <b>' + Highcharts.numberFormat(y, 2) +
            '%</b><br/>';
        }
        if (!this.points) {
          if (this.series && this.series.type === 'scatter') {
            return '<b>' + this.point.qlabel + '</b><br/>' +
              dotLine(this.series, this.y);
          }
          return tooltip.defaultFormatter.call(this, tooltip);
        }
        var text = tooltip.defaultFormatter.call(this, tooltip);
        // Shared tooltips get an array back; appending to it directly
        // would coerce it to a string with commas between the lines.
        if (Array.isArray(text)) text = text.join('');
        var chart = this.points[0].series.chart;
        var x = this.x;
        chart.series.forEach(function(series) {
          if (series.type !== 'scatter' || !series.visible) return;
          series.data.forEach(function(point) {
            if (point.x === x && point.y !== null) {
              text += dotLine(series, point.y);
            }
          });
        });
        return text;
      }"
    )
  ) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'all', text = 'All')
    ),
    selected = 1
  )

# A dot for each individual forecast, one scatter series per forecaster
# so the shared tooltip says whose prediction it is.
gdp_forecaster_colors <- c(
  "Atlanta Fed" = "#005f73",
  "St. Louis Fed" = "#9b2226",
  "NY Fed" = "#ee9b00",
  "Philadelphia Fed SPF" = "#5e548e"
)
for (forecaster_name in names(gdp_forecaster_colors)) {
  points <- gdp_forecast_points |> filter(forecaster == forecaster_name)
  if (nrow(points) > 0) {
    fig <- fig |>
      hc_add_series(
        data = points,
        hcaes(x = date, y = change),
        name = forecaster_name,
        type = "scatter",
        color = gdp_forecaster_colors[[forecaster_name]],
        marker = list(symbol = "circle", radius = 4, lineWidth = 1,
                      lineColor = "#ffffff"),
        states = list(inactive = list(enabled = FALSE)),
        tooltip = list(valueSuffix = "%"),
        zIndex = 5,
        yAxis = 1
      )
  }
}

fig
saveWidget(
  widget = fig,
  file = "interactive/gdp.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

# ## combined employment and gdp ----
# us_employment_gdp_grid <- plot_grid(employment, gdp, employment_change, gdp_change,
#           align = "hv",
#           rel_heights = c(1,1))

## retail sales ----
data <- fredr(series_id = "RSAFS") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

lang <- getOption("highcharter.lang")
lang$numericSymbols <- list("k", "M", "B", "T", "P", "E")
options(highcharter.lang = lang)

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value * 1000000),
  name = "Sales"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Retail Trade and Food Services") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Census Bureau. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/RSAFS"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/retail_sales.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## durable goods ----
data <- fredr(series_id = "DGORDER") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

lang <- getOption("highcharter.lang")
lang$numericSymbols <- list("k", "M", "B", "T", "P", "E")
options(highcharter.lang = lang)

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value * 1000000),
  name = "Orders"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Durable Goods Orders") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Census Bureau. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/DGORDER"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/durable_goods.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## gini index ----

# data <- fredr(series_id = "SIPOVGINIUSA")
# recent_data <- data %>%
#   filter(date > recent_years) %>%
#   mutate(short_date = paste(year(date)))

## consumer sentiment ----
data <- fredr(series_id = "UMCSENT") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(data, "line", hcaes(x = date, y = value), name = "Index") %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Consumer Sentiment Index") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: University of Michigan Consumer Survey. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/UMCSENT"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/consumer_sentiment.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## inflation ----
data <- fredr(series_id = "CPIAUCNS") %>%
  mutate(change = ((value - lag(value, 12)) / lag(value, 12))) %>%
  mutate(series_id = "CPI") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

core <- fredr(series_id = "CPILFENS") %>%
  mutate(change = ((value - lag(value, 12)) / lag(value, 12))) %>%
  mutate(series_id = "Core CPI") %>%
  drop_na()

pce <- fredr(series_id = "PCEPI") %>%
  mutate(change = ((value - lag(value, 12)) / lag(value, 12))) %>%
  mutate(series_id = "PCE") %>%
  drop_na()

core_pce <- fredr(series_id = "PCEPILFE") %>%
  mutate(change = ((value - lag(value, 12)) / lag(value, 12))) %>%
  mutate(series_id = "Core PCE") %>%
  drop_na()

data2 <- full_join(data, core) %>%
  full_join(pce) %>%
  full_join(core_pce) %>%
  select(date, series_id, change) %>%
  pivot_longer(cols = c(change)) %>%
  select(date, series_id, value) %>%
  mutate(
    series_id = recode_factor(
      series_id,
      "CPI" = "CPI",
      "Core CPI" = "Core CPI",
      "PCE" = "PCE",
      "Core PCE" = "Core PCE"
    )
  )

fig <- hchart(
  data2,
  "line",
  hcaes(x = date, y = round(value * 100, digits = 1), group = series_id),
  animation = FALSE,
  tooltip = list(valueSuffix = "%"),
  marker = list(
    enabledThreshold = 5
  )
) %>%
  hc_title(text = "Inflation") %>%
  hc_colors(c("#1f78b4", "#a6cee3", "#A0090D", "#d99c9e")) %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureaus of Labor Statistics and Economic Analysis. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/CPIAUCNS"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(floating = TRUE, layout = "vertical") %>%
  hc_tooltip(shared = TRUE, sort = TRUE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'year', count = 50, text = '50y'),
      list(type = 'all', text = 'All')
    ),
    selected = 1
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/inflation.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

### prices ----
#### gas ----
data <- fredr(series_id = "GASREGW") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = TRUE), day(date)))

fig <- hchart(data, "line", hcaes(x = date, y = value), name = "Price") %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Average U.S. Gas Price") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Energy Information Administration. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/GASREGW"
  ) %>%
  hc_yAxis(title = list(text = ""), min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/us_gas.html",
  selfcontained = FALSE,
  libdir = "interactive"
)
#### milk ----
data <- fredr(series_id = "APU0000709112") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(data, "line", hcaes(x = date, y = value), name = "Price") %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Average Price for a Gallon of Milk") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/APU0000709112"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, min = 0) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/milk.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

#### eggs ----
data <- fredr(series_id = "APU0000708111") %>%
  drop_na()
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(data, "line", hcaes(x = date, y = value), name = "Price") %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Average Price for a Dozen Eggs") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/APU0000708111"
  ) %>%
  hc_yAxis(title = list(text = ""), min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )
fig
saveWidget(
  widget = fig,
  file = "interactive/eggs.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## population ----
data <- fredr(series_id = "POPTHM")
recent_data <- data %>%
  filter(date > past_ten_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value * 1000),
  name = "Population"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Population") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Economic Analysis. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/POPTHM"
  ) %>%
  hc_yAxis(title = list(text = ""), endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'year', count = 50, text = '50y'),
      list(type = 'all', text = 'All')
    ),
    selected = 3
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/us_population.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

# Champaign ----
## unemployment rate ----
data <- fredr(series_id = "ILCHAM9URN")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value),
  name = "Rate",
  tooltip = list(valueSuffix = "%")
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Unemployment Rate") %>%
  hc_yAxis(title = "", min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Not seasonally adjusted. Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ILCHAM9URN"
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/champaign_unemployment_rate.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## employment -----
data <- fredr(series_id = "LAUCN170190000000005") %>%
  mutate(annual_avg = rollmean(value, k = 12, fill = NA, align = "right")) %>%
  mutate(change = value - lag(value, n = 12))

recent_data <- data %>%
  filter(date > less_recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  type = "line",
  hcaes(x = date, y = value),
  name = "Total",
  color = "#cecece",
  yAxis = 0
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_yAxis(create_axis(
    naxis = 2,
    crosshair = c(TRUE, FALSE),
    heights = c(1, 1),
    endOnTick = FALSE,
    startOnTick = FALSE,
    title = list(text = NULL)
  )) %>%
  hc_add_series(
    data = data,
    hcaes(x = date, y = round(annual_avg)),
    name = "Annual Avg.",
    color = "black",
    type = "line",
    yAxis = 0
  ) %>%
  hc_add_series(
    data = data,
    hcaes(x = date, y = change),
    name = "Annual Change",
    type = "column",
    color = "#199fa8",
    negativeColor = "#b32704",
    yAxis = 1
  ) %>%
  hc_title(text = "Nonfarm Payroll") %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/LAUCN170190000000005"
  ) %>%
  hc_tooltip(
    shared = TRUE
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )

fig
saveWidget(
  widget = fig,
  file = "interactive/champaign_employment.html",
  selfcontained = FALSE,
  libdir = "interactive"
)


## population ----
data <- fredr(series_id = "ILCHAM9POP")
recent_data <- data %>%
  filter(date > past_ten_years) %>%
  mutate(short_date = paste(year(date)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value * 1000),
  name = "Population"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Population") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Census Bureau. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ILCHAM9POP"
  ) %>%
  hc_yAxis(title = "", endOnTick = FALSE, startOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'year', count = 50, text = '50y'),
      list(type = 'all', text = 'All')
    ),
    selected = 3
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/champaign_county_population.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## housing ----
active_listings <- fredr(series_id = "ACTLISCOU17019") %>%
  mutate(name = "Active Listings") %>%
  mutate(series_idd = "listings")
median_listing_price <- fredr(series_id = "MEDLISPRI17019") %>%
  mutate(name = "Median List Price ($)") %>%
  mutate(series_idd = "price")
median_days_on_market <- fredr(series_id = "MEDDAYONMAR17019") %>%
  mutate(name = "Median Days on Market") %>%
  mutate(series_idd = "days")
pending_ratio <- fredr(series_id = "PENRAT17019") %>%
  mutate(name = "Pending-to-Active Ratio") %>%
  mutate(series_idd = "ratio")

data <- full_join(active_listings, median_listing_price) %>%
  full_join(median_days_on_market) %>%
  full_join(pending_ratio) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE))) %>%
  mutate(shorter_date = paste(month(date, label = TRUE, abbr = TRUE)))

housing_data <- data %>%
  select(date, series_idd, value) %>%
  pivot_wider(names_from = series_idd) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE))) %>%
  mutate(shorter_date = paste(month(date, label = TRUE, abbr = TRUE)))

fig <- hchart(
  housing_data,
  type = "line",
  hcaes(x = date, y = listings),
  name = "Active Listings",
  label = list(
    enabled = TRUE
  ),
  yAxis = 0
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_yAxis(create_axis(
    naxis = 4,
    heights = c(1, 1, 1, 1),
    endOnTick = FALSE,
    min = 0,
    title = list(text = NULL)
  )) %>%
  hc_add_series(
    data = housing_data,
    hcaes(x = date, y = price),
    name = "Median List Price ($)",
    type = "line",
    label = list(
      enabled = TRUE
    ),
    yAxis = 1
  ) %>%
  hc_add_series(
    data = housing_data,
    hcaes(x = date, y = days),
    name = "Median Days on Market",
    color = "darkblue",
    type = "line",
    label = list(
      enabled = TRUE
    ),
    yAxis = 2
  ) %>%
  hc_add_series(
    data = housing_data,
    hcaes(x = date, y = round(ratio, digits = 2)),
    name = "Pending-to-Active Ratio",
    color = "green",
    type = "line",
    label = list(
      enabled = TRUE
    ),
    yAxis = 3
  ) %>%
  hc_title(text = "Housing Metrics") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: Realtor.com. Latest data:",
      tail(housing_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ACTLISCOU17019"
  ) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  #hc_tooltip(shared = TRUE) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )

fig
saveWidget(
  widget = fig,
  file = "interactive/champaign_housing.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

# Illinois ----

## unemployment rate ----
data <- fredr(series_id = "ILUR")
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value),
  tooltip = list(valueSuffix = "%"),
  name = "Rate"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Unemployment Rate") %>%
  hc_yAxis(title = "", min = 0, endOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ILUR"
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/il_unemployment_rate.html",
  selfcontained = FALSE,
  libdir = "interactive"
)


## employment -----
data <- fredr(series_id = "ILNA") %>%
  mutate(change = value - lag(value))
recent_data <- data %>%
  filter(date > recent_years) %>%
  mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

fig <- hchart(
  data,
  type = "line",
  hcaes(x = date, y = round(value * 1000, 1)),
  name = "Total",
  color = "black",
  yAxis = 0
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_yAxis(create_axis(
    naxis = 2,
    heights = c(1, 1),
    crosshair = c(TRUE, FALSE),
    endOnTick = FALSE,
    startOnTick = FALSE,
    title = list(text = NULL)
  )) %>%
  hc_add_series(
    data = data,
    hcaes(x = date, y = round(change * 1000, 1)),
    name = "Change",
    type = "column",
    color = "#199fa8",
    negativeColor = "#b32704",
    yAxis = 1
  ) %>%
  hc_title(text = "Nonfarm Payroll") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Bureau of Labor Statistics. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ILNA"
  ) %>%
  hc_xAxis(title = list(text = NULL)) %>%
  hc_tooltip(
    shared = TRUE
  ) %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 1, text = '1y'),
      list(type = 'year', count = 2, text = '2y'),
      list(type = 'year', count = 5, text = '5y'),
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'all', text = 'All')
    ),
    selected = 2
  )

fig
saveWidget(
  widget = fig,
  file = "interactive/il_employment.html",
  selfcontained = FALSE,
  libdir = "interactive"
)

## flash index ----
# IGPA restricted its WordPress REST API to authenticated users (Nov 2026), so
# read the public details page instead. It embeds the full dataset as JSON in
# a <script id="flash-index-data-json"> block: window.flashIndexData is a
# year-keyed object of {"label": "Oct 2026", "value": 101.7} pairs.
flash_index_url <- "https://igpa.uillinois.edu/flash-index-details"
flash_index_GET <- GET(flash_index_url)
code <- status_code(flash_index_GET)

if (code == 200) {
  flash_index_html <- content(flash_index_GET, as = "text", encoding = "UTF-8")
  flash_index_json_text <- str_match(
    flash_index_html,
    "(?s)window\\.flashIndexData\\s*=\\s*(\\{.*?\\});"
  )[, 2]
  if (is.na(flash_index_json_text)) {
    warning("Flash Index: embedded data block not found on IGPA details page; chart not updated.")
  } else {
    flash_index <- fromJSON(flash_index_json_text) |>
      bind_rows(.id = "year") |>
      mutate(date = my(label)) |>
      mutate(value = as.numeric(value)) |>
      select(date, value) |>
      filter(value > 0)

    data <- flash_index %>%
      drop_na()
    recent_data <- data %>%
      filter(date > recent_years) %>%
      mutate(short_date = paste(month(date, label = TRUE, abbr = FALSE)))

    fig <- hchart(
      data,
      "line",
      hcaes(x = date, y = value),
      color = "#199fa8",
      negativeColor = "#b32704",
      threshold = 100,
      name = "Index"
    ) %>%
      hc_plotOptions(series = list(animation = FALSE)) %>%
      hc_title(text = "Flash Index") %>%
      hc_credits(
        enabled = TRUE,
        text = paste(
          "Source: Institute of Government and Public Affairs at the University of Illinois. Latest data:",
          tail(recent_data$short_date, 1)
        ),
        href = "https://igpa.uillinois.edu/policy-initiatives/flash-index"
      ) %>%
      hc_yAxis(
        title = "",
        endOnTick = FALSE,
        startOnTick = FALSE,
        plotLines = list(
          list(
            color = "#808080",
            width = 2,
            value = 100,
            zIndex = 1
          )
        )
      ) %>%
      hc_xAxis(title = "") %>%
      hc_legend(enabled = FALSE) %>%
      hc_add_theme(
        hc_theme("bloom")
      ) %>%
      hc_rangeSelector(
        enabled = TRUE,
        buttons = list(
          list(type = 'year', count = 1, text = '1y'),
          list(type = 'year', count = 2, text = '2y'),
          list(type = 'year', count = 5, text = '5y'),
          list(type = 'year', count = 10, text = '10y'),
          list(type = 'all', text = 'All')
        ),
        selected = 2
      ) # %>%
    #hc_navigator(enabled = TRUE)
    fig
    saveWidget(
      widget = fig,
      file = "interactive/il_flash_index.html",
      selfcontained = FALSE,
      libdir = "interactive"
    )
  }
} else {
  warning(paste0("Flash Index: IGPA details page returned HTTP ", code, "; chart not updated."))
}

## population ----
data <- fredr(series_id = "ILPOP")
recent_data <- data %>%
  filter(date > past_ten_years) %>%
  mutate(short_date = paste(year(date)))

fig <- hchart(
  data,
  "line",
  hcaes(x = date, y = value * 1000),
  name = "Population"
) %>%
  hc_plotOptions(series = list(animation = FALSE)) %>%
  hc_title(text = "Population") %>%
  hc_credits(
    enabled = TRUE,
    text = paste(
      "Source: U.S. Census Bureau. Latest data:",
      tail(recent_data$short_date, 1)
    ),
    href = "https://fred.stlouisfed.org/series/ILPOP"
  ) %>%
  hc_yAxis(title = "", endOnTick = FALSE) %>%
  hc_xAxis(title = "") %>%
  hc_legend(enabled = FALSE) %>%
  hc_add_theme(
    hc_theme("bloom")
  ) %>%
  hc_rangeSelector(
    enabled = TRUE,
    buttons = list(
      list(type = 'year', count = 10, text = '10y'),
      list(type = 'year', count = 25, text = '25y'),
      list(type = 'year', count = 50, text = '50y'),
      list(type = 'all', text = 'All')
    ),
    selected = 3
  ) # %>%
#hc_navigator(enabled = TRUE)
fig
saveWidget(
  widget = fig,
  file = "interactive/il_population.html",
  selfcontained = FALSE,
  libdir = "interactive"
)


# make web page ----

## Champaign ----
web_text <- paste(
  "---
layout: page
title: Champaign County Economic Indicators
permalink: /projects/economy/champaign
imageurl: https://bzigterman.com/plots/champaign_unemployment_rate.png
---

<iframe src=\"/interactive/champaign_unemployment_rate.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/champaign_employment.html\" width=\"100%\" height=\"500\"> 
</iframe>

<iframe src=\"/interactive/champaign_housing.html\" width=\"100%\" height=\"500\"> 
</iframe>

<iframe src=\"/interactive/champaign_county_population.html\" width=\"100%\" height=\"300\"> 
</iframe>

Data retrieved from the [Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org)

",
  sep = ""
)
write_lines(web_text, "projects/economy/champaign.md")

## IL ----
web_text <- paste(
  "---
layout: page
title: Illinois Economic Indicators
permalink: /projects/economy/illinois
imageurl: https://bzigterman.com/plots/il_flash_index.png
---

<iframe src=\"/interactive/il_unemployment_rate.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/il_employment.html\" width=\"100%\" height=\"500\"> 
</iframe>

<iframe src=\"/interactive/il_flash_index.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/il_population.html\" width=\"100%\" height=\"300\"> 
</iframe>

Data retrieved from the [Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org)

",
  sep = ""
)
write_lines(web_text, "projects/economy/illinois.md")

## US ----
web_text <- paste(
  "---
layout: page
title: United States Economic Indicators
permalink: /projects/economy/usa/
imageurl: https://bzigterman.com/plots/unemployment_rate.png
---

<iframe src=\"/interactive/initial_claims.html\" width=\"100%\" height=\"300\"> 
</iframe>
<noscript>
",
  paste(fallback_html, collapse = "\n"), # Combines the vector rows with clean line breaks
  "
</noscript>

<iframe src=\"/interactive/us_unemployment_rate.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/us_employment_rate.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/us_employment.html\" width=\"100%\" height=\"500\"> 
</iframe>

<iframe src=\"/interactive/disposable_income.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/inflation.html\" width=\"100%\" height=\"300\"> 
</iframe>

The [Consumer Price Index](https://en.wikipedia.org/wiki/United_States_Consumer_Price_Index) is the more common measure of inflation. The [Personal Consumption Expenditures Index](https://en.wikipedia.org/wiki/Personal_consumption_expenditures_price_index) is the Federal Reserve's preferred measure.

## [Prices »]({{ site.baseurl }}/projects/economy/usa/prices)

<iframe src=\"/interactive/retail_sales.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/durable_goods.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/consumer_sentiment.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/gdp.html\" width=\"100%\" height=\"500\"> 
</iframe>

<iframe src=\"/interactive/labor_productivity.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/us_population.html\" width=\"100%\" height=\"300\"> 
</iframe>

Data retrieved from the [Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org)

",
  sep = ""
)
write_lines(web_text, "projects/economy/usa.md")

### US Prices ----
web_text <- paste(
  "---
layout: page
title: United States Prices
permalink: /projects/economy/usa/prices
imageurl: https://bzigterman.com/plots/unemployment_rate.png
---

<iframe src=\"/interactive/us_gas.html\" width=\"100%\" height=\"300\"> 
</iframe>

![GasBuddy 18 Month Average Retail Price Chart](https://charts.gasbuddy.com/ch.gaschart?Country=USA&Crude=t&Period=18&Areas=USA%20Average%2CChampaign%2C&Unit=US%20%24%2FG)

<iframe src=\"/interactive/milk.html\" width=\"100%\" height=\"300\"> 
</iframe>

<iframe src=\"/interactive/eggs.html\" width=\"100%\" height=\"300\"> 
</iframe>

Data retrieved from the [Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org)

",
  sep = ""
)
write_lines(web_text, "projects/economy/usa/prices.md")
