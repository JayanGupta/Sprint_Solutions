[Batch 02](../../../README.md#batch-02) · Sprint 04

# Goodreads book dashboard

![Power BI](https://img.shields.io/badge/Power%20BI-16566B)

Help an editor compare reader engagement across genres and publication years.

[Open the worked solution](Sprint4_PowerBI_StepByStep_Guide.md) · [Explore the dataset](data/goodreads_cleaned.csv)

## What you will learn

- Model relationships
- Define DAX measures
- Build an interactive report

## Reading the data · Goodreads books

- book_id identifies an edition. genre and book_format define groups.
- rating is a score. ratings_count and reviews_count measure different types of engagement. publish_year dates the edition.

## Worked example

![Why does the average change? 5 stars · 3 stars · 3.2 stars](images/worked-example.svg)

Giving each book equal weight produces 4 stars. Giving every reader equal weight produces 3.2. Label the measure clearly.

## How it works

```mermaid
flowchart LR
    A["Power Query"] --> B["Book and genre tables"] --> C["Relationships"] --> D["DAX measures"] --> E["Dashboard"]
```

[Download the Power BI dataset](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/0888a7530c27332db86926f92b6192534f7c5b4d/batches/batch-02/sprint-04-power-bi/data/goodreads_cleaned.csv) and follow the illustrated guide above.

## Takeaway

Compare the average score with the volume of ratings. Publication year cannot tell us when a review was written.

## Try it yourself

1. Filter to Fantasy.
2. Compare formats.
3. Test a weighted rating measure.
