<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&color=gradient&customColorList=0,2,2,5,30&height=200&section=header&text=Return%20Rate%20Engine&fontSize=50&fontColor=fff&animation=twinkling&fontAlignY=40&desc=🛒%20E-Commerce%20Root%20Cause%20Analytics%20%7C%20India%202024–25&descAlignY=62&descSize=16" width="100%"/>

</div>

<br/>

<div align="center">

<img src="https://img.shields.io/badge/🏆_Project_Type-End%20to%20End-FF6B6B?style=for-the-badge"/>
<img src="https://img.shields.io/badge/📍_Domain-E--Commerce%20Analytics-4ECDC4?style=for-the-badge"/>
<img src="https://img.shields.io/badge/📅_Year-2024--25-45B7D1?style=for-the-badge"/>
<img src="https://img.shields.io/badge/✅_Status-Completed-96CEB4?style=for-the-badge"/>

</div>

<br/>

<div align="center">

```
 ██████╗ ███████╗████████╗██╗   ██╗██████╗ ███╗   ██╗    ██████╗  █████╗ ████████╗███████╗
 ██╔══██╗██╔════╝╚══██╔══╝██║   ██║██╔══██╗████╗  ██║    ██╔══██╗██╔══██╗╚══██╔══╝██╔════╝
 ██████╔╝█████╗     ██║   ██║   ██║██████╔╝██╔██╗ ██║    ██████╔╝███████║   ██║   █████╗  
 ██╔══██╗██╔══╝     ██║   ██║   ██║██╔══██╗██║╚██╗██║    ██╔══██╗██╔══██║   ██║   ██╔══╝  
 ██║  ██║███████╗   ██║   ╚██████╔╝██║  ██║██║ ╚████║    ██║  ██║██║  ██║   ██║   ███████╗
 ╚═╝  ╚═╝╚══════╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝    ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚══════╝
```

*1,500 Orders · 19 SQL Queries · 4-Page Power BI Dashboard · ₹52,930 Revenue Savings Identified*

</div>

---

<br/>

## 🔥 Why This Project Exists

<table>
<tr>
<td width="60%">

Indian e-commerce companies lose **crores annually** to product returns. The problem isn't the returns themselves — it's not knowing **why** they happen.

This project builds a **complete analytics pipeline** that goes from raw CSV files to an interactive Power BI dashboard — identifying the exact root causes of returns across categories, states, city tiers, and seasons.

**The result?** A data-driven answer to: *"What needs to change to stop losing money on returns?"*

</td>
<td width="40%">

```
📦 1,500   total orders analyzed
🔄 409     returns identified  
📍 19      Indian states mapped
🗓️  12      months of data
🔍 7       return reasons found
💰 ₹52,930 annual loss quantified
```

</td>
</tr>
</table>

---

<br/>

## ⚡ Tech Stack

<div align="center">

<table>
<tr>
<th>🐍 Python</th>
<th>🗄️ SQL</th>
<th>📊 Excel</th>
<th>📈 Power BI</th>
</tr>
<tr>
<td align="center">

