[Batch 04](../../../README.md#batch-04) · Sprint 07

# Who might leave a telecom service?

![Python](https://img.shields.io/badge/Python-16566B) ![scikit-learn](https://img.shields.io/badge/scikit--learn-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-07-classification/Sprint7_Solution_Simplified.ipynb)

A retention team can make only a limited number of calls. Find subscribers who may need attention.

[Open the worked solution](Sprint7_Solution_Simplified.ipynb) · [Explore the dataset](data/Telco-Customer-Churn.csv)

## Getting started

Open [the data folder](data/), select [Telco-Customer-Churn.csv](data/Telco-Customer-Churn.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Prepare service details
- Fit logistic regression
- Balance precision and recall

## Reading the data · Telco customer accounts

- tenure and MonthlyCharges describe the subscription. Contract and InternetService describe the offer.
- TechSupport and OnlineSecurity describe extras. Churn records whether a customer left.

## Worked example

![What does a churn alert cost? 10 alerts · 6 left · 60%](images/worked-example.svg)

Precision describes the call list. To calculate recall we also need the number of people who left without an alert.

## How it works

```mermaid
flowchart LR
    A["Account details"] --> B["Weighted sum"] --> C["Sigmoid score"] --> D["Call cutoff"] --> E["Confusion matrix"]
```

### What does an unnecessary alert look like?

![What does an unnecessary alert look like?](images/example-1.png)

The upper-right cell counts calls to customers who stayed. The lower-left counts missed churners.

## Takeaway

Match the cutoff to the number of available calls. The churn label identifies a risk group but does not establish whether a phone call prevents churn.

## Try it yourself

1. Compare monthly and annual contracts.
2. Try a 0.4 training cutoff.
3. Count false alerts per 100 calls.
