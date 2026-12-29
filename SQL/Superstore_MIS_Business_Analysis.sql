/* =====================================================
   PROJECT: SQL-Based MIS Reporting &
            Business Performance Analysis

   DATABASE: Superstore_MIS_Project
   TOOL: Microsoft SQL Server Management Studio
   DATASET: Sample Superstore
   RECORDS: 9,994
   COLUMNS: 21
   TABLE: dbo.Superstore_Cleaned
   ===================================================== */

USE Superstore_MIS_Project;
GO

-- =====================================================
-- PHASE 1: DATA QUALITY & VALIDATION CHECKS
-- =====================================================

-- 1. Total Records
SELECT
    COUNT(*) AS Total_Records
FROM dbo.Superstore_Cleaned;


-- 2. Check Duplicate Row IDs
SELECT
    [Row ID],
    COUNT(*) AS Duplicate_Count
FROM dbo.Superstore_Cleaned
GROUP BY [Row ID]
HAVING COUNT(*) > 1;


-- 3. Check Duplicate Business Records (excluding Row ID)
SELECT
    [Order ID],
    [Order Date],
    [Ship Date],
    [Ship Mode],
    [Customer ID],
    [Customer Name],
    Segment,
    Country,
    City,
    State,
    [Postal Code],
    Region,
    [Product ID],
    Category,
    [Sub-Category],
    [Product Name],
    Sales,
    Quantity,
    Discount,
    Profit,
    COUNT(*) AS Duplicate_Count
FROM dbo.Superstore_Cleaned
GROUP BY
    [Order ID],
    [Order Date],
    [Ship Date],
    [Ship Mode],
    [Customer ID],
    [Customer Name],
    Segment,
    Country,
    City,
    State,
    [Postal Code],
    Region,
    [Product ID],
    Category,
    [Sub-Category],
    [Product Name],
    Sales,
    Quantity,
    Discount,
    Profit
HAVING COUNT(*) > 1;


