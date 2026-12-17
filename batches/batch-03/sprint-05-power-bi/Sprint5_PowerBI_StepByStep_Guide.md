# Sprint 5: Interactive E-Commerce Dashboard — solved Power BI walkthrough

**Mission:** produce an interactive sales report from a small star schema.

Start with the [ready-to-import CSV files](data/) in this folder. The optional [Python notebook](Sprint5_Solution_Simplified.ipynb) recreates them in the outputs folder from the original sales records. Use one set of files throughout.

**Check your work.** With all filters cleared, expect 50 orders, 100 units, revenue of 749,900 and an average order value of 14,998. Hiking leads with 199,975 in revenue. Running contributes 59,990. These figures describe the supplied sample.

## Q1: How do we load the four tables?

In Power BI Desktop, Home → Get data → Text/CSV. Import each of `FactSales.csv`, `DimProduct.csv`, `DimCustomer.csv`, and `DimDate.csv` from this sprint's `data/` folder. Choose Transform Data and name the queries exactly **FactSales**, **DimProduct**, **DimCustomer**, **DimDate**. Use the first row as headers.

Set FactSales.Date and DimDate.Date to Date. Set SaleID, Quantity, Year, and MonthNumber to Whole Number. Set TotalAmount and UnitPrice to Fixed Decimal Number. Keep ProductID and CustomerID as Text. Check for errors and empty keys, then Close & Apply.

## Q2: How do we create a star schema?

In Model view create these relationships with **single** filter direction from dimension to fact:

| One side | Many side |
| --- | --- |
| DimProduct[ProductID] | FactSales[ProductID] |
| DimCustomer[CustomerID] | FactSales[CustomerID] |
| DimDate[Date] | FactSales[Date] |

Make all three active. Remove any unintended auto-detected relationship that provides a second filter path. DimDate must contain one row per date; mark it as the date table using Date. In Data view, select DimDate.Month → Sort by column → MonthNumber. The customer dimension intentionally omits contact details.

The supplied FactSales has one row per unique SaleID. If adapting to order lines, retain DISTINCTCOUNT for orders and review fact-grain assumptions.

## Q3: Which DAX measures form the solution?

Modeling → New measure. Add each definition below separately (also supplied in [sprint5_measures.dax](sprint5_measures.dax)):

```dax
Revenue = SUM(FactSales[TotalAmount])
Orders = DISTINCTCOUNT(FactSales[SaleID])
Units = SUM(FactSales[Quantity])
Buying Customers = DISTINCTCOUNT(FactSales[CustomerID])
Average Order Value = DIVIDE([Revenue], [Orders], 0)
Revenue Share = DIVIDE([Revenue], CALCULATE([Revenue], REMOVEFILTERS(DimProduct[Category])), 0)
```

Format Revenue and Average Order Value as amounts with two decimals, counts as whole numbers, and Revenue Share as a percentage. Revenue Share removes only the category filter; date/store/customer filters remain active. Explain that denominator before using it in a visual.

## Q4: How do we assemble the report page?

Use a 16:9 page. Add a clear title and the source date range. Place four cards across the top: Revenue, Orders, Units, Average Order Value. Add:

1. A clustered bar chart: DimProduct.Category on the category axis, Revenue as value; sort descending.
2. A line chart: DimDate.Date on the date axis, Revenue as value. Use the actual Date field, not an unintended hierarchy.
3. A bar chart: FactSales.StoreLocation and Revenue.
4. A table: DimProduct.Category, Revenue, Units, and Revenue Share. If using Revenue Share at product level, note that its denominator still retains product filters; prefer the category chart/table for this category-share measure.
5. Slicers: DimDate.Date, DimProduct.Category, and FactSales.StoreLocation.

Use Format → Edit interactions to ensure the slicers filter all intended cards and visuals. Keep readable labels, a consistent palette, and units on amounts. Avoid a seasonality claim from the short sample.

## Q5: How do we validate filter behavior?

Clear slicers and compare cards with `data/expected_kpis.csv`. Compare category bars with `expected_category_revenue.csv` and store bars with `expected_store_revenue.csv`. Select one category and verify Revenue against its reference total. Clear it, select one store, and repeat. Select a date and compare with `expected_daily_revenue.csv`. A total that does not change under a relevant slicer usually indicates a relationship or interaction problem.

## Q6: How do we save the deliverable?

Save as `outputs/Sprint5_ECommerce_Dashboard.pbix`. Capture the finished page, record three findings from the displayed data, and note source coverage and the verified order grain. The supplied solution consists of the complete preparation notebook, DAX definitions, and these native construction steps; a prebuilt `.pbix` is not bundled.
