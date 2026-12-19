
/*
===============================================================================
  5. MAGNITUDE ANALYSIS
===============================================================================
Purpose:
    - Analyze the magnitude of business metrics across different dimensions.
    - Understand customer distribution across countries and genders.
    - Evaluate product distribution and average product cost by category.
    - Identify revenue contributions from different product categories
      and individual customers.
    - Analyze the quantity of items sold across different countries.

SQL Functions and Concepts Used:
    - COUNT()
    - DISTINCT
    - AVG()
    - SUM()
    - LEFT JOIN
    - GROUP BY
    - ORDER BY
===============================================================================
*/


-- ============================================================================
-- 1. CUSTOMER DISTRIBUTION ANALYSIS
-- ============================================================================

-- How many customers do we have in each country?
SELECT
    country,
    COUNT(DISTINCT customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY country;


-- Find the total number of customers by gender.
SELECT
    gender,
    COUNT(customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY gender;


-- ============================================================================
-- 2. PRODUCT DISTRIBUTION AND COST ANALYSIS
-- ============================================================================

-- Which product category has the most products?
SELECT
    category,
    COUNT(DISTINCT product_key) AS total_products
FROM gold.dim_products
GROUP BY category;


-- What is the average product cost in each category?
SELECT
    category,
    AVG(cost) AS avg_costs
FROM gold.dim_products
GROUP BY category
ORDER BY avg_costs DESC;


-- ============================================================================
-- 3. REVENUE ANALYSIS
-- ============================================================================

-- Which product category generates the highest revenue?
-- Join product and sales tables to calculate revenue by category.
SELECT
    p.category,
    SUM(s.sales_amount) AS total_revenue
FROM gold.dim_products AS p
LEFT JOIN gold.fact_sales AS s
    ON p.product_key = s.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;


-- Which customers generate the most revenue?
-- Join customer and sales tables to calculate revenue per customer.
SELECT
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(s.sales_amount) AS total_revenue
FROM gold.dim_customers AS c
LEFT JOIN gold.fact_sales AS s
    ON c.customer_key = s.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;


-- ============================================================================
-- 4. SALES QUANTITY DISTRIBUTION BY COUNTRY
-- ============================================================================

-- Which country accounts for the highest quantity of items sold?
-- Join customer and sales tables to analyze item sales by country.
SELECT
    c.country,
    SUM(s.quantity) AS total_sold_items
FROM gold.dim_customers AS c
LEFT JOIN gold.fact_sales AS s
    ON c.customer_key = s.customer_key
GROUP BY
    c.country
ORDER BY total_sold_items DESC;
