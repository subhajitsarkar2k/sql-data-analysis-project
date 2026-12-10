/*
=============================================================
DATABASE EXPLORATION
=============================================================

Purpose:
    Database exploration is the initial phase of Exploratory
    Data Analysis (EDA). It helps understand the structure,
    organization, and metadata of the database before
    performing detailed analysis.

Importance:
    - Identifies available tables and database objects.
    - Examines column names, data types, and nullability.
    - Identifies existing constraints such as primary keys,
      foreign keys, and unique constraints.
    - Provides an understanding of the database structure.
    - Helps identify potential data quality issues and
      prepares the foundation for further analysis.

=============================================================
*/


-- 1. Explore available tables
SELECT *
FROM INFORMATION_SCHEMA.TABLES;


-- 2. Explore columns and their properties
SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers';


-- 3. Explore table constraints
SELECT *
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'gold'
  AND TABLE_NAME = 'dim_products';
