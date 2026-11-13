# Sprint 4: Step-by-Step Power BI Guide — Goodreads Book Analytics Dashboard

## 🎯 Project Mission
You are a **Business Intelligence Analyst at a Global Digital Publishing Platform**. Your executive leadership team wants to understand reader engagement, genre popularity, author performance, and publication trends to optimize their catalog acquisition strategy. 

You will build an **executive-ready, interactive Power BI Dashboard** using the Goodreads dataset (~25,000 to 89,000 books).

---

## 📊 End-to-End Business Intelligence Pipeline

![Workflow Pipeline Diagram](images/pipeline_diagram.png)


---

## 🗂️ Dataset Architecture
The clean dataset contains the following schema:

| Column Name | Data Type | Description | Sample Value |
|:---|:---|:---|:---|
| `book_id` | Whole Number | Unique identifier for each book | `230002` |
| `title` | Text | Title of the literary work | `"The Hunger Games"` |
| `author` | Text | Primary author name | `"Suzanne Collins"` |
| `rating` | Decimal Number | Average reader rating (1.00 – 5.00) | `4.32` |
| `ratings_count` | Whole Number | Cumulative number of star ratings | `6,375,000` |
| `reviews_count` | Whole Number | Total written text reviews | `172,000` |
| `pages` | Whole Number | Number of pages in standard edition | `374` |
| `book_format` | Text | Physical/digital edition format | `"Paperback"`, `"Hardcover"` |
| `publish_year` | Whole Number | Initial publication year | `2008` |
| `genre` | Text | Primary genre category | `"Young Adult"`, `"Fantasy"` |

*(Note: If loading the raw `good_read.csv`, follow the Power Query extraction steps in Q1 below).*

---

## Q1: Ingestion & Power Query Transformation

### Step 1: Open Power BI Desktop & Load Data
1. Launch **Power BI Desktop**.
2. Click **Get Data** on the Home Ribbon -> Select **Text/CSV**.
3. Navigate to `Sprint 4 - Power BI Dashboarding/data/` and choose:
   - `goodreads_cleaned.csv` (instant clean load), OR
   - `good_read.csv` (to practice Power Query transformations).
4. Click **Transform Data** (DO NOT click Load directly — always audit in Power Query).

### Step 2: Audit and Clean in Power Query Editor (If using raw CSV)
If loading raw `good_read.csv`, apply these transformation steps:
1. **Extract Ratings & Reviews**:
   - Select column `rat_rev` -> Go to **Add Column** -> **Column From Examples** -> **From Selection**.
   - Type example: For `66 ratings and 9 reviews`, type `66` -> Name column `Ratings_Count`.
   - Repeat for reviews: Type `9` -> Name column `Reviews_Count`.
   - Change data types to **Whole Number**.
2. **Extract Page Count**:
   - Select `page` -> **Transform** -> **Extract** -> **Text Between Delimiters** -> Start delimiter: `['` and End delimiter: ` pages`.
   - Rename to `Pages` -> Replace errors with `300` -> Change type to **Whole Number**.
3. **Extract Year**:
   - Select `year` -> **Extract** -> **Text Between Delimiters** -> Start delimiter `, ` and End delimiter: `']`.
   - Change type to **Whole Number**.
4. **Primary Author & Genre**:
   - `author_detail` -> **Split Column** by Delimiter `|` -> Keep the first column -> Rename to `Author`.
   - `genre` -> **Split Column** by Delimiter `,` -> Keep the first column -> Rename to `Genre`.
5. Click **Close & Apply** in the top-left corner.

---

## Q2: Data Modeling & Schema Design

For peak performance and clean DAX calculations, best practices recommend separating transactional facts from master dimensions.

### Step 1: Build the Dedicated Measures Table
Keeping all DAX calculations in a separate table keeps your model organized and clean:
1. In Power BI Home ribbon, click **Enter Data**.
2. Name the table: `_KeyMeasures`.
3. Rename `Column1` to `Placeholder`.
4. Click **Load**.

