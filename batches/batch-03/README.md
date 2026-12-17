# Batch 3 — Revised 12-sprint Data Science curriculum

Twelve sprints and twelve project-based live sessions, ending with deep learning. No Prompt Engineering, RAG, Agentic AI, or LLM fine-tuning sessions are included.

This follows the revised sequence supplied for the next cohort. The proposed Sprint 12 live project is Review Sentiment Analysis. Release dates and live-session dates are TBD for all twelve sprints.

| Sprint / session | Self-paced content | Live project class | Material status |
| --- | --- | --- | --- |
| [1](sprint-01-excel/README.md) | Foundations of Data Analysis with Excel | Analyzing the E-Commerce Dataset in Excel | Existing solution available |
| [2](sprint-02-sql/README.md) | Data Analysis with Databases and SQL | Analyzing the E-Commerce Dataset in SQL | Existing solution available |
| [3](sprint-03-python-fundamentals/README.md) | Python Fundamentals and Programming | Building an E-Commerce Data Processing System in Python | New implementation required |
| [4](sprint-04-python-eda/README.md) | Data Cleaning, Exploratory Data Analysis and Visualization with Python | Cleaning and Analyzing the E-Commerce Dataset in Python | Retail adaptation required |
| [5](sprint-05-power-bi/README.md) | Data Dashboarding and Business Intelligence | Building an Interactive E-Commerce Dashboard in Power BI | Retail adaptation required |
| [6](sprint-06-regression/README.md) | Supervised Machine Learning – Regression | E-Commerce Revenue Prediction | Existing regression branch available |
| [7](sprint-07-classification/README.md) | Supervised Machine Learning – Classification | Customer Churn Prediction | Existing classification branch available |
| [8](sprint-08-segmentation/README.md) | Unsupervised Machine Learning | Customer Segmentation and Profiling | Existing clustering branch available |
| [9](sprint-09-ensembles/README.md) | Ensemble Learning, Model Evaluation and Optimization | Customer Churn Prediction Using Ensemble Models | Churn adaptation required |
| [10](sprint-10-ann/README.md) | Neural Network Fundamentals and Artificial Neural Networks (ANN) | Customer Purchase Prediction Using Neural Networks | New target and adaptation required |
| [11](sprint-11-cnn/README.md) | Deep Learning – Convolutional Neural Networks (CNN) | Apple Grade Classifier | Image dataset and CNN required |
| [12](sprint-12-rnn-lstm-gru/README.md) | Deep Learning – Recurrent Neural Networks (RNN, LSTM and GRU) | Review Sentiment Analysis | Recurrent models required |

Each sprint link opens a teaching brief with scope, source material, project tasks, and an expected deliverable. A brief is not a new executable solution. Read the [content mapping and preparation gaps](CONTENT_MAPPING.md) before scheduling the sessions.

Sprints 3–5 can share the existing Sneaker Sales retail data: standard-library processing, pandas cleaning/EDA, then Power BI reporting. The source Python and BI guides use IMDb and Goodreads respectively, so those techniques need retail-specific adaptation. The customer ML, segmentation, apple, and review projects use their own domain datasets rather than claiming a single common data source.

ANN purchase prediction needs a valid purchase-labeled dataset; CNN apple grading needs images; recurrent sentiment analysis needs new RNN/LSTM/GRU model implementations. These are explicit preparation requirements.

Open linked notebooks in their original folders and run their prerequisite cells there. This preserves relative `data/...` paths. Use a separate working copy when adapting a shared solution for this batch.

[All batches](../README.md) · [Repository home](../../README.md)
