<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&color=gradient&customColorList=2,4,12,20,24&height=200&section=header&text=Return%20Rate%20Engine&fontSize=45&fontColor=fff&animation=scaleIn&fontAlignY=40&desc=E-Commerce%20%7C%20India%20%7C%202024-25&descSize=18&descAlignY=62&descFontColor=cccccc" width="100%"/>

</div>

<br/>

<div align="center">

<table>
<tr>
<td align="center"><b>🏗️ Pipeline</b></td>
<td align="center"><b>📦 Dataset</b></td>
<td align="center"><b>🔢 Queries</b></td>
<td align="center"><b>📊 Dashboard</b></td>
<td align="center"><b>🇮🇳 Context</b></td>
</tr>
<tr>
<td align="center">End-to-End</td>
<td align="center">1,500 Orders</td>
<td align="center">19 SQL</td>
<td align="center">4 Pages</td>
<td align="center">Indian Market</td>
</tr>
</table>

</div>

<br/>

---

<div align="center">

## `[ THE MISSION ]`

</div>

**Every year, Indian e-commerce companies bleed revenue through product returns.** The real problem? Nobody knows *exactly* why.

This project is a complete investigative analytics pipeline — from raw Kaggle CSVs all the way to an interactive Power BI dashboard — built to answer one critical business question:

<div align="center">

### *"Which products, in which states, for which reasons — are customers returning the most?"*

</div>

---

<div align="center">

## `[ WHAT WAS DISCOVERED ]`

</div>

<div align="center">

```
╔══════════╦══════════════════════════════╦══════════════════════════════════╗
║  🔢 KPI  ║         Finding              ║          Business Impact         ║
╠══════════╬══════════════════════════════╬══════════════════════════════════╣
║  27.27%  ║  Overall return rate         ║  409 of 1,500 orders returned    ║
║  32.56%  ║  Clothing — highest risk     ║  Wrong size is the #1 driver     ║
║  43.33%  ║  Punjab — riskiest state     ║  Focus area for logistics        ║
║  30.81%  ║  Wrong size causes returns   ║  Fix size charts → save ⅓        ║
║  30.94%  ║  Festive season return rate  ║  vs 26.48% regular — Diwali!    ║
║ ₹52,930  ║  Annual revenue at risk      ║  At current 27% return rate      ║
║  ₹4,410  ║  Monthly savings possible    ║  If rate drops to 15%            ║
╚══════════╩══════════════════════════════╩══════════════════════════════════╝
```

</div>

---

<div align="center">

## `[ TECH STACK ]`

</div>

<div align="center">

