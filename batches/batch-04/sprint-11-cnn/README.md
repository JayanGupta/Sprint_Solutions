[Batch 04](../../../README.md#batch-04) · Sprint 11

# Grading apples from photographs

![Python](https://img.shields.io/badge/Python-16566B) ![TensorFlow](https://img.shields.io/badge/TensorFlow-16566B) ![Keras](https://img.shields.io/badge/Keras-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-11-cnn/Sprint11_Solution_Simplified.ipynb)

Can a camera flag a visibly rotten apple for inspection? Compare fresh and rotten fruit in a small labeled image collection.

[Open the worked solution](Sprint11_Solution_Simplified.ipynb) · [Explore the dataset](data/apples.zip)

## Getting started

Open [the data folder](data/), select [apples.zip](data/apples.zip) and choose **Download raw file**. In Colab, use **Files → Upload**, then **Runtime → Run all**. For local use, put the file beside the notebook. Keep its original name. Leave the ZIP compressed.

## What you will learn

- Read RGB images
- Keep related photos together
- Build a convolutional classifier

## Reading the data · Apple freshness photos

- file locates the image in the ZIP. label gives the freshness grade.
- group_id links similar images. bbox records the source crop.

Source: zijianchen98, [Fruit-freshness-detection-dataset](https://github.com/zijianchen98/Fruit-freshness-detection-dataset), fixed revision `0cdcf30cb86a6a051b666d9138b5436264972040`, licensed Apache-2.0 in its repository. The complete upstream license is retained at [UPSTREAM_LICENSE.txt](data/UPSTREAM_LICENSE.txt). Credit the original dataset when reusing the crops.

This classroom subset has **80 real single-object apple photographs: 45 fresh and 35 rotten**. Changes: crops follow original one-based VOC annotation boxes, images are converted to RGB, resized to 96×96, and saved as quality-85 JPEGs. These are freshness classes, not commercial apple grades.

[manifest.csv](data/manifest.csv) records each crop path, source image name and ID, original label, bounding box, original-image SHA-256, saved-crop SHA-256, and group ID. Selection sampled annotation IDs 1 through 1796 in increments of 5, kept single-object fresh/rotten apple annotations, and retained at most 45 per class in source order. Grouping connects exact original-image matches or crop difference hashes within eight bits. All members of a group remain in one split. Source capture/physical-apple identities are unavailable; independent capture-session evaluation is still needed to assess generalization.

## Worked example

![How does max pooling shrink an image? 0.1     0.8 · 0.4     0.2 · 0.8](images/worked-example.svg)

The strongest activation survives. The exact position within the small patch is lost. Try swapping the two rows.

## How it works

```mermaid
flowchart LR
    A["RGB image"] --> B["Convolution"] --> C["Pooling"] --> D["Flatten"] --> E["Rotten score"]
```

### What visual clues could a model exploit?

![What visual clues could a model exploit?](images/example-1.png)

Notice differences in lighting and background as well as the fruit. A network could use those accidental clues.

## Takeaway

Use the score to flag fruit for a second look. The small holdout and similar scenes limit reliability outside the sample. The grade describes visible freshness only.

## Try it yourself

1. Inspect three mistakes.
2. Try removing the flip layer.
3. Which lighting conditions would you collect next?
