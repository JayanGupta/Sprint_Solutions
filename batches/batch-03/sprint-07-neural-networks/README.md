[Batch 03](../../../README.md#batch-03) · Sprint 07

# Grading apples with sensor readings

![Python](https://img.shields.io/badge/Python-16566B) ![TensorFlow](https://img.shields.io/badge/TensorFlow-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-03/sprint-07-neural-networks/Sprint7_Solution_Simplified.ipynb)

Which apples should a packing line send to inspection? Predict a grade from seven physical measurements.

[Open the worked solution](Sprint7_Solution_Simplified.ipynb) · [Explore the dataset](data/apple_quality.csv)

## What you will learn

- Scale measurements
- Build a dense network
- Compare grading errors

## Reading the data · Apple Quality

- Size and Weight describe the fruit.
- Sweetness, Crunchiness and Juiciness measure texture and taste.
- Ripeness and Acidity add maturity signals. Quality is the grade.

## How it works

```mermaid
flowchart LR
    A["Seven measurements"] --> B["Standardize"] --> C["32 ReLU units"] --> D["16 ReLU units"] --> E["Good score"]
```

### When does learning stop helping?

![When does learning stop helping?](images/example-1.png)

A falling training curve alongside a rising validation curve is a warning sign for overfitting. Locate the lowest point of the validation curve.

## Takeaway

Send uncertain scores to inspection. A false acceptance and a false rejection have different costs. Test on another harvest before automating the line.

## Try it yourself

1. Remove Weight and compare validation loss.
2. Try eight hidden units.
3. Which mistake wastes more good fruit?
