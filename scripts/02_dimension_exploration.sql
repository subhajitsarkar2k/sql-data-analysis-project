/*
=============================================================
DIMENSION EXPLORATION
=============================================================

Purpose:
    Dimension exploration focuses on understanding the
    descriptive attributes and unique values within dimension
    tables, such as customers and products.

Importance:
    - Identifies unique customer locations and demographics.
    - Explores product categories and subcategories.
    - Understands the diversity of customer and product
      attributes.
    - Identifies missing values in important descriptive
      columns.
    - Helps detect potential data quality issues.
    - Provides a foundation for customer segmentation
      and product analysis.

=============================================================
*/


-- 1. Explore all unique countries where customers are located

SELECT DISTINCT
    country
FROM gold.dim_customers;


-- 2. Explore unique product categories, subcategories,
--    and product names

SELECT DISTINCT
    category,
    subcategory,
    product_name
FROM gold.dim_products
ORDER BY 1, 2, 3;


-- 3. Explore unique combinations of customer gender
--    and marital status

SELECT DISTINCT
    gender,
    marital_status
FROM gold.dim_customers;


-- 4. Explore unique product categories and subcategories

SELECT DISTINCT
    category,
    subcategory
FROM gold.dim_products
ORDER BY category, subcategory;


-- 5. Identify missing values in customer dimensions

SELECT
    COUNT(*) AS all_customers,
    COUNT(CASE WHEN country IS NULL THEN 1 END) AS null_country,
    COUNT(CASE WHEN gender IS NULL THEN 1 END) AS null_gender,
    COUNT(CASE WHEN marital_status IS NULL THEN 1 END) AS null_marital_status
FROM gold.dim_customers;


-- 6. Identify missing values in product dimensions

SELECT
    COUNT(*) AS all_products,
    COUNT(CASE WHEN category IS NULL THEN 1 END) AS null_category,
    COUNT(CASE WHEN subcategory IS NULL THEN 1 END) AS null_subcategory,
    COUNT(CASE WHEN product_name IS NULL THEN 1 END) AS null_product_name
FROM gold.dim_products;
