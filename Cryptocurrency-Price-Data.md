
<!-- README.md is generated from README.Rmd. Please edit that file -->

## Available Tickers

### Naming Conventions

Different `exchanges`, different `ticker` notation - mostly. The
`tickers` have not been streamlined across `exchanges`, as there is no
specific pattern and/or algorithm for the naming of the tickers. Below
is a sample of `tickers` across exchanges.

<table class="table table-striped table-hover table-condensed table-bordered" style="color: black; width: auto !important; margin-left: auto; margin-right: auto;">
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
AVAXEUR
</td>
<td style="text-align:center;">
SCLP-USDT
</td>
<td style="text-align:center;">
SUPER_USDT
</td>
<td style="text-align:center;">
RPLUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
BELTRY
</td>
<td style="text-align:center;">
TADA-USDT
</td>
<td style="text-align:center;">
UTED_USDT
</td>
<td style="text-align:center;">
STRKEUR
</td>
</tr>
<tr>
<td style="text-align:left;">
GALTRY
</td>
<td style="text-align:center;">
NXRA-ETH
</td>
<td style="text-align:center;">
ZAM_USDT
</td>
<td style="text-align:center;">
SUSHIUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
RDNTTUSD
</td>
<td style="text-align:center;">
PMG-USDT
</td>
<td style="text-align:center;">
LED_USDT
</td>
<td style="text-align:center;">
COMPXBT
</td>
</tr>
<tr>
<td style="text-align:left;">
XTZBTC
</td>
<td style="text-align:center;">
MNT-USDT
</td>
<td style="text-align:center;">
AGC_USDT
</td>
<td style="text-align:center;">
BALXBT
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

## 2) print the
## error
print(ohlc)
#> Warning: object timezone ('Europe/Copenhagen') is different from system timezone ('')
#>                         open     high      low    close    volume
#> 2023-09-04 02:00:00 25971.20 26108.01 25631.22 25826.03 134436276
#> 2023-09-05 02:00:00 25826.03 25904.06 25568.17 25792.11 126890724
#> 2023-09-06 02:00:00 25792.11 26034.97 25376.74 25759.95 201772211
#> 2023-09-07 02:00:00 25759.95 26433.40 25615.99 26253.89 218895965
#> 2023-09-08 02:00:00 26253.90 26443.70 25656.78 25910.50 149324933
#> 2023-09-09 02:00:00 25910.50 25945.08 25798.96 25901.60  46985171
#> 2023-09-10 02:00:00 25901.60 26029.71 25587.00 25841.60  77340258
#> 2023-09-11 02:00:00 25843.52 25900.67 24909.95 25162.53 227218243
#> 2023-09-12 02:00:00 25162.53 26559.98 25131.48 25840.09 356757314
#> 2023-09-13 02:00:00 25840.08 26404.01 25764.18 26222.00 220277080
#>                 ...                                              
#> 2024-03-12 01:00:00 72078.11 72999.98 68649.22 71453.41 981279640
#> 2024-03-13 01:00:00 71452.01 73638.95 71333.31 73072.41 867091907
#> 2024-03-14 01:00:00 73072.40 73777.13 68605.19 71388.93 692015783
#> 2024-03-15 01:00:00 71396.01 72419.68 65623.05 69491.06 705498532
#> 2024-03-16 01:00:00 69491.04 70042.99 64788.00 65301.39 348155383
#> 2024-03-17 01:00:00 65301.40 68900.72 64536.48 68393.48 436687636
#> 2024-03-18 01:00:00 68401.84 68956.00 66570.32 67609.99 488684005
#> 2024-03-19 01:00:00 67610.00 68121.09 61556.01 61938.36 962574414
#> 2024-03-20 01:00:00 61937.40 68100.01 60786.74 67840.52 680929377
#> 2024-03-21 01:00:00 67840.52 68229.32 64533.45 65501.27 497488800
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
#> OHLC has 13 rows!
```
