# Batch 3 · Sprint 12 · Session 12

**Self-paced content:** Deep Learning – Recurrent Neural Networks (RNN, LSTM and GRU)  
**Live project class:** Review Sentiment Analysis  
**Release date / session date:** TBD / TBD  
**Material status:** Recurrent models required

## Prepare before the session

Sequences, embeddings, recurrent hidden states, RNN/LSTM/GRU cells, padding, sequence lengths, and sentiment evaluation.

The supplied deep-learning notebook is a non-recurrent baseline. RNN, LSTM, and GRU implementations must be added. Review Sentiment Analysis is the proposed live project because the supplied revised plan ended at the Sprint 12 topic.

## Existing material to reuse

Reuse product_reviews.csv and the original text-cleaning, batching, and training concepts. The existing model averages embeddings and uses dense layers; it has no recurrent layer.

- [Original source guide / notebook](../../../Sprint%208%20-%20Deep%20Learning/Sprint8_Solution_Simplified.ipynb)
- [Original project overview](../../../Sprint%208%20-%20Deep%20Learning/README.md)

Open the source notebook in its original folder so relative `data/...` references resolve. Selected sections may depend on setup cells earlier in the notebook.

## Live project workflow

1. Split review data first and build the vocabulary on training text only; encode unknown tokens and keep sequence lengths.
2. Implement a simple RNN baseline and comparable LSTM and GRU classifiers, masking padding or packing sequences appropriately.
3. Compare validation performance and runtime, select a model, then evaluate on held-out reviews and demonstrate inference.

## Expected deliverable

A recurrent sentiment notebook with RNN/LSTM/GRU comparisons, held-out metrics, and example predictions.

Explain the split, preprocessing, baseline, chosen metrics, and model limitations. Perform model selection using training/validation data and keep the final test data separate.

[Batch 3 curriculum](../README.md) · [Content mapping](../CONTENT_MAPPING.md) · [Previous sprint](../sprint-11-cnn/README.md)
