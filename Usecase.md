
<!-- README.md is generated from README.Rmd. Please edit that file -->

## Cryptocurrency Market Data in R

The main usecase of the `cryptoQuotes`-package is the available
`get_`-functions. Below is a basic example of retrieving the daily price
of Bitcoin and the fear and greed index from the last 14 days.

``` r
## 1) get BTC
## on the daily
BTC <- cryptoQuotes::get_quote(
  ticker  = "BTCUSDT",
  source  = "binance",
  futures = FALSE,
  from    = Sys.Date() - 14
)

## 2) get fear and greed 
## index of the general
## cryptocurrency market
fg_index <- cryptoQuotes::get_fgindex(
  from = Sys.Date() - 14
)
```

All the returned objects are `xts`-objects.

## Charting

``` r
plotly::config(
  cryptoQuotes::chart(
  ticker = BTC,
  main   = cryptoQuotes::kline(),
  indicator = list(
    cryptoQuotes::sma(n = 2)
  ),
  sub    = list(
    cryptoQuotes::volume(),
    cryptoQuotes::fgi(
      fg_index
    )
  ) 
),
  staticPlot = TRUE
)
#> `google-chrome` and `chromium-browser` were not found. Try setting the `CHROMOTE_CHROME` environment variable to the executable of a Chromium-based browser, such as Google Chrome, Chromium or Brave or adding one of these executables to your PATH.
```

