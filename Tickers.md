
## Available tickers

The number of available tickers is a moving target as various
cryptocurrencies get listed and delisted from the various exchanges.
This library focuses on active cryptourrencies, and as per 2024-07-05
there are 11591 available tickers. Below is a breakdown on the per
exchange and market available tickers,

<div align="center">

<table style="width:100%; color: black; margin-left: auto; margin-right: auto;" class="table">
<caption>
Available tickers by exchange and markets
</caption>
<thead>
<tr>
<th style="text-align:left;">
Exchange
</th>
<th style="text-align:center;">
Futures
</th>
<th style="text-align:center;">
Spot
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Binance
</td>
<td style="text-align:center;">
725
</td>
<td style="text-align:center;">
1846
</td>
</tr>
<tr>
<td style="text-align:left;">
BitMart
</td>
<td style="text-align:center;">
189
</td>
<td style="text-align:center;">
1338
</td>
</tr>
<tr>
<td style="text-align:left;">
Crypto.com
</td>
<td style="text-align:center;">
155
</td>
<td style="text-align:center;">
583
</td>
</tr>
<tr>
<td style="text-align:left;">
Huobi (HTX)
</td>
<td style="text-align:center;">
175
</td>
<td style="text-align:center;">
767
</td>
</tr>
<tr>
<td style="text-align:left;">
Kraken
</td>
<td style="text-align:center;">
211
</td>
<td style="text-align:center;">
717
</td>
</tr>
<tr>
<td style="text-align:left;">
KuCoin
</td>
<td style="text-align:center;">
305
</td>
<td style="text-align:center;">
1267
</td>
</tr>
<tr>
<td style="text-align:left;">
MEXC
</td>
<td style="text-align:center;">
379
</td>
<td style="text-align:center;">
2934
</td>
</tr>
</tbody>
</table>

</div>

## Ticker naming convention

Different `exchanges`, different `ticker` naming convenction - mostly.
The `tickers` have not been streamlined across `exchanges`, as there is
no specific pattern and/or algorithm for the naming of the tickers.
Below is a sample of `tickers` across exchanges for the cryptocurrency
`ATOM`,

<div align="center">

<table class="table" style="color: black; margin-left: auto; margin-right: auto;">
<caption>
Naming convention across Exchange and Market
</caption>
<thead>
<tr>
<th style="text-align:left;">
Exchange
</th>
<th style="text-align:center;">
Futures
</th>
<th style="text-align:center;">
Spot
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Binance
</td>
<td style="text-align:center;">
ATOMUSDT
</td>
<td style="text-align:center;">
ATOMUSDC, ATOMUSDT
</td>
</tr>
<tr>
<td style="text-align:left;">
BitMart
</td>
<td style="text-align:center;">
ATOMUSDT
</td>
<td style="text-align:center;">
ATOM_USDT
</td>
</tr>
<tr>
<td style="text-align:left;">
Crypto.com
</td>
<td style="text-align:center;">
ATOMUSD-PERP
</td>
<td style="text-align:center;">
ATOM_USD, ATOM_USDT
</td>
</tr>
<tr>
<td style="text-align:left;">
Huobi (HTX)
</td>
<td style="text-align:center;">
ATOM-USDT
</td>
<td style="text-align:center;">
atomusdt
</td>
</tr>
<tr>
<td style="text-align:left;">
Kraken
</td>
<td style="text-align:center;">
PF_ATOMUSD
</td>
<td style="text-align:center;">
ATOMUSD, ATOMUSDT
</td>
</tr>
<tr>
<td style="text-align:left;">
KuCoin
</td>
<td style="text-align:center;">
ATOMUSDTM
</td>
<td style="text-align:center;">
ATOM-USDC, ATOM-USDT
</td>
</tr>
<tr>
<td style="text-align:left;">
MEXC
</td>
<td style="text-align:center;">
ATOM_USDT
</td>
<td style="text-align:center;">
ATOMUSDC, ATOMUSDT
</td>
</tr>
</tbody>
</table>

</div>

Although it could possible to map a set of `tickers` to the actual
required `tickers` this would be hard to debug, and harder to maintain
as the ecosystem evolves.

> \[!NOTE\]
>
> If you believe you have a good and reliable solution, feel free to
> make a pull-request!
