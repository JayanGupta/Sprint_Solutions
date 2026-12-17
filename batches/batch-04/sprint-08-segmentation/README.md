[Batch 04](../../../README.md#batch-04) · Sprint 08

# Customer segmentation for a store

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-08-segmentation/Sprint8_Solution_Simplified.ipynb)

Which groups of shoppers need different marketing offers? Use behaviour to find groups without a target label.

[Open the worked solution](Sprint8_Solution_Simplified.ipynb) · [Explore the dataset](data/customer_reviews_segments.csv)

## Getting started

Open [the data folder](data/), select [customer_reviews_segments.csv](data/customer_reviews_segments.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Scale three behaviours
- Compare cluster counts
- Explain customer groups

## Reading the data · Customer RFM profiles

- customer_id identifies a shopper. recency_days counts days since purchase.
- frequency_orders measures repeat purchases and monetary_spend totals spend. Review text stays out of clustering.

## Worked example

![Read one shopper’s RFM profile 4 days · 6 orders · ₹9,000](images/worked-example.svg)

Recent buyers have small recency values. Compare each measure with the rest of the store before assigning a label.

## How it works

```mermaid
flowchart LR
    A["RFM features"] --> B["Standardize"] --> C["Elbow and silhouette"] --> D["Centroids"] --> E["Offers"]
```

### Where do the gains slow down?

![Where do the gains slow down?](images/example-1.png)

We will use the strongest sampled silhouette score. This is a starting point for discussing whether the groups are useful.

### Where are the cluster centres?

![Where are the cluster centres?](images/example-2.png)

Overlap in this view is possible because the model also considers order frequency.

## Takeaway

Consider a reminder for shoppers absent the longest and early access for frequent shoppers. Compare each idea with a control group before rolling it out.

## Try it yourself

1. Plot frequency against spend.
2. Compare four clusters.
3. Write a short offer for the most recent group.
