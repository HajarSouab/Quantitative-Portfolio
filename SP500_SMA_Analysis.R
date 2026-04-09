
# 1. Load the quantitative finance library
library(quantmod)

# 2. Extract 5 years of historical S&P 500 data from Yahoo Finance
getSymbols("^GSPC", src = "yahoo", from = Sys.Date() - 365*5, to = Sys.Date())

# 3. Generate the chart with 50-day (blue) and 200-day (red) Simple Moving Averages (SMA)
chartSeries(GSPC, theme = chartTheme("white"), 
            name = "S&P 500 - 5 Year Historical with SMA", 
            TA = c(addSMA(n = 50, col = "blue"), addSMA(n = 200, col = "red")))
price_data <- data.frame(Date=index(GSPC), coredata(GSPC))