# Running the Batch 3 solutions

Each sprint has a standalone `SprintN_Solution_Simplified.ipynb`. Open it and run the cells from top to bottom. The question / explanation / code pattern matches the original notebooks. No code from a different sprint must be executed first.

For Excel and Power BI, start with the guide and data folder in Sprint 1 or 5. The following setup is only needed for notebooks.

## 1. Create an environment

Python 3.11 or newer is recommended. From the repository root:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r batches/batch-03/requirements.txt
python -m ipykernel install --user --name sprint-solutions --display-name "Sprint Solutions"
jupyter lab
```

Select the **Sprint Solutions** kernel. In a hosted notebook environment, clone the whole repository first and change into its root; copying just one notebook omits its input data. In JupyterLab, the notebook's own folder and the repository root are both supported working directories.

## 2. Choose a sprint

- Sprints 1 and 5 include preparation/reference notebooks **and** manual Excel/Power BI walkthroughs. Follow the walkthrough to build the native workbook or report. A finished `.xlsx` or `.pbix` is not bundled.
- Sprints 2–4 and 6–12 contain the complete Python/SQL/model solution in their notebook.
- Sprints 1–9 and 11 use bundled or existing repository data without a download.
- Sprint 10 bundles the attributed UCI purchase dataset. A short optional `sklearn.datasets.make_classification` example explains feature/label shapes; the main model uses genuine purchase labels.
- Sprint 12 uses `keras.datasets.imdb.load_data()`, a built-in Keras dataset also available in `tf.keras.datasets`. The first run downloads approximately 19 MB for reviews and the word index. Later runs use `batches/batch-03/_cache/keras/`. Keras uses the PyTorch backend so TensorFlow is not required. Start with a fresh kernel if Keras was previously imported with a different backend.

## 3. Inspect the outputs

Each sprint writes CSVs, charts, queries, or database files to its own `outputs/` directory. These generated files and the dataset cache are ignored by Git. Source data and the eight original solution folders are unchanged.

Neural notebooks use CPU, fixed seeds, and modest sample/epoch budgets. Hardware and library differences can change timings and metrics. The image subset is deliberately small, and the IMDb demo samples the official partitions for a manageable class exercise. Increase sample and epoch budgets for independent experimentation; do not repeatedly optimize against the final test set.

See [data provenance](DATA_SOURCES.md), [validation evidence](VALIDATION.md), and the [curriculum](README.md).