### Step 2: Create a Date / Year Dimension (Optional Star Schema Enhancement)
1. In the **Modeling** tab, click **New Table**.
2. Enter the DAX formula:
   ```dax
   Dim_Decade = 
   DATATABLE (
       "Decade", STRING,
       "Order", INTEGER,
       {
           {"1950 - 1979", 1},
           {"1980 - 1999", 2},
           {"2000 - 2009", 3},
           {"2010 - 2019", 4},
           {"2020 - Present", 5}
       }
   )
   ```

---

## Q3: Core DAX Measures (Business Calculations)

Right-click the `_KeyMeasures` table -> Select **New Measure** for each of the following:

### Measure 1: Total Catalog Titles
```dax
Total Books = COUNTROWS('goodreads_cleaned')
```
*Purpose*: Counts the total number of unique literary titles in the catalog.

### Measure 2: Cumulative Reader Ratings
```dax
Total Ratings = SUM('goodreads_cleaned'[ratings_count])
```
*Format*: Click Measure Tools -> Formatting -> Whole Number -> Check **1000 Separator (,)**.

### Measure 3: Cumulative Reader Written Reviews
```dax
Total Reviews = SUM('goodreads_cleaned'[reviews_count])
```

### Measure 4: Weighted Average Rating
```dax
Average Rating = ROUND(AVERAGE('goodreads_cleaned'[rating]), 2)
```

### Measure 5: High Rating Ratio (% of Books rated >= 4.0)
```dax
High Rated Book % = 
DIVIDE(
    CALCULATE(COUNTROWS('goodreads_cleaned'), 'goodreads_cleaned'[rating] >= 4.0),
    [Total Books],
    0
)
```
*Format*: Click Measure Tools -> Format as **Percentage (%)** with 1 decimal place.

### Measure 6: Review-to-Rating Engagement Velocity
```dax
Review Engagement Rate % = 
DIVIDE([Total Reviews], [Total Ratings], 0)
```
*Business Meaning*: What percentage of readers who leave a star rating take the time to write a detailed textual review?

---

## Q4: Executive KPI Cards (Top Banner Layout)

### Step 1: Canvas Background & Header
1. Click on the canvas -> In **Format Page**, set **Canvas Background** color to `#F4F6F9` (Light Slate Gray), Transparency `0%`.
2. Insert a **Text Box** across the top:
   - Text: `GOODREADS GLOBAL LITERARY INTELLIGENCE DASHBOARD`
   - Font: Segoe UI, Size 20pt, Bold, Color `#1E293B`.
   - Subtitle: `Executive Performance Overview: Catalog Health, Reader Engagement, & Genre Trends`.

### Step 2: Insert 4 KPI Cards
Insert 4 **Card** visuals side-by-side:
- **Card 1**: Field = `[Total Books]` -> Callout value: 20pt Bold -> Label: "Catalog Volume".
- **Card 2**: Field = `[Total Ratings]` -> Display units: **Millions (M)** -> Label: "Total Star Ratings".
- **Card 3**: Field = `[Average Rating]` -> Callout value: e.g. `3.92 / 5.0` -> Label: "Catalog Mean Rating".
- **Card 4**: Field = `[High Rated Book %]` -> Callout value: e.g. `45.8%` -> Label: "Elite Rated Titles (>= 4.0)".

---

## Q5: Genre & Content Breakdown Visuals

### Visual 1: Top 10 Genres by Book Volume (Horizontal Bar Chart)
1. Add a **Clustered Bar Chart**.
2. **Y-Axis**: `genre`.
3. **X-Axis**: `[Total Books]`.
4. **Filters Pane**: Filter `genre` -> Top N -> **Top 10** by `[Total Books]`.
5. **Data Colors**: Set bar color to `#2563EB` (Royal Blue).
6. **Data Labels**: Turn ON.
7. *Key Insight*: Which genres dominate the reading market? (Fiction, Romance, Fantasy, Young Adult).

### Visual 2: Book Format Share (Donut Chart)
1. Add a **Donut Chart**.
2. **Legend**: `book_format`.
3. **Values**: `[Total Books]`.
4. *Key Insight*: Compare physical copies (Paperback, Hardcover) versus digital (Kindle / E-book).

---

## Q6: Historical Trends & Evolution Over Time

