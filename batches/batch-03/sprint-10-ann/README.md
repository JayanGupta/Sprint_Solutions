# Batch 3 · Sprint 10 · Session 10

**Self-paced content:** Neural Network Fundamentals and Artificial Neural Networks (ANN)  
**Live project class:** Customer Purchase Prediction Using Neural Networks  
**Release date / session date:** TBD / TBD  
**Material status:** New target and adaptation required

## Prepare before the session

Tensors, dense layers, activations, backpropagation, loss functions, optimizers, mini-batches, and regularization.

No ready-to-use purchase/non-purchase dataset is identified in the existing solutions. Sneaker Sales records observed purchases and cannot supply valid non-purchaser labels by itself. Prepare a suitable labeled dataset before this session; do not rename churn as purchase.

## Existing material to reuse

Reuse the apple MLP notebook Q2–Q7 for tensor preparation, architecture, and the training loop. The source target is apple Quality, not a customer purchase label.

- [Original source guide / notebook](../../../Sprint%207%20-%20Neural%20Network%20Fundamentals/Sprint7_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%207%20-%20Neural%20Network%20Fundamentals/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Specify a purchase label, prediction time, and future outcome window using eligible customer snapshots.
2. Split before encoding/scaling, exclude future information, and build a small MLP for the tabular inputs.
3. Compare with a simple classification baseline and show training/validation loss plus a held-out classification report.

## Expected deliverable

A purchase-prediction ANN notebook, target/data definition, and baseline comparison.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-09-ensembles/README.md) · [Next sprint](../sprint-11-cnn/README.md)
