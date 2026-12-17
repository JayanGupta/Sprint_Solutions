[Batch 03](../../../README.md#batch-03) · Sprint 05

# Customer churn and annual revenue

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-03/sprint-05-supervised-ml/Sprint5_Solution_Simplified.ipynb)

A subscription team has two questions. Which customers may leave and how much annual revenue is associated with each profile?

[Open the worked solution](Sprint5_Solution_Simplified.ipynb) · [Explore the dataset](data/customer_churn_revenue.csv)

## Getting started

Open [the data folder](data/), select [customer_churn_revenue.csv](data/customer_churn_revenue.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Prepare numeric and categorical inputs
- Measure churn alerts
- Estimate a continuous amount

## Reading the data · Subscription profiles

- customer_id identifies an account. tenure_months and monthly_charges describe its history.
- contract_type and tech_support describe services. churn is a flag and annual_revenue is an amount.

## Worked example

![Two questions for one account 12 months · 0.70 · ₹6,000](images/worked-example.svg)

A churn score can trigger a call. A revenue estimate has currency units. Evaluate the two predictions separately.

## How it works

```mermaid
flowchart LR
    A["Account features"] --> B["Prepare inputs"] --> C["Logistic churn score"] --> D["Evaluate alerts"]
    B --> E[Linear revenue estimate] --> F[Measure errors]
```

### What does an unnecessary alert look like?

![What does an unnecessary alert look like?](images/example-1.png)

The upper-right cell counts calls to customers who stayed. The lower-left counts missed churners.

### Does the model miss a pattern?

![Does the model miss a pattern?](images/example-2.png)

Look for a curve or widening spread. Either pattern suggests the errors vary across spending levels.

## Takeaway

Choose a call cutoff based on the outreach budget. Report the revenue error alongside the estimate. These snapshots lack a dated future outcome window.

## Try it yourself

1. Compare two contract types.
2. Remove support status.
3. Inspect the largest revenue miss.
