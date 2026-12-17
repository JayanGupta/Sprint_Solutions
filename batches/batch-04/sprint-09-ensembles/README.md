[Batch 04](../../../README.md#batch-04) · Sprint 09

# Mobile churn with tree ensembles

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-09-ensembles/Sprint9_Solution_Simplified.ipynb)

Can call failures, complaints and usage reveal churn more accurately than a single decision tree?

[Open the worked solution](Sprint9_Solution_Simplified.ipynb) · [Explore the dataset](data/iranian_churn.csv)

## Getting started

Open [the data folder](data/), select [iranian_churn.csv](data/iranian_churn.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Compare tree methods
- Tune on validation folds
- Measure held-out ranking

## Reading the data · UCI Iranian Churn

- Call Failure and Complains describe service issues. Subscription Length and Charge Amount describe the plan.
- Seconds of Use and Frequency of SMS measure usage. Churn is the target.

[Iranian Churn (2020), UCI Machine Learning Repository](https://doi.org/10.24432/C5JW3Z), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The bundled CSV preserves the original fields and records with normalized line endings.

## Worked example

![How does a forest combine predictions? 0.2 · 0.6 · 0.7 · 1.5 ÷ 3 · 0.50](images/worked-example.svg)

A random forest averages class probabilities. Boosting builds trees in sequence to correct earlier errors.

## How it works

```mermaid
flowchart LR
    A[Mobile usage] --> B[Decision tree] & C[Random forest] & D[Boosting]
    B & C & D --> E[Validation scores] --> F[Final test]
```

### Does tuning change the decision?

![Does tuning change the decision?](images/example-1.png)

The winning bar reflects training folds. The holdout is needed because we used those folds to choose the winner.

## Takeaway

Use the baseline from these same profiles to judge the gain. Confirm performance on a fresh sample including ambiguous accounts before allocating outreach resources.

## Try it yourself

1. Remove complaints.
2. Add a depth of six.
3. Compare fold variability.
