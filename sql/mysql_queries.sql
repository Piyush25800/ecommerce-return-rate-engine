-- ============================================================
-- E-Commerce Return Rate Root Cause Engine
-- ============================================================

USE ecommerce_db;

-- ─────────────────────────────────────────────
-- QUERY 1: Overall KPIs
-- Purpose: High-level summary numbers for Power BI KPI cards
-- ─────────────────────────────────────────────
SELECT
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Overall_Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Total_Revenue,
    ROUND(SUM(Profit), 2)                                   AS Total_Profit,
    ROUND(AVG(Amount), 2)                                   AS Avg_Order_Value
FROM orders;


-- ─────────────────────────────────────────────
-- QUERY 2: Return Rate by Category
-- Purpose: Identify which product category has the highest return rate
-- ─────────────────────────────────────────────
SELECT
    Category,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Total_Revenue,
    ROUND(SUM(Profit), 2)                                   AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 3: Return Rate by Sub-Category
-- Purpose: Drill down to find the worst performing sub-categories
-- ─────────────────────────────────────────────
SELECT
    Category,
    `Sub-Category`,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Profit), 2)                                   AS Total_Profit
FROM orders
GROUP BY Category, `Sub-Category`
ORDER BY Return_Rate_Pct DESC
LIMIT 10;


-- ─────────────────────────────────────────────
-- QUERY 4: Root Cause Breakdown
-- Purpose: Find out why customers are returning orders
-- ─────────────────────────────────────────────
SELECT
    `Return Reason`,
    COUNT(*)                                                AS Return_Count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2)      AS Pct_Share
FROM orders
WHERE `Return Flag` = 1
GROUP BY `Return Reason`
ORDER BY Return_Count DESC;


-- ─────────────────────────────────────────────
-- QUERY 5: Root Cause by Category
-- Purpose: Understand dominant return reason within each category
-- Uses Window Function: PARTITION BY Category
-- ─────────────────────────────────────────────
SELECT
    Category,
    `Return Reason`,
    COUNT(*)                                                AS Return_Count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER
          (PARTITION BY Category), 2)                       AS Pct_Within_Category
FROM orders
WHERE `Return Flag` = 1
GROUP BY Category, `Return Reason`
ORDER BY Category, Return_Count DESC;


-- ─────────────────────────────────────────────
-- QUERY 6: Monthly Return Rate Trend
-- Purpose: Detect seasonal patterns and monthly spikes in returns
-- ─────────────────────────────────────────────
SELECT
    `Order Month`,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Monthly_Revenue
FROM orders
GROUP BY `Order Month`
ORDER BY `Order Month`;


-- ─────────────────────────────────────────────
-- QUERY 7: Return Rate by State
-- Purpose: Geo-level analysis to identify high-risk states
-- ─────────────────────────────────────────────
SELECT
    State,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Total_Revenue
FROM orders
GROUP BY State
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 8: Return Rate by City Tier
-- Purpose: Compare return behavior across Tier 1, 2, and 3 cities
-- ─────────────────────────────────────────────
SELECT
    `City Tier`,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(AVG(Amount), 2)                                   AS Avg_Order_Value
FROM orders
GROUP BY `City Tier`
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 9: Loss Orders vs Profit Orders
-- Purpose: Check if loss-making orders have higher return rates
-- ─────────────────────────────────────────────
SELECT
    CASE WHEN `Is Loss` = 1
         THEN 'Loss Order'
         ELSE 'Profit Order'
    END                                                     AS Order_Type,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(AVG(Amount), 2)                                   AS Avg_Amount
FROM orders
GROUP BY `Is Loss`;


-- ─────────────────────────────────────────────
-- QUERY 10: Festive vs Non-Festive Season
-- Purpose: Measure impact of festive season (Diwali) on return rate
-- ─────────────────────────────────────────────
SELECT
    CASE WHEN `Is Festive` = 1
         THEN 'Festive Season (Oct-Nov)'
         ELSE 'Regular Season'
    END                                                     AS Season,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Total_Revenue
FROM orders
GROUP BY `Is Festive`;


-- ─────────────────────────────────────────────
-- QUERY 11: Price Bucket vs Return Rate
-- Purpose: Analyze whether cheaper or expensive items return more
-- ─────────────────────────────────────────────
SELECT
    `Price Bucket`,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(AVG(Profit), 2)                                   AS Avg_Profit
FROM orders
WHERE `Price Bucket` IS NOT NULL
GROUP BY `Price Bucket`
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 12: High Risk Segments — STAR QUERY ⭐
-- Purpose: Identify the exact combination of Category + Reason + City Tier
--          that contributes most to overall returns
-- Uses Window Function: SUM() OVER()
-- ─────────────────────────────────────────────
SELECT
    Category,
    `Return Reason`,
    `City Tier`,
    COUNT(*)                                                AS Total_Returns,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2)      AS Pct_Of_All_Returns
FROM orders
WHERE `Return Flag` = 1
GROUP BY Category, `Return Reason`, `City Tier`
ORDER BY Total_Returns DESC
LIMIT 15;


