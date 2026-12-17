[Batch 04](../../../README.md#batch-04) · Sprint 06

# Estimating annual revenue

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-06-regression/Sprint6_Solution_Simplified.ipynb)

How closely can we estimate annual customer revenue from a subscription profile?

[Open the worked solution](Sprint6_Solution_Simplified.ipynb) · [Explore the dataset](data/customer_churn_revenue.csv)

## What you will learn

- Encode contract types
- Fit a linear model
- Read residuals

## Reading the data · Subscription profiles

- tenure_months and monthly_charges describe the account. contract_type and tech_support describe service choices.
- annual_revenue is the target. Neither churn nor total_charges enters the model.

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
