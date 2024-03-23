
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
REQBTC
</td>
<td style="text-align:center;">
ATEM-USDT
</td>
<td style="text-align:center;">
RARI_USDT
</td>
<td style="text-align:center;">
USDCEUR
</td>
</tr>
<tr>
<td style="text-align:left;">
NKNBTC
</td>
<td style="text-align:center;">
ETHDOWN-USDT
</td>
<td style="text-align:center;">
\$AI_USDT
</td>
<td style="text-align:center;">
LUNAUSD
</td>
</tr>
<tr>
<td style="text-align:left;">
ETHJPY
</td>
<td style="text-align:center;">
OUSD-USDT
</td>
<td style="text-align:center;">
WMT_USDT
</td>
<td style="text-align:center;">
LPTXBT
</td>
</tr>
<tr>
<td style="text-align:left;">
RAYUSDT
</td>
<td style="text-align:center;">
ETH2-ETH
</td>
<td style="text-align:center;">
SMAI2.0_USDT
</td>
<td style="text-align:center;">
USDAED
</td>
</tr>
<tr>
<td style="text-align:left;">
BNBDAI
</td>
<td style="text-align:center;">
LRC-BTC
</td>
<td style="text-align:center;">
MCONTENT_USDT
</td>
<td style="text-align:center;">
XETHZCAD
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
#> Error in (function (..., row.names = NULL, check.rows = FALSE, check.names = TRUE,  : 
#>   arguments imply differing number of rows: 1, 0

