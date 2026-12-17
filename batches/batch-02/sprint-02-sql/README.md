# Batch 02 · Sprint 2 · Swiggy restaurants

[Notebook](Sprint2_Solution_Simplified.ipynb) · [Swiggy restaurants](data/restaurants.csv) · [Requirements](../requirements.txt) · [Batch 02](../README.md)

Build a SQLite database, then export a city summary and restaurant rankings.

## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Data Analysis with Databases |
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


[Previous sprint](../sprint-01-excel/README.md) · [Next sprint](../sprint-03-python-eda/README.md)
