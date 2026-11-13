# Sprint 5: Supervised Machine Learning — Customer Churn & Revenue Prediction


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Supervised Machine Learning |
| **Live Session Duration** | 1.5 – 1.75 hours (90–105 minutes) |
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

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–10 min | **Q1: Data Loading & Audit** | Load CSV, audit shapes, nulls, target balance (retained vs churned) |
| 10–25 min | **Q2: Feature Engineering & Preprocessing** | One-Hot Encoding (`pd.get_dummies`), feature scaling theory (`StandardScaler`) |
| 25–35 min | **Q3: Train/Test Split** | Data partitioning (80/20), stratified splitting, preventing data leakage |
| 35–50 min | **Q4: Classification (Churn)** | Logistic Regression theory, Sigmoid activation, decision threshold |
| 50–65 min | **Q5: Classification Evaluation** | Confusion Matrix, Precision, Recall, F1-Score, ROC-AUC score |
| 65–75 min | **Q6: Regression (Revenue)** | Linear Regression model fitting, line of best fit |
| 75–85 min | **Q7: Regression Evaluation** | Mean Absolute Error (MAE), RMSE, and $R^2$ Score |
| 85–105 min | **Q8: Model Interpretation & Strategy** | Feature importance/coefficients, executive takeaways, ROI analysis |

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
