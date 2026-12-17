# Batch 3 · Sprint 3 · Session 3

**Self-paced content:** Python Fundamentals and Programming  
**Live project class:** Building an E-Commerce Data Processing System in Python  
**Release date / session date:** TBD / TBD  
**Material status:** New implementation required

## Prepare before the session

Variables, types, lists, dictionaries, loops, functions, file I/O, exceptions, and reusable modules.

A fundamentals-only processing script is not present in the original solutions. This guide defines the project to develop; it is not a completed solution.

## Existing material to reuse

Use the existing Sneaker Sales sales.csv as the project input. The original Python notebook is a pandas/EDA reference rather than a fundamentals solution.

- [Original source guide / notebook](../../../Sprint%203%20-%20Python%20Data%20Analysis/Sprint3_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%203%20-%20Python%20Data%20Analysis/README.md)
- [Sneaker Sales dataset and exercises](../../../datasets/Sneaker%20Sales/)
- [Retail SQL solutions](../../../datasets/Sneaker%20Sales/Solutions%20Sneakers.sql)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Read sales.csv with the standard-library csv module and parse Quantity and TotalAmount.
2. Write functions to validate rows, collect rejected rows with reasons, and aggregate sales by StoreLocation and ProductID.
3. Export valid rows and summary CSVs; handle missing files and invalid numeric fields.

## Expected deliverable

A reusable Python processing script, valid/rejected row exports, and store/product summaries.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-02-sql/README.md) · [Next sprint](../sprint-04-python-eda/README.md)
