# Prime Solutions – DAX Measures

## Date Table and Columns

```dax
Date = CALENDAR(DATE(YEAR(MIN(Orders[Order Date])),1,1), DATE(YEAR(MAX(Orders[Order Date])),12,31))

Year = YEAR('Date'[Date])

Month Number = MONTH('Date'[Date])

Month Name = FORMAT('Date'[Date], "mmm")
```

*Sort Month Name by Month Number. Mark Date as the date table and relate Date[Date] to Orders[Order Date].*

## Sales

```dax
Total Sales = SUM(Orders[Sales])

Sales PY = CALCULATE([Total Sales], SAMEPERIODLASTYEAR('Date'[Date]))

Sales YoY = DIVIDE([Total Sales] - [Sales PY], [Sales PY])

Sales Delta Text = IF(ISBLANK([Sales PY]), "", IF([Sales YoY] >= 0, "▲ ", "▼ ") & FORMAT(ABS([Sales YoY]), "0.0%") & " vs prior year")

Sales Delta Colour = IF([Sales YoY] >= 0, "#278F83", "#D66C58")
```

## Profit

```dax
Total Profit = SUM(Orders[Profit])

Profit PY = CALCULATE([Total Profit], SAMEPERIODLASTYEAR('Date'[Date]))

Profit YoY = DIVIDE([Total Profit] - [Profit PY], ABS([Profit PY]))

Profit Delta Text = IF(ISBLANK([Profit PY]), "", IF([Profit YoY] >= 0, "▲ ", "▼ ") & FORMAT(ABS([Profit YoY]), "0.0%") & " vs prior year")

Profit Delta Colour = IF([Profit YoY] >= 0, "#278F83", "#D66C58")
```

## Orders

```dax
Total Orders = DISTINCTCOUNT(Orders[Order ID])

Orders PY = CALCULATE([Total Orders], SAMEPERIODLASTYEAR('Date'[Date]))

Orders YoY = DIVIDE([Total Orders] - [Orders PY], [Orders PY])

Orders Delta Text = IF(ISBLANK([Orders PY]), "", IF([Orders YoY] >= 0, "▲ ", "▼ ") & FORMAT(ABS([Orders YoY]), "0.0%") & " vs prior year")

Orders Delta Colour = IF([Orders YoY] >= 0, "#278F83", "#D66C58")
```

## Average Discount

```dax
Avg Discount = AVERAGE(Orders[Discount])

Discount PY = CALCULATE([Avg Discount], SAMEPERIODLASTYEAR('Date'[Date]))

Discount Delta Text = IF(ISBLANK([Discount PY]), "", IF([Avg Discount] - [Discount PY] >= 0, "▲ ", "▼ ") & FORMAT(ABS([Avg Discount] - [Discount PY]) * 100, "0.0") & " pts vs prior year")

Discount Delta Colour = VAR d = [Avg Discount] - [Discount PY] RETURN IF(ISBLANK([Discount PY]), "#A5B5A5", IF(ABS(d) <= 0.002, "#A5B5A5", IF(d > 0, "#D66C58", "#278F83")))
```