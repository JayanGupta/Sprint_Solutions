# Batch 3 · Sprint 6 · Session 6

**Self-paced content:** Supervised Machine Learning – Regression  
**Live project class:** E-Commerce Revenue Prediction  
**Release date / session date:** TBD / TBD  
**Material status:** Existing regression branch available

## Prepare before the session

Continuous targets, feature preparation, train/test splits, linear regression, MAE, RMSE, R², and residual analysis.

The source target is annual_revenue in a customer subscription dataset, not an order-level sales forecast. Audit any charges that could directly encode the target before treating this as future prediction.

## Existing material to reuse

Reuse original supervised-learning Q1–Q3 and Q6–Q8, selecting the regression branch. Run prerequisite preparation cells before the regression cells; the source notebook also contains churn classification.

- [Original source guide / notebook](../../../Sprint%205%20-%20Supervised%20Machine%20Learning/Sprint5_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%205%20-%20Supervised%20Machine%20Learning/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Define annual_revenue as the target and inspect how it relates to available charges.
2. Exclude identifiers, both target columns, and any information unavailable at prediction time; fit preprocessing on training data.
3. Compare a mean baseline with linear regression and report MAE, RMSE, R², and residual patterns.

## Expected deliverable

A regression notebook and revenue-error interpretation for the business.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-05-power-bi/README.md) · [Next sprint](../sprint-07-classification/README.md)
