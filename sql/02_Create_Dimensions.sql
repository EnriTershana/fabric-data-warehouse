
-- 02. CREATE DIMENSION TABLES

-- 1. Customer Dimension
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


-- 2. Product Dimension
CREATE TABLE dbo.DimProduct AS
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id) AS product_key,
    product_id,
    MIN(product_name) AS product_name,
    MIN(category) AS category,
    MIN(sub_category) AS sub_category
FROM dbo.stg_RawOrders
GROUP BY product_id;


-- 3. Location Dimension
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


-- 4. Date Dimension
CREATE TABLE dbo.DimDate AS
SELECT
    ROW_NUMBER() OVER (ORDER BY order_date) AS date_key,
    order_date AS full_date,
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    CAST(DATENAME(month, order_date) AS VARCHAR(20)) AS month_name,
    DAY(order_date) AS day
FROM dbo.stg_RawOrders
GROUP BY order_date;
