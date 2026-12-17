[Batch 02](../../../README.md#batch-02) · Sprint 01

# Myntra fashion pricing

![Excel](https://img.shields.io/badge/Excel-16566B)

Which brands offer meaningful discounts and have enough reviews to support a comparison?

[Open the worked solution](Sprint1_Excel_StepByStep_Guide.md) · [Explore the dataset](data/myntra.xlsx)

## What you will learn

- Clean prices
- Calculate discounts
- Build PivotTables

## Reading the data · Myntra catalog

- product_name and brand_name identify a listing. marked_price is MRP and discounted_price is the offer.
- rating_count gives the number of ratings behind the rating value.

## Worked example

![Where did the discount come from? ₹2,000 · ₹1,500 · 25%](images/worked-example.svg)

Use the original price as the denominator. Would the percentage change if the offer dropped to ₹1,200?

## How it works

```mermaid
flowchart LR
    A["Listings"] --> B["Clean prices"] --> C["Discount formula"] --> D["Brand PivotTable"] --> E["Compare offers"]
```

[Download the Excel dataset](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/0888a7530c27332db86926f92b6192534f7c5b4d/batches/batch-02/sprint-01-excel/data/myntra.xlsx) and follow the illustrated guide above.

![From catalog prices to a brand comparison](images/pipeline_diagram.png)

## Takeaway

Treat unreviewed listings separately. A large advertised discount gives no direct evidence of units sold.

## Try it yourself

1. Compare two brands.
2. Count unrated listings.
3. Build a price histogram.
