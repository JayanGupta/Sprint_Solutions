[Batch 04](../../../README.md#batch-04) · Sprint 03

# Python fundamentals in seven questions

![Python](https://img.shields.io/badge/Python-16566B) ![Matplotlib](https://img.shields.io/badge/Matplotlib-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-03-python-fundamentals/Sprint3_Solution_Simplified.ipynb)

Start with small programming puzzles and finish by checking a sneaker store’s sales report. Questions 1–5 work without any data file.

[Open the worked solution](Sprint3_Solution_Simplified.ipynb) · [Explore the dataset](data/sales.csv)

## Getting started

Open [the data folder](data/), select [sales.csv](data/sales.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

1. Classify a number with if, elif and else.
2. Separate even and odd quantities with loops and comprehensions.
3. Clean city names and count them with a dictionary and a set.
4. Validate quantities with a function and handle exceptions.
5. Build an Order class with `__init__` and `__str__` methods.
6. Locate a CSV with os, read orders and chart sales.
7. Compare a SQLite query with a Python dictionary.

## Reading the data · Sneaker Sales

- SaleID identifies an order. Date records the sale.
- ProductID and StoreLocation identify the item and shop. Quantity is units sold. TotalAmount covers the full sale.

## Worked example

![Trace the first sale through Python “2” and “5999” · 2 × ₹5,999 · ₹11,998](images/worked-example.svg)

¹ The example derives a unit price from the first order. The file already stores TotalAmount, so sum that column directly.

## How it works

```mermaid
flowchart LR
    A[CSV orders] --> B[Clean city names] --> C[Python totals] & D[SQLite totals]
    C & D --> E[Compare every city]
```

### Which locations should we investigate?

![Which locations should we investigate?](images/example-1.png)

Bangalore and Lucknow tie at ₹119,985 each. Hyderabad trails by just ₹5. A store manager would also need margins and a longer time period before changing stock levels.

## Takeaway

Both summaries agree on 749,900 in recorded sales. Check for duplicate orders before sharing a report. Store totals alone do not measure profit.

## Try it yourself

1. Reject a negative amount.
2. Test a repeated ID.
3. Find the product with the highest unit count.
