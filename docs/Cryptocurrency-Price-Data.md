
<!-- README.md is generated from README.Rmd. Please edit that file -->

## Available Tickers

### Naming Conventions

Different `exchanges`, different `ticker` notation - mostly. The
`tickers` have not been streamlined across `exchanges`, as there is no
specific pattern and/or algorithm for the naming of the tickers. Below
is a sample of `tickers` across exchanges.

<table style="width:100% !important; color: black; width: auto !important; margin-left: auto; margin-right: auto;" class="table table-striped table-hover table-condensed table-bordered">
<caption>
Ticker naming across exchanges
</caption>
<thead>
<tr>
<th style="text-align:left;">
binance
</th>
<th style="text-align:center;">
kucoin
</th>
<th style="text-align:center;">
bitmart
</th>
<th style="text-align:center;">
kraken
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
RAYBNB
</td>
<td style="text-align:center;">
FLIP-USDT
</td>
<td style="text-align:center;">
UTED_USDT
</td>
<td style="text-align:center;">
IDEXUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
USDTBIDR
</td>
<td style="text-align:center;">
ANALOS-USDT
</td>
<td style="text-align:center;">
GOAL_USDT
</td>
<td style="text-align:center;">
NEARUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
GTCUSDT
</td>
<td style="text-align:center;">
FX-BTC
</td>
<td style="text-align:center;">
PLANETS_USDT
</td>
<td style="text-align:center;">
INJUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
POLSBNB
</td>
<td style="text-align:center;">
AXS3L-USDT
</td>
<td style="text-align:center;">
GMCOIN_USDT
</td>
<td style="text-align:center;">
ROOKEUR
</td>
</tr>
<tr>
<td style="text-align:left;">
ETHUAH
</td>
<td style="text-align:center;">
LTC-USDT
</td>
<td style="text-align:center;">
AST_USDT
</td>
<td style="text-align:center;">
UNFIEUR
</td>
</tr>
</tbody>
</table>

Although it could possible to map a set of `tickers` to the actual
required `tickers` this would be hard to debug, and harder to maintain
as the ecosystem evolves.

> **Note:** If you believe you have a good and reliable solution, feel
> free to make a pull-request!

## Upper Limit on Returned Data

The API documentation and its quality varies significantly across
exchanges and, especially, between `spot`- and `futures`-markets.

BitMart, for example, doesn’t provide an upper limit of returned data in
futures markets, but has a limit on 200 for the spot market.

A safe assumption in such cases is that the number of available data is
limited by the listing date. Given this uncertainty, however, the
`cryptoQuotes`-package puts an upper limit on the date range for 200, to
ensure consistency across exchanges

In this document the limits are inferred from the API documentation if
declared; if this cant be inferred then the upper-limit is identified by
extending the calls gradually until the API-endpoint produces an error.

<table style="width:100% !important; color: black; width: auto !important; margin-left: auto; margin-right: auto;" class="table table-striped table-hover table-condensed table-bordered">
<caption>
Upper limit on returned rows across exchanges
</caption>
<thead>
<tr>
<th style="text-align:left;">
Exchange
</th>
<th style="text-align:center;">
Spot
</th>
<th style="text-align:center;">
Futures
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Binance
</td>
<td style="text-align:center;">
1000
</td>
<td style="text-align:center;">
1500
</td>
</tr>
<tr>
<td style="text-align:left;">
Kucoin
</td>
<td style="text-align:center;">
1500
</td>
<td style="text-align:center;">
200
</td>
</tr>
<tr>
<td style="text-align:left;">
BitMart
</td>
<td style="text-align:center;">
200
</td>
<td style="text-align:center;">
1200
</td>
</tr>
<tr>
<td style="text-align:left;">
Kraken
</td>
<td style="text-align:center;">
720
</td>
<td style="text-align:center;">
5000
</td>
</tr>
</tbody>
</table>

### Implication

The implication of the upper-limits is that, naturally, your `call`
can’t exceed the specified number - and if it does, the API-endpoint
will return an `error`. A workaround is to use, for example, the
`lapply()`-function to get the amount of data that you need. See for
example below,

``` r
## 1) Get BTC
## from Bitmart with
## wide dates to force 
## error
ohlc <- try(
  cryptoQuotes::get_quote(
    ticker = "BTC_USDT",
    source = "bitmart",
    futures = FALSE,
    from = Sys.Date() - 201,
    to   = Sys.Date()
  )
)
#> Error in cryptoQuotes::get_quote(ticker = "BTC_USDT", source = "bitmart",  : 
#>   request kline num exceed the limit

## 2) print the
## error
print(ohlc)
#> [1] "Error in cryptoQuotes::get_quote(ticker = \"BTC_USDT\", source = \"bitmart\",  : \n  request kline num exceed the limit\n"
#> attr(,"class")
#> [1] "try-error"
#> attr(,"condition")
#> <error/rlang_error>
#> Error in `cryptoQuotes::get_quote()`:
#> ! request kline num exceed the limit
#> ---
#> Backtrace:
#>     ▆
#>  1. ├─base::try(...)
#>  2. │ └─base::tryCatch(...)
#>  3. │   └─base (local) tryCatchList(expr, classes, parentenv, handlers)
#>  4. │     └─base (local) tryCatchOne(expr, names, parentenv, handlers[[1L]])
#>  5. │       └─base (local) doTryCatch(return(expr), name, parentenv, handler)
#>  6. └─cryptoQuotes::get_quote(...)
```

#### A workaround

As per version `1.2.1` there is no `error-handling` to prevent this from
happening - and even if implemented it wouldn’t satisfy the need of
thousands of data point. See the following example for a workaround;
assume that you need 1440 rows of data that is only available on
`Kraken`, then one solution is the following

``` r
## 1) generate a sequance
## of dates
dates <- seq(
  from = as.POSIXct("2024-02-22 13:00:00",tz = "CET"),
  by = "-1 hour",
  length.out = 1440
)

## 2) split the sequence
## in multiples of 100
## by assigning numbers
## to each indices of 100
idx <- rep(
  x = 1:2,
  each = 720
)

## 3) use the idx to split
## the dates into equal parts
split_dates <- split(
  x = dates,
  f = idx
)

## 4) collect all all
## calls in a list
## using lapply
ohlc <- lapply(
  X = split_dates,
  FUN = function(dates){
    
    
    Sys.sleep(1)
    
    cryptoQuotes::get_quote(
      ticker = "XBTUSDT",
      source = "kraken",
      futures = FALSE,
      interval = "1h",
      from = min(dates),
      to   = max(dates)
    )
    
  })

## 4.1) rbind all
## elements
ohlc <- do.call(
  what = rbind, 
  args = ohlc
)


## 4.2) print the
## number of rows
cat(
  "OHLC has",nrow(ohlc), "rows!"
)
#> OHLC has 1440 rows!
```