-- 4. Check Missing or Invalid Dates
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN [Order Date] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Order_Dates,
    SUM(CASE WHEN [Ship Date] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Ship_Dates,
    SUM(CASE WHEN [Ship Date] < [Order Date] THEN 1 ELSE 0 END)
        AS Invalid_Ship_Dates,
    SUM(CASE WHEN [Order Date] > GETDATE() THEN 1 ELSE 0 END)
        AS Future_Order_Dates,
    SUM(CASE WHEN [Ship Date] > GETDATE() THEN 1 ELSE 0 END)
        AS Future_Ship_Dates
FROM dbo.Superstore_Cleaned;


-- 5. Check Negative Sales
SELECT *
FROM dbo.Superstore_Cleaned
WHERE Sales < 0;


-- 6. Check Invalid Quantity
SELECT *
FROM dbo.Superstore_Cleaned
WHERE Quantity <= 0;


-- 7. Check Invalid Discount
SELECT *
FROM dbo.Superstore_Cleaned
WHERE Discount < 0 OR Discount > 1;


-- 8. Check Available Categories
SELECT DISTINCT Category
FROM dbo.Superstore_Cleaned;


-- 9. Check Available Regions
SELECT DISTINCT Region
FROM dbo.Superstore_Cleaned;


-- 10. Check Available Customer Segments
SELECT DISTINCT Segment
FROM dbo.Superstore_Cleaned;


-- 11. Consolidated Data Quality Summary
SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN [Row ID] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Row_ID,

    SUM(CASE WHEN [Order ID] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Order_ID,

    SUM(CASE WHEN [Customer ID] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Customer_ID,

    SUM(CASE WHEN [Product ID] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Product_ID,

    SUM(CASE WHEN [Order Date] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Order_Dates,

    SUM(CASE WHEN [Ship Date] IS NULL THEN 1 ELSE 0 END)
        AS Missing_Ship_Dates,

    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END)
        AS Missing_Sales,

    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END)
        AS Missing_Profit,

    SUM(CASE WHEN Sales < 0 THEN 1 ELSE 0 END)
        AS Negative_Sales,

    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END)
        AS Invalid_Quantity,

    SUM(CASE WHEN Discount < 0 OR Discount > 1 THEN 1 ELSE 0 END)
        AS Invalid_Discount,

    SUM(CASE WHEN [Ship Date] < [Order Date] THEN 1 ELSE 0 END)
        AS Invalid_Ship_Dates

FROM dbo.Superstore_Cleaned;


-- =====================================================
-- PHASE 2: BASIC BUSINESS KPIs
-- =====================================================

-- 1. Total Sales
SELECT
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned;


-- 2. Total Profit
SELECT
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned;


-- 3. Total Unique Orders
SELECT
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM dbo.Superstore_Cleaned;


-- 4. Total Quantity Sold
SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM dbo.Superstore_Cleaned;


-- 5. Average Sales per Record
SELECT
    AVG(Sales) AS Average_Sales
FROM dbo.Superstore_Cleaned;


-- 6. Average Profit per Record
SELECT
    AVG(Profit) AS Average_Profit
FROM dbo.Superstore_Cleaned;


-- 7. Average Order Value
SELECT
    SUM(Sales) * 1.0 /
    NULLIF(COUNT(DISTINCT [Order ID]), 0) AS Average_Order_Value
FROM dbo.Superstore_Cleaned;


-- =====================================================
-- PHASE 3: REGION, CATEGORY & SEGMENT ANALYSIS
-- =====================================================

-- 1. Region-wise Sales
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 2. Category-wise Sales
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 3. Segment-wise Sales
SELECT
    Segment,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- 4. Region-wise Profit
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Profit DESC;


-- 5. Category-wise Profit
SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY Category
ORDER BY Total_Profit DESC;


-- 6. Segment-wise Profit
SELECT
    Segment,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY Segment
ORDER BY Total_Profit DESC;


-- 7. Orders by Region
SELECT
    Region,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM dbo.Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Orders DESC;


-- 8. Unique Orders Containing Each Category
SELECT
    Category,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM dbo.Superstore_Cleaned
GROUP BY Category
ORDER BY Total_Orders DESC;


-- 9. Region-wise Sales Contribution
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Sales) * 100.0 /
        NULLIF(
            (SELECT SUM(Sales)
             FROM dbo.Superstore_Cleaned), 0
        ) AS Sales_Contribution_Percentage
FROM dbo.Superstore_Cleaned
GROUP BY Region
ORDER BY Sales_Contribution_Percentage DESC;


-- =====================================================
-- PHASE 4: MONTHLY & YEARLY ANALYSIS
-- =====================================================

-- 1. Monthly Sales
SELECT
    FORMAT([Order Date], 'MMM yyyy') AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date]),
    FORMAT([Order Date], 'MMM yyyy')
ORDER BY
    YEAR([Order Date]),
    MONTH([Order Date]);


-- 2. Monthly Profit
SELECT
    FORMAT([Order Date], 'MMM yyyy') AS Profit_Month,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date]),
    FORMAT([Order Date], 'MMM yyyy')
ORDER BY
    YEAR([Order Date]),
    MONTH([Order Date]);


-- 3. Yearly Sales
SELECT
    YEAR([Order Date]) AS Sales_Year,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY YEAR([Order Date])
ORDER BY Sales_Year;


-- 4. Yearly Profit
SELECT
    YEAR([Order Date]) AS Profit_Year,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY YEAR([Order Date])
ORDER BY Profit_Year;


-- 5. Orders by Year
SELECT
    YEAR([Order Date]) AS Order_Year,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM dbo.Superstore_Cleaned
GROUP BY YEAR([Order Date])
ORDER BY Order_Year;


-- =====================================================
-- PHASE 5: CUSTOMER & PRODUCT ANALYSIS
-- =====================================================

-- 1. Top 10 Products by Sales
SELECT TOP 10
    [Product Name],
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY [Product Name]
ORDER BY Total_Sales DESC;


