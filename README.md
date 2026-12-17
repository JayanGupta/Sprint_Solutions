# Classroom data v1

Small input files for [Sprint Solutions](https://github.com/JayanGupta/Sprint_Solutions/tree/main). The image archive includes its license and manifest. The original subscription, RFM, apple sensor and product review tables are from the legacy lessons.

## Sprint 9 · Mobile usage

[Iranian Churn (2020), UCI Machine Learning Repository](https://doi.org/10.24432/C5JW3Z), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The bundled CSV preserves the original fields and records with normalized line endings. The notebook simplifies header spacing, excludes contradictory labels for identical input profiles and keeps one row per remaining profile. These results apply to that filtered sample.

## Sprint 10: purchase labels from UCI

Sakar, C. & Kastro, Y. (2018), **Online Shoppers Purchasing Intention Dataset**, UCI Machine Learning Repository. [Dataset page](https://archive.ics.uci.edu/dataset/468/online+shoppers+purchasing+intention+dataset), [DOI](https://doi.org/10.24432/C5F88Q), [CC BY 4.0 license](https://creativecommons.org/licenses/by/4.0/).

The CSV is bundled unmodified from the [UCI ZIP download](https://archive.ics.uci.edu/static/public/468/online+shoppers+purchasing+intention+dataset.zip). SHA-256: `b3055ee355f59134d851d32641183cb4a8b45def7124d2f50442a042f358e0d9`. The notebook removes exact duplicate rows in memory and excludes PageValues before splitting. Revenue is a purchase/no-purchase label, distinct from the annual_revenue target in Sprint 6. Full-session aggregates do not establish early-session prospective performance.

`sklearn.datasets.make_classification` supplies a clearly labeled synthetic warm-up only; it is not represented as customer observations.

## Sprint 11: actual apple images

Source: zijianchen98, [Fruit-freshness-detection-dataset](https://github.com/zijianchen98/Fruit-freshness-detection-dataset), fixed revision `0cdcf30cb86a6a051b666d9138b5436264972040`, licensed Apache-2.0 in its repository. The complete upstream license is retained at [UPSTREAM_LICENSE.txt](https://github.com/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-11-cnn/data/UPSTREAM_LICENSE.txt). Credit the original dataset when reusing the crops.

This classroom subset has **80 real single-object apple photographs: 45 fresh and 35 rotten**. Changes: crops follow original one-based VOC annotation boxes, images are converted to RGB, resized to 96×96, and saved as quality-85 JPEGs. The model further resizes to 48×48. These are freshness classes, not commercial apple grades.

[manifest.csv](https://github.com/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-11-cnn/data/manifest.csv) records each crop path, source image name and ID, original label, bounding box, original-image SHA-256, saved-crop SHA-256, and group ID. Selection sampled annotation IDs 1 through 1796 in increments of 5, kept single-object fresh/rotten apple annotations, and retained at most 45 per class in source order. Grouping connects exact original-image matches or crop difference hashes within eight bits. All members of a group remain in one split. Source capture/physical-apple identities are unavailable; independent capture-session evaluation is still needed to assess generalization.

Original URLs can be reconstructed as `https://raw.githubusercontent.com/zijianchen98/Fruit-freshness-detection-dataset/0cdcf30cb86a6a051b666d9138b5436264972040/JPEGImages/<source_file>` and `Annotations/<source_id>.xml`. Crops and manifest are bundled, so this lesson requires no download or account.

