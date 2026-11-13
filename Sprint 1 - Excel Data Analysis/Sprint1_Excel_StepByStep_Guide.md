# Sprint 1: Step-by-Step Excel Analysis Guide — Myntra E-Commerce Dataset

## 🎯 Project Mission
You are a **Junior E-Commerce Analyst** at an online fashion retailer. Your manager has handed you a raw dataset of **24,000+ product listings** from Myntra. Your task: clean, organize, and analyze this data **entirely in Excel** — no code required — and extract business insights about pricing, discounts, brands, and customer ratings.

---

## Data Overview Diagram

![Workflow Pipeline Diagram](images/pipeline_diagram.png)


---

## Q1: How do we load and explore raw data in Excel?

### Step 1: Open the Dataset
1. Open `data/myntra.xlsx` in Microsoft Excel
2. You should see **24,324 rows** and **8 columns** (A through H)

### Step 2: Freeze Panes for Easy Scrolling
1. Click on cell **A2** (first data row)
2. Go to **View** tab → Click **Freeze Panes** → Select **Freeze Top Row**
3. Now scroll down — the header row stays visible!

### Step 3: Understand the Columns
| Column | Header | What It Contains | Example |
|--------|--------|------------------|---------|
| A | `product_name` | Product title | "Slim Fit Casual Shirt" |
| B | `brand_name` | Brand name | "Greenfibre" |
| C | `rating` | Customer rating (0–5) | 4.3 |
| D | `rating_count` | Number of ratings | 150 |
| E | `marked_price` | Original MRP (₹) | 1699 |
| F | `discounted_price` | Sale price (₹) | 849 |
| G | `sizes` | Available sizes | "S,M,L,XL" |
| H | `product_link` | URL slug | "shirts/greenfibre/..." |

### Step 4: Quick Data Audit
- Select column C (`rating`) → Look at the **Status Bar** at the bottom
- Excel shows: **Average**, **Count**, **Sum** automatically
- Notice: Many products have `rating = 0` and `rating_count = 0` — these are unrated products

---

## Q2: How do we clean the data?

### Step 1: Create a "Working Copy" Sheet
1. Right-click the sheet tab → **Move or Copy** → Check **Create a copy**
2. Rename the new sheet to **"cleaned_data"**
3. All your work happens on this copy — the original stays safe!

### Step 2: Remove Unrated Products (rating = 0)
Products with 0 rating and 0 rating_count have never been reviewed — they add noise to our analysis.

1. Select the entire data range (Ctrl + A)
2. Go to **Data** tab → Click **Filter** (adds dropdown arrows to headers)
3. Click the dropdown on column C (`rating`) → Uncheck **0** → Click OK
4. You'll see only rated products. Select all visible filtered rows (Ctrl + Shift + End)
5. **Alternative easier method**: 
   - Sort by `rating` column (ascending)
   - Select all rows where `rating = 0` 
   - Right-click → **Delete Row**
   - This should remove roughly ~2,700 unrated products

### Step 3: Check for Blank Cells
1. Press **Ctrl + G** (Go To) → Click **Special** → Select **Blanks** → OK
2. This highlights any empty cells
3. If found in rating/price columns, fill with appropriate values or delete those rows

> **Note**: After cleaning, you should have approximately **21,600 rows** of rated products.

---

## Q3: How do we create calculated columns (Feature Engineering)?

### Step 1: Add "Discount %" Column (Column I)
1. In cell **I1**, type: `discount_%`
2. In cell **I2**, enter the formula:
```
=((E2-F2)/E2)*100
```
3. This calculates: `(Marked Price - Discounted Price) / Marked Price × 100`
4. Double-click the fill handle (small square at bottom-right of cell) to apply to all rows
5. Format the column as **Number** with 1 decimal place

### Step 2: Add "Product Category" Column (Column J)
We'll extract the category from the `product_link` column (the first word before the "/" slash).

1. In cell **J1**, type: `product_category`
2. In cell **J2**, enter:
```
=LEFT(H2, FIND("/", H2) - 1)
```
3. This extracts everything before the first "/" in the product link
4. Double-click fill handle to apply to all rows

### Step 3: Add "Revenue Estimate" Column (Column K)
1. In cell **K1**, type: `revenue_estimate`
2. In cell **K2**, enter:
```
=F2*D2
```
3. This multiplies `discounted_price × rating_count` as a proxy for revenue
4. Apply to all rows