-- 2. Top 10 Products by Profit
SELECT TOP 10
    [Product Name],
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY [Product Name]
ORDER BY Total_Profit DESC;


-- 3. Top 10 Customers by Sales
SELECT TOP 10
    [Customer ID],
    [Customer Name],
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY
    [Customer ID],
    [Customer Name]
ORDER BY Total_Sales DESC;


-- 4. Top 10 Customers by Profit
SELECT TOP 10
    [Customer ID],
    [Customer Name],
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY
    [Customer ID],
    [Customer Name]
ORDER BY Total_Profit DESC;


-- 5. Top 10 States by Sales
SELECT TOP 10
    State,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY State
ORDER BY Total_Sales DESC;


-- 6. Top 10 Cities by Sales
SELECT TOP 10
    City,
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY City
ORDER BY Total_Sales DESC;


-- 7. Top 10 Cities by Profit
SELECT TOP 10
    City,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY City
ORDER BY Total_Profit DESC;


-- =====================================================
-- PHASE 6: PROFITABILITY ANALYSIS
-- =====================================================

-- 1. Profit Margin by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
        AS Profit_Margin_Percentage
FROM dbo.Superstore_Cleaned
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;


-- 2. Profit by Sub-Category
SELECT
    [Sub-Category],
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY [Sub-Category]
ORDER BY Total_Profit DESC;


-- 3. Sales by Sub-Category
SELECT
    [Sub-Category],
    SUM(Sales) AS Total_Sales
FROM dbo.Superstore_Cleaned
GROUP BY [Sub-Category]
ORDER BY Total_Sales DESC;


-- 4. Average Discount by Category
SELECT
    Category,
    AVG(Discount) AS Average_Discount
FROM dbo.Superstore_Cleaned
GROUP BY Category
ORDER BY Average_Discount DESC;


-- 5. Average Discount by Segment
SELECT
    Segment,
    AVG(Discount) AS Average_Discount
FROM dbo.Superstore_Cleaned
GROUP BY Segment
ORDER BY Average_Discount DESC;


-- 6. Loss-Making Products
SELECT
    [Product Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY [Product Name]
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;


-- 7. Loss-Making Categories
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Cleaned
GROUP BY Category
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;


-- =====================================================
-- PHASE 7: ADVANCED SQL (CTEs, WINDOW FUNCTIONS & SLA)
-- =====================================================

-- 1. Year-over-Year (YoY) Sales & Profit Growth using CTE + LAG()
WITH Yearly_Metrics AS (
    SELECT
        YEAR([Order Date]) AS Order_Year,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        COUNT(DISTINCT [Order ID]) AS Total_Orders
    FROM dbo.Superstore_Cleaned
    GROUP BY YEAR([Order Date])
)
SELECT
    Order_Year,
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY Order_Year) AS Prev_Year_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER (ORDER BY Order_Year)) * 100.0 /
        NULLIF(LAG(Total_Sales) OVER (ORDER BY Order_Year), 0),
    2) AS YoY_Sales_Growth_Pct,
    Total_Profit,
    ROUND(
        (Total_Profit - LAG(Total_Profit) OVER (ORDER BY Order_Year)) * 100.0 /
        NULLIF(LAG(Total_Profit) OVER (ORDER BY Order_Year), 0),
    2) AS YoY_Profit_Growth_Pct
FROM Yearly_Metrics
ORDER BY Order_Year;


-- 2. Top 3 Products per Category by Sales using DENSE_RANK()
WITH Product_Sales AS (
    SELECT
        Category,
        [Product Name],
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        DENSE_RANK() OVER (
            PARTITION BY Category
            ORDER BY SUM(Sales) DESC
        ) AS Sales_Rank
    FROM dbo.Superstore_Cleaned
    GROUP BY Category, [Product Name]
)
SELECT
    Category,
    Sales_Rank,
    [Product Name],
    Total_Sales,
    Total_Profit
