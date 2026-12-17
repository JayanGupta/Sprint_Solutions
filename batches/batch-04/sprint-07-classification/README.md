[Batch 04](../../../README.md#batch-04) · Sprint 07

# Bank marketing and term deposits

![Python](https://img.shields.io/badge/Python-16566B) ![Logistic regression](https://img.shields.io/badge/Logistic%20regression-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-07-classification/Sprint_7_Solution.ipynb)

Who is likely to subscribe to a term deposit? Select a cutoff using a 20% call budget and check whether that budget holds later.

[Open the solution](Sprint_7_Solution.ipynb) · [Data folder](data/)

### Before you start

[Download **bank_marketing.csv**](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/main/batches/batch-04/sprint-07-classification/data/bank_marketing.csv) from this sprint’s data folder. Keep the exact name.

In Colab, open **Files → Upload**, choose **bank_marketing.csv**, then **Runtime → Run all**. Upload again after resetting the runtime. In VS Code or Jupyter, place the file beside this notebook.

## Reading the data · 41,188 campaign records

- previous counts prior contacts and poutcome describes their outcome.
- contact is the planned channel. housing and loan describe existing borrowing.
- y indicates subscription. Leave out duration because it is only known once the call ends.

Moro, Cortez and Rita, [Bank Marketing](https://archive.ics.uci.edu/dataset/222/bank+marketing), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). All records from bank-additional-full.csv stay in source order, May 2008 through November 2010. We converted the separator to a comma.

## Worked example

![4.0% · 20% · 25.2%](images/worked-example.svg)

## How it works

```mermaid
flowchart LR
    A["Campaign history"] --> B["Earlier 80 percent for training"] --> C["Next 10 percent for cutoff"] --> D["Last 10 percent for testing"] --> E["Review call volume"]
```

### Would accuracy alone help?

![Would accuracy alone help?](images/example-1.png)

About 89% are no. Always guessing no would look accurate while missing every subscriber.

### How many opportunities did we miss?

![How many opportunities did we miss?](images/example-2.png)

The lower left counts subscribers the model missed. The upper right counts calls to people who did not subscribe.

## Takeaway

The 0.10 cutoff went over budget on later records. A team with fixed capacity could rank scores and cap calls, with a rule for tied scores. Test that policy on fresh records. Historical subscriptions cannot show whether outreach caused the sale.

## Try it yourself

1. Try a 10% budget on validation data.
2. Compare the historical success rate across past outcomes.
3. Why would using duration exaggerate performance?
