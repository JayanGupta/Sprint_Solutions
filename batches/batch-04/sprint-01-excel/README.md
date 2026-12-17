# Batch 04 · Sprint 1 · Myntra fashion listings

[Guide](Sprint1_Excel_StepByStep_Guide.md) · [Myntra fashion listings](data/myntra.xlsx) · [Setup](../SETUP.md) · [Batch 04](../README.md)

Calculate discounts and compare brands with PivotTables.

## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Foundation of Data Analysis with Excel |
| **Dataset** | `myntra.xlsx` — 24,324 Myntra product listings |
| **Tools Required** | Microsoft Excel / Google Sheets |
| **Difficulty** | Beginner (Freshers) |

## 🎯 Project Mission
You are a **Junior E-Commerce Analyst** at an online fashion retailer. Your manager has handed you a raw dataset of 24,000+ product listings scraped from Myntra. Your task is to clean, organize, and analyze this data **entirely in Excel** — no code required — and extract actionable business insights about pricing, discounts, brands, and customer ratings.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `data/myntra.xlsx` | Raw dataset — copy of the Myntra product listings |
| `Sprint1_Excel_StepByStep_Guide.md` | Detailed step-by-step Excel walkthrough (the main teaching document) |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `product_name` | Name of the product | Text |
| `brand_name` | Brand / manufacturer | Text |
| `rating` | Customer rating (0.0 – 5.0) | Number |
| `rating_count` | Number of ratings received | Number |
| `marked_price` | Original MRP (₹) | Number |
| `discounted_price` | Sale price after discount (₹) | Number |
| `sizes` | Available sizes (comma-separated) | Text |
| `product_link` | Myntra product URL slug | Text |


## 🚀 Setup Instructions
1. Copy `data/myntra.xlsx` to your working folder
2. Open in Microsoft Excel (or Google Sheets)
3. Follow `Sprint1_Excel_StepByStep_Guide.md` step by step

## 📌 Key Concepts Covered
- Data cleaning in Excel (removing blanks, fixing data types)
- Calculated columns and formulas (`IF`, `COUNTIF`, `AVERAGEIF`, `VLOOKUP`)
- Sorting and Filtering
- Pivot Tables for multi-dimensional analysis
- Charts and data visualization in Excel
- Business insight extraction from raw data


[Next sprint](../sprint-02-sql/README.md)
