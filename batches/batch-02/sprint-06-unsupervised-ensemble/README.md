[Batch 02](../../../README.md#batch-02) · Sprint 06

# Customer groups and review sentiment

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-02/sprint-06-unsupervised-ensemble/Sprint6_Solution_Simplified.ipynb)

A marketing team wants useful customer segments and a way to prioritize negative feedback.

[Open the worked solution](Sprint6_Solution_Simplified.ipynb) · [Explore the dataset](data/customer_reviews_segments.csv)

## What you will learn

- Scale RFM data
- Profile clusters
- Compare a tree with a forest on text

## Reading the data · RFM and reviews

- recency_days measures time since purchase. frequency_orders counts orders and monetary_spend totals spend.
- review_text is a customer message. sentiment is a binary label.

## How it works

```mermaid
flowchart LR
    A["RFM features"] --> B["Scale"] --> C["Cluster"] --> D["Profile shoppers"]
    E[Review text] --> F[TF-IDF] --> G[Compare tree and forest] --> H[Sentiment]
```

### Where do the gains slow down?

![Where do the gains slow down?](images/example-1.png)

We will use the strongest sampled silhouette score. This is a starting point for discussing whether the groups are useful.

### Where are the cluster centres?

![Where are the cluster centres?](images/example-2.png)

Overlap in this view is possible because the model also considers order frequency.

## Takeaway

Test an offer with each segment. The small number of unique review phrases limits conclusions about sentiment. Check inconsistent labels before further training.

## Try it yourself

1. Compare three and four clusters.
2. Find conflicting labels.
3. Change the held-out phrases.
