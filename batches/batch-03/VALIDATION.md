# Batch 3 classroom checks

The ten notebooks have saved or independently verified runs. The shared SQL and Python analysis notebooks were checked in temporary copies. Excel and Power BI were checked against their data files without running the desktop interfaces. Results can vary with the environment.

| Sprint | Result and discussion prompt |
| --- | --- |
| [1](../../Sprint%201%20-%20Excel%20Data%20Analysis/Sprint1_Excel_StepByStep_Guide.md) | Myntra has 24,324 listings. The workbook and guide are linked together. |
| [2](../../Sprint%202%20-%20SQL%20Data%20Analysis/Sprint2_Solution_Simplified.ipynb) | The original Swiggy notebook ran against 61,425 restaurant records. |
| [3](sprint-03-python-fundamentals/Sprint3_Solution_Simplified.ipynb) | All 50 source rows pass validation. The two deliberate errors show why a clean source alone cannot test the reject path. Try a negative quantity and inspect the rejection reason. |
| [4](../../Sprint%203%20-%20Python%20Data%20Analysis/Sprint3_Solution_Simplified.ipynb) | The original movie analysis ran through the cleaned CSV export. Movie metadata is separate from the text reviews in Sprint 12. |
| [5](../../Sprint%204%20-%20Power%20BI%20Dashboarding/Sprint4_PowerBI_StepByStep_Guide.md) | The Goodreads dashboard guide uses a file with 25,000 book records. |
| [6](sprint-06-regression/Sprint6_Solution_Simplified.ipynb) | Linear regression reduces mean absolute error from about 360 to 248 revenue units per customer. The residuals show how far individual estimates can miss. What information would you need to test next year’s revenue? |
| [7](../../batches/batch-03/sprint-07-classification/Sprint7_Solution_Simplified.ipynb) | Telco logistic regression scored 0.835 ROC-AUC on held-out subscribers. |
| [8](sprint-08-segmentation/Sprint8_Solution_Simplified.ipynb) | The three groups suggest different experiments. Offer early access to frequent buyers, test a reminder for the group averaging 257 days since a purchase, and test a second-order incentive for the mid-frequency group. Measure lift against a control group. |
| [9](../../batches/batch-03/sprint-09-ensembles/Sprint9_Solution_Simplified.ipynb) | The tuned random forest scored 0.975 ROC-AUC on held-out Iranian mobile profiles. The logistic baseline on the same split scored 0.928. |
| [10](sprint-10-ann/Sprint10_Solution_Simplified.ipynb) | Average precision was about 0.34 for the ANN and 0.33 for logistic regression. Class weighting affects the scores. Check calibration before interpreting a score as a purchase probability. |
| [11](sprint-11-cnn/Sprint11_Solution_Simplified.ipynb) | The CNN classified 9 of 13 test photographs correctly, compared with 6 for the majority rule. One additional error would change accuracy by nearly eight percentage points. Inspect the mismatched rows and consider lighting and background. |
| [12](sprint-12-rnn-lstm-gru/Sprint12_Solution_Simplified.ipynb) | The GRU led the three recurrent models on validation average precision. On the held-out reviews, its ROC-AUC was 0.623 and the word-count baseline scored 0.835. Individual words can carry strong sentiment signals. To investigate the gap, vary the sequence length on validation data and reserve fresh reviews for a new final comparison. |
