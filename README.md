# Excel Business Performance Dashboard

**[Download the full working Excel dashboard](https://github.com/wwxln-1/business-performance/raw/refs/heads/main/download/Business-Performance.xlsx)**

Open the downloaded workbook in Microsoft Excel for Windows. GitHub's file viewer cannot run Excel slicers. Select a year, country or product to update both charts. With all filters cleared, sales are $118,726,350.26 and plan achievement is 125.30%.

The [standalone workbook](download/Business-Performance.xlsx) includes all 469 monthly records. No separate data file is needed. To update it, edit the table on **Inputs**, then select **Data > Refresh All**. The [embedded query](queries/Embedded.pq) reads that table. Source and Checks validate monthly totals in this edition.

Gulnoza's portfolio project 04 explores monthly sales, gross profit and performance against a training plan. A manager can filter by year, country or product and see the same selection across four PivotTables and two PivotCharts.

![Sales performance, cost share and product variance](screenshots/dashboard.png)

Which month missed the target? Compare the November points with the matched amounts on the Pivot sheet.

**November 2014 fell $2.29 million short.** Velo had the largest gap that month. Across all four comparable months, Montana had the largest shortfall. [Read the management review](reports/summary.md) or [open the A4 dashboard](reports/dashboard.pdf).

## Optional two-product test

1. Download or clone the whole project. Keep the excel and data folders together.
2. Open [the demo](excel/demo.xlsx) in desktop Excel for Windows. Allow the local Power Query connections if prompted and trusted. Select **Data > Refresh All** and wait for completion.
3. Select 2024 and clear the product filter. Sales should equal $300 and achievement 95.24%. Choose A to see 114.29%. Use the slicer clear buttons to reset.
4. To test an update, work on a copy. Close the dashboard and append a row to the financials table in data/sample/demo.xlsx for 1 February 2024, Demo, A, sales 50, COGS 30, profit 20, gross sales 50 and discounts 0. Save and close the source. Reopen the dashboard, clear all filters and refresh twice. Sales should stay at $650 and profit at $130. The added month has no matching plan.

## Optional rebuild from the original 700 transactions

The download above already contains the complete monthly results. To audit individual transactions with the original Microsoft file, use the external-source version:

1. Follow the [source notes](data/source.md). Save the download as data/raw/FinancialSample.xlsx.
2. Save a copy of excel/demo.xlsx as excel/business.xlsx. Clear all slicers. In Source cell C5 enter `data\raw\FinancialSample.xlsx`. Check the path in C6. Keep the workbook in the excel folder.
3. Select **Data > Refresh All**. Check for 469 monthly keys and 115 matches. Clear any retained year selection. Compare totals with [the checks](reports/checks.csv).
4. For print, select Dashboard and print the active sheet on A4 landscape.

## Method and validation

Power Query groups 700 transactions before joining each product and country to its prior-year month. The training plan assumes 5% growth. Total sales and gross profit cover all observed records. Plan variance and achievement use comparable records only. Coverage spans September through December 2014 for the plan comparison. Future plans beyond the final observed month are excluded.

![Monthly comparison](screenshots/monthly.png)

Which records have a baseline? Filter Coverage to Matched and compare PlanSales to prior sales times 1.05 on Plan.

![Reconciliation checks](screenshots/checks.png)

Did refresh duplicate records or change totals? Check the duplicate count and both reconciliation differences against zero.

- [Calculation notes](docs/formulas.md) and [Power Query scripts](queries/)
- [Demo expectations](data/sample/expected.csv) and [Excel refresh results](tests/refresh.csv)
- [Reconciliation](reports/checks.csv) and [slicer tests](tests/filters.csv)

Tested in Excel for Windows 16.0 build 20326 with built-in Power Query, Git 2.54.0 and Python 3.12 for independent validation. Running the workbook requires only Excel. No macros are used. The country section displays up to five markets. Additional markets require extending the display. The sample has no plan-only keys. Excel for Mac and browser refresh were not tested.
