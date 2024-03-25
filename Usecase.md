
<!-- README.md is generated from README.Rmd. Please edit that file -->

## Cryptocurrency Market Data in R

The main usecase of the `cryptoQuotes`-package is the available
`get_`-functions. Below is a basic example of retrieving the daily price
of Bitcoin.

``` r
## 1) get BTC
## on the daily
BTC <- cryptoQuotes::get_quote(
  ticker  = "BTCUSDT",
  source  = "binance",
  futures = FALSE,
  from    = Sys.Date() - 100
)

## 2) get fear and greed 
## index of the general
## cryptocurrency market
fg_index <- cryptoQuotes::get_fgindex(
  from = Sys.Date() - 100
)
```

All the returned objects are `xts`-objects.

## Charting

``` r
plot <- cryptoQuotes::chart(
  ticker = BTC,
  sub = list(
    cryptoQuotes::volume(),
    cryptoQuotes::fgi(fg_index)
  )
)

htmlwidgets::saveWidget(plot, "plot.html")
  htmltools::tags$iframe(
    src="plot.html",
    width="100%", 
    height="800",
    scrolling="no", 
    seamless="seamless", 
    frameBorder="0"
  )
```

<iframe src="plot.html" width="100%" height="800" scrolling="no" seamless="seamless" frameBorder="0"></iframe>
