[Batch 04](../../../README.md#batch-04) · Sprint 10

# Will a shopper place an order?

![Python](https://img.shields.io/badge/Python-16566B) ![TensorFlow](https://img.shields.io/badge/TensorFlow-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-10-ann/Sprint10_Solution_Simplified.ipynb)

Identify visits that end in a purchase and assess whether a neural network beats a simpler model.

[Open the worked solution](Sprint10_Solution_Simplified.ipynb) · [Explore the dataset](data/online_shoppers_intention.csv)

## Getting started

Open [the data folder](data/), select [online_shoppers_intention.csv](data/online_shoppers_intention.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Measure imbalance
- Scale browsing signals
- Compare average precision

## Reading the data · UCI Online Shoppers

- ProductRelated counts product pages and ProductRelated_Duration measures time spent.
- BounceRates and ExitRates summarize visits. Revenue tells us whether an order occurred.

Sakar, C. & Kastro, Y. (2018), **Online Shoppers Purchasing Intention Dataset**, UCI Machine Learning Repository. [Dataset page](https://archive.ics.uci.edu/dataset/468/online+shoppers+purchasing+intention+dataset), [DOI](https://doi.org/10.24432/C5F88Q), [CC BY 4.0 license](https://creativecommons.org/licenses/by/4.0/).

The CSV is bundled unmodified from the [UCI ZIP download](https://archive.ics.uci.edu/static/public/468/online+shoppers+purchasing+intention+dataset.zip). SHA-256: `b3055ee355f59134d851d32641183cb4a8b45def7124d2f50442a042f358e0d9`.

## Worked example

![When does a purchase score become an alert? 0.32 · Skip · Flag](images/worked-example.svg)

Lowering the cutoff catches more potential buyers but can increase false alarms. Choose a cutoff on validation data.

## How it works

```mermaid
flowchart LR
    A["Browsing signals"] --> B["Training scaler"] --> C["32 ReLU units"] --> D["16 ReLU units"] --> E["Purchase score"]
    E -->|Above cutoff| F[Flag likely buyer]
    E -->|Below cutoff| G[No flag]
```

### How uneven is the target?

![How uneven is the target?](images/example-1.png)

The shorter orange bar is the group the shop most wants to find. Track its recall alongside accuracy.

## Takeaway

Compare buyer recall with outreach capacity. Whole-session activity can identify patterns in completed visits. Testing an intervention requires features observed before checkout.

## Try it yourself

1. Drop the two rate columns.
2. Try a smaller network.
3. Compare recall at two validation thresholds.
