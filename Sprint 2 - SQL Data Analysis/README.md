# Sprint 2: Analyzing the E-Commerce Dataset in SQL (Swiggy Restaurants)


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Data Analysis with Databases |
| **Live Session Duration** | 1.5 – 1.75 hours |
| **Dataset** | `restaurants.csv` — 61,425 Swiggy restaurant listings across 500+ Indian cities |
| **Tools Required** | Python 3, Jupyter Notebook, SQLite (built-in) |
| **Difficulty** | Beginner (Freshers) |

## 🎯 Project Mission
You are a **Data Analyst at Swiggy**. The business team needs answers about restaurant performance, cuisine popularity, pricing strategy, and city-wise trends from 61,000+ restaurant listings.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint2_Solution_Simplified.ipynb` | Main solution notebook (SQL via SQLite) |
| `sprint2_queries.sql` | Standalone SQL queries file |
| `data/restaurants.csv` | Raw Swiggy restaurant dataset |
| `data/swiggy.db` | Generated SQLite database (created by notebook) |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `id` | Unique restaurant ID | Integer |
| `name` | Restaurant name | Text |
| `city` | City location | Text |
| `rating` | Customer rating (1.0 – 5.0) | Float |
| `rating_count` | Number of ratings | Integer |
| `cuisine` | Type of cuisine served | Text |
| `cost` | Cost for two (₹) | Integer |

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–10 min | **Q1: DB Setup** | CREATE TABLE, data types, primary keys |
| 10–20 min | **Q2: Data Loading** | Loading CSV into SQLite via pandas |
| 20–35 min | **Q3: Filtering** | WHERE, LIKE, IN, AND/OR |
| 35–50 min | **Q4: Aggregations** | GROUP BY, COUNT, AVG, SUM |
| 50–60 min | **Q5: HAVING** | Filtering groups after aggregation |
| 60–70 min | **Q6: Sorting** | ORDER BY, LIMIT, Top-N queries |
| 70–85 min | **Q7: Window Functions** | RANK(), ROW_NUMBER(), PARTITION BY |
| 85–105 min | **Q8: Export & Wrap-up** | Export results to CSV, key takeaways |

## 🚀 Setup Instructions
1. Ensure Python 3 and Jupyter Notebook are installed
2. Required packages: `pandas`, `sqlite3` (built-in)
3. Open `Sprint2_Solution_Simplified.ipynb` and run cells top-to-bottom

## 📌 Key SQL Concepts Covered
- DDL: `CREATE TABLE`, `DROP TABLE`
- DML: `SELECT`, `INSERT`, `WHERE`, `LIKE`, `IN`
- Aggregations: `GROUP BY`, `COUNT()`, `AVG()`, `SUM()`, `MIN()`, `MAX()`
- Filtering groups: `HAVING`
- Sorting: `ORDER BY ASC/DESC`, `LIMIT`
- Window Functions: `RANK()`, `ROW_NUMBER()`, `PARTITION BY`
