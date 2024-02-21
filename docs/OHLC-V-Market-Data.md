
<!-- README.md is generated from README.Rmd. Please edit that file -->

# OHLC-V market data

## Kraken

`kraken` returns at most 720 rows per call

``` r
## 1) get BTC 
## from kraken
BTC <- cryptoQuotes::getQuote(
    ticker = "XBTUSD",
    source = "kraken",
    futures = FALSE,
    from = as.character(Sys.Date() - 1000),
    to   = as.character(Sys.Date())
  )

## 2) count number
## of returned rows
nrow(BTC)
#> [1] 720
```

## Bitmart

`Bitmart` returns at most 200 rows per call, and will throw an error if
it exceeds that limit.

``` r
## 1) get BTC 
## from kraken
BTC <- try(
  cryptoQuotes::getQuote(
    ticker = "BTC_USDT",
    source = "bitmart",
    futures = FALSE,
    from = as.character(Sys.Date() - 1000),
    to   = as.character(Sys.Date())
  )
)
#> Error in cryptoQuotes::getQuote(ticker = "BTC_USDT", source = "bitmart",  : 
#>   request kline num exceed the limit
```

``` r
## 1) get BTC 
## from kraken
BTC <- try(
  cryptoQuotes::getQuote(
    ticker = "BTC_USDT",
    source = "bitmart",
    futures = FALSE,
    from = as.character(Sys.Date() - 200),
    to   = as.character(Sys.Date())
  )
)


## 2) count number
## of returned rows
nrow(BTC)
#> [1] 100
```
