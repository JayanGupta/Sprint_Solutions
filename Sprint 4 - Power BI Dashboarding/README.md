# Sprint 4: Dashboarding the E-Commerce Dataset in Power BI (Goodreads)


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Data Dashboarding and Business Intelligence |
| **Live Session Duration** | 1.5 – 1.75 hours (90–105 minutes) |
| **Dataset** | `good_read.csv` (89,000+ raw books) / `goodreads_cleaned.csv` (25,000 curated books) |
| **Tools Required** | Microsoft Power BI Desktop (Free) |
| **Difficulty** | Beginner to Intermediate (Freshers) |

## 🎯 Project Mission
You are a **Business Intelligence Analyst at a Global Digital Publishing Platform**. Your executive leadership team wants to understand reader engagement, genre popularity, author performance, and publication trends to optimize their catalog acquisition strategy. 

You will build an **executive-ready, interactive Power BI Dashboard** using the Goodreads dataset.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint4_PowerBI_StepByStep_Guide.md` | Complete instructor walkthrough with UI clicks, DAX formulas, and canvas design |
| `data/goodreads_cleaned.csv` | Ready-to-load 25,000-row cleaned dataset optimized for smooth classroom performance |
| `data/good_read.csv` | Full raw 89,000-row scraped Goodreads dataset for ETL / Power Query practice |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `book_id` | Unique ID of the book | Whole Number |
| `title` | Title of the literary work | Text |
| `author` | Primary author name | Text |
| `rating` | Reader rating (1.00 – 5.00) | Decimal Number |
| `ratings_count` | Total cumulative ratings | Whole Number |
| `reviews_count` | Total textual written reviews | Whole Number |
| `pages` | Page count | Whole Number |
| `book_format` | Format (Paperback, Hardcover, Kindle, etc.) | Text |
| `publish_year` | Year first published | Whole Number |
| `genre` | Primary genre category | Text |

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–15 min | **Q1: Data Ingestion & Power Query** | Load CSV, audit datatypes, split delimiter columns, fix nulls |
| 15–30 min | **Q2: Data Modeling & Schema** | Star Schema theory, Fact vs Dimension, Dedicated Measure Table |
| 30–50 min | **Q3: DAX Measure Engineering** | `COUNTROWS`, `SUM`, `AVERAGE`, `DIVIDE`, `CALCULATE`, formatting |
| 50–70 min | **Q4–Q5: Executive Visuals** | Headline KPI summary cards, Clustered horizontal bar charts, Donut charts |
| 70–85 min | **Q6–Q7: Trend & Matrix Analysis** | Historical publishing line chart, Author leaderboard table, Scatter plot |
| 85–105 min | **Q8: Interactivity & Takeaways** | Slicers, cross-filtering, drill-throughs, business insights summary |

## 🚀 Setup Instructions
1. Download and install **Microsoft Power BI Desktop** (free from the Microsoft Store or powerbi.microsoft.com).
2. Open `Sprint4_PowerBI_StepByStep_Guide.md` and follow the guided milestone instructions step by step.
3. Import `data/goodreads_cleaned.csv` to build your interactive dashboard.

## 📌 Key DAX Formulas Practiced
- **Catalog Size**: `Total Books = COUNTROWS('goodreads_cleaned')`
- **Total Star Ratings**: `Total Ratings = SUM('goodreads_cleaned'[ratings_count])`
- **Catalog Average Rating**: `Average Rating = ROUND(AVERAGE('goodreads_cleaned'[rating]), 2)`
- **Elite Books Ratio**: `High Rated Book % = DIVIDE(CALCULATE(COUNTROWS('goodreads_cleaned'), 'goodreads_cleaned'[rating] >= 4.0), [Total Books], 0)`
