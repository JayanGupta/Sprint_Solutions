# Batch 3 · Sprint 9 · Session 9

**Self-paced content:** Ensemble Learning, Model Evaluation and Optimization  
**Live project class:** Customer Churn Prediction Using Ensemble Models  
**Release date / session date:** TBD / TBD  
**Material status:** Churn adaptation required

## Prepare before the session

Decision trees, bagging, random forests, boosting, cross-validation, hyperparameter search, and fair model comparison.

The supplied ensemble solution classifies TF-IDF review text. Churn ensembles, boosting, and hyperparameter search need implementation.

## Existing material to reuse

Reuse original unsupervised/ensemble Q6–Q7 for the tree-versus-forest pattern and Sprint 7 of this batch for churn data and the baseline. The original ensemble target is review sentiment, so it is a technique reference.

- [Original source guide / notebook](../../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/Sprint6_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/README.md)
- [Churn data and baseline source](../../../Sprint%205%20-%20Supervised%20Machine%20Learning/Sprint5_Solution_Simplified.ipynb)
- [Batch 3 churn baseline session](../sprint-07-classification/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Reuse the churn target, feature exclusions, and held-out split from Sprint 7.
2. Compare a decision tree, random forest, and a boosting model through stratified cross-validation with preprocessing inside each pipeline.
3. Tune using training folds only; evaluate the selected model once on the held-out test set and compare it with logistic regression.

## Expected deliverable

A churn ensemble notebook, cross-validation comparison table, and final held-out evaluation.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-08-segmentation/README.md) · [Next sprint](../sprint-10-ann/README.md)
