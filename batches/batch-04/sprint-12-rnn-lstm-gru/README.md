[Batch 04](../../../README.md#batch-04) · Sprint 12

# Movie sentiment with RNN, LSTM and GRU

![Python](https://img.shields.io/badge/Python-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-12-rnn-lstm-gru/Sprint_12_Solution.ipynb)

Does a recurrent network beat a simpler word-count model? Compare three types of memory on the same validation records and test the selected network once.

[Open the solution](Sprint_12_Solution.ipynb) · [Data folder](data/)

### Before you start

[Download **reviews.zip**](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/main/batches/batch-04/sprint-12-rnn-lstm-gru/data/reviews.zip) from this sprint’s data folder. Keep the exact name. Leave the ZIP compressed.

In Colab, open **Files → Upload**, choose **reviews.zip**, then **Runtime → Run all**. Upload again after resetting the runtime. In VS Code or Jupyter, place the file beside this notebook.

## Reading the data · 50,000 IMDb reviews

- The ZIP holds reviews.json with training and test token lists, labels and a word index. Positive reviews have label 1.
- Each review keeps its first 120 tokens at most with a vocabulary of 5,000 IDs. Zero pads shorter sequences. The network masks it.
- Keras provides 25,000 training and 25,000 test examples. Reserve 5,000 of the training reviews for validation.

Maas et al. (2011), [Large Movie Review Dataset](https://ai.stanford.edu/~amaas/data/sentiment/) via [Keras IMDb](https://keras.io/api/datasets/imdb/). All 50,000 labeled examples are included as shortened integer sequences. The original text and the unlabeled corpus are excluded.

### Optional Keras download

To explore sequences before the classroom length limit, run these lines in a separate cell with internet access. The worked notebook uses the ZIP above, which also includes the word index.

```python
from tensorflow.keras.datasets import imdb
(train, labels), (test, answers) = imdb.load_data(num_words=5000)
```

## Worked example

![79.86% · 80.00% · 0.15 points](images/worked-example.svg)

## How it works

```mermaid
flowchart LR
    A["Word IDs"] --> B["Embedding"] --> C["Compare RNN LSTM and GRU"] --> D["Choose by validation"] --> E["Test against word counts"]
```

### Which model finishes strongest?

![Which model finishes strongest?](images/example-1.png)

We select the final epoch of the strongest validation model. The test score is our independent check.

### Where do the predictions go wrong?

![Where do the predictions go wrong?](images/example-2.png)

The diagonal counts correct decisions. Look at both off-diagonal cells before deciding which kind of mistake is more costly.

## Takeaway

The two methods finished within 0.15 percentage points in this run. That small gap may change across runs. Consider training time, errors on negative reviews and the effect of truncating long reviews.

## Try it yourself

1. Change the length limit to 80.
2. Compare validation curves for two epochs.
3. Test a review with a late change of opinion.
