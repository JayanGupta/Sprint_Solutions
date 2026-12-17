# Batch 02 · Sprint 6 · Customer RFM and reviews

[Notebook](Sprint6_Solution_Simplified.ipynb) · [Customer RFM and reviews](data/customer_reviews_segments.csv) · [Requirements](../requirements.txt) · [Batch 02](../README.md)

Build customer profiles with K-Means and classify reviews using a random forest.

## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Unsupervised & Ensemble Learning and Other ML Techniques |
| **Dataset** | `customer_reviews_segments.csv` (3,000 customer RFM & review records) |
| **Tools Required** | Python 3, Jupyter Notebook, scikit-learn, pandas, seaborn, matplotlib |
| **Difficulty** | Intermediate (Freshers) |

## 🎯 Project Mission
You are the **Head of Customer Intelligence & Data Science at a Fast-Growing E-Commerce Brand**. Marketing wants to personalize email campaigns based on real customer purchasing habits rather than gut feelings. Simultaneously, Product Operations needs an automated system to diagnose whether customer reviews indicate satisfaction or dissatisfaction.

In this sprint, you apply two core machine learning paradigms:
1. **Unsupervised Learning (K-Means Clustering)**: Discover hidden behavioral customer personas using **RFM (Recency, Frequency, Monetary)** features.
2. **Ensemble Learning (Random Forest Classifier)**: Transform textual feedback via **TF-IDF Vectorization** and classify customer sentiment with an ensemble of bagged decision trees.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint6_Solution_Simplified.ipynb` | Executable solution notebook covering K-Means clustering and Random Forest review NLP |
| `data/customer_reviews_segments.csv` | 3,000 customer records with RFM metrics and textual reviews with sentiment tags |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `customer_id` | Unique customer identification code | Text |
| `recency_days` | Number of days since last purchase | Integer |
| `frequency_orders` | Total historical order count | Integer |
| `monetary_spend` | Cumulative lifetime spend (₹) | Float |
| `review_text` | Customer written product review | Text |
| `sentiment` | Review sentiment label (1 = Positive, 0 = Negative) | Binary (0/1) |

## 🚀 Setup Instructions
```bash
pip install pandas numpy scikit-learn matplotlib seaborn
```
Open `Sprint6_Solution_Simplified.ipynb` and run all cells sequentially.

## 📌 Key Concepts Covered
- **RFM Analysis**: Segmenting customers based on Recency, Frequency, and Monetary value.
- **Euclidean Distance & Scaling**: Why unscaled features distort distance-based cluster boundaries.
- **The Elbow Method**: Using within-cluster sum of squares (Inertia) to select optimal $K$.
- **TF-IDF**: Balancing word frequency within documents against rarity across the corpus.
- **Ensemble Bagging**: How 100 decorrelated decision trees reduce variance and prevent overfitting.
- **Feature Importance**: Interpreting Gini impurity reduction to identify top sentiment drivers.


[Previous sprint](../sprint-05-supervised-ml/README.md) · [Next sprint](../sprint-07-neural-networks/README.md)
