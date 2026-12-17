# Sprint Solutions

Choose your batch, then open the sprint you are studying. Each batch has its own copies of the lessons and project files.

| Batch | Curriculum | Solutions in this repository |
| --- | --- | --- |
| [Batch 02](batches/batch-02/README.md) | Original programme | Sprints 1–8 |
| [Batch 03](batches/batch-03/README.md) | Original programme | Sprints 1–8 |
| [Batch 04](batches/batch-04/README.md) | Data science through deep learning | Sprints 1–12 |

Batches 02 and 03 also list Sprints 9–12 in their schedules. Those solutions are hosted separately.

## Start a project

- **Excel and Power BI** · Open the guide and the matching file under the sprint’s data folder.
- **SQL and Python** · Install the packages for your batch, launch JupyterLab and run the notebook in its sprint folder. Keep its data folder alongside it.
- **Individual practice** · Browse the [dataset library](datasets/) for additional exercises.

Batch 04 uses a different dataset for each project, from Myntra pricing and Swiggy restaurants to apple grading and sentiment analysis. Its final notebook downloads the Keras IMDb review corpus on first use.

[Batch directory](batches/README.md) · [Original schedule](batches/legacy-schedule.md) · [Batch 04 setup](batches/batch-04/SETUP.md)

## Local setup

From a terminal, clone the repository and install the requirements for your chosen batch. This example uses Batch 04.

~~~bash
git clone https://github.com/JayanGupta/Sprint_Solutions.git
cd Sprint_Solutions
python -m pip install -r batches/batch-04/requirements.txt
jupyter lab
~~~

Course materials by [Jayan Gupta](https://github.com/JayanGupta).
