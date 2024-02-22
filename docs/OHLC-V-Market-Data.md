
<!-- README.md is generated from README.Rmd. Please edit that file -->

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

## Tickers

Different `exchanges`, different `ticker` notation - mostly. The
`tickers` have not been streamlined across `exchanges`, as there is no
specific pattern and/or algorithm for the naming of the tickers.

``` r
## 1) setup exchange names
## to pass into names and available_tickers
exchange <- c("binance", "kucoin", "bitmart", "kraken")

## 2) collect tickers
## and take a sample
tickers <- lapply(
  exchange,
  function(exchange){
    sample(cryptoQuotes::available_tickers(exchange,futures = FALSE), 5)
    }
  )
## 3) set names
## and convert to data.frame
names(tickers) <- exchange; tickers <- as.data.frame(tickers)

## 4) present
## data in table
kableExtra::kable_styling(
  knitr::kable(
    caption = 'Ticker Naming Convention',
    align = 'lccc',
    table.attr = "style='width:100% !important;'",
    x = tickers,
    format = 'html'
  ),
  full_width = FALSE,
  position = 'center',
  bootstrap_options = c("striped", "hover", "condensed", "bordered")
)
```

<table style="width:100% !important; color: black; width: auto !important; margin-left: auto; margin-right: auto;" class="table table-striped table-hover table-condensed table-bordered">
<caption>
Ticker Naming Convention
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
HBARBNB
</td>
<td style="text-align:center;">
CELR-USDT
</td>
<td style="text-align:center;">
AICB_USDT
</td>
<td style="text-align:center;">
EOSUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
DYDXBNB
</td>
<td style="text-align:center;">
BURGER-USDT
</td>
<td style="text-align:center;">
PMPY_USDT
</td>
<td style="text-align:center;">
SUPEREUR
</td>
</tr>
<tr>
<td style="text-align:left;">
AVAXUSDC
</td>
<td style="text-align:center;">
OSMO-USDT
</td>
<td style="text-align:center;">
HFT_USDT
</td>
<td style="text-align:center;">
XETHZUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
REQBTC
</td>
<td style="text-align:center;">
LBR-USDT
</td>
<td style="text-align:center;">
NFP_USDT
</td>
<td style="text-align:center;">
OXYUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
GALAUSDT
</td>
<td style="text-align:center;">
TOWER-USDT
</td>
<td style="text-align:center;">
SOL_USDC
</td>
<td style="text-align:center;">
BSXEUR
</td>
</tr>
</tbody>
</table>

Although it could possible to map a set of `tickers` to the actual
required `tickers` this would be hard to debug, and harder to maintain
as the ecosystem evolves.

## Returned data

<table style="width:100% !important; color: black; width: auto !important; margin-left: auto; margin-right: auto;" class="table table-striped table-hover table-condensed table-bordered">
<caption>
Maximum Returned Number of Rows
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

## Implication

The implication of the upper-limits is that, naturally, your `call`
can’t exceed the specified number. A workaround is to use, for example,
the `lapply()`-function to get the amount of data that you need.

Assume that you need 1440 rows of data that is only available on Kraken,
then one solution is the following

``` r
## 1) generate a sequance
## of dates
dates <- seq(
  from = Sys.time(),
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
#> OHLC has 1439 rows!
```
