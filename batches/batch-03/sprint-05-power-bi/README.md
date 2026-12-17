# Batch 3 · Sprint 5 · Session 5

**Self-paced content:** Data Dashboarding and Business Intelligence  
**Live project class:** Building an Interactive E-Commerce Dashboard in Power BI  
**Release date / session date:** TBD / TBD  
**Material status:** Retail adaptation required

## Prepare before the session

Power Query, relational modeling, measures, DAX, visual selection, slicers, and dashboard storytelling.

The existing guide uses books; a retail-specific guide/report requires adapting the schema and DAX. No completed retail .pbix is supplied.

## Existing material to reuse

Reuse the original Power BI guide for workflow and DAX concepts. Its Goodreads dataset differs from the retail project; use the cleaned Sneaker Sales tables from Sprint 4.

- [Original source guide / notebook](../../../Sprint%204%20-%20Power%20BI%20Dashboarding/Sprint4_PowerBI_StepByStep_Guide.md)
- [Original project overview](../../../Sprint%204%20-%20Power%20BI%20Dashboarding/README.md)
- [Sneaker Sales dataset and exercises](../../../datasets/Sneaker%20Sales/)
- [Retail SQL solutions](../../../datasets/Sneaker%20Sales/Solutions%20Sneakers.sql)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Import the cleaned retail tables and validate one-to-many relationships.
2. Create sales, quantity, order-count, and average-order-value measures with a declared order grain.
3. Build an interactive dashboard with time, category, and location filters and reconcile KPI totals with Sprint 4.

## Expected deliverable

A Power BI report (.pbix), dashboard screenshot, and KPI definitions.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-04-python-eda/README.md) · [Next sprint](../sprint-06-regression/README.md)
