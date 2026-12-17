[Batch 04](../../../README.md#batch-04) · Sprint 03

# A Python sales processor

![Python](https://img.shields.io/badge/Python-16566B) ![Matplotlib](https://img.shields.io/badge/Matplotlib-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-03-python-fundamentals/Sprint3_Solution_Simplified.ipynb)

A store manager needs reliable sales totals even if one record contains an error.

[Open the worked solution](Sprint3_Solution_Simplified.ipynb) · [Explore the dataset](data/sales.csv)

## What you will learn

- Read a CSV with dictionaries
- Check incoming orders
- Build store and product summaries

## Reading the data · Sneaker Sales

- SaleID identifies an order. Date records the sale.
- ProductID and StoreLocation identify the item and shop. Quantity is units sold. TotalAmount covers the full sale.

## How it works

```mermaid
flowchart LR
    A["CSV orders"] --> B["Validate fields"] --> C["Separate rejected rows"] --> D["Group by store"] --> E["Check totals"]
```

### Which locations should we investigate?

![Which locations should we investigate?](images/example-1.png)

The two longest bars tie. A store manager would also need margins and a longer time period before changing stock levels.

## Takeaway

Both summaries agree on 749,900 in recorded sales. Review rejected rows before sharing a report. Store totals alone do not measure profit.

## Try it yourself

1. Reject a negative amount.
2. Test a repeated ID.
3. Find the product with the highest unit count.
