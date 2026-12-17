[Batch 04](../../../README.md#batch-04) · Sprint 06

# NYC taxi fare prediction

![Python](https://img.shields.io/badge/Python-16566B) ![Linear regression](https://img.shields.io/badge/Linear%20regression-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-06-regression/Sprint_6_Solution.ipynb)

How closely can we estimate a completed ride’s meter fare from its distance and duration? Use earlier rides to predict the final week of January.

[Open the solution](Sprint_6_Solution.ipynb) · [Data folder](data/)

### Before you start

[Download **taxi_trips.csv**](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/main/batches/batch-04/sprint-06-regression/data/taxi_trips.csv) from this sprint’s data folder. Keep the exact name.

In Colab, open **Files → Upload**, choose **taxi_trips.csv**, then **Runtime → Run all**. Upload again after resetting the runtime. In VS Code or Jupyter, place the file beside this notebook.

## Reading the data · 100,000 yellow taxi trips

- pickup and dropoff record local times. Subtract them to get minutes.
- miles measures recorded distance. rate identifies the tariff. The zone IDs locate the start and end.
- fare is the meter amount in dollars before extras. A driver’s total receipts include other charges.

[NYC Taxi and Limousine Commission, yellow trips](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page) · [January 2024 Parquet](https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2024-01.parquet). We sampled 100,000 January pickups without replacement with seed 42, selected seven fields, renamed them and sorted by pickup time.

## Worked example

![$7.04 · $0.62 · $6.42](images/worked-example.svg)

## How it works

```mermaid
flowchart LR
    A["Filter standard rides"] --> B["Split by pickup date"] --> C["Fit distance and time"] --> D["Compare median baseline"] --> E["Inspect residuals"]
```

### Does a longer trip cost more?

![Does a longer trip cost more?](images/example-1.png)

At a given distance you can see several fares. Time spent moving slowly may help explain that spread.

### Where does the estimate fall short?

![Where does the estimate fall short?](images/example-2.png)

Above zero, the model estimated too little. Investigate extreme points before assuming the fare was wrong.

## Takeaway

On 21,262 later rides, distance and time together beat the earlier median. Actual ride duration is only available after drop-off. Use this for reviewing fares. A pre-trip estimate needs a separate test using planned routes.

## Try it yourself

1. Compare a distance-only model using an earlier validation week.
2. Calculate MAE by pickup zone.
3. Inspect the five largest absolute errors.
