## Available Exchanges

The library currently supports 5 exchanges, and these are supported as
long as they provide access to free public market data endpoints.

The currently supported exchanges and their respective
`API`-documentation are given below,

<div align="center">

<table class="table" style="color: black; margin-left: auto; margin-right: auto;">
<caption>
Available Exchanges and API-documentation
</caption>
<thead>
<tr>
<th style="text-align:left;">
exchange
</th>
<th style="text-align:center;">
spot
</th>
<th style="text-align:center;">
futures
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Binance
</td>
<td style="text-align:center;">
\[<https://binance-docs.github.io/apidocs/spot/en/>\]
</td>
<td style="text-align:center;">
<https://binance-docs.github.io/apidocs/spot/en/>)\|\[ht
</td>
</tr>
<tr>
<td style="text-align:left;">
Bitmart
</td>
<td style="text-align:center;">
[https://developer-pro.bitmart.com/en/spot/](http%20%3C/td%3E%20%3Ctd%20style=%22text-align:center;%22%3E%20://developer-pro.bitmart.com/en/spot/)\|\[<https://deve>
</td>
</tr>
<tr>
<td style="text-align:left;">
Bybit
</td>
<td style="text-align:center;">
\[<https://bybit-exchange.github.io/docs/v5/intro>\](
</td>
<td style="text-align:center;">
ttps://bybit-exchange.github.io/docs/v5/intro)\|\[http
</td>
</tr>
<tr>
<td style="text-align:left;">
Kraken
</td>
<td style="text-align:center;">
[https://docs.kraken.com/rest/](https://docs.krak%20%3C/td%3E%20%3Ctd%20style=%22text-align:center;%22%3E%20n.com/rest/)\|\[<https://docs.futures.kraken.com/#intro>
</td>
</tr>
<tr>
<td style="text-align:left;">
Kucoin
</td>
<td style="text-align:center;">
[https://www.kucoin.com/docs/](https://www.kucoin%20%3C/td%3E%20%3Ctd%20style=%22text-align:center;%22%3E%20com/docs/)\|\[<https://www.kucoin.com/docs/>\](<https://ww>
</td>
</tr>
</tbody>
</table>

</div>

## Available Exchanges by Endpoint

The publicly available market data endpoints from the various exchanges
varies in quality, documentation and availability. Below is a table of
exchanges by enpoint,

<div align="center">

<table class="table" style="color: black; margin-left: auto; margin-right: auto;">
<caption>
Available tickers by exchange and markets
</caption>
<thead>
<tr>
<th style="text-align:left;">
Endpoint
</th>
<th style="text-align:center;">
Binance
</th>
<th style="text-align:center;">
Bitmart
</th>
<th style="text-align:center;">
Bybit
</th>
<th style="text-align:center;">
Kraken
</th>
<th style="text-align:center;">
Kucoin
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Spot
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
</tr>
<tr>
<td style="text-align:left;">
Futures
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
</tr>
<tr>
<td style="text-align:left;">
Long-Short Ratio
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
</tr>
<tr>
<td style="text-align:left;">
Open Interest
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
<td style="text-align:center;">
:x:
</td>
</tr>
<tr>
<td style="text-align:left;">
Funding Rate
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
<td style="text-align:center;">
:x:
</td>
<td style="text-align:center;">
:white_check_mark:
</td>
</tr>
</tbody>
</table>

</div>

## Restrictions

Some exchanges are subject to regulations, and region specific
restrictions. It is not possible to access to market data using Binance
for, for example, US residents. This restriction can easily be mitigated
by using a VPN connection. It is recommended, however, to use exchanges
that comply with these regulations and restrictions where applicable. It
is possible to access US based exchanges available in the library like
Kraken, from the US.
