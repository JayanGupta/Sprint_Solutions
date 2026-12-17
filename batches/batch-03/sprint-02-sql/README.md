[Batch 03](../../../README.md#batch-03) · Sprint 02

# Where should we eat in Bangalore?

![Python](https://img.shields.io/badge/Python-16566B) ![SQLite](https://img.shields.io/badge/SQLite-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-03/sprint-02-sql/Sprint2_Solution_Simplified.ipynb)

A food delivery team wants an affordable restaurant shortlist and a ranking for each city.

[Open the worked solution](Sprint2_Solution_Simplified.ipynb) · [Explore the dataset](data/restaurants.csv)

## Getting started

Open [the data folder](data/), select [restaurants.csv](data/restaurants.csv) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name.

## What you will learn

- Load SQLite in memory
- Filter and aggregate
- Rank within each city

## Reading the data · Swiggy restaurants

- id identifies a restaurant. city and cuisine describe its market.
- cost is the listed price. rating is a score and rating_count measures review volume.

[SQL practice queries](sprint2_queries.sql)

## Worked example

![Which restaurants survive a budget filter? ₹250 · ₹400 · ₹550 · ₹250 · ₹400 · ₹325](images/worked-example.svg)

Filtering happens before aggregation. A strict less-than comparison would also discard the ₹400 restaurant.

## How it works

```mermaid
flowchart LR
    A["Restaurants"] --> B["SQLite table"] --> C["Filter by budget"] --> D["Group by city"] --> E["Rank offers"]
```

### Where is the selection widest?

![Where is the selection widest?](images/example-1.png)

The bars count restaurants. A customer demand chart would require orders or visits.

## Takeaway

Use the cost gap to shortlist restaurants, then compare review volume and cuisine. A highly rated listing with few reviews deserves a second look.

## Try it yourself

1. Find affordable restaurants in Chennai.
2. Count distinct cuisines by city.
3. Raise the review minimum to 500 and compare shortlists.
