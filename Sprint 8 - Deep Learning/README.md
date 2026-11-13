# Sprint 8: Deep Learning — Review Sentiment Analysis


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Deep Learning |
| **Live Session Duration** | 1.5 – 1.75 hours (90–105 minutes) |
| **Dataset** | `product_reviews.csv` (3,500 labeled e-commerce reviews) |
| **Tools Required** | Python 3, Jupyter Notebook, PyTorch (`torch`), scikit-learn, pandas, matplotlib, seaborn |
| **Difficulty** | Advanced (Freshers entering Deep Learning & NLP) |

## 🎯 Project Mission
You are an **AI / NLP Engineer at a Major E-Commerce Marketplace**. Millions of customer reviews are submitted across the platform every week. Traditional rule-based regex and keyword matching fail to capture context, nuances, and semantic meaning.

Your objective is to design, train, and deploy an **End-to-End Deep Learning Natural Language Processing (NLP) Model** using PyTorch. The model will utilize **Learnable Word Embeddings** and a **Deep Neural Architecture** to automatically classify incoming reviews as **Positive** or **Negative** in real time.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint8_Solution_Simplified.ipynb` | Executable solution notebook covering tokenization, word embeddings, PyTorch architecture & live inference |
| `data/product_reviews.csv` | 3,500 customer review texts with binary sentiment labels |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `review_id` | Unique identification code for each review | Text |
| `review_text` | Customer written product feedback | Text |
| `sentiment` | Ground truth sentiment label (1 = Positive, 0 = Negative) | Binary (0/1) |

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–12 min | **Q1: Corpus Inspection & Length Audit** | Load reviews, audit class balance, calculate token lengths |
| 12–25 min | **Q2: Tokenization & Vocabulary Building** | Text normalization, punctuation removal, token IDs, `<PAD>` and `<UNK>` |
| 25–38 min | **Q3: Sequence Padding & PyTorch DataLoaders** | Uniform sequence shaping (`max_len=25`), mini-batching |
| 38–54 min | **Q4: Word Embeddings & Neural Architecture** | `nn.Embedding` (16-dim dense vectors), Global Avg Pooling, Dense Head |
| 54–66 min | **Q5: Loss Function & Optimizer Setup** | Binary Cross-Entropy (BCELoss), Adam optimizer with momentum |
| 66–80 min | **Q6: Deep Learning Training Loop** | 15-epoch training loop, forward/backward/step, loss convergence curves |
| 80–92 min | **Q7: Holdout Test Set Evaluation** | Confusion Matrix, Classification Report, Precision, Recall, F1 |
| 92–105 min | **Q8: Live Sentiment Inference & Wrap-up** | Real-time prediction function on student reviews, automated CRM triage |

## 🚀 Setup Instructions
```bash
pip install torch pandas numpy scikit-learn matplotlib seaborn
```
Open `Sprint8_Solution_Simplified.ipynb` and run all cells sequentially.

## 📌 Key Deep Learning NLP Concepts Covered
- **Dense Word Embeddings**: Continuous geometric vectors where similar words cluster together in Euclidean space.
- **Global Average Pooling**: Compressing sequence dimensions without expensive recurrent cell overhead.
- **Sequence Padding & Truncation**: Standardizing variable-length text sentences into fixed-shape PyTorch tensors.
- **Binary Cross-Entropy Loss**: Measuring information-theoretic divergence between predicted confidence and true class.
- **Live Text Inference**: End-to-end tokenization and forward pass for instant single-string predictions.
