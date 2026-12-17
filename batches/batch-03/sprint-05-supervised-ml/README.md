# Batch 03 · Sprint 5 · Subscription profiles

[Notebook](Sprint5_Solution_Simplified.ipynb) · [Subscription profiles](data/customer_churn_revenue.csv) · [Requirements](../requirements.txt) · [Batch 03](../README.md)

Estimate annual revenue and classify churn using separate models.

## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Supervised Machine Learning |
| **Dataset** | `customer_churn_revenue.csv` (5,000 customer profiles) |
| **Tools Required** | Python 3, Jupyter Notebook, scikit-learn, pandas, seaborn, matplotlib |
| **Difficulty** | Intermediate (Freshers entering Machine Learning) |

## 🎯 Project Mission
You are a **Data Scientist at an E-Commerce Subscription Platform**. Customer acquisition costs 5x to 7x more than retention. Executive leadership needs your team to solve two fundamental business problems:

1. **Classification Task**: Predict which customers are likely to **Churn** (`churn = 1`), enabling the marketing team to offer targeted retention discounts before they leave.
2. **Regression Task**: Predict the customer's **Expected Annual Revenue** (`annual_revenue`), allowing the finance team to forecast corporate cash flows and prioritize VIP account management.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint5_Solution_Simplified.ipynb` | Executable solution notebook covering classification and regression workflows |
| `data/customer_churn_revenue.csv` | 5,000 synthetic customer transactional profiles with churn & revenue targets |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `customer_id` | Unique customer identifier | Text |
| `age` | Customer age (18 – 70) | Integer |
| `gender` | Male / Female | Categorical |
| `tenure_months` | Months subscribed with the platform | Integer |
| `contract_type` | Month-to-Month, One-Year, Two-Year | Categorical |
| `tech_support` | Active tech support coverage (Yes/No) | Categorical |
| `paperless_billing`| Paperless invoicing (Yes/No) | Categorical |
| `payment_method` | Electronic Check, Bank Transfer, Credit Card, etc. | Categorical |
| `monthly_charges` | Monthly recurring subscription charge (₹) | Float |
| `total_charges` | Cumulative historical charges paid (₹) | Float |
| `churn` | Target 1: Churn status (0 = Retained, 1 = Churned) | Binary (0/1) |
| `annual_revenue` | Target 2: Forecasted future annual spending (₹) | Continuous Float |

## 🚀 Setup Instructions
```bash
pip install pandas numpy scikit-learn matplotlib seaborn
```
Open `Sprint5_Solution_Simplified.ipynb` and run all cells sequentially.

## 📌 Key Machine Learning Concepts Covered
- **Feature Scaling**: Transforming features to zero mean and unit variance ($z = \frac{x - \mu}{\sigma}$).
- **One-Hot Encoding**: Representing multi-class categorical labels as binary dummy vectors.
- **Sigmoid Function**: Mapping linear combinations to class probabilities ($P = \frac{1}{1 + e^{-z}}$).
- **Confusion Matrix**: True Positives, False Positives, True Negatives, False Negatives.
- **Precision vs Recall Tradeoff**: When catching every churner matters more than precision.
- **$R^2$ Score**: Quantifying what percentage of revenue variance is explained by the model.


[Previous sprint](../sprint-04-power-bi/README.md) · [Next sprint](../sprint-06-unsupervised-ensemble/README.md)
