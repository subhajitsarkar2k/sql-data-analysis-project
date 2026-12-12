/*
===============================================================================
Date Exploration
===============================================================================
Purpose:
    Explore date-related information in the Gold layer tables to understand
    the time span of sales activities, customer age distribution, yearly and
    monthly sales trends, and shipping duration.

SQL Functions Used:
    MIN(), MAX(), DATEDIFF(), YEAR(), MONTH(), GETDATE(),
    COALESCE(), CAST(), COUNT(), SUM(), AVG()

Key Analysis:
    1. Identify the first and last order dates.
    2. Explore the oldest and youngest customer birthdates.
    3. Analyze yearly sales performance.
    4. Analyze monthly sales trends.
    5. Calculate average, maximum, and minimum shipping duration.

Note:
    Missing order dates are displayed as 'Unknown_Date' to retain records
    with unavailable date information in the analysis.
===============================================================================
*/

-- 1. Explore Order Date Range
-- Identify the first and last order dates and calculate the overall
-- sales period in months.

SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS order_range_months
FROM gold.fact_sales;


-- 2. Explore Customer Birthdates
-- Identify the oldest and youngest birthdates and calculate their
-- approximate ages based on the current date.

SELECT
    MIN(birth_date) AS oldest_birth_date,
    DATEDIFF(YEAR, MIN(birth_date), GETDATE()) AS oldest_age,
    MAX(birth_date) AS youngest_birth_date,
    DATEDIFF(YEAR, MAX(birth_date), GETDATE()) AS youngest_age
FROM gold.dim_customers;


-- 3. Analyze Sales by Year
-- Calculate the total number of unique orders and total sales for each year.

SELECT
    COALESCE(CAST(YEAR(order_date) AS VARCHAR(10)), 'Unknown_Date') AS order_year,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(sales_amount) AS total_sales_amount
FROM gold.fact_sales
GROUP BY YEAR(order_date)
ORDER BY YEAR(order_date);


-- 4. Analyze Monthly Sales Trends
-- Calculate the total number of unique orders and total sales for each month
-- within each year to identify monthly sales patterns.

SELECT
    COALESCE(CAST(YEAR(order_date) AS VARCHAR(10)), 'Unknown_Date') AS order_year,
    COALESCE(CAST(MONTH(order_date) AS VARCHAR(10)), 'Unknown_Date') AS order_month,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(sales_amount) AS total_sales_amount
FROM gold.fact_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);


-- 5. Analyze Shipping Duration
-- Calculate the average, maximum, and minimum number of days between
-- order placement and shipping.

SELECT
    AVG(DATEDIFF(DAY, order_date, shipping_date)) AS avg_shipping_days,
    MAX(DATEDIFF(DAY, order_date, shipping_date)) AS max_shipping_days,
    MIN(DATEDIFF(DAY, order_date, shipping_date)) AS min_shipping_days
FROM gold.fact_sales;
