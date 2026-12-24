
-- 02. CREATE DIMENSION TABLES

-- 1. Customer Dimension
DROP TABLE IF EXISTS dbo.DimCustomer;

CREATE TABLE dbo.DimCustomer AS
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    customer_id,
    customer_name,
    segment
FROM dbo.stg_RawOrders
GROUP BY
    customer_id,
    customer_name,
    segment;


-- 2. Product Dimension (some product IDs are shared by different products)
DROP TABLE IF EXISTS dbo.DimProduct;

CREATE TABLE dbo.DimProduct AS
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id, product_name) AS product_key,
    product_id, product_name, category, sub_category
FROM dbo.stg_RawOrders
GROUP BY product_id, product_name, category, sub_category;


-- 3. Location Dimension
DROP TABLE IF EXISTS dbo.DimLocation;

CREATE TABLE dbo.DimLocation AS
SELECT
    ROW_NUMBER() OVER (
        ORDER BY country, state, city, market, region
    ) AS location_key,
    country,
    state,
    city,
    market,
    region
FROM dbo.stg_RawOrders
GROUP BY
    country,
    state,
    city,
    market,
    region;


-- 4. Date Dimension (every day from first to last order)
DROP TABLE IF EXISTS dbo.DimDate;

CREATE TABLE dbo.DimDate AS
WITH bounds AS (
    SELECT CAST(MIN(order_date) AS DATE) AS start_date,
           CAST(MAX(order_date) AS DATE) AS end_date
    FROM dbo.stg_RawOrders
),
numbers AS (
    SELECT ROW_NUMBER() OVER (ORDER BY row_id) - 1 AS n
    FROM dbo.stg_RawOrders
),
dates AS (
    SELECT DATEADD(day, CAST(x.n AS INT), b.start_date) AS full_date
    FROM numbers AS x
    CROSS JOIN bounds AS b
    WHERE x.n <= DATEDIFF(day, b.start_date, b.end_date)
)
SELECT
    ROW_NUMBER() OVER (ORDER BY full_date) AS date_key,
    full_date,
    YEAR(full_date) AS year,
    MONTH(full_date) AS month,
    CAST(DATENAME(month, full_date) AS VARCHAR(20)) AS month_name,
    DAY(full_date) AS day
FROM dates;
