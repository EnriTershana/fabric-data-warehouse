
-- 01. STAGING VALIDATION

-- 1. Total number of staging rows
SELECT COUNT(*) AS total_rows
FROM dbo.stg_RawOrders;


-- 2. Preview staging records
SELECT TOP 10 *
FROM dbo.stg_RawOrders;


-- 3. Unique orders
SELECT COUNT(DISTINCT order_id) AS unique_orders
FROM dbo.stg_RawOrders;


-- 4. Unique customers
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM dbo.stg_RawOrders;


-- 5. Unique products
SELECT COUNT(DISTINCT product_id) AS unique_products
FROM dbo.stg_RawOrders;


-- 6. Duplicate row IDs
SELECT
    COUNT(*) - COUNT(DISTINCT row_id) AS duplicate_row_ids
FROM dbo.stg_RawOrders;