![Python](https://img.shields.io/badge/-Python_3.11-05122A?style=for-the-badge&logo=python)&nbsp;
![Pandas](https://img.shields.io/badge/-Pandas-05122A?style=for-the-badge&logo=pandas)&nbsp;
![NumPy](https://img.shields.io/badge/-NumPy-05122A?style=for-the-badge&logo=numpy)&nbsp;
![openpyxl](https://img.shields.io/badge/-openpyxl-05122A?style=for-the-badge&logo=python)

![SQLite](https://img.shields.io/badge/-SQLite-05122A?style=for-the-badge&logo=sqlite)&nbsp;
![MySQL](https://img.shields.io/badge/-MySQL_8.0-05122A?style=for-the-badge&logo=mysql)&nbsp;
![Excel](https://img.shields.io/badge/-Microsoft_Excel-05122A?style=for-the-badge&logo=microsoftexcel)&nbsp;
![Power BI](https://img.shields.io/badge/-Power_BI-05122A?style=for-the-badge&logo=powerbi)

</div>

---

<div align="center">

## `[ THE DATA ]`

</div>

<div align="center">

| File | Rows | What It Contains |
|:---:|:---:|:---:|
| `List of Orders.csv` | 500 | Order ID · Date · Customer · State · City |
| `Order Details.csv` | 1,500 | Amount · Profit · Category · Sub-Category |
| `Sales target.csv` | 36 | Monthly category-wise sales targets |

</div>

> 💬 **On Return Data:** No Indian e-commerce company publicly releases return data. Return rates were engineered using real industry benchmarks from **IBEF India 2025** and **Bain & Company's *How India Shops Online 2026*** report — making this project as close to real-world as possible.

---

<div align="center">

## `[ THE PIPELINE ]`

</div>

```
 ┌──────────────────────────────────────────────────────────────────┐
 │  📥  INGEST        Load 3 CSVs · Fix date formats · Validate    │
 ├──────────────────────────────────────────────────────────────────┤
 │  🔧  TRANSFORM     Merge tables · Engineer 8 features            │
 │                    Return Flag · Return Reason · Price Bucket    │
 │                    Is Loss · Is Festive · City Tier · Margins    │
 ├──────────────────────────────────────────────────────────────────┤
 │  📤  LOAD          5 CSVs + SQLite DB exported                   │
 ├──────────────────────────────────────────────────────────────────┤
 │  🗄️  ANALYSE       12 SQLite + 19 MySQL queries                  │
 │                    Window Functions · JOINs · VIEWs · CASE WHEN  │
 ├──────────────────────────────────────────────────────────────────┤
 │  📋  VALIDATE      Excel Pivot · Conditional Formatting          │
 │                    What-If Model → ₹52,930 savings identified    │
 ├──────────────────────────────────────────────────────────────────┤
 │  📈  VISUALISE     Power BI · 4 pages · DAX · Geo Map · Slicers  │
 └──────────────────────────────────────────────────────────────────┘
```

---

<div align="center">

## `[ SQL — 19 QUERIES ]`

</div>

<details>
<summary><b>📂 Click to expand — SQLite Queries (DB Browser)</b></summary>

| # | Query | SQL Concept |
|---|---|---|
| Q1 | Overall KPIs | Aggregate Functions |
| Q2 | Return Rate by Category | GROUP BY · ORDER BY |
| Q3 | Return Rate by Sub-Category | Multi-level Grouping |
| Q4 | Root Cause Breakdown | `SUM() OVER()` Window Function |
| Q5 | Root Cause by Category | `PARTITION BY` Category |
| Q6 | Monthly Return Trend | Time-series Aggregation |
| Q7 | Return Rate by State | Geographic Rollup |
| Q8 | City Tier Comparison | `CASE WHEN` Classification |
| Q9 | Loss vs Profit Orders | Binary Correlation |
| Q10 | Festive vs Regular Season | Flag-based Segmentation |
| Q11 | Price Bucket Analysis | Range-based Grouping |
| Q12 ⭐ | High Risk Segments | Multi-dim Window Function |

</details>

<details>
<summary><b>📂 Click to expand — MySQL Queries (MySQL Workbench)</b></summary>

| # | Query | SQL Concept |
|---|---|---|
| Q1–Q12 | All SQLite queries | Same as above |
| Q13 | INNER JOIN — Basic | Multi-table JOIN |
| Q14 | JOIN + GROUP BY | State Revenue with JOIN |
| Q15 | JOIN + Category Profit | Profit Analysis |
| Q16 | CREATE VIEW | Reusable `return_summary` |
| Q17 | USE VIEW — High Risk | Query on VIEW |
| Q18 | USE VIEW — Summary | Category Aggregation |
| Q19 | Sales Target vs Actual | JOIN + CASE WHEN + Variance |

</details>

---

<div align="center">

## `[ POWER BI DASHBOARD ]`

</div>

<div align="center">

| Page | Title | Key Visual | Insight |
|:---:|---|---|---|
| 1️⃣ | Executive Overview | KPI Cards + Line Chart | Diwali spike 41.51% |
| 2️⃣ | Root Cause Analysis | Treemap + Bar Chart | Wrong size = 30.81% |
| 3️⃣ | State Scorecard | Table + Gradient Bars | Punjab 43.33% |
| 4️⃣ | Geo Heatmap | India Map + Bar Chart | Top 5 states = 58% |

</div>

**DAX Written:**
```dax
Return Rate %  =  DIVIDE(SUM([Return Flag]), COUNTROWS(orders), 0) * 100
MoM Change     =  Month-over-month return rate percentage change
Total Orders   =  COUNTROWS(orders)
Total Revenue  =  SUM(orders[Amount])
Total Returns  =  SUM(orders[Return Flag])
```

---

<div align="center">

## `[ PROJECT STRUCTURE ]`

</div>

```
ecommerce-return-rate-engine/
│
├── data/               ← Raw Kaggle CSV files (3 files)
├── scripts/            ← ETL pipeline
│   └── etl.py
├── sql/                ← Analysis queries
│   ├── queries.sql         (SQLite — Q1 to Q12)
│   └── mysql_queries.sql   (MySQL  — Q1 to Q19)
├── excel/              ← Spreadsheet deliverables
│   └── ecommerce_analysis.xlsx
├── output/             ← Auto-generated by etl.py
│   ├── orders_master.csv
│   ├── returned_orders.csv
│   ├── category_summary.csv
│   ├── state_summary.csv
│   └── ecommerce.db
├── powerbi/            ← Dashboard files
│   ├── dashboard.pbix
│   └── Dashboard.pdf
└── README.md
```

---

<div align="center">

## `[ QUICK START ]`

</div>

```bash
# Clone
git clone https://github.com/Piyush25800/ecommerce-return-rate-engine.git

# Install
pip install pandas numpy openpyxl

# Run ETL
python scripts/etl.py

# SQL → DB Browser → output/ecommerce.db → sql/queries.sql
# SQL → MySQL Workbench → ecommerce_db → sql/mysql_queries.sql
# Dashboard → Power BI Desktop → powerbi/dashboard.pbix
```

---

<div align="center">

## `[ REFERENCES ]`

- [Benroshan E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data)
- IBEF India E-Commerce & Retail Report 2025
- Bain & Company — *How India Shops Online 2026*
- Government of India — City Tier Classification

---

<br/>

**`< built by />`**

### Piyush Bhajikhaye
*B.Tech AI · JD College of Engineering · Nagpur*
*Targeting → Data Analyst · Data Science · Bengaluru*

<br/>

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/piyush-bhajikhaye)
&nbsp;
[![GitHub](https://img.shields.io/badge/GitHub-%23121011.svg?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Piyush25800)
&nbsp;
[![Portfolio](https://img.shields.io/badge/Portfolio-%236366f1.svg?style=for-the-badge&logo=vercel&logoColor=white)](https://portfolio.piyushbhajikhaye.workers.dev)

<br/>

*⭐ Star this repo if it helped you!*

<img src="https://capsule-render.vercel.app/api?type=venom&color=gradient&customColorList=2,4,12,20,24&height=100&section=footer&fontSize=1" width="100%"/>

</div>
