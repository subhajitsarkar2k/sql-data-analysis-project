/*
===============================================================================
  4. MEASURES EXPLORATION
===============================================================================
Purpose:
    - Calculate essential business metrics using aggregate functions.
    - Measure overall sales performance and customer activity.
    - Generate a consolidated report containing key business metrics.
    - Analyze product performance based on quantity sold, revenue, and orders.

SQL Functions Used:
    - SUM()
    - AVG()
    - COUNT()
    - DISTINCT
    - UNION ALL
    - LEFT JOIN
    - GROUP BY
    - COALESCE()
    - ORDER BY
===============================================================================
*/

-- ============================================================================
-- 1. KEY BUSINESS MEASURES
-- ============================================================================

-- Find the total sales revenue.
SELECT SUM(sales_amount) AS total_sales
FROM gold.fact_sales;

-- Find the total quantity of items sold.
SELECT SUM(quantity) AS total_quantity
FROM gold.fact_sales;

-- Find the average selling price of products.
SELECT AVG(price) AS average_price
FROM gold.fact_sales;

-- Find the total number of unique orders.
SELECT COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales;

-- Find the total number of unique products.
SELECT COUNT(DISTINCT product_key) AS total_products
FROM gold.dim_products;

-- Find the total number of registered customers.
SELECT COUNT(DISTINCT customer_key) AS total_customers
FROM gold.dim_customers;

-- Find the total number of unique customers who have placed orders.
SELECT COUNT(DISTINCT customer_key) AS customers_placed_orders
FROM gold.fact_sales;


-- ============================================================================
-- 2. GENERATE A REPORT OF ALL KEY BUSINESS METRICS
-- ============================================================================

-- Combine all key business metrics into a single report using UNION ALL.
SELECT 'Total_sales' AS measure_name,
       SUM(sales_amount) AS measure_values
FROM gold.fact_sales

UNION ALL

SELECT 'Total_quantity', SUM(quantity)
FROM gold.fact_sales

UNION ALL

SELECT 'Average_Price', AVG(price)
FROM gold.fact_sales

UNION ALL

SELECT 'Total_Orders', COUNT(DISTINCT order_number)
FROM gold.fact_sales

UNION ALL

SELECT 'Total_Products', COUNT(DISTINCT product_key)
FROM gold.dim_products

UNION ALL

SELECT 'Total_Customers', COUNT(DISTINCT customer_key)
FROM gold.dim_customers

UNION ALL

SELECT 'Customers_Placed_Orders', COUNT(DISTINCT customer_key)
FROM gold.fact_sales;


-- ============================================================================
-- 3. PRODUCT PERFORMANCE ANALYSIS
-- ============================================================================

-- Analyze product performance based on quantity sold, revenue, and orders.
-- Use LEFT JOIN to include products with no recorded sales.
-- Use COALESCE() to replace NULL aggregate values with zero.
-- Sort products by total revenue in descending order.

SELECT
    p.product_key,
    p.product_name,
    COALESCE(SUM(s.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(s.sales_amount), 0) AS total_revenue,
    COUNT(DISTINCT s.order_number) AS total_orders
FROM gold.dim_products AS p
LEFT JOIN gold.fact_sales AS s
    ON p.product_key = s.product_key
GROUP BY
    p.product_key,
    p.product_name
ORDER BY total_revenue DESC;
