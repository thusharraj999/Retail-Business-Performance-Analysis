CREATE DATABASE retail_business_analytics;

USE retail_business_analytics;

USE retail_business_analytics;


-- =====================================================
-- SECTION 1: DATA EXPLORATION & DATA QUALITY
-- =====================================================

-- Query 1: Total Number of Records

SELECT COUNT(*) AS total_rows
FROM superstore_retail_data;

-- Query 2: Duplicate Row ID Check

SELECT *
FROM superstore_retail_data
LIMIT 10;

-- Query 3: Missing Values Check

SELECT COUNT(*) AS total_rows
FROM superstore_retail_data;

-- Query 4: Date Validity Check

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids,
    COUNT(*) - COUNT(DISTINCT `Row ID`) AS duplicate_rows
FROM superstore_retail_data;

-- Query 5: Future-Dated Orders Check

SELECT
    SUM(CASE WHEN `Order ID` IS NULL OR TRIM(`Order ID`) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN `Customer ID` IS NULL OR TRIM(`Customer ID`) = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN `Product ID` IS NULL OR TRIM(`Product ID`) = '' THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN `Order Date` IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN `Sales` IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN `Profit` IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM superstore_retail_data;


-- Query 6: Sales, Profit and Quantity Validation

SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Ship Date` < `Order Date` THEN 1
            ELSE 0
        END
    ) AS invalid_shipping_dates,
    MIN(`Order Date`) AS first_order_date,
    MAX(`Order Date`) AS last_order_date
FROM superstore_retail_data;

SELECT
    COUNT(*) AS future_dated_orders,
    MIN(`Order Date`) AS first_future_order,
    MAX(`Order Date`) AS last_future_order
FROM superstore_retail_data
WHERE `Order Date` > '2026-11-21';

-- Query 7: Discount Distribution Analysis

SELECT
    SUM(CASE WHEN Sales <= 0 THEN 1 ELSE 0 END) AS zero_or_negative_sales,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS loss_making_records,
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS invalid_quantity,
    MIN(Sales) AS minimum_sales,
    MAX(Sales) AS maximum_sales,
    MIN(Profit) AS minimum_profit,
    MAX(Profit) AS maximum_profit
FROM superstore_retail_data;

-- Query 8: Shipping Mode Analysis

SELECT
    Discount,
    COUNT(*) AS transaction_count,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_retail_data
GROUP BY Discount
ORDER BY Discount;


SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2) AS avg_shipping_days
FROM superstore_retail_data
GROUP BY `Ship Mode`
ORDER BY total_sales DESC;

-- =====================================================
-- SECTION 2: OVERALL BUSINESS PERFORMANCE
-- =====================================================

# Query 9: Overall Business KPIs

SELECT
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    COUNT(DISTINCT `Product ID`) AS total_products,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percent
FROM superstore_retail_data;


-- Query 10: Category Performance Analysis

SELECT
    Category,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin
FROM superstore_retail_data
GROUP BY Category
ORDER BY total_sales DESC;

-- Query 11: Regional Performance Analysis


SELECT
    Region,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin
FROM superstore_retail_data
GROUP BY Region
ORDER BY total_sales DESC;

-- Query 12: Top 10 States by Sales

SELECT
    `State/Province`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin
FROM superstore_retail_data
GROUP BY `State/Province`
ORDER BY total_sales DESC
LIMIT 10;

-- =====================================================
-- SECTION 3: CATEGORY & SUB-CATEGORY ANALYSIS
-- =====================================================


-- Query 13: Top 10 Profitable Products

SELECT
    `Product ID`,
    `Product Name`,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_retail_data
GROUP BY `Product ID`, `Product Name`
ORDER BY total_profit DESC
LIMIT 10;

-- Query 14: Top 10 Loss-Making Products

SELECT
    `Product ID`,
    `Product Name`,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_retail_data
GROUP BY `Product ID`, `Product Name`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;


-- Query 15: Category and Sub-Category Performance

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin
FROM superstore_retail_data
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;

-- =====================================================
-- SECTION 4: CUSTOMER ANALYSIS & SEGMENTATION
-- =====================================================

-- Query 16: Customer Purchase Frequency

SELECT
    order_count,
    COUNT(*) AS number_of_customers
FROM (
    SELECT
        `Customer ID`,
        COUNT(DISTINCT `Order ID`) AS order_count
    FROM superstore_retail_data
    GROUP BY `Customer ID`
) AS customer_orders
GROUP BY order_count
ORDER BY order_count;

-- Query 17: Customer Segmentation

WITH customer_summary AS (
    SELECT
        `Customer ID`,
        COUNT(DISTINCT `Order ID`) AS total_orders,
        SUM(Sales) AS total_sales,
        SUM(Profit) AS total_profit
    FROM superstore_retail_data
    GROUP BY `Customer ID`
),
customer_segments AS (
    SELECT
        *,
        CASE
            WHEN total_orders = 1 THEN 'One-Time'
            WHEN total_orders BETWEEN 2 AND 5 THEN 'Occasional'
            ELSE 'Frequent'
        END AS customer_segment
    FROM customer_summary
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(SUM(total_profit), 2) AS total_profit
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_sales desc;

-- Query 18: Customer Lifetime Value Analysis

SELECT
    COUNT(*) AS total_customers,
    ROUND(AVG(customer_revenue), 2) AS avg_customer_revenue,
    ROUND(AVG(customer_profit), 2) AS avg_customer_profit,
    ROUND(MAX(customer_revenue), 2) AS highest_customer_revenue,
    ROUND(MIN(customer_revenue), 2) AS lowest_customer_revenue
FROM (
    SELECT
        `Customer ID`,
        SUM(Sales) AS customer_revenue,
        SUM(Profit) AS customer_profit
    FROM superstore_retail_data
    GROUP BY `Customer ID`
) AS customer_value;

-- Query 19: Top 10 Customers by Revenue

SELECT
    `Product ID`,
    `Product Name`,
    `Category`,
    `Sub-Category`,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    `Product ID`,
    `Product Name`,
    `Category`,
    `Sub-Category`
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- SECTION 5: PRODUCT PERFORMANCE ANALYSIS
-- =====================================================

-- Query 20: Top 10 Products by Revenue

SELECT
    Category,
    `Sub-Category`,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    Category,
    `Sub-Category`
ORDER BY total_profit DESC;


-- Query 21: Product Performance by Category and Sub-Category

SELECT
    `Product ID`,
    `Product Name`,
    Category,
    `Sub-Category`,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    `Product ID`,
    `Product Name`,
    Category,
    `Sub-Category`
HAVING SUM(Quantity) >= 10
   AND SUM(Sales) > 0
ORDER BY profit_margin_percent DESC
LIMIT 10;

-- Query 22: Top 10 Products by Profit Margin

SELECT
    Category,
    Discount,
    COUNT(*) AS total_transactions,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    Category,
    Discount
ORDER BY
    Category,
    Discount;


-- Query 23: Product ID and Product Name Consistency Check

SELECT
    Discount,
    COUNT(*) AS total_transactions,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY Discount
ORDER BY total_profit DESC;


-- =====================================================
-- SECTION 6: DISCOUNT & PROFITABILITY ANALYSIS
-- =====================================================

-- Query 24: Discount Impact by Category

SELECT
    Region,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS sales_rank
FROM superstore_retail_data
GROUP BY Region
ORDER BY sales_rank;

-- Query 25: Overall Discount-Level Profitability

SELECT
    `State/Province`,
    Region,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent,
    RANK() OVER (
        ORDER BY SUM(Profit) DESC
    ) AS profit_rank
FROM superstore_retail_data
GROUP BY
    `State/Province`,
    Region
ORDER BY profit_rank;


-- Query 26: Profitability Analysis of High-Discount Transactions

SELECT
    c.`Customer ID`,
    c.`Customer Name`,
    c.Segment,
    COUNT(DISTINCT s.`Order ID`) AS total_orders,
    ROUND(SUM(s.Sales), 2) AS total_revenue,
    ROUND(SUM(s.Profit), 2) AS total_profit
FROM superstore_retail_data c
INNER JOIN superstore_retail_data s
    ON c.`Customer ID` = s.`Customer ID`
GROUP BY
    c.`Customer ID`,
    c.`Customer Name`,
    c.Segment
ORDER BY total_revenue DESC
LIMIT 10;

-- =====================================================
-- SECTION 7: REGIONAL & STATE PERFORMANCE ANALYSIS
-- =====================================================

-- Query 27: Regional Performance Ranking Using RANK()

SELECT
    c.`Customer ID`,
    c.`Customer Name`,
    c.Segment,
    s.total_orders,
    s.total_revenue,
    s.total_profit
FROM
(
    SELECT
        `Customer ID`,
        COUNT(DISTINCT `Order ID`) AS total_orders,
        ROUND(SUM(Sales), 2) AS total_revenue,
        ROUND(SUM(Profit), 2) AS total_profit
    FROM superstore_retail_data
    GROUP BY `Customer ID`
) s
INNER JOIN
(
    SELECT DISTINCT
        `Customer ID`,
        `Customer Name`,
        Segment
    FROM superstore_retail_data
) c
    ON s.`Customer ID` = c.`Customer ID`
ORDER BY s.total_revenue DESC
LIMIT 10;

-- Query 28: State-Wise Profitability Ranking

SELECT
    p.`Product ID`,
    p.`Product Name`,
    p.Category,
    p.`Sub-Category`,
    s.total_quantity,
    s.total_revenue,
    s.total_profit
FROM
(
    SELECT DISTINCT
        `Product ID`,
        `Product Name`,
        Category,
        `Sub-Category`
    FROM superstore_retail_data
) p
INNER JOIN
(
    SELECT
        `Product ID`,
        SUM(Quantity) AS total_quantity,
        ROUND(SUM(Sales), 2) AS total_revenue,
        ROUND(SUM(Profit), 2) AS total_profit
    FROM superstore_retail_data
    GROUP BY `Product ID`
) s
    ON p.`Product ID` = s.`Product ID`
ORDER BY s.total_profit DESC
LIMIT 10;


-- Query 29: Top and Bottom Performing Regions/States

SELECT
    `Product ID`,
    COUNT(DISTINCT `Product Name`) AS product_name_count,
    GROUP_CONCAT(
        DISTINCT `Product Name`
        SEPARATOR ' | '
    ) AS product_names
FROM superstore_retail_data
GROUP BY `Product ID`
HAVING COUNT(DISTINCT `Product Name`) > 1
ORDER BY product_name_count DESC;


-- =====================================================
-- SECTION 8: SHIPPING PERFORMANCE ANALYSIS
-- =====================================================

-- Query 30: Shipping Performance by Ship Mode

SELECT
    `Product ID`,
    `Product Name`,
    `Order ID`,
    `Order Date`,
    Quantity,
    Sales,
    Profit
FROM superstore_retail_data
WHERE `Product ID` = 'TEC-AC-10002049'
ORDER BY `Order Date`;

-- Query 31: Shipping Performance by Region and Ship Mode

SELECT
    `Product ID`,
    `Product Name`,
    Category,
    `Sub-Category`,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    `Product ID`,
    `Product Name`,
    Category,
    `Sub-Category`
ORDER BY total_profit DESC
LIMIT 10;

-- =====================================================
-- SECTION 9: SALES TRENDS & YEAR-OVER-YEAR ANALYSIS
-- =====================================================

-- Query 32: Monthly Sales and Profit Analysis

SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS order_month,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY order_month;

-- Query 33: Yearly Business Performance

SELECT
    YEAR(`Order Date`) AS order_year,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;


-- Query 34: Year-over-Year Revenue Growth Using LAG()

WITH yearly_sales AS (
    SELECT
        YEAR(`Order Date`) AS order_year,
        SUM(Sales) AS total_revenue
    FROM superstore_retail_data
    GROUP BY YEAR(`Order Date`)
),
revenue_comparison AS (
    SELECT
        order_year,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY order_year
        ) AS previous_year_revenue
    FROM yearly_sales
)
SELECT
    order_year,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(previous_year_revenue, 2) AS previous_year_revenue,
    ROUND(
        (total_revenue - previous_year_revenue)
        / previous_year_revenue * 100,
        2
    ) AS revenue_growth_percent
FROM revenue_comparison
ORDER BY order_year;

-- =====================================================
-- SECTION 10: ADVANCED SQL ANALYSIS
-- =====================================================


-- Query 35: Top 10 Customers Using DENSE_RANK()

WITH customer_revenue AS (
    SELECT
        `Customer ID`,
        `Customer Name`,
        Segment,
        COUNT(DISTINCT `Order ID`) AS total_orders,
        ROUND(SUM(Sales), 2) AS total_revenue,
        ROUND(SUM(Profit), 2) AS total_profit
    FROM superstore_retail_data
    GROUP BY
        `Customer ID`,
        `Customer Name`,
        Segment
),
customer_ranking AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM customer_revenue
)
SELECT *
FROM customer_ranking
WHERE revenue_rank <= 10
ORDER BY revenue_rank;


-- =====================================================
-- SECTION 11: SQL VIEWS FOR POWER BI
-- =====================================================

-- Query 36: Create Overall Business KPI View

CREATE OR REPLACE VIEW retail_business_kpi AS
SELECT
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    COUNT(DISTINCT `Product ID`) AS total_products,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`),
        2
    ) AS average_order_value
