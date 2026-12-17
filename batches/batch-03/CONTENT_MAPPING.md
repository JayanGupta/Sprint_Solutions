# Batch 3 complete solution mapping

All twelve sprints have standalone step-by-step notebooks. Excel and Power BI have additional manual construction guides, matching the guide-based format of the original repository. Native Excel/Power BI files are not prebuilt.

| New sprint | Solution | Data and scope |
| --- | --- | --- |
| 1 | [Sprint1_Solution_Simplified.ipynb](sprint-01-excel/Sprint1_Solution_Simplified.ipynb) | Existing Sneaker Sales retail transactions. |
| 2 | [Sprint2_Solution_Simplified.ipynb](sprint-02-sql/Sprint2_Solution_Simplified.ipynb) | Existing Sneaker Sales retail tables. |
| 3 | [Sprint3_Solution_Simplified.ipynb](sprint-03-python-fundamentals/Sprint3_Solution_Simplified.ipynb) | Existing Sneaker Sales sales.csv; standard-library Python processing. |
| 4 | [Sprint4_Solution_Simplified.ipynb](sprint-04-python-eda/Sprint4_Solution_Simplified.ipynb) | Existing Sneaker Sales retail tables, loaded independently of previous sprint exports. |
| 5 | [Sprint5_Solution_Simplified.ipynb](sprint-05-power-bi/Sprint5_Solution_Simplified.ipynb) | Existing Sneaker Sales retail tables; the notebook exports a star schema. |
| 6 | [Sprint6_Solution_Simplified.ipynb](sprint-06-regression/Sprint6_Solution_Simplified.ipynb) | Existing customer profiles and annual_revenue target. This is supervised estimation without a documented future label window. |
| 7 | [Sprint7_Solution_Simplified.ipynb](sprint-07-classification/Sprint7_Solution_Simplified.ipynb) | Existing customer profiles and churn labels. |
| 8 | [Sprint8_Solution_Simplified.ipynb](sprint-08-segmentation/Sprint8_Solution_Simplified.ipynb) | Existing customer RFM features; sentiment is excluded from clustering. |
| 9 | [Sprint9_Solution_Simplified.ipynb](sprint-09-ensembles/Sprint9_Solution_Simplified.ipynb) | Same churn features and split as Sprint 7; tree, forest, boosting, and logistic comparisons. |
| 10 | [Sprint10_Solution_Simplified.ipynb](sprint-10-ann/Sprint10_Solution_Simplified.ipynb) | Bundled UCI shopping sessions with purchase/non-purchase labels; a scikit-learn synthetic warm-up is explicitly separate. |
| 11 | [Sprint11_Solution_Simplified.ipynb](sprint-11-cnn/Sprint11_Solution_Simplified.ipynb) | Bundled, attributed fresh/rotten apple image crops, grouped before splitting. |
| 12 | [Sprint12_Solution_Simplified.ipynb](sprint-12-rnn-lstm-gru/Sprint12_Solution_Simplified.ipynb) | Built-in keras.datasets.imdb movie reviews, official train/test boundary and classroom subsets; PyTorch recurrent models. |

The new code separates tasks that were combined in old sprints: regression/classification, clustering/ensembles, and ANN/CNN/recurrent models. Original notebooks are unchanged. Sprints 7 and 9 reproduce the same churn feature list and held-out split. Learned preprocessing stays inside training-only fitting or cross-validation pipelines; neural checkpoints are selected on validation data.

See [setup](SETUP.md), [data provenance](DATA_SOURCES.md), and [execution evidence and limits](VALIDATION.md).
