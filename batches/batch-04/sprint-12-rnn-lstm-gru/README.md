[Batch 04](../../../README.md#batch-04) · Sprint 12

# Does word order help us read a film review?

![Python](https://img.shields.io/badge/Python-16566B) ![TensorFlow](https://img.shields.io/badge/TensorFlow-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-12-rnn-lstm-gru/Sprint12_Solution_Simplified.ipynb)

Choose a sentiment model for a movie review site by testing three ways to remember earlier words.

[Open the worked solution](Sprint12_Solution_Simplified.ipynb) · [Explore the dataset](data/reviews.json)

## Getting started

Open [the data folder](data/), select [reviews.json](data/reviews.json) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Pad token sequences
- Compare RNN, LSTM and GRU
- Check a word-count baseline

## Reading the data · Keras IMDb reviews

- Each review is a sequence of integer word IDs.
- Zero marks padding. The label is 1 for positive and 0 for negative.

[Keras IMDb](https://keras.io/api/datasets/imdb/) provides movie reviews collected by Maas et al. (2011), [Learning Word Vectors for Sentiment Analysis](https://ai.stanford.edu/~amaas/data/sentiment/). This exercise uses 3,200 training and 800 validation reviews from the training side, plus 1,000 separate test reviews. The uploaded JSON contains up to 120 tokens per review, labels and the vocabulary for a 5,000-ID model.

## Worked example

![How is a short review represented? 1 · 14 · 82 · 0 · 0 · …](images/worked-example.svg)

The embedding layer masks zeros. The recurrent layer can focus on the review instead of treating empty positions as extra words.

## How it works

```mermaid
flowchart LR
    A[Word IDs] --> B[Embedding] --> C[Simple RNN] & D[LSTM] & E[GRU]
    C & D & E --> F[Compare validation accuracy] --> G[Test selected model]
```

### Which model finishes strongest?

![Which model finishes strongest?](images/example-1.png)

We select the final epoch of the strongest validation model. The test score is our independent check.

## Takeaway

Use the test comparison to weigh accuracy against training time. Shortening reviews saves compute but may remove the final verdict. A review classifier needs additional testing before use on products.

## Try it yourself

1. Change the length limit to 80.
2. Compare validation curves for two epochs.
3. Test a review with a late change of opinion.
