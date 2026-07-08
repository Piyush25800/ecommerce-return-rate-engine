<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=6,11,20&height=180&section=header&text=E-Commerce%20Return%20Rate%20Engine&fontSize=36&fontColor=fff&animation=twinkling&fontAlignY=32&desc=End-to-End%20Data%20Analytics%20Project%20%7C%20Python%20%C2%B7%20SQL%20%C2%B7%20Excel%20%C2%B7%20Power%20BI&descAlignY=55&descSize=16" width="100%"/>

# 🛒 E-Commerce Return Rate Root Cause Engine

**An end-to-end data analytics pipeline that identifies the root causes of product returns across 1,500+ real Indian e-commerce transactions.**

<p align="center">
  <a href="https://github.com/Piyush25800/ecommerce-return-engine" target="_blank">
    <img src="https://img.shields.io/badge/🔍 View Project-Explore Now-6366f1?style=for-the-badge&logoColor=white" alt="View Project"/>
  </a>
  &nbsp;
  <a href="./powerbi/Dashboard.pdf" target="_blank">
    <img src="https://img.shields.io/badge/📊 Dashboard-View PDF-F2C811?style=for-the-badge&logoColor=black" alt="Dashboard"/>
  </a>
</p>

<br/>

[![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://mysql.com/)
[![SQLite](https://img.shields.io/badge/SQLite-3.0-003B57?style=for-the-badge&logo=sqlite&logoColor=white)](https://sqlite.org/)
[![Excel](https://img.shields.io/badge/Microsoft_Excel-Advanced-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](https://microsoft.com/excel)
[![Power BI](https://img.shields.io/badge/Power_BI-2026-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Pandas](https://img.shields.io/badge/pandas-2.x-150458?style=for-the-badge&logo=pandas&logoColor=white)](https://pandas.pydata.org/)

<br/>

> *"Data is only as valuable as the decisions it enables."*
> *This project transforms raw Indian e-commerce data into actionable business insights — identifying exactly why customers return products and how much revenue can be saved.*

<br/>

</div>

---

## 📌 Problem Statement

E-commerce companies in India lose **crores of rupees** annually due to product returns. The challenge is not just tracking returns — it's understanding **why** they happen.

- Is it wrong sizing?
- Defective products?
- Poor product descriptions?
- Does it vary by state, city tier, category, or season?

**This project answers all of these questions** — by building a complete end-to-end analytics pipeline from raw CSV data to an interactive Power BI dashboard.

---

## 🎯 Project Objectives

- 🔍 Identify **top root causes** of product returns across categories and sub-categories
- 🗺️ Analyze **state-wise and city-tier-wise** return patterns across India
- 📅 Detect **seasonal spikes** in return rates — Diwali effect analysis
- 💡 Build an **interactive 4-page Power BI dashboard** for business decision-making
- 💰 Quantify **revenue savings potential** using What-If scenario modeling in Excel

---

## 📊 Key Findings

<div align="center">

| 🔢 Metric | 📈 Finding | 💡 Insight |
|---|---|---|
| Overall Return Rate | **27.27%** | 409 out of 1,500 orders returned |
| Highest Risk Category | **Clothing — 32.56%** | Wrong size is #1 driver |
| Highest Risk State | **Punjab — 43.33%** | Focus region for logistics |
| #1 Return Reason | **Wrong Size — 30.81%** | Fix size charts → save ⅓ returns |
| Diwali Effect | **30.94% vs 26.48%** | Festive season = higher returns |
| Revenue at Risk | **₹52,930 annually** | At current 27% return rate |
| Potential Monthly Saving | **₹4,410/month** | If rate reduced to 15% |

</div>

---

## 🏗️ Project Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    RAW DATA (Kaggle)                        │
│         List of Orders · Order Details · Sales Target       │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                   PYTHON ETL (etl.py)                       │
│   Load → Clean → Feature Engineer → Export                  │
│   pandas · numpy · openpyxl                                 │
└───────────┬────────────────────────────┬────────────────────┘
            │                            │
            ▼                            ▼
┌───────────────────┐        ┌───────────────────────┐
│   SQLite Database │        │    MySQL Database      │
│   DB Browser      │        │    MySQL Workbench     │
│   Q1 – Q12        │        │    Q1 – Q19            │
│   (12 queries)    │        │    + JOINs + VIEWs     │
└───────────┬───────┘        └───────────┬───────────┘
            │                            │
            └────────────┬───────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                  EXCEL ANALYSIS                             │
│   Pivot Table Validation · Conditional Formatting           │
│   What-If Scenario Model (₹52,930 savings identified)       │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│              POWER BI DASHBOARD (4 Pages)                   │
│   Executive Overview · Root Cause · State Scorecard         │
│   Geo Heatmap · DAX Measures · Slicers · Drill-through      │
└─────────────────────────────────────────────────────────────┘
```

---

## 🗂️ Dataset

<div align="center">

| 📁 Detail | ℹ️ Info |
|---|---|
| **Primary Source** | [Benroshan E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data) |
| **Files Used** | List of Orders.csv · Order Details.csv · Sales target.csv |
| **Original Rows** | 500 orders · 1,500 order items · 36 targets |
| **Final Dataset** | 1,500 rows · 20 columns after ETL |
| **Date Range** | April 2024 — March 2025 |
| **Geography** | 19 Indian states · Tier 1/2/3 cities |
| **Return Logic** | IBEF 2025 + Bain India *How India Shops Online 2026* |

</div>

> **Note:** Base dataset contains real Indian e-commerce transactions. Return columns were engineered using industry-standard benchmarks — Clothing: 27%, Electronics: 21%, Furniture: 7% — sourced from IBEF and Bain & Company reports. Dates shifted from 2018–19 to 2024–25 for relevance.

---

## 🐍 Phase 1 — Python ETL Pipeline

**📄 File:** `scripts/etl.py`

### What the Pipeline Does:

```python
Step 1 → Load 3 raw CSV files from Benroshan dataset
Step 2 → Fix mixed date formats (dd/mm/yyyy + dd-mm-yyyy)
Step 3 → Shift dates: 2018-19 → 2024-25 (DateOffset +6 years)
Step 4 → Merge Orders + Details on Order ID (1,500 rows)
Step 5 → Engineer 8 new features
Step 6 → Assign return flags using industry benchmarks
Step 7 → Add City Tier classification (Tier 1/2/3)
Step 8 → Export 5 output files + SQLite database
```

### 8 Engineered Features:

<div align="center">

| Feature | Logic | Purpose |
|---|---|---|
| `Return Flag` | Category-wise benchmark rates | Core target variable |
| `Return Reason` | Probability weights by category | Root cause analysis |
| `Price Bucket` | ₹0–200 / ₹200–500 / ₹500–1k / ₹1k+ | Price impact analysis |
| `Is Loss` | Profit < 0 → 1, else 0 | Loss-return correlation |
| `Is Festive` | Oct–Nov → 1 (Diwali season) | Seasonal analysis |
| `City Tier` | Tier 1/2/3 by city name | Geographic segmentation |
| `Profit Margin %` | (Profit / Amount) × 100 | Financial analysis |
| `Order Month/Quarter` | Extracted from Order Date | Time-series analysis |

</div>

### Output Files Generated:

```
output/
├── orders_master.csv       → Main cleaned dataset (1,500 rows · 20 cols)
├── returned_orders.csv     → Returned orders only (409 rows)
├── category_summary.csv    → Category-wise KPI summary (3 rows)
├── state_summary.csv       → State-wise return rates (19 rows)
└── ecommerce.db            → SQLite database (4 tables)
```

---

## 🗄️ Phase 2 — SQL Analysis

**📄 Files:** `sql/queries.sql` (SQLite) · `sql/mysql_queries.sql` (MySQL)

### 19 Queries Across Both Databases:

<div align="center">

| # | Query Name | Key Concept Used |
|---|---|---|
| Q1 | Overall KPIs | Aggregate Functions |
| Q2 | Return Rate by Category | GROUP BY · ORDER BY |
| Q3 | Return Rate by Sub-Category | Multi-level GROUP BY |
| Q4 | Root Cause Breakdown | Window Function — SUM() OVER() |
| Q5 | Root Cause by Category | PARTITION BY Category |
| Q6 | Monthly Return Trend | Time-series GROUP BY |
| Q7 | Return Rate by State | Geo-level Aggregation |
| Q8 | Return Rate by City Tier | CASE WHEN Classification |
| Q9 | Loss vs Profit Orders | CASE WHEN · Correlation |
| Q10 | Festive vs Regular Season | Binary Flag Analysis |
| Q11 | Price Bucket Analysis | Segment Comparison |
| Q12 ⭐ | High Risk Segments | Multi-dimension Window Function |
| Q13 | INNER JOIN — Basic | INNER JOIN across 2 tables |
| Q14 | JOIN + GROUP BY | State-wise Revenue with JOIN |
| Q15 | JOIN + Profit Analysis | Category profit by state |
| Q16 | CREATE VIEW | Reusable return_summary view |
| Q17 | USE VIEW — High Risk | Query on VIEW |
| Q18 | USE VIEW — Summary | Category aggregation on VIEW |
| Q19 | Sales Target vs Actual | JOIN + CASE WHEN + Variance |

</div>

### Advanced SQL Concepts Used:

```sql
-- Window Functions
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS Pct_Share
ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY Category), 2)

-- INNER JOIN across original tables
FROM `list of orders` o
INNER JOIN `order details` d ON o.`Order ID` = d.`Order ID`

-- CREATE VIEW for reusability
CREATE VIEW return_summary AS
SELECT Category, `Sub-Category`,
       ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2) AS Return_Rate_Pct
FROM orders GROUP BY Category, `Sub-Category`;

-- Sales Target vs Actual with CASE WHEN
CASE WHEN SUM(o.Amount) >= AVG(s.Target)
     THEN 'Target Achieved' ELSE 'Target Missed' END AS Status
```

---

## 📊 Phase 3 — Excel Analysis

**📄 File:** `excel/ecommerce_analysis.xlsx`

### 3 Deliverables:

#### 📋 Deliverable 1 — Pivot Table Validation
- Category-wise return rate cross-validated against SQL Query 2
- Data pipeline accuracy confirmed ✅

#### 🎨 Deliverable 2 — State Risk Report (Conditional Formatting)

```
🔴 Return Rate > 30%    →  HIGH RISK   (Punjab, Sikkim, Goa...)
🟡 Return Rate 20–30%   →  MEDIUM RISK (Maharashtra, West Bengal...)
🟢 Return Rate < 20%    →  SAFE        (Karnataka, Himachal Pradesh...)
```

#### 💡 Deliverable 3 — What-If Scenario Model

```
┌────────────────────────────────────────────┐
│    Current Return Rate  :  27.27%          │
│    Target Return Rate   :  15%  ← Adjustable│
│    Returns Reduced By   :  184 orders      │
│    Revenue Saved        :  ₹52,930/year    │
│    Monthly Saving       :  ₹4,410/month    │
└────────────────────────────────────────────┘
```

---

## 📈 Phase 4 — Power BI Dashboard

**📄 Files:** `powerbi/dashboard.pbix` · `powerbi/Dashboard.pdf`

### 4 Interactive Pages:

#### 🖥️ Page 1 — Executive Overview
> *"October 2024 spike (41.51%) coincides with Diwali season — festive orders return 30.94% vs 26.48% regular season"*

- 4 Bold KPI Cards — Total Orders · Returns · Return Rate % · Revenue
- Line Chart — Monthly return rate trend (Apr 2024 – Mar 2025)
- Bar Chart — Category risk (🔴 Clothing · 🟠 Electronics · 🟢 Furniture)
- Date Range Slicer

#### 🔍 Page 2 — Root Cause Analysis
> *"Wrong size causes 30.81% of all returns — improving size charts can reduce Clothing returns by ⅓"*

- Treemap — Return reasons by volume
- Clustered Bar Chart — Reason × Category breakdown
- Category Slicer (Tile style)

#### 🗺️ Page 3 — State Scorecard
> *"Punjab most at-risk state (43.33%) — Tier 3 cities return more than Tier 1 despite lower order volume"*

- Table — 19 states sorted by return rate with totals
- Bar Chart — Green → Red gradient conditional colors
- City Tier Slicer

#### 🌍 Page 4 — Geo Heatmap
> *"Top 5 states — Punjab, Sikkim, Goa, UP, Bihar — contribute 58% of total returns"*

- Filled Map — India state-wise return rate heatmap
- Bar Chart — State-wise ranked visualization
- Category Slicer

### DAX Measures Written:

```dax
Return Rate % =
DIVIDE(SUM(orders[Return Flag]), COUNTROWS(orders), 0) * 100

Total Orders = COUNTROWS(orders)

Total Returns = SUM(orders[Return Flag])

Total Revenue = SUM(orders[Amount])

MoM Change =
VAR CurrentRate = [Return Rate %]
VAR PreviousRate =
    CALCULATE([Return Rate %], DATEADD(orders[Order Date], -1, MONTH))
RETURN DIVIDE(CurrentRate - PreviousRate, PreviousRate, 0) * 100
```

---

## 🛠️ Tech Stack

<div align="center">

| 🔧 Tool | 📌 Version | 🎯 Usage |
|---|---|---|
| **Python** | 3.11 | ETL pipeline · Feature engineering |
| **pandas** | 2.x | Data cleaning · Transformation |
| **numpy** | 1.x | Statistical computations |
| **openpyxl** | 3.x | Automated Excel report generation |
| **SQLite** | 3.0 | Local DB · 12 analytical queries |
| **MySQL** | 8.0 | Production SQL · JOINs · VIEWs |
| **DB Browser** | Latest | SQLite GUI query tool |
| **MySQL Workbench** | 8.0 | MySQL GUI query tool |
| **Microsoft Excel** | 365 | Pivot tables · What-If model |
| **Power BI Desktop** | 2026 | 4-page interactive dashboard |

</div>

---

## 📁 Project Structure

```
ecommerce-return-engine/
│
├── 📂 data/
│   ├── List of Orders.csv          ← Raw Kaggle data
│   ├── Order Details.csv           ← Raw Kaggle data
│   └── Sales target.csv            ← Raw Kaggle data
│
├── 📂 scripts/
│   └── etl.py                      ← Main ETL pipeline (9 steps)
│
├── 📂 sql/
│   ├── queries.sql                 ← SQLite queries (Q1–Q12)
│   └── mysql_queries.sql           ← MySQL queries (Q1–Q19)
│
├── 📂 excel/
│   └── ecommerce_analysis.xlsx     ← 3 Excel deliverables
│
├── 📂 output/                      ← Auto-generated by etl.py
│   ├── orders_master.csv
│   ├── returned_orders.csv
│   ├── category_summary.csv
│   ├── state_summary.csv
│   └── ecommerce.db
│
├── 📂 powerbi/
│   ├── dashboard.pbix              ← Power BI source file
│   └── Dashboard.pdf               ← Exported PDF (all 4 pages)
│
└── 📄 README.md
```

---

## 🚀 How to Run This Project

### Step 1 — Clone the Repository

```bash
git clone https://github.com/Piyush25800/ecommerce-return-engine.git
cd ecommerce-return-engine
```

### Step 2 — Install Dependencies

```bash
pip install pandas numpy openpyxl
```

### Step 3 — Run ETL Pipeline

```bash
python scripts/etl.py
```

✅ Expected output:
```
STEP 1: Loading raw data...     Orders: 500 · Details: 1500
STEP 6: Return Rate...          27.27% overall
✅ ETL COMPLETE! → 5 files saved in output/
```

### Step 4 — Run SQL Queries

```bash
# SQLite → DB Browser for SQLite
Open output/ecommerce.db → Execute SQL → Run sql/queries.sql

# MySQL → MySQL Workbench
USE ecommerce_db → Run sql/mysql_queries.sql
```

### Step 5 — Open Power BI Dashboard

```
Open powerbi/dashboard.pbix in Power BI Desktop
```

---

## 📚 References & Data Sources

| Source | Used For |
|---|---|
| [Benroshan Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data) | Base transaction data |
| IBEF India Retail Report 2025 | Return rate benchmarks by category |
| Bain & Company — *How India Shops Online 2026* | Festive season + Tier city insights |
| Government of India — Urban Agglomeration Data | City tier classification |

---

## 👨‍💻 About the Author

<div align="center">

**Piyush Bhajikhaye**
B.Tech Artificial Intelligence · JD College of Engineering & Management, Nagpur
*Targeting Data Analyst & Data Science roles · Bengaluru preferred*

<br/>

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/piyush-bhajikhaye)
[![GitHub](https://img.shields.io/badge/GitHub-Follow-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Piyush25800)
[![Portfolio](https://img.shields.io/badge/Portfolio-Visit-6366f1?style=for-the-badge&logo=vercel&logoColor=white)](https://portfolio.piyushbhajikhaye.workers.dev)

</div>

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<div align="center">

**Built with ❤️ by Piyush Bhajikhaye**

*Data Analyst · AI Student · Analytics Enthusiast*

⭐ **If this project helped you, please give it a star!**

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=6,11,20&height=100&section=footer" width="100%"/>

</div>
