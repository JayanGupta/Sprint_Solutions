[Batch 04](../../../README.md#batch-04) · Sprint 04

# Finding hidden gems on IMDb

![Python](https://img.shields.io/badge/Python-16566B) ![Matplotlib](https://img.shields.io/badge/Matplotlib-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-04-python-eda/Sprint4_Solution_Simplified.ipynb)

A streaming team wants strong films that have received relatively little attention. Build a shortlist from the movie catalog.

[Open the worked solution](Sprint4_Solution_Simplified.ipynb) · [Explore the dataset](data/movies.csv)

## Getting started

Open [the data folder](data/), select [movies.csv](data/movies.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Convert text to numbers
- Check missing and unusual values
- Visualize audience response

## Reading the data · IMDb movies

- name and year identify a release. genre can contain several labels.
- rating is the audience score. votes measures participation. duration and gross_income arrive as formatted text.

## Worked example

![How much evidence supports a rating? 9.0 · 8.6 · Film B](images/worked-example.svg)

A vote threshold removes thinly rated titles. It can also exclude new releases. Compare the shortlist with and without it.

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