FROM Product_Sales
WHERE Sales_Rank <= 3
ORDER BY Category, Sales_Rank;


-- 3. Cumulative (Running) Monthly Sales within Each Year
WITH Monthly_Sales AS (
    SELECT
        YEAR([Order Date]) AS Order_Year,
        MONTH([Order Date]) AS Order_Month,
        SUM(Sales) AS Monthly_Sales
    FROM dbo.Superstore_Cleaned
    GROUP BY YEAR([Order Date]), MONTH([Order Date])
)
SELECT
    Order_Year,
    Order_Month,
    Monthly_Sales,
    SUM(Monthly_Sales) OVER (
        PARTITION BY Order_Year
        ORDER BY Order_Month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_YTD_Sales
FROM Monthly_Sales
ORDER BY Order_Year, Order_Month;


-- 4. Shipping Turnaround Time (TAT) by Ship Mode
SELECT
    [Ship Mode],
    COUNT(DISTINCT [Order ID]) AS Total_Orders,
    AVG(DATEDIFF(DAY, [Order Date], [Ship Date]) * 1.0) AS Avg_Shipping_Days,
    MIN(DATEDIFF(DAY, [Order Date], [Ship Date])) AS Min_Days,
    MAX(DATEDIFF(DAY, [Order Date], [Ship Date])) AS Max_Days
FROM dbo.Superstore_Cleaned
GROUP BY [Ship Mode]
ORDER BY Avg_Shipping_Days ASC;


-- 5. Discount Band Impact on Profit Margin (Actionable Pricing Analysis)
SELECT
    CASE
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount <= 0.20 THEN '1% - 20% (Low)'
        WHEN Discount <= 0.40 THEN '21% - 40% (Medium)'
        ELSE '> 40% (High)'
    END AS Discount_Band,
    COUNT(*) AS Line_Items,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS Profit_Margin_Pct
FROM dbo.Superstore_Cleaned
GROUP BY
    CASE
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount <= 0.20 THEN '1% - 20% (Low)'
        WHEN Discount <= 0.40 THEN '21% - 40% (Medium)'
        ELSE '> 40% (High)'
    END
ORDER BY Profit_Margin_Pct DESC;


-- 6. Customer Value Segmentation (Spending-Based Customer Tiering)
WITH Customer_Summary AS (
    SELECT
        [Customer ID],
        [Customer Name],
        MAX([Order Date]) AS Last_Order_Date,
        COUNT(DISTINCT [Order ID]) AS Order_Frequency,
        SUM(Sales) AS Total_Spend,
        SUM(Profit) AS Total_Profit
    FROM dbo.Superstore_Cleaned
    GROUP BY [Customer ID], [Customer Name]
)
SELECT
    CASE
        WHEN Total_Spend >= 10000 THEN 'Tier 1: High Value'
        WHEN Total_Spend >= 3000 THEN 'Tier 2: Mid Value'
        ELSE 'Tier 3: Standard'
    END AS Customer_Tier,
    COUNT(*) AS Customer_Count,
    SUM(Total_Spend) AS Tier_Sales,
    SUM(Total_Profit) AS Tier_Profit,
    AVG(Order_Frequency * 1.0) AS Avg_Orders_Per_Customer
FROM Customer_Summary
GROUP BY
    CASE
        WHEN Total_Spend >= 10000 THEN 'Tier 1: High Value'
        WHEN Total_Spend >= 3000 THEN 'Tier 2: Mid Value'
        ELSE 'Tier 3: Standard'
    END
ORDER BY Tier_Sales DESC;



-- =====================================================
-- PHASE 8: FINAL MIS BUSINESS SUMMARY
-- =====================================================

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order ID]) AS Total_Orders,
    COUNT(DISTINCT [Customer ID]) AS Total_Customers,
    SUM(Quantity) AS Total_Quantity_Sold,
    AVG(Discount) * 100 AS Average_Discount_Percentage,
    SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
    AS Overall_Profit_Margin
FROM dbo.Superstore_Cleaned;