## 2) print the
## error
print(ohlc)
#> [1] "Error in (function (..., row.names = NULL, check.rows = FALSE, check.names = TRUE,  : \n  arguments imply differing number of rows: 1, 0\n"
#> attr(,"class")
#> [1] "try-error"
#> attr(,"condition")
#> <simpleError in (function (..., row.names = NULL, check.rows = FALSE, check.names = TRUE,     fix.empty.names = TRUE, stringsAsFactors = FALSE) {    data.row.names <- if (check.rows && is.null(row.names))         function(current, new, i) {            if (is.character(current))                 new <- as.character(new)            if (is.character(new))                 current <- as.character(current)            if (anyDuplicated(new))                 return(current)            if (is.null(current))                 return(new)            if (all(current == new) || all(current == ""))                 return(new)            stop(gettextf("mismatch of row names in arguments of 'data.frame', item %d",                 i), domain = NA)        }    else function(current, new, i) {        if (is.null(current)) {            if (anyDuplicated(new)) {                warning(gettextf("some row.names duplicated: %s --> row.names NOT used",                   paste(which(duplicated(new)), collapse = ",")),                   domain = NA)                current            }            else new        }        else current    }    object <- as.list(substitute(list(...)))[-1L]    mirn <- missing(row.names)    mrn <- is.null(row.names)    x <- list(...)    n <- length(x)    if (n < 1L) {        if (!mrn) {            if (is.object(row.names) || !is.integer(row.names))                 row.names <- as.character(row.names)            if (anyNA(row.names))                 stop("row names contain missing values")            if (anyDuplicated(row.names))                 stop(gettextf("duplicate row.names: %s", paste(unique(row.names[duplicated(row.names)]),                   collapse = ", ")), domain = NA)        }        else row.names <- integer()        return(structure(list(), names = character(), row.names = row.names,             class = "data.frame"))    }    vnames <- names(x)    if (length(vnames) != n)         vnames <- character(n)    no.vn <- !nzchar(vnames)    vlist <- vnames <- as.list(vnames)    nrows <- ncols <- integer(n)    for (i in seq_len(n)) {        xi <- if (is.character(x[[i]]) || is.list(x[[i]]))             as.data.frame(x[[i]], optional = TRUE, stringsAsFactors = stringsAsFactors)        else as.data.frame(x[[i]], optional = TRUE)        nrows[i] <- .row_names_info(xi)        ncols[i] <- length(xi)        namesi <- names(xi)        if (ncols[i] > 1L) {            if (length(namesi) == 0L)                 namesi <- seq_len(ncols[i])            vnames[[i]] <- if (no.vn[i])                 namesi            else paste(vnames[[i]], namesi, sep = ".")        }        else if (length(namesi)) {            vnames[[i]] <- namesi        }        else if (fix.empty.names && no.vn[[i]]) {            tmpname <- deparse(object[[i]], nlines = 1L)[1L]            if (startsWith(tmpname, "I(") && endsWith(tmpname,                 ")")) {                ntmpn <- nchar(tmpname, "c")                tmpname <- substr(tmpname, 3L, ntmpn - 1L)            }            vnames[[i]] <- tmpname        }        if (mirn && nrows[i] > 0L) {            rowsi <- attr(xi, "row.names")            if (any(nzchar(rowsi)))                 row.names <- data.row.names(row.names, rowsi,                   i)        }        nrows[i] <- abs(nrows[i])        vlist[[i]] <- xi    }    nr <- max(nrows)    for (i in seq_len(n)[nrows < nr]) {        xi <- vlist[[i]]        if (nrows[i] > 0L && (nr%%nrows[i] == 0L)) {            xi <- unclass(xi)            fixed <- TRUE            for (j in seq_along(xi)) {                xi1 <- xi[[j]]                if (is.vector(xi1) || is.factor(xi1))                   xi[[j]] <- rep(xi1, length.out = nr)                else if (is.character(xi1) && inherits(xi1, "AsIs"))                   xi[[j]] <- structure(rep(xi1, length.out = nr),                     class = class(xi1))                else if (inherits(xi1, "Date") || inherits(xi1,                   "POSIXct"))                   xi[[j]] <- rep(xi1, length.out = nr)                else {                  fixed <- FALSE                  break                }            }            if (fixed) {                vlist[[i]] <- xi                next            }        }        stop(gettextf("arguments imply differing number of rows: %s",             paste(unique(nrows), collapse = ", ")), domain = NA)    }    value <- unlist(vlist, recursive = FALSE, use.names = FALSE)    vnames <- as.character(unlist(vnames[ncols > 0L]))    if (fix.empty.names && any(noname <- !nzchar(vnames)))         vnames[noname] <- paste0("Var.", seq_along(vnames))[noname]    if (check.names) {        if (fix.empty.names)             vnames <- make.names(vnames, unique = TRUE)        else {            nz <- nzchar(vnames)            vnames[nz] <- make.names(vnames[nz], unique = TRUE)        }    }    names(value) <- vnames    if (!mrn) {        if (length(row.names) == 1L && nr != 1L) {            if (is.character(row.names))                 row.names <- match(row.names, vnames, 0L)            if (length(row.names) != 1L || row.names < 1L ||                 row.names > length(vnames))                 stop("'row.names' should specify one of the variables")            i <- row.names            row.names <- value[[i]]            value <- value[-i]        }        else if (!is.null(row.names) && length(row.names) !=             nr)             stop("row names supplied are of the wrong length")    }    else if (!is.null(row.names) && length(row.names) != nr) {        warning("row names were found from a short variable and have been discarded")        row.names <- NULL    }    class(value) <- "data.frame"    if (is.null(row.names))         attr(value, "row.names") <- .set_row_names(nr)    else {        if (is.object(row.names) || !is.integer(row.names))             row.names <- as.character(row.names)        if (anyNA(row.names))             stop("row names contain missing values")        if (anyDuplicated(row.names))             stop(gettextf("duplicate row.names: %s", paste(unique(row.names[duplicated(row.names)]),                 collapse = ", ")), domain = NA)        row.names(value) <- row.names    }    value})(code = 71004L, trace = "2e5301d50ebd426880d696b72374817c.105.17111550566482607",     message = "request kline num exceed the limit", data = NULL,     check.names = TRUE, fix.empty.names = TRUE, stringsAsFactors = FALSE): arguments imply differing number of rows: 1, 0>
```

#### A workaround

As per version `1.3.0` there is no `error-handling` to prevent this from
happening - and even if implemented it wouldn’t satisfy the need of
thousands of data point. See the following example for a workaround;
assume that you need 2000 rows of data that is only available on
`Binance`, then one solution is the following

``` r
## 1) generate a sequance
## of dates
dates <- seq(
  from = as.POSIXct(Sys.time(),tz = "CET"),
  by = "-15 mins",
  length.out = 2000
)


## 2) split the sequence
## in multiples of 100
## by assigning numbers
## to each indices of 100
idx <- rep(
  x = 1:2,
  each = 1000
)



## 3) use the idx to split
## the dates into equal parts
split_dates <- lapply(
  split(
    x = dates,
    f = idx
  ),
  function(x) {
    
    # 1) extract date range
    date_range <- range(x)
    
    # 2) round to nearest 15 minutes
    as.POSIXct(
      round(as.numeric(date_range) / 900) * 900,
      origin="1970-01-01"
      )
    
    
  }
)

## 4) collect all all
## calls in a list
## using lapply
ohlc <- lapply(
  X = split_dates,
  FUN = function(dates){
    
    Sys.sleep(1)
    
    cryptoQuotes::get_quote(
      ticker = "BTCUSDT",
      source = "binance",
      futures = FALSE,
      interval = "15m",
      from = dates[1],
      to   = dates[2]
    )
    
  }
)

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
#> OHLC has 2000 rows!
```