<div id="htmlwidget-9345915ed6c3ed4a121e" style="width:672px;height:480px;" class="plotly html-widget"></div>
<script type="application/json" data-for="htmlwidget-9345915ed6c3ed4a121e">{"x":{"data":[{"showlegend":true,"yaxis":"y","x":["2024-03-09 01:00:00.000000","2024-03-10 01:00:00.000000","2024-03-11 01:00:00.000000","2024-03-12 01:00:00.000000","2024-03-13 01:00:00.000000","2024-03-14 01:00:00.000000","2024-03-15 01:00:00.000000","2024-03-16 01:00:00.000000","2024-03-17 01:00:00.000000","2024-03-18 01:00:00.000000","2024-03-19 01:00:00.000000","2024-03-20 01:00:00.000000","2024-03-21 01:00:00.000000","2024-03-22 01:00:00.000000","2024-03-23 01:00:00.000000"],"open":[68124.199999999997,68313.279999999999,68955.880000000005,72078.100000000006,71452,73072.399999999994,71388.940000000002,69499.839999999997,65300.639999999999,68393.470000000001,67610,61937.410000000003,67840.509999999995,65501.279999999999,63796.639999999999],"close":[68313.270000000004,68955.880000000005,72078.100000000006,71452.009999999995,73072.410000000003,71388.940000000002,69499.850000000006,65300.629999999997,68393.479999999996,67609.990000000005,61937.400000000001,67840.509999999995,65501.269999999997,63796.639999999999,64117.970000000001],"high":[68541.100000000006,69887.610000000001,72800,73000,73650.25,73777,72419.710000000006,70043,68904.399999999994,68956,68124.110000000001,68100,68240.470000000001,66649.619999999995,64156.18],"low":[67861.100000000006,68094.75,67024.960000000006,68620.820000000007,71333.309999999998,68555,65600,64780,64533,66565.199999999997,61555,60775,64529.010000000002,62260,63536.300000000003],"increasing":{"line":{"color":"#65A479FF"},"fillcolor":"#65A479FF"},"decreasing":{"line":{"color":"#D5695DFF"},"fillcolor":"#D5695DFF"},"name":"1d","type":"candlestick","line":{"color":"rgba(57,59,121,1)"},"xaxis":"x","frame":null},{"x":["2024-03-10 01:00:00.000000","2024-03-11 01:00:00.000000","2024-03-12 01:00:00.000000","2024-03-13 01:00:00.000000","2024-03-14 01:00:00.000000","2024-03-15 01:00:00.000000","2024-03-16 01:00:00.000000","2024-03-17 01:00:00.000000","2024-03-18 01:00:00.000000","2024-03-19 01:00:00.000000","2024-03-20 01:00:00.000000","2024-03-21 01:00:00.000000","2024-03-22 01:00:00.000000","2024-03-23 01:00:00.000000"],"y":[68634.575000000012,70516.99000000002,71765.055000000022,72262.210000000021,72230.675000000017,70444.395000000019,67400.24000000002,66847.055000000008,68001.735000000015,64773.695000000014,64888.955000000009,66670.890000000014,64648.955000000024,63957.305000000037],"type":"scatter","mode":"lines","showlegend":true,"line":{"color":"rgba(99,121,57,1)","width":0.90000000000000002},"name":"SMA(2)","marker":{"color":"rgba(99,121,57,1)","line":{"color":"rgba(99,121,57,1)"}},"error_y":{"color":"rgba(99,121,57,1)"},"error_x":{"color":"rgba(99,121,57,1)"},"xaxis":"x","yaxis":"y","frame":null},{"x":["2024-03-12 01:00:00.000000","2024-03-14 01:00:00.000000","2024-03-15 01:00:00.000000","2024-03-16 01:00:00.000000","2024-03-18 01:00:00.000000","2024-03-19 01:00:00.000000","2024-03-21 01:00:00.000000","2024-03-22 01:00:00.000000"],"y":[68783.546690999996,71757.628746000002,103334.03546,55926.95336,55691.080880000001,101005.32487,53357.480020000003,51482.378210000003],"showlegend":false,"marker":{"color":"rgba(213,105,93,1)","line":{"color":"black","width":0.5}},"name":"Volume","type":"bar","textfont":{"color":"rgba(213,105,93,1)"},"error_y":{"color":"rgba(213,105,93,1)"},"error_x":{"color":"rgba(213,105,93,1)"},"xaxis":"x","yaxis":"y2","frame":null},{"x":["2024-03-09 01:00:00.000000","2024-03-10 01:00:00.000000","2024-03-11 01:00:00.000000","2024-03-13 01:00:00.000000","2024-03-17 01:00:00.000000","2024-03-20 01:00:00.000000","2024-03-23 01:00:00.000000"],"y":[19872.897430000001,38404.66835,75292.825725999995,52659.711646999996,49742.215889999999,90420.585919999998,2273.5324000000001],"showlegend":false,"marker":{"color":"rgba(101,164,121,1)","line":{"color":"black","width":0.5}},"name":"Volume","type":"bar","textfont":{"color":"rgba(101,164,121,1)"},"error_y":{"color":"rgba(101,164,121,1)"},"error_x":{"color":"rgba(101,164,121,1)"},"xaxis":"x","yaxis":"y2","frame":null},{"showlegend":true,"y":[84,79,82,81,81,88,83,81,79,77,79,74,78,75,73],"x":["2024-03-09 01:00:00.000000","2024-03-10 01:00:00.000000","2024-03-11 01:00:00.000000","2024-03-12 01:00:00.000000","2024-03-13 01:00:00.000000","2024-03-14 01:00:00.000000","2024-03-15 01:00:00.000000","2024-03-16 01:00:00.000000","2024-03-17 01:00:00.000000","2024-03-18 01:00:00.000000","2024-03-19 01:00:00.000000","2024-03-20 01:00:00.000000","2024-03-21 01:00:00.000000","2024-03-22 01:00:00.000000","2024-03-23 01:00:00.000000"],"mode":"lines+markers","line":{"color":"gray","dash":"dash","shape":"spline","smoothing":1.5},"marker":{"color":["#5CA141FF","#80B947FF","#6EAD44FF","#6EAD44FF","#6EAD44FF","#49953DFF","#5CA141FF","#6EAD44FF","#80B947FF","#80B947FF","#80B947FF","#93C54EFF","#80B947FF","#93C54EFF","#93C54EFF"],"size":10,"line":{"color":"black","width":2}},"name":"FGI","type":"scatter","error_y":{"color":"rgba(123,65,115,1)"},"error_x":{"color":"rgba(123,65,115,1)"},"xaxis":"x","yaxis":"y3","frame":null}],"layout":{"xaxis":{"domain":[0,1],"automargin":true,"gridcolor":"#40454c","title":"index","anchor":"y3","rangeslider":{"visible":false,"thickness":0.050000000000000003}},"yaxis3":{"domain":[0,0.17999999999999997],"automargin":true,"title":"Fear and Greed Index","gridcolor":"#40454c","anchor":"x"},"yaxis2":{"domain":[0.21999999999999995,0.38],"automargin":true,"gridcolor":"#40454c","title":"volume","anchor":"x"},"yaxis":{"domain":[0.42000000000000004,1],"automargin":true,"title":[],"gridcolor":"#40454c","anchor":"x"},"annotations":[{"text":"<b>Ticker:<\/b> BTC <b>Interval:<\/b> 1d","x":0,"xref":"paper","y":1,"yref":"paper","xanchor":"left","yanchor":"bottom","showarrow":false,"font":{"size":24}},{"text":"<b>Market:<\/b> Binance (SPOT)","x":1,"xref":"paper","y":1,"yref":"paper","xanchor":"right","yanchor":"bottom","showarrow":false,"font":{"size":24}}],"shapes":[],"images":[],"margin":{"b":65,"l":60,"t":65,"r":30},"colorway":["#393B79FF","#637939FF","#8C6D31FF","#843C39FF","#7B4173FF","#5254A3FF","#8CA252FF","#BD9E39FF","#AD494AFF","#A55194FF","#6B6ECFFF","#B5CF6BFF","#E7BA52FF","#D6616BFF","#CE6DBDFF","#9C9EDEFF","#CEDB9CFF","#E7CB94FF","#E7969CFF","#DE9ED6FF"],"hovermode":"closest","showlegend":true,"font":{"size":14,"color":"#848e9c"},"legend":{"orientation":"h","x":0,"y":1,"yref":"container","title":{"text":"Indicators:"}},"paper_bgcolor":"#2b3139","plot_bgcolor":"#2b3139"},"attrs":{"77014deed34d":{"showlegend":true,"yaxis":"y","x":{},"open":{},"close":{},"high":{},"low":{},"increasing":{"line":{"color":"#65A479FF"},"fillcolor":"#65A479FF"},"decreasing":{"line":{"color":"#D5695DFF"},"fillcolor":"#D5695DFF"},"name":"1d","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"candlestick"},"77015cd95bac":{"x":{},"y":{},"type":"scatter","mode":"lines","showlegend":true,"line":{"width":0.90000000000000002},"name":"SMA(2)","inherit":false},"77014221b9ba":{"x":{},"y":{},"showlegend":false,"marker":{"line":{"color":"black","width":0.5}},"name":"Volume","color":{},"colors":["#D5695DFF","#65A479FF"],"alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"bar"},"77015ac94a32":{"showlegend":true,"y":{},"x":{},"mode":"lines+markers","line":{"color":"gray","dash":"dash","shape":"spline","smoothing":1.5},"marker":{"size":10,"color":{},"line":{"color":"black","width":2}},"name":"FGI","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"scatter"}},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false,"staticPlot":true},"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"subplot":true,"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}</script>
