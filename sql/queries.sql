-- ============================================================
-- E-Commerce Return Rate Root Cause Engine
-- ============================================================

-- ─────────────────────────────────────────────
-- QUERY 1: Overall KPIs
-- Purpose: High-level summary numbers for Power BI KPI cards
-- ─────────────────────────────────────────────
SELECT
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Overall_Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                       AS Total_Revenue,
    ROUND(SUM(Profit), 2)                                       AS Total_Profit,
    ROUND(AVG(Amount), 2)                                       AS Avg_Order_Value
FROM orders;


-- ─────────────────────────────────────────────
-- QUERY 2: Return Rate by Category
-- Purpose: Identify which product category has the highest return rate
-- ─────────────────────────────────────────────
SELECT
    Category,
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                       AS Total_Revenue,
    ROUND(SUM(Profit), 2)                                       AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 3: Return Rate by Sub-Category
-- Purpose: Drill down to find the worst performing sub-categories
-- ─────────────────────────────────────────────
SELECT
    Category,
    "Sub-Category",
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(SUM(Profit), 2)                                       AS Total_Profit
FROM orders
GROUP BY Category, "Sub-Category"
ORDER BY Return_Rate_Pct DESC
LIMIT 10;


-- ─────────────────────────────────────────────
-- QUERY 4: Root Cause Breakdown
-- Purpose: Find out why customers are returning orders
-- Uses Window Function: SUM() OVER()
-- ─────────────────────────────────────────────
SELECT
    "Return Reason",
    COUNT(*)                                                    AS Return_Count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2)          AS Pct_Share
FROM orders
WHERE "Return Flag" = 1
GROUP BY "Return Reason"
ORDER BY Return_Count DESC;


-- ─────────────────────────────────────────────
-- QUERY 5: Root Cause by Category
-- Purpose: Understand dominant return reason within each category
-- Uses Window Function: PARTITION BY Category
-- ─────────────────────────────────────────────
SELECT
    Category,
    "Return Reason",
    COUNT(*)                                                    AS Return_Count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER
          (PARTITION BY Category), 2)                           AS Pct_Within_Category
FROM orders
WHERE "Return Flag" = 1
GROUP BY Category, "Return Reason"
ORDER BY Category, Return_Count DESC;


-- ─────────────────────────────────────────────
-- QUERY 6: Monthly Return Rate Trend
-- Purpose: Detect seasonal patterns and monthly spikes in returns
-- ─────────────────────────────────────────────
SELECT
    "Order Month",
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                       AS Monthly_Revenue
FROM orders
GROUP BY "Order Month"
ORDER BY "Order Month";


-- ─────────────────────────────────────────────
-- QUERY 7: Return Rate by State
-- Purpose: Geo-level analysis to identify high-risk states
-- ─────────────────────────────────────────────
SELECT
    State,
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                       AS Total_Revenue
FROM orders
GROUP BY State
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 8: Return Rate by City Tier
-- Purpose: Compare return behavior across Tier 1, 2, and 3 cities
-- ─────────────────────────────────────────────
SELECT
    "City Tier",
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(AVG(Amount), 2)                                       AS Avg_Order_Value
FROM orders
GROUP BY "City Tier"
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 9: Loss Orders vs Profit Orders
-- Purpose: Check if loss-making orders have higher return rates
-- ─────────────────────────────────────────────
SELECT
    CASE WHEN "Is Loss" = 1
         THEN 'Loss Order'
         ELSE 'Profit Order'
    END                                                         AS Order_Type,
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(AVG(Amount), 2)                                       AS Avg_Amount
FROM orders
GROUP BY "Is Loss";


-- ─────────────────────────────────────────────
-- QUERY 10: Festive vs Non-Festive Season
-- Purpose: Measure impact of festive season (Diwali) on return rate
-- ─────────────────────────────────────────────
SELECT
    CASE WHEN "Is Festive" = 1
         THEN 'Festive Season (Oct-Nov)'
         ELSE 'Regular Season'
    END                                                         AS Season,
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                       AS Total_Revenue
FROM orders
GROUP BY "Is Festive";


-- ─────────────────────────────────────────────
-- QUERY 11: Price Bucket vs Return Rate
-- Purpose: Analyze whether cheaper or expensive items return more
-- ─────────────────────────────────────────────
SELECT
    "Price Bucket",
    COUNT(*)                                                    AS Total_Orders,
    SUM("Return Flag")                                          AS Total_Returns,
    ROUND(100.0 * SUM("Return Flag") / COUNT(*), 2)            AS Return_Rate_Pct,
    ROUND(AVG(Profit), 2)                                       AS Avg_Profit
FROM orders
WHERE "Price Bucket" IS NOT NULL
GROUP BY "Price Bucket"
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 12: High Risk Segments — STAR QUERY ⭐
-- Purpose: Identify the exact combination of Category + Reason + City Tier
--          that contributes most to overall returns
-- Uses Window Function: SUM() OVER()
-- ─────────────────────────────────────────────
SELECT
    Category,
    "Return Reason",
    "City Tier",
    COUNT(*)                                                    AS Total_Returns,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2)          AS Pct_Of_All_Returns
FROM orders
WHERE "Return Flag" = 1
GROUP BY Category, "Return Reason", "City Tier"
ORDER BY Total_Returns DESC
LIMIT 15;
