# ============================================================
# E-Commerce Return Rate Root Cause Engine
# ETL Script — Benroshan Dataset
# ============================================================

import pandas as pd
import numpy as np
import sqlite3
import os

np.random.seed(42)

# ─────────────────────────────────────────────
# STEP 1 — LOAD RAW DATA
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 1: Loading raw data...")
print("=" * 50)

orders  = pd.read_csv('data/List of Orders.csv')
details = pd.read_csv('data/Order Details.csv')
target  = pd.read_csv('data/Sales target.csv')

print(f"Orders  rows : {len(orders)}")
print(f"Details rows : {len(details)}")
print(f"Target  rows : {len(target)}")
print()


# ─────────────────────────────────────────────
# STEP 2 — CLEAN LIST OF ORDERS
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 2: Cleaning List of Orders...")
print("=" * 50)

# Fix column names — remove extra spaces if any
orders.columns = orders.columns.str.strip()
details.columns = details.columns.str.strip()

# Parse dates — handles both dd/mm/yyyy and dd-mm-yyyy formats
orders['Order Date'] = pd.to_datetime(
    orders['Order Date']
    .astype(str)
    .str.strip()
    .str.replace('-', '/', regex=False),
    dayfirst=True,
    errors='coerce'
)

# Check how many dates failed to parse
bad_dates = orders['Order Date'].isna().sum()
print(f"Unparseable dates: {bad_dates}")

# Drop rows where date is missing
orders.dropna(subset=['Order Date'], inplace=True)

# Remove duplicates in orders
before = len(orders)
orders.drop_duplicates(subset='Order ID', inplace=True)
print(f"Duplicate Order IDs removed: {before - len(orders)}")

# ── SHIFT DATES TO 2024–2025 (2018 → 2024, 2019 → 2025) ──
orders['Order Date'] = orders['Order Date'] + pd.DateOffset(years=6)
print(f"Date range after shift: {orders['Order Date'].min().date()} to {orders['Order Date'].max().date()}")
print()


# ─────────────────────────────────────────────
# STEP 3 — CLEAN ORDER DETAILS
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 3: Cleaning Order Details...")
print("=" * 50)

# Fix numeric columns
details['Amount']   = pd.to_numeric(details['Amount'],   errors='coerce').fillna(0)
details['Profit']   = pd.to_numeric(details['Profit'],   errors='coerce').fillna(0)
details['Quantity'] = pd.to_numeric(details['Quantity'], errors='coerce').fillna(1)

# Clip negative amounts (data error) but keep negative profits (real losses)
details['Amount'] = details['Amount'].clip(lower=0)

# Standardise category names
details['Category'] = details['Category'].str.strip().str.title()
details['Sub-Category'] = details['Sub-Category'].str.strip().str.title()

print(f"Categories found: {details['Category'].unique().tolist()}")
print(f"Sub-Categories  : {details['Sub-Category'].nunique()} unique")
print()


# ─────────────────────────────────────────────
# STEP 4 — MERGE ORDERS + DETAILS
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 4: Merging tables...")
print("=" * 50)

df = pd.merge(details, orders, on='Order ID', how='inner')
print(f"Merged rows: {len(df)}")
print()


# ─────────────────────────────────────────────
# STEP 5 — FEATURE ENGINEERING
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 5: Feature Engineering...")
print("=" * 50)

# Time features
df['Order Month']   = df['Order Date'].dt.to_period('M').astype(str)
df['Order Quarter'] = 'Q' + df['Order Date'].dt.quarter.astype(str)
df['Order Year']    = df['Order Date'].dt.year

# Price bucket — Indian INR ranges
df['Price Bucket'] = pd.cut(
    df['Amount'],
    bins=[0, 200, 500, 1000, 99999],
    labels=['Under ₹200', '₹200–500', '₹500–1k', 'Above ₹1k']
)

# Profit margin %
df['Profit Margin %'] = np.where(
    df['Amount'] > 0,
    (df['Profit'] / df['Amount'] * 100).round(2),
    0
)

# Loss flag — negative profit = potential return indicator
df['Is Loss'] = (df['Profit'] < 0).astype(int)

# Festive season flag — Diwali (Oct–Nov), Big Billion Days
df['Is Festive'] = df['Order Date'].dt.month.isin([10, 11]).astype(int)

print("Features created: Order Month, Quarter, Year, Price Bucket,")
print("                  Profit Margin %, Is Loss, Is Festive")
print()


# ─────────────────────────────────────────────
# STEP 6 — ADD RETURN COLUMNS
# (Based on IBEF 2025 + Bain India 2026 benchmarks)
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 6: Adding Return columns (industry benchmarks)...")
print("=" * 50)

# Real return rates from IBEF & Bain India 2026 report
BASE_RETURN_RATES = {
    'Electronics' : 0.21,
    'Clothing'    : 0.27,
    'Furniture'   : 0.07,
}

RETURN_REASONS = [
    'Wrong size',
    'Defective product',
    'Poor product description',
    'Changed mind',
    'Damaged in transit',
    'Late delivery',
    'Received wrong item'
]

# Reason probability weights by category (realistic)
REASON_WEIGHTS = {
    'Electronics' : [0.05, 0.35, 0.20, 0.10, 0.20, 0.07, 0.03],
    'Clothing'    : [0.40, 0.15, 0.20, 0.12, 0.05, 0.05, 0.03],
    'Furniture'   : [0.05, 0.25, 0.30, 0.10, 0.25, 0.03, 0.02],
}