![Python](https://img.shields.io/badge/3.11-3776AB?style=flat-square&logo=python&logoColor=white)<br/>
![Pandas](https://img.shields.io/badge/pandas-150458?style=flat-square&logo=pandas&logoColor=white)<br/>
![NumPy](https://img.shields.io/badge/numpy-013243?style=flat-square&logo=numpy&logoColor=white)<br/>
![openpyxl](https://img.shields.io/badge/openpyxl-green?style=flat-square)

</td>
<td align="center">

![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)<br/>
![MySQL](https://img.shields.io/badge/MySQL_8.0-4479A1?style=flat-square&logo=mysql&logoColor=white)<br/>
![DB Browser](https://img.shields.io/badge/DB_Browser-grey?style=flat-square)<br/>
![Workbench](https://img.shields.io/badge/Workbench-4479A1?style=flat-square&logo=mysql&logoColor=white)

</td>
<td align="center">

![Excel](https://img.shields.io/badge/Microsoft_365-217346?style=flat-square&logo=microsoftexcel&logoColor=white)<br/>
Pivot Tables<br/>
Conditional Formatting<br/>
What-If Model

</td>
<td align="center">

![Power BI](https://img.shields.io/badge/Power_BI_2026-F2C811?style=flat-square&logo=powerbi&logoColor=black)<br/>
DAX Measures<br/>
Geo Heatmap<br/>
Drill-through

</td>
</tr>
</table>

</div>

---

<br/>

## 🗂️ Dataset

<div align="center">

| | Details |
|:---:|---|
| 📌 **Source** | [Benroshan E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data) |
| 📁 **Files** | `List of Orders.csv` · `Order Details.csv` · `Sales target.csv` |
| 🗓️ **Period** | April 2024 — March 2025 |
| 🌍 **Geography** | 19 Indian States · Tier 1/2/3 Cities |
| 📊 **Return Logic** | IBEF 2025 + Bain *How India Shops Online 2026* |

</div>

> 💡 **Transparency Note:** No Indian e-commerce company publicly shares return data. Return rates were engineered using real industry benchmarks — Clothing 27%, Electronics 21%, Furniture 7% — cited from IBEF and Bain & Company reports.

---

<br/>

## 🏗️ Project Pipeline

<div align="center">

```
                    ╔══════════════════════╗
                    ║   📁 RAW CSV DATA    ║
                    ║   (Kaggle — Kaggle)  ║
                    ╚══════════╦═══════════╝
                               ║
                               ▼
                    ╔══════════════════════╗
                    ║  🐍 PYTHON ETL       ║
                    ║                      ║
                    ║  → Fix date formats  ║
                    ║  → Merge 2 tables    ║
                    ║  → Engineer 8 cols   ║
                    ║  → Add return logic  ║
                    ║  → Export 5 files    ║
                    ╚══════════╦═══════════╝
                               ║
                 ╔═════════════╩══════════════╗
                 ▼                            ▼
      ╔════════════════════╗      ╔══════════════════════╗
      ║  🗄️ SQLite         ║      ║  🗄️ MySQL            ║
      ║  DB Browser        ║      ║  MySQL Workbench      ║
      ║  Q1 – Q12          ║      ║  Q1 – Q19             ║
      ║  Core Analysis     ║      ║  JOINs · VIEWs        ║
      ╚════════════════════╝      ╚══════════════════════╝
                 ╚═════════════╦══════════════╝
                               ▼
                    ╔══════════════════════╗
                    ║  📊 EXCEL ANALYSIS   ║
                    ║                      ║
                    ║  → Pivot Validation  ║
                    ║  → Risk Color Map    ║
                    ║  → What-If Model     ║
                    ╚══════════╦═══════════╝
                               ║
                               ▼
                    ╔══════════════════════╗
                    ║  📈 POWER BI (4 PG)  ║
                    ║                      ║
                    ║  → Executive KPIs    ║
                    ║  → Root Cause        ║
                    ║  → State Scorecard   ║
                    ║  → Geo Heatmap       ║
                    ╚══════════════════════╝
```

</div>

---

<br/>

## 🐍 Phase 1 — Python ETL

**`scripts/etl.py`** — 9-step automated pipeline

<details>
<summary><b>📋 Click to see all 8 engineered features</b></summary>

<br/>

| Feature | Logic | Business Use |
|---|---|---|
| `Return Flag` | Category benchmark rates | Core return indicator |
| `Return Reason` | Probability weights per category | Root cause tagging |
| `Price Bucket` | ₹0-200 / ₹200-500 / ₹500-1k / ₹1k+ | Price-return correlation |
| `Is Loss` | Profit < 0 → 1 | Loss-return correlation |
| `Is Festive` | Oct & Nov → 1 | Diwali season detection |
| `City Tier` | Tier 1 / Tier 2 / Tier 3 | Geographic segmentation |
| `Profit Margin %` | (Profit ÷ Amount) × 100 | Financial health |
| `Order Month` | From Order Date | Time-series analysis |

</details>

<br/>

**Output files auto-generated:**

```bash
output/
├── orders_master.csv       # 1,500 rows · 20 cols → Power BI input
├── returned_orders.csv     # 409 returned orders only
├── category_summary.csv    # 3-row category KPI table
├── state_summary.csv       # 19-row state return rates
└── ecommerce.db            # SQLite database (4 tables)
```

---

<br/>

## 🗄️ Phase 2 — SQL Analysis

**`sql/queries.sql`** (SQLite) · **`sql/mysql_queries.sql`** (MySQL)

<details>
<summary><b>📋 Click to see all 19 queries</b></summary>

<br/>

| # | Query | SQL Concept |
|:---:|---|:---:|
| Q1 | Overall KPIs | `COUNT · SUM · AVG` |
| Q2 | Return Rate by Category | `GROUP BY · ORDER BY` |
| Q3 | Return Rate by Sub-Category | `Multi-level GROUP BY` |
| Q4 | Root Cause Breakdown | `SUM() OVER()` |
| Q5 | Root Cause by Category | `PARTITION BY` |
| Q6 | Monthly Return Trend | `Time-series` |
| Q7 | Return Rate by State | `Geo Aggregation` |
| Q8 | City Tier Comparison | `CASE WHEN` |
| Q9 | Loss vs Profit Orders | `Binary Flag Analysis` |
| Q10 | Festive vs Regular Season | `Conditional Grouping` |
| Q11 | Price Bucket Analysis | `Segment Analysis` |
| Q12 ⭐ | High Risk Segments | `Multi-dim Window Function` |
| Q13 | JOIN — Basic | `INNER JOIN` |
| Q14 | JOIN + Revenue by State | `JOIN + GROUP BY` |
| Q15 | JOIN + Profit by Category | `JOIN + Aggregation` |
| Q16 | CREATE VIEW | `Reusable View` |
| Q17 | USE VIEW — High Risk | `Query on View` |
| Q18 | USE VIEW — Summary | `Aggregation on View` |
| Q19 | Sales Target vs Actual | `JOIN + CASE WHEN` |

</details>

---

<br/>

## 📊 Phase 3 — Excel

**`excel/ecommerce_analysis.xlsx`** — 3 worksheets

<div align="center">

<table>
<tr>
<td align="center" width="33%">

**📋 Sheet 1**
Pivot Table Validation
Cross-checks SQL Query 2
Data accuracy confirmed ✅

</td>
<td align="center" width="33%">

**🎨 Sheet 2**
State Risk Report
🔴 > 30% High Risk
🟡 20–30% Medium
🟢 < 20% Safe

</td>
<td align="center" width="33%">

**💡 Sheet 3**
What-If Model
Target: 15% return rate
Saves ₹52,930/year
= ₹4,410/month

</td>
</tr>
</table>

</div>

---

<br/>

## 📈 Phase 4 — Power BI Dashboard

**`powerbi/dashboard.pbix`** · **`powerbi/Dashboard.pdf`**

<div align="center">

<table>
<tr>
<th>Page</th>
<th>Visuals</th>
<th>Key Insight</th>
</tr>
<tr>
<td>🖥️ Executive Overview</td>
<td>4 KPI Cards · Line Chart · Bar Chart · Date Slicer</td>
<td>Oct 2024 spike 41.51% — Diwali effect</td>
</tr>
<tr>
<td>🔍 Root Cause Analysis</td>
<td>Treemap · Clustered Bar · Category Slicer</td>
<td>Wrong size = 30.81% of all returns</td>
</tr>
<tr>
<td>🗺️ State Scorecard</td>
<td>Table · Gradient Bar Chart · Tier Slicer</td>
<td>Punjab 43.33% — Tier 3 > Tier 1 returns</td>
</tr>
<tr>
<td>🌍 Geo Heatmap</td>
<td>India Filled Map · Ranked Bar Chart</td>
<td>Top 5 states = 58% of total returns</td>
</tr>
</table>

</div>

<br/>

**DAX Measures Written:**

```dax
Return Rate %  = DIVIDE(SUM([Return Flag]), COUNTROWS(orders), 0) * 100
Total Orders   = COUNTROWS(orders)
Total Returns  = SUM(orders[Return Flag])
Total Revenue  = SUM(orders[Amount])
MoM Change     = Month-over-month return rate % variance
```

---

<br/>

## 📁 Folder Structure

```
ecommerce-return-rate-engine/
│
├── 📂 data/                   ← Raw Kaggle CSV files
│   ├── List of Orders.csv
│   ├── Order Details.csv
│   └── Sales target.csv
│
├── 📂 scripts/                ← Python ETL pipeline
│   └── etl.py
│
├── 📂 sql/                    ← SQL analysis
│   ├── queries.sql            ← SQLite (Q1–Q12)
│   └── mysql_queries.sql      ← MySQL (Q1–Q19)
│
├── 📂 excel/                  ← Excel deliverables
│   └── ecommerce_analysis.xlsx
│
├── 📂 output/                 ← Generated by etl.py
│   ├── orders_master.csv
│   ├── returned_orders.csv
│   ├── category_summary.csv
│   ├── state_summary.csv
│   └── ecommerce.db
│
├── 📂 powerbi/                ← Dashboard files
│   ├── dashboard.pbix
│   └── Dashboard.pdf
│
└── 📄 README.md
```

---

<br/>

## 🚀 Quickstart

```bash
# Clone
git clone https://github.com/Piyush25800/ecommerce-return-rate-engine.git
cd ecommerce-return-rate-engine

# Install
pip install pandas numpy openpyxl

# Run ETL
python scripts/etl.py

# SQL — SQLite
# DB Browser → output/ecommerce.db → sql/queries.sql → F5

# SQL — MySQL
# Workbench → ecommerce_db → sql/mysql_queries.sql → Ctrl+Enter

# Dashboard
# Power BI Desktop → powerbi/dashboard.pbix
```

---

<br/>

## 📚 References

- 📊 [Benroshan E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data)
- 📑 IBEF India Retail & E-Commerce Report 2025
- 📑 Bain & Company — *How India Shops Online 2026*
- 🏙️ Government of India — Urban City Tier Classification

---

<br/>

<div align="center">

---

### 👨‍💻 Built By

**Piyush Bhajikhaye**

B.Tech Artificial Intelligence
JD College of Engineering & Management, Nagpur

<br/>

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/piyush-bhajikhaye)
&nbsp;
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Piyush25800)
&nbsp;
[![Portfolio](https://img.shields.io/badge/Portfolio-6366f1?style=for-the-badge&logo=vercel&logoColor=white)](https://portfolio.piyushbhajikhaye.workers.dev)

<br/>

*If this project helped you, drop a ⭐ — it means a lot!*

<br/>

<img src="https://capsule-render.vercel.app/api?type=venom&color=gradient&customColorList=0,2,2,5,30&height=120&section=footer&text=Data%20·%20Insights%20·%20Impact&fontSize=24&fontColor=fff&animation=twinkling&fontAlignY=50" width="100%"/>

</div>
