[Batch 03](../../../README.md#batch-03) · Sprint 08

# Reading customer feedback with embeddings

![Python](https://img.shields.io/badge/Python-16566B) ![TensorFlow](https://img.shields.io/badge/TensorFlow-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-03/sprint-08-deep-learning/Sprint8_Solution_Simplified.ipynb)

Can a support team use a short product review to identify an unhappy buyer?

[Open the worked solution](Sprint8_Solution_Simplified.ipynb) · [Explore the dataset](data/product_reviews.csv)

## Getting started

Open [the data folder](data/), select [product_reviews.csv](data/product_reviews.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Check repeated reviews
- Learn word vectors
- Score new feedback

## Reading the data · Product reviews

- review_id identifies a record.
- review_text contains the message. sentiment equals 1 for positive and 0 for negative.

## Worked example

![What does averaging lose? “good then bad” · “bad then good” · Same result](images/worked-example.svg)

Averaging the same three vectors gives the same answer in either order. What signal would a sequence model retain?

## How it works

```mermaid
flowchart LR
    A["Review"] --> B["Word IDs"] --> C["Embedding"] --> D["Average over words"] --> E["Positive score"]
```

### When does learning stop helping?

![When does learning stop helping?](images/example-1.png)

A falling training curve alongside a rising validation curve is a warning sign for overfitting. Locate the lowest point of the validation curve.

## Takeaway

Use the score to prioritize a review queue. The small number of distinct sentences limits what the test can tell us about new writing styles.

## Try it yourself

1. Count repeated phrases.
2. Compare 8 and 16 embedding dimensions.
3. Test a sentence containing a negation.
