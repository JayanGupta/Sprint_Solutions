# Sprint 6: Unsupervised & Ensemble Learning — Customer Segmentation & Review Intelligence


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Unsupervised & Ensemble Learning and Other ML Techniques |
| **Live Session Duration** | 1.5 – 1.75 hours (90–105 minutes) |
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

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–12 min | **Q1: RFM Framework & Audit** | Understand Recency, Frequency, Monetary value distributions |
| 12–25 min | **Q2: Feature Scaling & Elbow Method** | Why scaling matters for Euclidean distance, inertia curve, optimal $K$ |
| 25–40 min | **Q3: K-Means Training & Visualization** | Train K-Means ($K=4$), scatter plot in 2D space |
| 40–55 min | **Q4: Cluster Personas & CRM Strategy** | Profiling clusters: VIP Champions, Loyal Regulars, At-Risk Shoppers |
| 55–68 min | **Q5: NLP & TF-IDF Vectorization** | Tokenization, stopwords, TF-IDF calculation, sparse matrices |
| 68–80 min | **Q6: Decision Tree vs Random Forest** | Theory of Bagging, bootstrapping, majority voting across 100 trees |
| 80–92 min | **Q7: Classification Evaluation** | Accuracy comparison, Confusion Matrix, Precision, Recall |
| 92–105 min | **Q8: Sentiment Keywords & Wrap-up** | Feature importances, top positive/negative words, commercial strategy |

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