### Visual 3: Publishing Velocity & Quality Trend (Line and Clustered Column Chart)
1. Add a **Line and Clustered Column Chart**.
2. **X-Axis**: `publish_year` (Filter year between 1980 and 2022).
3. **Column Y-Axis**: `[Total Books]` (Bar indicates number of publications).
4. **Line Y-Axis**: `[Average Rating]` (Trendline showing reader rating standards over time).
5. **Formatting**:
   - Column Color: `#93C5FD` (Soft Sky Blue).
   - Line Color: `#DC2626` (Crimson Red, Stroke width 3).
6. *Key Insight*: Did publishing explosions post-2000 dilute the average quality rating, or did reader engagement surge?

---

## Q7: Author Leaderboards & Reader Engagement Matrix

### Visual 4: Top 10 Most Read Authors (Matrix / Table)
1. Add a **Table** visual.
2. Add columns:
   - `author`
   - `[Total Books]`
   - `[Total Ratings]`
   - `[Average Rating]`
3. In **Filters Pane**, apply Top N -> Top 10 Authors by `[Total Ratings]`.
4. Turn on **Conditional Formatting** -> Data Bars on `Total Ratings` (Blue gradient) and Background Color on `Average Rating` (Green gradient).
5. *Top performers to highlight*: Stephen King, J.K. Rowling, Nora Roberts, Rick Riordan.

### Visual 5: Page Length vs. Reader Rating (Scatter Plot)
1. Add a **Scatter Chart**.
2. **Values**: `title`.
3. **X-Axis**: `pages` (Average or Sum).
4. **Y-Axis**: `rating`.
5. **Size**: `ratings_count`.
6. **Legend**: `genre`.
7. *Key Insight*: Do massive 800+ page epics get penalized with lower ratings, or do die-hard fans rate them higher? (Data reveals longer books often enjoy higher ratings due to dedicated readership).

---

## Q8: Interactivity, Slicers & Executive Business Takeaways

### Step 1: Add Interactive Slicers
1. **Genre Slicer**:
   - Field: `genre`
   - Slicer Settings: **Dropdown** with Multi-select with CTRL enabled.
2. **Publication Era Slicer**:
   - Field: `publish_year`
   - Slicer Settings: **Between (Slider)** from 1970 to 2024.
3. **Rating Tier Slicer**:
   - Create a calculated column:
     ```dax
     Rating Tier = 
     SWITCH(
         TRUE(),
         'goodreads_cleaned'[rating] >= 4.2, "⭐⭐⭐⭐⭐ Outstanding (4.2+)",
         'goodreads_cleaned'[rating] >= 3.8, "⭐⭐⭐⭐ Good (3.8 - 4.19)",
         'goodreads_cleaned'[rating] >= 3.4, "⭐⭐⭐ Average (3.4 - 3.79)",
         "⭐⭐ Below Average (< 3.4)"
     )
     ```
   - Add as a **Vertical List** slicer with clean radio checkboxes.

### Step 2: Final Executive Presentation & Key Takeaways
1. **Fiction & Fantasy Lead the Flywheel**: Fiction and Fantasy capture the highest volume of total reviews and ratings.
2. **The Sweet Spot for Page Count**: Optimal reader satisfaction occurs between 320 and 420 pages.
3. **Author Stickiness**: Prolific series authors drive exponential rating accumulation compared to standalone authors.

---

## 🏁 Teaching & Code-Along Timeline (90–105 Minutes)

| Timing | Focus Area | Learning Objective |
|:---|:---|:---|
| **00 – 15 min** | ETL & Power Query | Ingest CSV, handle dirty strings, types, and split columns |
| **15 – 30 min** | Data Modeling | Star schema concepts, Dimension vs Fact, Measure Table |
| **30 – 50 min** | DAX Measure Engineering | Calculate Aggregates, Divides, Calculate Filters, % Rates |
| **50 – 70 min** | Visual Building | KPI Cards, Bar Charts, Donut Charts, Line Trends |
| **70 – 85 min** | Advanced Analytics | Scatter Plots, Conditional Formatting, Matrices |
| **85 – 95 min** | Interactivity & Slicers | Cross-filtering, Slicer configuration, Sync slicers |
| **95 – 105 min** | Storytelling & Q&A | Executive review, business takeaways, student challenge |
