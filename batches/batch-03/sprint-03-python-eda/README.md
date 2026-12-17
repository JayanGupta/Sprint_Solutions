[Batch 03](../../../README.md#batch-03) · Sprint 03

# Finding hidden gems on IMDb

![Python](https://img.shields.io/badge/Python-16566B) ![Matplotlib](https://img.shields.io/badge/Matplotlib-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-03/sprint-03-python-eda/Sprint3_Solution_Simplified.ipynb)

A streaming team wants strong films that have received relatively little attention. Build a shortlist from the movie catalog.

[Open the worked solution](Sprint3_Solution_Simplified.ipynb) · [Explore the dataset](data/movies.csv)

## What you will learn

- Convert text to numbers
- Check missing and unusual values
- Visualize audience response

## Reading the data · IMDb movies

- name and year identify a release. genre can contain several labels.
- rating is the audience score. votes measures participation. duration and gross_income arrive as formatted text.

## How it works

```mermaid
flowchart LR
    A["Movie metadata"] --> B["Parse numbers"] --> C["Audit missing values"] --> D["Explore genres"] --> E["Shortlist titles"]
```

### Do popular films always score well?

![Do popular films always score well?](images/example-2.png)

Compare the vertical spread at similar vote counts. Audience reach and audience approval measure different things.

## Takeaway

Review the high-rated, lower-vote shortlist for the next collection. Validate suspicious gross income figures before estimating financial returns.

## Try it yourself

1. Compare films by decade.
2. Find the most frequent certificate in the shortlist.
3. Compare median runtimes for two genres.
