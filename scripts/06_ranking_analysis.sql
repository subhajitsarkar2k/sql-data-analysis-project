
/*
===============================================================================
  6. RANKING ANALYSIS
===============================================================================
Purpose:
    - Identify the top-performing products based on total revenue.
    - Identify the worst-performing products based on total revenue.
    - Rank products according to their revenue generation.
    - Identify customers who have placed the fewest orders.

SQL Functions and Concepts Used:
    - TOP
    - SUM()
    - COUNT()
    - DISTINCT
    - LEFT JOIN
    - GROUP BY
    - HAVING
    - ORDER BY
    - DENSE_RANK()
===============================================================================
*/


-- ============================================================================
-- 1. TOP-PERFORMING PRODUCTS
-- ============================================================================

-- Identify the top 5 products generating the highest revenue.
-- Join product and sales tables and calculate total revenue per product.
-- Sort the results in descending order of revenue.

SELECT TOP 5
    p.product_name,
    SUM(s.sales_amount) AS total_revenue
FROM gold.dim_products AS p
LEFT JOIN gold.fact_sales AS s
    ON p.product_key = s.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC;


-- ============================================================================
-- 2. WORST-PERFORMING PRODUCTS
-- ============================================================================

-- Identify the 200 products generating the lowest revenue.
-- Use HAVING to exclude products without recorded sales.
-- Sort the results in ascending order of revenue.

SELECT TOP 200
    p.product_name,
    SUM(s.sales_amount) AS total_revenue
FROM gold.dim_products AS p
LEFT JOIN gold.fact_sales AS s
    ON p.product_key = s.product_key
GROUP BY p.product_name
HAVING SUM(s.sales_amount) IS NOT NULL
ORDER BY total_revenue ASC;


-- ============================================================================
-- 3. PRODUCT REVENUE RANKING
-- ============================================================================

-- Rank products based on their total revenue using DENSE_RANK().
-- Products with equal revenue receive the same rank.
-- Unlike RANK(), DENSE_RANK() does not skip subsequent rank values.
-- Return products belonging to the top 5 distinct revenue ranks.

SELECT *
FROM
(
    SELECT
        p.product_key,
        p.product_name,
        SUM(s.sales_amount) AS total_revenue,
        DENSE_RANK() OVER (
            ORDER BY SUM(s.sales_amount) DESC
        ) AS rank_amount
    FROM gold.dim_products AS p
    LEFT JOIN gold.fact_sales AS s
        ON p.product_key = s.product_key
    GROUP BY
        p.product_key,
        p.product_name
    HAVING SUM(s.sales_amount) IS NOT NULL
) AS t
WHERE rank_amount <= 5;


-- ============================================================================
-- 4. CUSTOMERS WITH THE FEWEST ORDERS
-- ============================================================================

-- Identify the top 10 customers who have placed the fewest orders.
-- Use COUNT(DISTINCT) to count unique orders for each customer.
-- LEFT JOIN ensures customers without recorded orders are also included.
-- Sort the results in ascending order of total orders.

SELECT TOP 10
    c.customer_key,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT s.order_number) AS total_orders
FROM gold.dim_customers AS c
LEFT JOIN gold.fact_sales AS s
    ON c.customer_key = s.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_orders ASC;
