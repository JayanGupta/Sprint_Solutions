# Batch 3 · Sprint 11 · Session 11

**Self-paced content:** Deep Learning – Convolutional Neural Networks (CNN)  
**Live project class:** Apple Grade Classifier  
**Release date / session date:** TBD / TBD  
**Material status:** Image dataset and CNN required

## Prepare before the session

Image tensors, convolutions, pooling, augmentation, CNN training, regularization, and image-classification evaluation.

The current apple classifier is an MLP on tabular data. A labeled image dataset and CNN solution must be added; reshaping the seven measurements into an image is not a replacement.

## Existing material to reuse

Reuse the original apple project for the grading problem and training-loop concepts only. apple_quality.csv contains seven physical measurements, not images.

- [Original source guide / notebook](../../../Sprint%207%20-%20Neural%20Network%20Fundamentals/Sprint7_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%207%20-%20Neural%20Network%20Fundamentals/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Obtain a permitted labeled apple-image dataset with documented grade definitions and provenance.
2. Split by physical apple or capture group before augmentation; build image transforms and train/validation/test loaders.
3. Train a compact CNN, evaluate macro-F1 and a confusion matrix, inspect errors, and demonstrate image inference.

## Expected deliverable

An image dataset manifest, CNN notebook, evaluation report, and sample image predictions.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-10-ann/README.md) · [Next sprint](../sprint-12-rnn-lstm-gru/README.md)
