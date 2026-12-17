# Batch 3 source mapping and preparation gaps

Legacy folder numbers are source identifiers, not Batch 3 sprint numbers. All existing solutions are preserved in place. This reorganization adds curriculum and session guides; it does not claim that new model solutions or new datasets have been completed.

| New sprint | Legacy source | Reuse and adaptation | Status |
| --- | --- | --- | --- |
| [1](sprint-01-excel/README.md) | [Sprint 1 - Excel Data Analysis](../../Sprint%201%20-%20Excel%20Data%20Analysis/Sprint1_Excel_StepByStep_Guide.md) | Use the complete Myntra Excel guide. The product catalog is an existing e-commerce dataset; order-level sales and customer-retention metrics are outside its schema. | Existing solution available |
| [2](sprint-02-sql/README.md) | [Sprint 2 - SQL Data Analysis](../../Sprint%202%20-%20SQL%20Data%20Analysis/Sprint2_Solution_Simplified.ipynb) | Use the Swiggy notebook Q1–Q8 for the existing marketplace project. For a retail transaction variant, use the Sneaker Sales tables, assignment, and SQL solutions linked below. | Existing solution available |
| [3](sprint-03-python-fundamentals/README.md) | [Sprint 3 - Python Data Analysis](../../Sprint%203%20-%20Python%20Data%20Analysis/Sprint3_Solution_Simplified.ipynb) | Use the existing Sneaker Sales sales.csv as the project input. The original Python notebook is a pandas/EDA reference rather than a fundamentals solution. | New implementation required |
| [4](sprint-04-python-eda/README.md) | [Sprint 3 - Python Data Analysis](../../Sprint%203%20-%20Python%20Data%20Analysis/Sprint3_Solution_Simplified.ipynb) | Reuse original Python Q1–Q8 for cleaning and EDA techniques. Its actual dataset is IMDb movies. Use Sneaker Sales for the requested retail project, carrying forward Sprint 3 exports. | Retail adaptation required |
| [5](sprint-05-power-bi/README.md) | [Sprint 4 - Power BI Dashboarding](../../Sprint%204%20-%20Power%20BI%20Dashboarding/Sprint4_PowerBI_StepByStep_Guide.md) | Reuse the original Power BI guide for workflow and DAX concepts. Its Goodreads dataset differs from the retail project; use the cleaned Sneaker Sales tables from Sprint 4. | Retail adaptation required |
| [6](sprint-06-regression/README.md) | [Sprint 5 - Supervised Machine Learning](../../Sprint%205%20-%20Supervised%20Machine%20Learning/Sprint5_Solution_Simplified.ipynb) | Reuse original supervised-learning Q1–Q3 and Q6–Q8, selecting the regression branch. Run prerequisite preparation cells before the regression cells; the source notebook also contains churn classification. | Existing regression branch available |
| [7](sprint-07-classification/README.md) | [Sprint 5 - Supervised Machine Learning](../../Sprint%205%20-%20Supervised%20Machine%20Learning/Sprint5_Solution_Simplified.ipynb) | Reuse original supervised-learning Q1–Q5 and the classification interpretation in Q8. Share the customer source with Sprint 6, but train and evaluate the churn branch separately. | Existing classification branch available |
| [8](sprint-08-segmentation/README.md) | [Sprint 6 - Unsupervised & Ensemble Learning](../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/Sprint6_Solution_Simplified.ipynb) | Reuse original unsupervised-learning Q1–Q4. Use recency_days, frequency_orders, and monetary_spend; keep review sentiment outside the clustering inputs. | Existing clustering branch available |
| [9](sprint-09-ensembles/README.md) | [Sprint 6 - Unsupervised & Ensemble Learning](../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/Sprint6_Solution_Simplified.ipynb) | Reuse original unsupervised/ensemble Q6–Q7 for the tree-versus-forest pattern and Sprint 7 of this batch for churn data and the baseline. The original ensemble target is review sentiment, so it is a technique reference. | Churn adaptation required |
| [10](sprint-10-ann/README.md) | [Sprint 7 - Neural Network Fundamentals](../../Sprint%207%20-%20Neural%20Network%20Fundamentals/Sprint7_Solution_Simplified.ipynb) | Reuse the apple MLP notebook Q2–Q7 for tensor preparation, architecture, and the training loop. The source target is apple Quality, not a customer purchase label. | New target and adaptation required |
| [11](sprint-11-cnn/README.md) | [Sprint 7 - Neural Network Fundamentals](../../Sprint%207%20-%20Neural%20Network%20Fundamentals/Sprint7_Solution_Simplified.ipynb) | Reuse the original apple project for the grading problem and training-loop concepts only. apple_quality.csv contains seven physical measurements, not images. | Image dataset and CNN required |
| [12](sprint-12-rnn-lstm-gru/README.md) | [Sprint 8 - Deep Learning](../../Sprint%208%20-%20Deep%20Learning/Sprint8_Solution_Simplified.ipynb) | Reuse product_reviews.csv and the original text-cleaning, batching, and training concepts. The existing model averages embeddings and uses dense layers; it has no recurrent layer. | Recurrent models required |

