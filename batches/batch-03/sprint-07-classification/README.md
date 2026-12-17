# Batch 3 · Sprint 7 · Session 7

**Self-paced content:** Supervised Machine Learning – Classification  
**Live project class:** Customer Churn Prediction  
**Release date / session date:** TBD / TBD  
**Material status:** Existing classification branch available

## Prepare before the session

Binary targets, logistic regression, stratified splits, confusion matrices, precision, recall, F1, ROC-AUC, and thresholds.

Document the split and target definition so Sprint 9 can make a fair comparison on the same task.

## Existing material to reuse

Reuse original supervised-learning Q1–Q5 and the classification interpretation in Q8. Share the customer source with Sprint 6, but train and evaluate the churn branch separately.

- [Original source guide / notebook](../../../Sprint%205%20-%20Supervised%20Machine%20Learning/Sprint5_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%205%20-%20Supervised%20Machine%20Learning/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Define churn and the observation window; audit class balance and label availability.
2. Split customers before fitting preprocessing, exclude identifiers and both target columns, and train a logistic-regression baseline.
3. Evaluate classification metrics and explain a threshold choice using the costs of missed churners and unnecessary outreach.

## Expected deliverable

A churn baseline notebook, evaluation report, and retention recommendation.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-06-regression/README.md) · [Next sprint](../sprint-08-segmentation/README.md)