### Step 4: Add "Discount Bucket" Column (Column L)
Categorize discount levels for easier analysis:

1. In cell **L1**, type: `discount_bucket`
2. In cell **L2**, enter:
```
=IF(I2=0, "No Discount", IF(I2<=20, "Low (1-20%)", IF(I2<=50, "Medium (21-50%)", "High (51%+)")))
```
3. Apply to all rows

---

## Q4: How do we sort, filter, and apply conditional formatting?

### Step 1: Sort by Rating (Descending)
1. Click any cell in the `rating` column
2. Go to **Data** tab → Click **Sort Largest to Smallest** (Z→A icon)
3. Now the top-rated products appear first

### Step 2: Multi-Level Sort
1. **Data** tab → **Sort** → Add levels:
   - **Level 1**: `brand_name` (A to Z)
   - **Level 2**: `rating` (Largest to Smallest)
2. Click OK — products are now grouped by brand, highest-rated first

### Step 3: Apply Conditional Formatting to Ratings
1. Select the entire `rating` column (C2:C24325)
2. **Home** tab → **Conditional Formatting** → **Color Scales**
3. Choose the **Green - Yellow - Red** color scale
4. Now high ratings are green, low ratings are red — instant visual insight!

### Step 4: Highlight High-Discount Products
1. Select the `discount_%` column
2. **Conditional Formatting** → **Highlight Cells Rules** → **Greater Than**
3. Enter **50** → Choose **Light Red Fill with Dark Red Text**
4. All products with >50% discount are now highlighted

---

## Q5: How do we use key Excel formulas for analysis?

### Create an "Analysis" Sheet
Create a new sheet called **"analysis"** where we'll put all our formula-based insights.

### Formula 1: COUNTIF — Count Products per Brand
```
=COUNTIF(cleaned_data!B:B, "Roadster")
```
> Counts how many Roadster products exist in the dataset

### Formula 2: AVERAGEIF — Average Price per Brand
```
=AVERAGEIF(cleaned_data!B:B, "Roadster", cleaned_data!F:F)
```
> Average discounted price for Roadster products

### Formula 3: SUMIF — Total Estimated Revenue per Brand
```
=SUMIF(cleaned_data!B:B, "Roadster", cleaned_data!K:K)
```
> Sum of revenue estimates for Roadster

### Formula 4: COUNTIFS — Count Premium High-Rated Products
```
=COUNTIFS(cleaned_data!F:F, ">1000", cleaned_data!C:C, ">=4")
```
> Products priced above ₹1000 AND rated 4+

### Formula 5: AVERAGEIFS — Avg Rating for Discounted Products
```
=AVERAGEIFS(cleaned_data!C:C, cleaned_data!I:I, ">20", cleaned_data!D:D, ">10")
```
> Average rating for products with >20% discount and more than 10 reviews

### Build a Quick Summary Table:
| Metric | Formula | Description |
|--------|---------|-------------|
| Total Products | `=COUNTA(cleaned_data!A:A)-1` | Count all products |
| Total Brands | `=SUMPRODUCT(1/COUNTIF(cleaned_data!B2:B21607, cleaned_data!B2:B21607))` | Unique brand count |
| Avg Rating | `=AVERAGE(cleaned_data!C:C)` | Overall average rating |
| Avg Discount % | `=AVERAGE(cleaned_data!I:I)` | Overall average discount |
| Max Price | `=MAX(cleaned_data!E:E)` | Most expensive product (MRP) |
| Min Price | `=MIN(cleaned_data!F:F)` | Cheapest product (sale price) |

---

## Q6: How do we build Pivot Tables for multi-dimensional analysis?

### Pivot Table 1: Brand-Level Analysis
1. Select your cleaned data range (including headers)
2. Go to **Insert** tab → **PivotTable** → **New Worksheet** → OK
3. Rename the sheet to **"brand_pivot"**
4. Drag fields:
   - **Rows**: `brand_name`
   - **Values**: 
     - `product_name` → Summarize by **Count** (Number of Products)
     - `rating` → Summarize by **Average** (Avg Rating)
     - `discounted_price` → Summarize by **Average** (Avg Price)
     - `revenue_estimate` → Summarize by **Sum** (Total Revenue)