## Preparation checklist

- **Sprint 1:** No new implementation is required to reuse the catalog project.
- **Sprint 2:** The Swiggy notebook is a single-table marketplace walkthrough; the multi-table retail exercise uses the separate Sneaker Sales resources.
- **Sprint 3:** A fundamentals-only processing script is not present in the original solutions. This guide defines the project to develop; it is not a completed solution.
- **Sprint 4:** The original executable EDA solution analyzes IMDb data. A retail version must adapt its columns, joins, and business questions.
- **Sprint 5:** The existing guide uses books; a retail-specific guide/report requires adapting the schema and DAX. No completed retail .pbix is supplied.
- **Sprint 6:** The source target is annual_revenue in a customer subscription dataset, not an order-level sales forecast. Audit any charges that could directly encode the target before treating this as future prediction.
- **Sprint 7:** Document the split and target definition so Sprint 9 can make a fair comparison on the same task.
- **Sprint 8:** The source demonstrates the elbow method; add silhouette analysis as a model-selection exercise. Original Q5–Q8 is a separate review-ensemble task.
- **Sprint 9:** The supplied ensemble solution classifies TF-IDF review text. Churn ensembles, boosting, and hyperparameter search need implementation.
- **Sprint 10:** No ready-to-use purchase/non-purchase dataset is identified in the existing solutions. Sneaker Sales records observed purchases and cannot supply valid non-purchaser labels by itself. Prepare a suitable labeled dataset before this session; do not rename churn as purchase.
- **Sprint 11:** The current apple classifier is an MLP on tabular data. A labeled image dataset and CNN solution must be added; reshaping the seven measurements into an image is not a replacement.
- **Sprint 12:** The supplied deep-learning notebook is a non-recurrent baseline. RNN, LSTM, and GRU implementations must be added. Review Sentiment Analysis is the proposed live project because the supplied revised plan ended at the Sprint 12 topic.

## Shared data and evaluation rules

- Fit imputation, encoding, scaling, vocabulary construction, and tuning on training data only. Use validation/cross-validation for choices and reserve the test set for the final evaluation.
- For revenue prediction, document the prediction time and exclude features that directly encode the outcome. For churn comparisons, reuse the same target and held-out split across Sprints 7 and 9.
- For purchase prediction, define an observation window, future label window, and eligible population with positive and negative labels. Transaction-only records do not establish which customers chose not to purchase.
- For CNN grading, document image provenance and group related captures before splitting to avoid duplicate-apple leakage.
- Existing notebooks remain historical source material; validate their preprocessing and target assumptions when producing Batch 3 adaptations.

[Batch 3 curriculum](README.md) · [All batches](../README.md)