FROM superstore_retail_data;


SELECT * FROM retail_business_kpi;


-- Query 37: Create Category Performance View

CREATE OR REPLACE VIEW retail_category_performance AS
SELECT
    Category,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY Category;


SELECT *
FROM retail_category_performance
ORDER BY total_revenue DESC;


-- Query 38: Create Regional Performance View

CREATE OR REPLACE VIEW retail_regional_performance AS
SELECT
    Region,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY Region;


SELECT *
FROM retail_regional_performance
ORDER BY total_revenue DESC;

-- Query 39: Create Monthly Performance View

CREATE OR REPLACE VIEW retail_monthly_performance AS
SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS order_month,
    DATE_FORMAT(`Order Date`, '%Y-%m') AS sales_month,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    DATE_FORMAT(`Order Date`, '%Y-%m');


SELECT *
FROM retail_monthly_performance
ORDER BY order_year, order_month;

-- Query 40: Create Customer Performance View

CREATE OR REPLACE VIEW retail_customer_performance AS
SELECT
    `Customer ID`,
    `Customer Name`,
    Segment,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`),
        2
    ) AS average_order_value
FROM superstore_retail_data
GROUP BY
    `Customer ID`,
    `Customer Name`,
    Segment;


SELECT *
FROM retail_customer_performance
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 41: Shipping Performance by Region and Ship Mode - under section 8

SELECT
    Region,
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        AVG(DATEDIFF(`Ship Date`, `Order Date`)),
        2
    ) AS avg_shipping_days
FROM superstore_retail_data
GROUP BY
    Region,
    `Ship Mode`
ORDER BY
    Region,
    total_orders DESC;


-- Query 42: Segment Performance by Region under section 7

SELECT
    Segment,
    Region,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100,
        2
    ) AS profit_margin_percent
FROM superstore_retail_data
GROUP BY
    Segment,
    Region
ORDER BY
    Segment,
    total_revenue DESC;