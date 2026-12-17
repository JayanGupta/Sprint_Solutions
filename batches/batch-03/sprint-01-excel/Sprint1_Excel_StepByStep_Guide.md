# Sprint 1: E-Commerce Sales in Excel — solved walkthrough

**Mission:** report sales, units, orders, and category/store performance from the existing Sneaker Sales data.

Start with the [ready-to-import CSV files](data/) in this folder. The optional [Python notebook](Sprint1_Solution_Simplified.ipynb) recreates them in the outputs folder from the original sales records. Use one set of files throughout.

**Check your work.** With all filters cleared, expect 50 orders, 100 units, revenue of 749,900 and an average order value of 14,998. Hiking leads with 199,975 in revenue. Running contributes 59,990. These figures describe the supplied sample.

## Q1: How do we import the data correctly?

1. Open Excel → Data → From Text/CSV → select `data/excel_sales.csv`.
2. Choose **Transform Data**. Set `Date` to Date, `SaleID` and `Quantity` to Whole Number, `TotalAmount` and `UnitPrice` to Decimal Number, and ID columns to Text.
3. Inspect missing values and errors. This source has one row per sale; confirm the SaleID column has no duplicates before treating its count as order count.
4. Close & Load to a worksheet. Select the loaded table and name it **Sales** under Table Design.
5. Save as `Sprint1_Excel_Solution.xlsx` in `outputs/`.

## Q2: How do formulas check the transactions?

Add the following calculated columns to the Sales table. Enter each formula in the first data cell; Excel fills the column.

| New column | Formula | Meaning |
| --- | --- | --- |
| CalculatedAmount | `=[@Quantity]*[@UnitPrice]` | Units × unit price |
| AmountDifference | `=[@TotalAmount]-[@CalculatedAmount]` | Reconciliation difference |
| AmountCheck | `=IF(ABS([@AmountDifference])<0.01,"OK","Review")` | Flag inconsistent totals |
| Month | `=TEXT([@Date],"yyyy-mm")` | Month label for grouping |
| OrderBand | `=IF([@TotalAmount]>=10000,"Large","Standard")` | Illustrative order band |

Filter AmountCheck to Review. The supplied transactions should reconcile. Investigate a mismatch instead of deleting it without explanation. Format amounts as `#,##0.00` and quantities as whole numbers; preserve IDs as text.

## Q3: How do we calculate headline KPIs?

Create a Summary sheet and enter these formulas next to their labels:

| KPI | Formula |
| --- | --- |
| Revenue | `=SUM(Sales[TotalAmount])` |
| Orders | `=COUNTA(Sales[SaleID])` |
| Units | `=SUM(Sales[Quantity])` |
| Average Order Value | `=IFERROR(SUM(Sales[TotalAmount])/COUNTA(Sales[SaleID]),0)` |
| Rows needing review | `=COUNTIF(Sales[AmountCheck],"Review")` |

COUNTA is an order count here because the source grain was verified as one row per unique SaleID. In order-line data, use a distinct order count instead. Compare with `data/expected_kpis.csv`.

## Q4: How do PivotTables answer category and store questions?

1. Select Sales → Insert → PivotTable → New Worksheet.
2. Put **Category** in Rows and **TotalAmount** in Values. Change Value Field Settings to **Sum**, format as an amount, and sort descending.
3. Add Quantity as Sum and SaleID as Count. These are units and orders at the verified grain.
4. Build a second PivotTable with StoreLocation in Rows and TotalAmount as Sum.
5. Build a date PivotTable with Date in Rows and TotalAmount as Sum. The dataset covers a short period; describe observed dates rather than claiming annual trends.
6. Check the category Grand Total against the Revenue KPI and `data/expected_category_revenue.csv`.

## Q5: How do SUMIFS and charts explain a result?

On Summary, put a category from the data in A10 and enter `=SUMIFS(Sales[TotalAmount],Sales[Category],A10)` in B10. It must match the same category in the PivotTable.

Insert a bar chart from the category PivotTable and a line chart from the date PivotTable. Use titles **Revenue by sneaker category** and **Daily revenue**, with a visible date range. Add a Category slicer to a PivotTable; use Report Connections to connect compatible PivotTables. Ordinary SUM formulas stay unfiltered by a PivotTable slicer—label them as overall totals rather than pretending they are filtered cards.

## Q6: How do we verify the finished workbook?

Compare all four headline KPIs with `expected_kpis.csv`. Reconcile category and store Grand Totals to overall revenue. Filter each category and compare its revenue with SUMIFS. Add three findings based on your actual results, plus the dataset date range and small sample size.

**Deliverable:** an Excel workbook containing the Sales table, calculated columns, Summary KPIs, PivotTables, and two labeled charts. This guide is the manual Excel solution; the companion notebook provides executable reference answers.
