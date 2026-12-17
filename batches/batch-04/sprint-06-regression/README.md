[Batch 04](../../../README.md#batch-04) · Sprint 06

# Estimating annual revenue

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-06-regression/Sprint6_Solution_Simplified.ipynb)

How closely can we estimate annual customer revenue from a subscription profile?

[Open the worked solution](Sprint6_Solution_Simplified.ipynb) · [Explore the dataset](data/customer_churn_revenue.csv)

## Getting started

Open [the data folder](data/), select [customer_churn_revenue.csv](data/customer_churn_revenue.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Encode contract types
- Fit a linear model
- Read residuals

## Reading the data · Subscription profiles

- tenure_months and monthly_charges describe the account. contract_type and tech_support describe service choices.
- annual_revenue is the target. Neither churn nor total_charges enters the model.

## Worked example

![Which way did the estimate miss? ₹8,000 · ₹7,500 · +₹500](images/worked-example.svg)

A positive residual means the model estimated too little. Find a point above the diagonal in the plot below.

## How it works

```mermaid
flowchart LR
    A["Account profile"] --> B["Linear fit"] --> C["Estimated revenue"] --> D["Residuals"]
```

### Does the model miss a pattern?

![Does the model miss a pattern?](images/example-1.png)

Look for a curve or widening spread. Either pattern suggests the errors vary across spending levels.

## Takeaway

Report error in the same units as revenue. Inspect the largest underestimates before setting budgets. A dated follow-up sample is needed to test future forecasts.

## Try it yourself

1. Compare median and mean baselines.
2. Omit monthly charges.
3. Check errors by contract type.
