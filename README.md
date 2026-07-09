<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rect&color=gradient&customColorList=24&height=120&section=header&text=🛒%20E-Commerce%20Return%20Rate%20Root%20Cause%20Engine&fontSize=28&fontColor=fff&animation=fadeIn&fontAlignY=50" width="100%"/>

<br/>

<p align="center">
  <img src="https://img.shields.io/badge/STATUS-COMPLETED-brightgreen?style=for-the-badge&logo=checkmarx&logoColor=white"/>
  &nbsp;
  <img src="https://img.shields.io/badge/DOMAIN-DATA%20ANALYTICS-blue?style=for-the-badge&logo=databricks&logoColor=white"/>
  &nbsp;
  <img src="https://img.shields.io/badge/LEVEL-END%20TO%20END-orange?style=for-the-badge&logo=target&logoColor=white"/>
</p>

<br/>

```
╔═══════════════════════════════════════════════════════════════════╗
║     Transforming Raw Indian E-Commerce Data Into                  ║
║          Actionable Return Rate Insights                          ║
║                                                                   ║
║   1,500 Orders  ·  19 SQL Queries  ·  4-Page Dashboard           ║
╚═══════════════════════════════════════════════════════════════════╝
```

</div>

---

<div align="center">

## 🧰 Tech Arsenal