def assign_return(row):
    base_rate = BASE_RETURN_RATES.get(row['Category'], 0.15)

    # Boost return probability if profit is negative (real signal)
    if row['Profit'] < 0:
        base_rate = min(base_rate + 0.08, 0.60)

    # Festive season → slightly higher returns
    if row['Is Festive'] == 1:
        base_rate = min(base_rate + 0.03, 0.60)

    # High quantity → slightly higher return risk
    if row['Quantity'] > 5:
        base_rate = min(base_rate + 0.02, 0.60)

    return int(np.random.random() < base_rate)

def assign_reason(row):
    if row['Return Flag'] == 0:
        return None
    weights = REASON_WEIGHTS.get(row['Category'], [1/7]*7)
    return np.random.choice(RETURN_REASONS, p=weights)

df['Return Flag']   = df.apply(assign_return, axis=1)
df['Return Reason'] = df.apply(assign_reason, axis=1)

# Summary
total     = len(df)
returned  = df['Return Flag'].sum()
rate      = returned / total * 100
print(f"Total rows     : {total}")
print(f"Total returns  : {returned}")
print(f"Overall return rate: {rate:.1f}%")
print()
print("Return rate by category:")
print(df.groupby('Category')['Return Flag'].mean().mul(100).round(1).to_string())
print()
print("Return reasons breakdown:")
print(df[df['Return Flag']==1]['Return Reason'].value_counts().to_string())
print()


# ─────────────────────────────────────────────
# STEP 7 — ADD CITY TIER (Indian market insight)
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 7: Adding City Tier...")
print("=" * 50)

TIER1_CITIES = ['Mumbai','Delhi','Bangalore','Chennai','Kolkata',
                'Hyderabad','Pune','Ahmedabad']
TIER2_CITIES = ['Jaipur','Lucknow','Chandigarh','Bhopal','Nagpur',
                'Patna','Indore','Vadodara','Coimbatore','Surat']

def assign_tier(city):
    if city in TIER1_CITIES:
        return 'Tier 1'
    elif city in TIER2_CITIES:
        return 'Tier 2'
    else:
        return 'Tier 3'

df['City Tier'] = df['City'].apply(assign_tier)
print(df['City Tier'].value_counts().to_string())
print()


# ─────────────────────────────────────────────
# STEP 8 — SAVE CLEANED DATA
# ─────────────────────────────────────────────
print("=" * 50)
print("STEP 8: Saving cleaned data...")
print("=" * 50)

os.makedirs('output', exist_ok=True)

# Master cleaned CSV — for Power BI
df.to_csv('output/orders_master.csv', index=False)
print("Saved: output/orders_master.csv")

# Returned orders only — for root cause analysis
df[df['Return Flag']==1].to_csv('output/returned_orders.csv', index=False)
print("Saved: output/returned_orders.csv")

# Category summary — for Power BI KPI page
cat_summary = df.groupby('Category').agg(
    Total_Orders  = ('Order ID', 'count'),
    Total_Returns = ('Return Flag', 'sum'),
    Total_Revenue = ('Amount', 'sum'),
    Avg_Profit    = ('Profit', 'mean')
).reset_index()
cat_summary['Return Rate %'] = (
    cat_summary['Total_Returns'] / cat_summary['Total_Orders'] * 100
).round(2)
cat_summary.to_csv('output/category_summary.csv', index=False)
print("Saved: output/category_summary.csv")

# State summary — for Power BI geo map
state_summary = df.groupby('State').agg(
    Total_Orders  = ('Order ID', 'count'),
    Total_Returns = ('Return Flag', 'sum'),
    Total_Revenue = ('Amount', 'sum')
).reset_index()
state_summary['Return Rate %'] = (
    state_summary['Total_Returns'] / state_summary['Total_Orders'] * 100
).round(2)
state_summary.to_csv('output/state_summary.csv', index=False)
print("Saved: output/state_summary.csv")


# ─────────────────────────────────────────────
# STEP 9 — EXPORT TO SQLITE DATABASE
# ─────────────────────────────────────────────
print()
print("=" * 50)
print("STEP 9: Exporting to SQLite database...")
print("=" * 50)

conn = sqlite3.connect('output/ecommerce.db')

df.to_sql('orders',          conn, if_exists='replace', index=False)
cat_summary.to_sql('category_summary', conn, if_exists='replace', index=False)
state_summary.to_sql('state_summary',  conn, if_exists='replace', index=False)
target.to_sql('sales_target',          conn, if_exists='replace', index=False)

conn.close()
print("Saved: output/ecommerce.db")
print()


# ─────────────────────────────────────────────
# DONE
# ─────────────────────────────────────────────
print("=" * 50)
print("✅ ETL COMPLETE!")
print("=" * 50)
print()
print("Files created in output/ folder:")
print("  orders_master.csv    → Power BI main table")
print("  returned_orders.csv  → Root cause analysis")
print("  category_summary.csv → KPI summary")
print("  state_summary.csv    → Geo heatmap")
print("  ecommerce.db         → SQL analysis (DB Browser)")
print()
print("Next step → Open DB Browser for SQLite → Open ecommerce.db")
