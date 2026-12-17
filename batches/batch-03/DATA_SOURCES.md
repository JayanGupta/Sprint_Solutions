# Batch 3 data sources

- Sprint 1 · [Myntra fashion listings](../../Sprint%201%20-%20Excel%20Data%20Analysis/data/myntra.xlsx)
- Sprint 2 · [Swiggy restaurants](../../Sprint%202%20-%20SQL%20Data%20Analysis/data/restaurants.csv)
- Sprint 3 · [Sneaker Sales transactions](../../datasets/Sneaker%20Sales/sales.csv)
- Sprint 4 · [IMDb movie metadata](../../Sprint%203%20-%20Python%20Data%20Analysis/data/movies.csv)
- Sprint 5 · [Goodreads books](../../Sprint%204%20-%20Power%20BI%20Dashboarding/data/goodreads_cleaned.csv)
- Sprint 6 · [Subscription revenue profiles](../../Sprint%205%20-%20Supervised%20Machine%20Learning/data/customer_churn_revenue.csv)
- Sprint 7 · [Telco Customer Churn](../../datasets/Telco-Customer-Churn.csv)
- Sprint 8 · [Customer RFM and reviews](../../Sprint%206%20-%20Unsupervised%20%26%20Ensemble%20Learning/data/customer_reviews_segments.csv)
- Sprint 9 · [UCI Iranian Churn](../../batches/batch-03/sprint-09-ensembles/data/iranian_churn.csv)
- Sprint 10 · [UCI Online Shoppers](../../batches/batch-03/sprint-10-ann/data/online_shoppers_intention.csv)
- Sprint 11 · [Apple freshness photographs](../../batches/batch-03/sprint-11-cnn/data/manifest.csv)
- Sprint 12 · [Keras IMDb review text](https://keras.io/api/datasets/imdb/)

Sprint 6 estimates annual revenue from subscription profiles. Sprint 7 uses Telco account data. Neither source defines a future prediction window.

## Sprint 9 · Mobile usage

[Iranian Churn (2020), UCI Machine Learning Repository](https://doi.org/10.24432/C5JW3Z), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The bundled CSV preserves the original fields and records with normalized line endings. The notebook simplifies header spacing, excludes contradictory labels for identical input profiles and keeps one row per remaining profile. These results apply to that filtered sample.

## Sprint 10: purchase labels from UCI

Sakar, C. & Kastro, Y. (2018), **Online Shoppers Purchasing Intention Dataset**, UCI Machine Learning Repository. [Dataset page](https://archive.ics.uci.edu/dataset/468/online+shoppers+purchasing+intention+dataset), [DOI](https://doi.org/10.24432/C5F88Q), [CC BY 4.0 license](https://creativecommons.org/licenses/by/4.0/).

The CSV is bundled unmodified from the [UCI ZIP download](https://archive.ics.uci.edu/static/public/468/online+shoppers+purchasing+intention+dataset.zip). SHA-256: `b3055ee355f59134d851d32641183cb4a8b45def7124d2f50442a042f358e0d9`. The notebook removes exact duplicate rows in memory and excludes PageValues before splitting. Revenue is a purchase/no-purchase label, distinct from the annual_revenue target in Sprint 6. Full-session aggregates do not establish early-session prospective performance.

`sklearn.datasets.make_classification` supplies a clearly labeled synthetic warm-up only; it is not represented as customer observations.

## Sprint 11: actual apple images

Source: zijianchen98, [Fruit-freshness-detection-dataset](https://github.com/zijianchen98/Fruit-freshness-detection-dataset), fixed revision `0cdcf30cb86a6a051b666d9138b5436264972040`, licensed Apache-2.0 in its repository. The complete upstream license is retained at [UPSTREAM_LICENSE.txt](sprint-11-cnn/data/UPSTREAM_LICENSE.txt). Credit the original dataset when reusing the crops.

This classroom subset has **80 real single-object apple photographs: 45 fresh and 35 rotten**. Changes: crops follow original one-based VOC annotation boxes, images are converted to RGB, resized to 96×96, and saved as quality-85 JPEGs. The model further resizes to 48×48. These are freshness classes, not commercial apple grades.

[manifest.csv](sprint-11-cnn/data/manifest.csv) records each crop path, source image name and ID, original label, bounding box, original-image SHA-256, saved-crop SHA-256, and group ID. Selection sampled annotation IDs 1 through 1796 in increments of 5, kept single-object fresh/rotten apple annotations, and retained at most 45 per class in source order. Grouping connects exact original-image matches or crop difference hashes within eight bits. All members of a group remain in one split. Source capture/physical-apple identities are unavailable; independent capture-session evaluation is still needed to assess generalization.

Original URLs can be reconstructed as `https://raw.githubusercontent.com/zijianchen98/Fruit-freshness-detection-dataset/0cdcf30cb86a6a051b666d9138b5436264972040/JPEGImages/<source_file>` and `Annotations/<source_id>.xml`. Crops and manifest are bundled, so this lesson requires no download or account.

## Sprint 12: built-in Keras IMDb dataset

The notebook calls [keras.datasets.imdb.load_data](https://keras.io/api/datasets/imdb/) and `get_word_index`. It uses the official 25,000 training / 25,000 test review boundary, then stratified classroom subsets of 3,200 training, 800 validation, and 1,000 test reviews. Keras defines token IDs; padding is 0 and unknown words use 2. Model vocabulary is capped at 5,000 IDs and sequences at 120 tokens.

Original research: Maas, Daly, Pham, Huang, Ng & Potts (2011), **Learning Word Vectors for Sentiment Analysis**, ACL. [Dataset/project page](https://ai.stanford.edu/~amaas/data/sentiment/). Reviews are **movies**, not product reviews. Cite the authors and follow the source dataset's terms when redistributing it. The corpus is downloaded through Keras at first run and is not committed here; only lesson code and execution outputs are included.
