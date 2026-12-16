# Calculation rules

## Inputs

Source!C5 holds a path relative to the project root. Source!C6 uses the workbook location and removes the final excel folder. Keep the folder name and save the workbook before refreshing. InputPath feeds [SourceData](../queries/SourceData.pq), which reads the financials table, trims labels and checks numeric fields. Dates, country, product, sales, COGS, profit, gross sales and discounts are required.

## From transactions to matched amounts

1. [Fact](../queries/Fact.pq) sums sales and COGS by month start, country and product. Gross profit equals sales less COGS. Discounts are already reflected in sales.
2. [Targets](../queries/Targets.pq) moves each key forward a year and multiplies sales by 1.05. Only dates through the latest observed month are included. This is a training assumption.
3. [monthly](../queries/monthly.pq) joins the two aggregates with a full outer join. A missing side remains blank. Coverage identifies actual only, plan only and matched keys.
4. The Summary pivot supplies sales, COGS and profit for all filtered transactions. Only matched keys contribute to variance and achievement. Zero or missing plan makes achievement undefined (Hisoblanmadi). The sales trend is limited to matched records.
5. Gross margin divides total gross profit by total sales. Country cost share divides country COGS by country sales. Dollar values are rounded only for display.

## Why the weighting matters

A sold 120 against 105 and B sold 180 against 210. The simple mean of 114.29% and 85.71% gives 100%. B has twice the target weight, so the combined rate is 300 / 315 = 95.24%.

## Controls

Checks covers the full source, independent of slicers. Inspect Monthly by Coverage and Key for unmatched rows. RawData shows absolute sales and profit mismatches. A difference above USD 0.005 counts as an exception. To inspect an individual month, filter Monthly by Period and Coverage, then sort Variance ascending.