5. Sort by **Sum of revenue_estimate** (Descending) to see top brands

### Pivot Table 2: Category-Level Analysis
1. Create another PivotTable on a new sheet called **"category_pivot"**
2. Drag fields:
   - **Rows**: `product_category`
   - **Values**:
     - `product_name` → **Count**
     - `rating` → **Average**
     - `discount_%` → **Average**
     - `discounted_price` → **Average**

### Pivot Table 3: Brand × Category Cross-Tab
1. Create another PivotTable:
   - **Rows**: `brand_name`
   - **Columns**: `product_category`
   - **Values**: `product_name` → **Count**
2. This reveals which brands dominate which product categories

### Pivot Table 4: Discount Bucket Analysis
1. Create another PivotTable:
   - **Rows**: `discount_bucket`
   - **Values**:
     - `product_name` → **Count**
     - `rating` → **Average**
     - `rating_count` → **Average**
2. **Key Insight**: Do higher discounts lead to more ratings/reviews?

---

## Q7: How do we create charts and visualizations?

### Chart 1: Top 10 Brands by Number of Products (Bar Chart)
1. From the brand_pivot, copy the top 10 brands and their product counts to a small range
2. Select the data → **Insert** → **Bar Chart** → **Clustered Bar**
3. Title: **"Top 10 Brands by Product Count"**
4. Format: Add data labels, choose a professional color scheme

### Chart 2: Average Price by Category (Column Chart)
1. From category_pivot, copy category names and average prices
2. Select → **Insert** → **Column Chart** → **Clustered Column**
3. Title: **"Average Discounted Price by Product Category"**

### Chart 3: Discount Bucket Distribution (Pie Chart)
1. From discount bucket pivot, copy bucket names and counts
2. Select → **Insert** → **Pie Chart** → **2-D Pie**
3. Title: **"Product Distribution by Discount Level"**
4. Add percentage labels (**Chart Design** → **Add Chart Element** → **Data Labels** → **Percentage**)

### Chart 4: Rating Distribution (Histogram)
1. Select the `rating` column from cleaned data
2. **Insert** → **Statistical Chart** → **Histogram**
3. Title: **"Customer Rating Distribution"**
4. Right-click bins → **Format Axis** → Set bin width to **0.5**

### Pro Tips for Chart Formatting:
- Remove gridlines for a cleaner look
- Use consistent colors across all charts
- Add axis labels with units (₹ for prices)
- Right-click chart → **Move Chart** → **New Sheet** for a full-page view

---

## Q8: What are the key business insights and recommendations?

### Create a Summary Dashboard Sheet
Create a final sheet called **"dashboard"** with your key findings:

### Key Insights to Highlight:
1. **Brand Concentration**: The top 10 brands account for approximately X% of all products — a highly concentrated marketplace
2. **Discount Strategy**: Products in the "Medium Discount (21-50%)" bucket tend to have the highest average ratings, suggesting optimal pricing psychology
3. **Category Price Gaps**: Categories like watches and bags command significantly higher prices than basic apparel
4. **Rating-Revenue Correlation**: Brands with higher average ratings tend to generate more estimated revenue
5. **Size Availability**: Products offering more size options (S through XXL) tend to have higher rating counts, suggesting broader audience appeal

### Business Recommendations:
- **For Marketing**: Focus promotional spend on top-performing brands in high-margin categories
- **For Pricing**: The sweet spot for discounts appears to be 20-50% — deeper discounts don't proportionally increase engagement
- **For Inventory**: Categories with high average ratings but low product counts represent expansion opportunities
- **For Quality**: Brands with ratings below 3.5 should be flagged for quality review before next season's buying decisions

---

## Summary & Key Takeaways

- **Data Loading**: Opened and explored a 24K-row real-world e-commerce dataset
- **Cleaning**: Removed unrated products and fixed data quality issues
- **Feature Engineering**: Created Discount %, Product Category, Revenue Estimate, and Discount Bucket columns using Excel formulas
- **Formulas**: Applied COUNTIF, AVERAGEIF, SUMIF, COUNTIFS for targeted analysis
- **Pivot Tables**: Built multi-dimensional brand, category, and discount analyses
- **Visualization**: Created bar charts, pie charts, column charts, and histograms
- **Business Insights**: Extracted 5 actionable recommendations for marketing, pricing, and inventory teams
