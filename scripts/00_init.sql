
/*
=============================================================
Create Database and Schemas
=============================================================
Project: Data Warehouse Analytics
Database: DataWarehouseAnalytics

Script Purpose:
    1. Drop and recreate DataWarehouseAnalytics.
    2. Create the gold schema.
    3. Create dimension and fact tables.
    4. Import CSV files into the tables.

WARNING:
    This script DROPS the existing DataWarehouseAnalytics
    database if it exists. All its data will be permanently
    deleted. Back up important data before execution.

Environment:
    Ubuntu
    SQL Server 2025
    Docker container: sqlserver2025

CSV files are stored inside the SQL Server container at:
    /var/opt/mssql/data/datasets/
=============================================================
*/

USE master;
GO

-- 1. Drop and recreate the database
IF EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouseAnalytics'
)
BEGIN
    ALTER DATABASE DataWarehouseAnalytics
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWarehouseAnalytics;
END;
GO

CREATE DATABASE DataWarehouseAnalytics;
GO

USE DataWarehouseAnalytics;
GO

-- 2. Create the gold schema
CREATE SCHEMA gold;
GO

-- 3. Create dimension and fact tables

CREATE TABLE gold.dim_customers (
    customer_key INT,
    customer_id INT,
    customer_number NVARCHAR(50),
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    country NVARCHAR(50),
    marital_status NVARCHAR(50),
    gender NVARCHAR(50),
    birth_date DATE,
    create_date DATE
);
GO

CREATE TABLE gold.dim_products (
    product_key INT,
    product_id INT,
    product_number NVARCHAR(50),
    product_name NVARCHAR(50),
    category_id NVARCHAR(50),
    category NVARCHAR(50),
    subcategory NVARCHAR(50),
    maintenance NVARCHAR(50),
    cost INT,
    product_line NVARCHAR(50),
    start_date DATE
);
GO

CREATE TABLE gold.fact_sales (
    order_number NVARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount INT,
    quantity TINYINT,
    price INT
);
GO

-- 4. Load CSV data into dimension and fact tables

-- Load customers
BULK INSERT gold.dim_customers
FROM '/var/opt/mssql/data/datasets/gold.dim_customers.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Load products
BULK INSERT gold.dim_products
FROM '/var/opt/mssql/data/datasets/gold.dim_products.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Load sales
BULK INSERT gold.fact_sales
FROM '/var/opt/mssql/data/datasets/gold.fact_sales.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 5. Verify imported data

SELECT 'dim_customers' AS table_name, COUNT(*) AS total_records
FROM gold.dim_customers

UNION ALL

SELECT 'dim_products', COUNT(*)
FROM gold.dim_products

UNION ALL

SELECT 'fact_sales', COUNT(*)
FROM gold.fact_sales;
GO

-- 6. Preview imported data

SELECT TOP 5 * FROM gold.dim_customers;
SELECT TOP 5 * FROM gold.dim_products;
SELECT TOP 5 * FROM gold.fact_sales;
GO