| Layer | Tools |
|:---:|:---:|
| **Extract · Transform · Load** | ![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white) ![Pandas](https://img.shields.io/badge/pandas-150458?style=flat-square&logo=pandas&logoColor=white) ![NumPy](https://img.shields.io/badge/numpy-013243?style=flat-square&logo=numpy&logoColor=white) |
| **Database & Queries** | ![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white) |
| **Spreadsheet Analysis** | ![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=flat-square&logo=microsoftexcel&logoColor=white) ![openpyxl](https://img.shields.io/badge/openpyxl-green?style=flat-square&logoColor=white) |
| **Visualization** | ![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black) |

</div>

---

## 🎯 The Problem

> *Every year, Indian e-commerce companies lose thousands of crores to product returns. The challenge isn't tracking returns — it's understanding* ***why*** *they happen.*

This project digs deep into **1,500+ real Indian transactions** to answer:

```
❓ Which category returns the most — and why?
❓ Which Indian states are highest risk?
❓ Does Diwali season spike return rates?
❓ Do cheaper items return more than expensive ones?
❓ How much revenue can be saved by reducing returns?
```

---

## 💡 The Answers — Key Discoveries

<div align="center">

```
┌─────────────────────────────────────────────────────────────────┐
│                    📊 PROJECT INSIGHTS                          │
├──────────────────────────┬──────────────────────────────────────┤
│  Overall Return Rate     │  27.27% across 1,500 orders          │
│  #1 Risky Category       │  Clothing — 32.56%                   │
│  #1 Return Reason        │  Wrong Size — 30.81% of all returns  │
│  Highest Risk State      │  Punjab — 43.33%                     │
│  Diwali Effect           │  30.94% vs 26.48% regular season     │
│  Revenue at Risk         │  ₹52,930 annually                    │
│  Monthly Savings (15%)   │  ₹4,410/month if target achieved     │
└──────────────────────────┴──────────────────────────────────────┘
```

</div>

---

## 🗂️ Data Source

**Dataset:** [Benroshan E-Commerce Dataset](https://www.kaggle.com/datasets/benroshan/ecommerce-data) — Kaggle

```
📁 List of Orders.csv    →  500 orders   (customer, state, city, date)
📁 Order Details.csv     →  1500 rows    (amount, profit, category)
📁 Sales target.csv      →  36 targets   (category-wise monthly targets)
```

> **Return Logic:** No real dataset includes return data publicly.
> Return rates were engineered using **IBEF India 2025** and
> **Bain & Company — How India Shops Online 2026** benchmarks:
> `Clothing 27% · Electronics 21% · Furniture 7%`

---

## ⚙️ How It Works — Pipeline

```
         ┌─────────────────────────────────────────┐
         │           RAW CSV DATA                  │
         │    (Benroshan Dataset — Kaggle)          │
         └──────────────────┬──────────────────────┘
                            │
                            ▼
         ┌─────────────────────────────────────────┐
         │         🐍 PYTHON ETL (etl.py)           │
         │                                         │
         │  ✔ Fix mixed date formats               │
         │  ✔ Shift dates → 2024-25                │
         │  ✔ Merge Orders + Details               │
         │  ✔ Engineer 8 new features              │
         │  ✔ Add return flag + reason             │
         │  ✔ Classify City Tiers                  │
         │  ✔ Export 5 files + SQLite DB           │
         └──────────────────┬──────────────────────┘
                            │
               ┌────────────┴────────────┐
               ▼                         ▼
   ┌───────────────────┐     ┌───────────────────────┐
   │  🗄️ SQLite        │     │  🗄️ MySQL             │
   │  DB Browser       │     │  MySQL Workbench       │
   │  Q1 – Q12         │     │  Q1 – Q19              │
   │  Core Analysis    │     │  + JOINs + VIEWs       │
   └───────────┬───────┘     └──────────┬────────────┘
               └────────────┬───────────┘
                            │
                            ▼
         ┌─────────────────────────────────────────┐
         │         📊 EXCEL ANALYSIS               │
         │                                         │
         │  ✔ Pivot Table Validation               │
         │  ✔ State Risk Report (Color Coded)      │
         │  ✔ What-If Scenario Model               │
         └──────────────────┬──────────────────────┘
                            │
                            ▼
         ┌─────────────────────────────────────────┐
         │       📈 POWER BI DASHBOARD             │
         │                                         │
         │  Page 1 → Executive Overview            │
         │  Page 2 → Root Cause Analysis           │
         │  Page 3 → State Scorecard               │
         │  Page 4 → Geo Heatmap                   │
         └─────────────────────────────────────────┘
```

---

## 🐍 Python ETL — What Was Built

**File:** `scripts/etl.py`

8 features engineered from scratch:

```python
'Return Flag'      →  Industry benchmark rates (IBEF 2025)
'Return Reason'    →  Category-specific probability weights
'Price Bucket'     →  ₹0-200 / ₹200-500 / ₹500-1k / ₹1k+
'Is Loss'          →  Profit < 0 → 1, else 0
'Is Festive'       →  October & November → 1 (Diwali)
'City Tier'        →  Tier 1 / Tier 2 / Tier 3
'Profit Margin %'  →  (Profit / Amount) × 100
'Order Month'      →  Extracted from Order Date
```

**5 Output Files Generated:**
```
output/orders_master.csv      →  1,500 rows · 20 columns (Power BI main file)
output/returned_orders.csv    →  409 rows (returned orders only)
output/category_summary.csv   →  3 rows (category KPIs)
output/state_summary.csv      →  19 rows (state-wise rates)
output/ecommerce.db           →  SQLite database (4 tables)
```

---

## 🗄️ SQL Analysis — 19 Queries

**Files:** `sql/queries.sql` · `sql/mysql_queries.sql`

<div align="center">

| # | Query | Concept |
|:---:|---|:---:|
| Q1 | Overall KPIs | `Aggregation` |
| Q2 | Return Rate by Category | `GROUP BY · ORDER BY` |
| Q3 | Return Rate by Sub-Category | `Multi-level GROUP BY` |
| Q4 | Root Cause Breakdown | `SUM() OVER()` |
| Q5 | Root Cause by Category | `PARTITION BY` |
| Q6 | Monthly Trend | `Time-series Analysis` |
| Q7 | Return Rate by State | `Geo Aggregation` |
| Q8 | Return Rate by City Tier | `CASE WHEN` |
| Q9 | Loss vs Profit Orders | `Binary Classification` |
| Q10 | Festive vs Regular Season | `Flag Analysis` |
| Q11 | Price Bucket Analysis | `Segment Comparison` |
| Q12 ⭐ | High Risk Segments | `Multi-dim Window Function` |
| Q13–Q15 | INNER JOINs | `Multi-table JOIN` |
| Q16–Q18 | CREATE + USE VIEW | `Reusable View` |
| Q19 | Sales Target vs Actual | `JOIN + CASE WHEN` |

</div>

---

## 📊 Excel — 3 Deliverables

**File:** `excel/ecommerce_analysis.xlsx`

```
┌─────────────────────────────────────────────────────┐
│  Sheet 1 → Pivot Table Validation                   │
│            Cross-validates SQL Query 2 results ✅   │
├─────────────────────────────────────────────────────┤
│  Sheet 2 → State Risk Report                        │
│            🔴 > 30%  High Risk  (Punjab, Sikkim)    │
│            🟡 20-30% Medium     (Maharashtra)       │
│            🟢 < 20%  Safe       (Karnataka)         │
├─────────────────────────────────────────────────────┤
│  Sheet 3 → What-If Scenario Model                   │
│            Target: 15% → Save ₹52,930/year          │
│            Monthly saving: ₹4,410/month             │
└─────────────────────────────────────────────────────┘
```

---

## 📈 Power BI Dashboard — 4 Pages

**Files:** `powerbi/dashboard.pbix` · `powerbi/Dashboard.pdf`

```
┌──────────────────────────────────────────────────────────────┐
│  PAGE 1 — EXECUTIVE OVERVIEW                                 │
│  ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐                        │
│  │ 1.5K │ │ 409  │ │27.27%│ │431K  │  ← KPI Cards           │
│  └──────┘ └──────┘ └──────┘ └──────┘                        │
│  Line Chart (Monthly Trend) + Bar Chart (Category Risk)      │
│  💡 Oct 2024 spike 41.51% — Diwali effect confirmed         │
├──────────────────────────────────────────────────────────────┤
│  PAGE 2 — ROOT CAUSE ANALYSIS                                │
│  Treemap (Return Reasons) + Bar Chart (Reason × Category)    │
│  💡 Wrong size = 30.81% — fix size charts → save ⅓ returns  │
├──────────────────────────────────────────────────────────────┤
│  PAGE 3 — STATE SCORECARD                                    │
│  Table (19 states sorted) + Bar Chart (Green→Red gradient)   │
│  💡 Punjab 43.33% — Tier 3 returns more than Tier 1         │
├──────────────────────────────────────────────────────────────┤
│  PAGE 4 — GEO HEATMAP                                        │
│  India Filled Map + Ranked Bar Chart                         │
│  💡 Top 5 states = 58% of all returns                       │
└──────────────────────────────────────────────────────────────┘
```

**DAX Measures Written:**
```
Return Rate %  =  DIVIDE(SUM([Return Flag]), COUNTROWS(orders), 0) * 100
Total Orders   =  COUNTROWS(orders)
Total Returns  =  SUM(orders[Return Flag])
Total Revenue  =  SUM(orders[Amount])
MoM Change     =  Month-over-month return rate % change
```

---

## 📁 Project Structure

```
ecommerce-return-rate-engine/
│
├── 📂 data/                        ← Raw Kaggle CSV files
│   ├── List of Orders.csv
│   ├── Order Details.csv
│   └── Sales target.csv
│
├── 📂 scripts/                     ← Python pipeline
│   └── etl.py
│
├── 📂 sql/                         ← SQL analysis files
│   ├── queries.sql                 ← SQLite (Q1–Q12)
│   └── mysql_queries.sql           ← MySQL (Q1–Q19)
│
├── 📂 excel/                       ← Excel deliverables
│   └── ecommerce_analysis.xlsx
│
├── 📂 output/                      ← Auto-generated by etl.py
│   ├── orders_master.csv
│   ├── returned_orders.csv
│   ├── category_summary.csv
│   ├── state_summary.csv
│   └── ecommerce.db
│
├── 📂 powerbi/                     ← Dashboard files
│   ├── dashboard.pbix
│   └── Dashboard.pdf
│
└── 📄 README.md
```

---

## 🚀 Run This Project

```bash
# 1. Clone
git clone https://github.com/Piyush25800/ecommerce-return-rate-engine.git
cd ecommerce-return-rate-engine

# 2. Install dependencies
pip install pandas numpy openpyxl

# 3. Run ETL pipeline
python scripts/etl.py

# 4. Open SQL
# SQLite → DB Browser → output/ecommerce.db → sql/queries.sql
# MySQL  → Workbench  → ecommerce_db → sql/mysql_queries.sql

# 5. Open Dashboard
# Power BI Desktop → powerbi/dashboard.pbix
```

---

## 📚 References

- [Benroshan E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/benroshan/ecommerce-data)
- IBEF India Retail & E-Commerce Report 2025
- Bain & Company — *How India Shops Online 2026*
- Government of India — Urban City Tier Classification

---

<div align="center">

---

### 👨‍💻 Piyush Bhajikhaye

*B.Tech Artificial Intelligence · JD College of Engineering & Management, Nagpur*
*Targeting Data Analyst & Data Science Roles · Bengaluru*

<br/>

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/piyush-bhajikhaye)
&nbsp;
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Piyush25800)
&nbsp;
[![Portfolio](https://img.shields.io/badge/Portfolio-6366f1?style=for-the-badge&logo=vercel&logoColor=white)](https://portfolio.piyushbhajikhaye.workers.dev)

<br/>

⭐ **Found this helpful? Give it a star!**

<br/>

<img src="https://capsule-render.vercel.app/api?type=rect&color=gradient&customColorList=24&height=60&section=footer&text=Data%20%7C%20Insights%20%7C%20Impact&fontSize=18&fontColor=fff&animation=fadeIn&fontAlignY=50" width="100%"/>

</div>
