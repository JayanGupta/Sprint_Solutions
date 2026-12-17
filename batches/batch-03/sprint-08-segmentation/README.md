# Batch 3 · Sprint 8 · Session 8

**Self-paced content:** Unsupervised Machine Learning  
**Live project class:** Customer Segmentation and Profiling  
**Release date / session date:** TBD / TBD  
**Material status:** Existing clustering branch available

## Prepare before the session

RFM features, scaling, K-Means, choosing cluster count, silhouette analysis, visualization, and business profiling.

The source demonstrates the elbow method; add silhouette analysis as a model-selection exercise. Original Q5–Q8 is a separate review-ensemble task.

## Existing material to reuse

Reuse original unsupervised-learning Q1–Q4. Use recency_days, frequency_orders, and monetary_spend; keep review sentiment outside the clustering inputs.

- [Original source guide / notebook](../../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/Sprint6_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Audit and scale the three RFM features.
2. Compare candidate cluster counts using the elbow curve and silhouette scores, then fit K-Means.
3. Profile clusters in original units and propose a marketing action per segment.

## Expected deliverable

A segmentation notebook, customer-to-cluster export, and segment profile table.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-07-classification/README.md) · [Next sprint](../sprint-09-ensembles/README.md)