-- ============================================================
-- ADVANCED SQL — JOIN AND VIEWS
-- ============================================================


-- ─────────────────────────────────────────────
-- QUERY 13: INNER JOIN — Original Two Tables
-- Purpose: Demonstrate how Orders and Details tables
--          were combined using a common Order ID key
--
-- NOTE: Before running this query, import the original
--       CSV files into MySQL using Table Data Import Wizard:
--       "List of Orders.csv"  → table name: list_of_orders
--       "Order Details.csv"   → table name: order_details
-- ─────────────────────────────────────────────
SELECT
    o.`Order ID`,
    o.`Order Date`,
    o.CustomerName,
    o.State,
    o.City,
    d.Amount,
    d.Profit,
    d.Quantity,
    d.Category,
    d.`Sub-Category`
FROM `list of orders` o
INNER JOIN `order details` d ON o.`Order ID` = d.`Order ID`
ORDER BY o.`Order Date`
LIMIT 20;


-- ─────────────────────────────────────────────
-- QUERY 14: JOIN with GROUP BY — State-wise Revenue
-- Purpose: Combine original tables and summarize revenue by state
-- ─────────────────────────────────────────────
SELECT
    o.State,
    COUNT(DISTINCT o.`Order ID`)                            AS Total_Orders,
    ROUND(SUM(d.Amount), 2)                                 AS Total_Revenue,
    ROUND(AVG(d.Profit), 2)                                 AS Avg_Profit,
    SUM(d.Quantity)                                         AS Total_Items_Sold
FROM `list of orders` o
INNER JOIN `order details` d ON o.`Order ID` = d.`Order ID`
GROUP BY o.State
ORDER BY Total_Revenue DESC;


-- ─────────────────────────────────────────────
-- QUERY 15: JOIN — Category-wise Profit by State
-- Purpose: Identify which category generates the most profit
--          in each state using joined tables
-- ─────────────────────────────────────────────
SELECT
    o.State,
    d.Category,
    COUNT(*)                                                AS Total_Orders,
    ROUND(SUM(d.Amount), 2)                                 AS Total_Revenue,
    ROUND(SUM(d.Profit), 2)                                 AS Total_Profit,
    ROUND(100.0 * SUM(d.Profit) / SUM(d.Amount), 2)        AS Profit_Margin_Pct
FROM `list of orders` o
INNER JOIN `order details` d ON o.`Order ID` = d.`Order ID`
GROUP BY o.State, d.Category
ORDER BY Total_Profit DESC
LIMIT 15;


-- ─────────────────────────────────────────────
-- QUERY 16: CREATE VIEW — Return Summary
-- Purpose: Create a reusable view to avoid rewriting
--          the same return rate query repeatedly
-- NOTE: Run this query only once to create the view
-- ─────────────────────────────────────────────
CREATE VIEW return_summary AS
SELECT
    Category,
    `Sub-Category`,
    COUNT(*)                                                AS Total_Orders,
    SUM(`Return Flag`)                                      AS Total_Returns,
    ROUND(100.0 * SUM(`Return Flag`) / COUNT(*), 2)        AS Return_Rate_Pct,
    ROUND(SUM(Amount), 2)                                   AS Total_Revenue,
    ROUND(SUM(Profit), 2)                                   AS Total_Profit
FROM orders
GROUP BY Category, `Sub-Category`;


-- ─────────────────────────────────────────────
-- QUERY 17: USE VIEW — High Risk Sub-Categories
-- Purpose: Query the view to find sub-categories
--          with return rate above 25%
-- ─────────────────────────────────────────────
SELECT *
FROM return_summary
WHERE Return_Rate_Pct > 25
ORDER BY Return_Rate_Pct DESC;


-- ─────────────────────────────────────────────
-- QUERY 18: USE VIEW — Category-wise Summary
-- Purpose: Aggregate the view data at category level
--          for a quick executive overview
-- ─────────────────────────────────────────────
SELECT
    Category,
    SUM(Total_Orders)                                       AS Category_Orders,
    SUM(Total_Returns)                                      AS Category_Returns,
    ROUND(AVG(Return_Rate_Pct), 2)                          AS Avg_Return_Rate,
    ROUND(SUM(Total_Revenue), 2)                            AS Category_Revenue
FROM return_summary
GROUP BY Category
ORDER BY Avg_Return_Rate DESC;


-- ─────────────────────────────────────────────
-- QUERY 19: Actual Sales vs Target by Category
-- Purpose: Check if each category met its sales target
-- ─────────────────────────────────────────────
SELECT
    s.Category,
    ROUND(SUM(o.Amount), 2)                                 AS Actual_Sales,
    ROUND(AVG(s.Target), 2)                                 AS Sales_Target,
    ROUND(SUM(o.Amount) - AVG(s.Target), 2)                 AS Variance,
    CASE
        WHEN SUM(o.Amount) >= AVG(s.Target)
        THEN 'Target Achieved'
        ELSE 'Target Missed'
    END                                                     AS Status
FROM orders o
JOIN `sales target` s ON o.Category = s.Category
GROUP BY s.Category;












