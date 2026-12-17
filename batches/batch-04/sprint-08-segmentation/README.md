[Batch 04](../../../README.md#batch-04) · Sprint 08

# Customer segmentation from invoices

![Python](https://img.shields.io/badge/Python-16566B) ![K-means](https://img.shields.io/badge/K--means-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-08-segmentation/Sprint_8_Solution.ipynb)

Which customers might respond to a reminder? Build recency, frequency and monetary value (RFM) from the retailer’s invoices before trying four groups.

[Open the solution](Sprint_8_Solution.ipynb) · [Data folder](data/)

### Before you start

[Download **retail.zip**](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/main/batches/batch-04/sprint-08-segmentation/data/retail.zip) from this sprint’s data folder. Keep the exact name. Leave the ZIP compressed.

In Colab, open **Files → Upload**, choose **retail.zip**, then **Runtime → Run all**. Upload again after resetting the runtime. In VS Code or Jupyter, place the file beside this notebook.

## Reading the data · 1,067,371 retail lines

- invoice identifies an order. item and description identify a product. An invoice can span many rows.
- date gives the transaction time. quantity times price gives the line value in pounds.
- customer links repeat orders. country describes the customer market. Missing IDs cannot be assigned to a buyer.

Chen, D. (2012), [Online Retail II](https://doi.org/10.24432/C5CG6D), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Both workbook sheets were stacked with shorter headers in one zipped CSV. They overlap in December 2010. Removing identical rows may also remove genuine repeats.

## Worked example

![4 days ago · A, A, B · £8 + £7 + £5](images/worked-example.svg)

## How it works

```mermaid
flowchart LR
    A["Invoice lines"] --> B["Remove cancellations and repeated rows"] --> C["Group by customer"] --> D["Log and scale"] --> E["Fit K-means"] --> F["Compare medians"]
```

### Where does the curve bend?

![Where does the curve bend?](images/example-1.png)

We will try four groups because the team can run four offers. The bend is a guide, not proof of a unique answer.

### Can we see the groups?

![Can we see the groups?](images/example-2.png)

Overlapping points can belong to different groups because the model also considers order frequency.

## Takeaway

The 5,878 identified buyers include a segment with a median of 13 orders and another with just one. Removing cancellations and returns measures gross purchasing activity. Check net sales separately before offering discounts.

## Try it yourself

1. Recalculate spending with refunds included.
2. Compare three and five clusters.
3. How do the profiles change with only the latest year?
