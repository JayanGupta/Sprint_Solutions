# Running the Batch 3 solutions

Start from the [curriculum](README.md). Open the original Excel workbook or the Power BI data file alongside its guide. The ten Python and SQL notebooks run independently. For Swiggy and IMDb movie analysis, keep the notebook beside its original data folder. Run a copy of the folder if you want to keep the example exports intact.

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

## 2. Run the notebooks

Run the cells in order. Swiggy and the movie analysis write to their original data folders. The eight batch-specific notebooks use local outputs folders. Sprint 12 downloads the Keras IMDb corpus and word index on first use. Start with a fresh kernel for its PyTorch backend.

Neural notebooks use modest CPU training budgets. See [data sources](DATA_SOURCES.md) and [validation](VALIDATION.md).
