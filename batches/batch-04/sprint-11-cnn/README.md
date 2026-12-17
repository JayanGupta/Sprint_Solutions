[Batch 04](../../../README.md#batch-04) · Sprint 11

# Apple freshness from photographs

![Python](https://img.shields.io/badge/Python-16566B) ![Keras CNN](https://img.shields.io/badge/Keras%20CNN-16566B) [![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JayanGupta/Sprint_Solutions/blob/main/batches/batch-04/sprint-11-cnn/Sprint_11_Solution.ipynb)

Can a camera flag visibly rotten fruit for inspection? Compare the two labels and train a small convolutional network on 48 × 48 RGB inputs.

[Open the solution](Sprint_11_Solution.ipynb) · [Data folder](data/)

### Before you start

[Download **apple_freshness.zip**](https://raw.githubusercontent.com/JayanGupta/Sprint_Solutions/main/batches/batch-04/sprint-11-cnn/data/apple_freshness.zip) from this sprint’s data folder. Keep the exact name. Leave the ZIP compressed.

In Colab, open **Files → Upload**, choose **apple_freshness.zip**, then **Runtime → Run all**. Upload again after resetting the runtime. In VS Code or Jupyter, place the file beside this notebook.

## Reading the data · 603 labeled apple photos

- The ZIP has 426 fresh and 177 rotten crops. Its manifest links file and label to a source image and bounding box.
- group_id keeps visually related examples in the same partition. The split has 406 training, 94 validation and 103 test images.
- The output estimates visible rot. Physical apple identity and capture sessions are unavailable.

zijianchen98, [Fruit freshness detection dataset](https://github.com/zijianchen98/Fruit-freshness-detection-dataset/tree/0cdcf30cb86a6a051b666d9138b5436264972040), [Apache 2.0](data/UPSTREAM_LICENSE.txt). We kept all single-object fresh and rotten apple annotations, cropped the VOC boxes, converted to RGB and saved 96 × 96 JPEGs at quality 85. The manifest records source and crop hashes. Exact source matches or crop difference hashes within eight bits form connected groups. These groups are approximate.

## Worked example

![406 · 94 · 103](images/worked-example.svg)

## How it works

```mermaid
flowchart LR
    A["RGB image"] --> B["Convolution"] --> C["Pooling"] --> D["Dense layer"] --> E["Rotten score"]
```

### What visual clues could a model exploit?

![What visual clues could a model exploit?](images/example-1.png)

Notice differences in lighting and background as well as the fruit. A network could use those accidental clues.

### When does learning stop helping?

![When does learning stop helping?](images/example-2.png)

A falling training curve alongside a rising validation curve is a warning sign for overfitting. Locate the lowest point of the validation curve.

### Where do the predictions go wrong?

![Where do the predictions go wrong?](images/example-3.png)

The diagonal counts correct decisions. Look at both off-diagonal cells before deciding which kind of mistake is more costly.

### What should a grader review?

![What should a grader review?](images/example-4.png)

One mistake changes test accuracy by about one percentage point. Try new lighting and backgrounds before recommending automated grading.

## Takeaway

Inspect the rotten row in the confusion matrix. Missed rot and unnecessary inspections have different costs. Try the model on a new harvest and new lighting before relying on it.

## Try it yourself

1. Inspect three mistakes.
2. Try removing the flip layer.
3. Which lighting conditions would you collect next?
