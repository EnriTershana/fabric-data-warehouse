
-- 04. FACT SALES AND WAREHOUSE VALIDATION

-- 1. Validate FactSales row count and totals
SELECT
    COUNT(*) AS fact_rows,
    COUNT(DISTINCT row_id) AS unique_sales_lines,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM dbo.FactSales;


-- 2. Compare FactSales totals against staging
SELECT
    SUM(sales) AS staging_sales,
    SUM(profit) AS staging_profit
FROM dbo.stg_RawOrders;


-- 3. Validate dimension key matching
SELECT
    COUNT(*) AS total_fact_rows,
    COUNT(c.customer_key) AS matched_customers,
    COUNT(p.product_key) AS matched_products,
    COUNT(l.location_key) AS matched_locations,
    COUNT(d.date_key) AS matched_dates
FROM dbo.FactSales f
LEFT JOIN dbo.DimCustomer c
    ON f.customer_key = c.customer_key
LEFT JOIN dbo.DimProduct p
    ON f.product_key = p.product_key
LEFT JOIN dbo.DimLocation l
    ON f.location_key = l.location_key
LEFT JOIN dbo.DimDate d
    ON f.date_key = d.date_key;


-- 4. Check row counts across all warehouse tables
SELECT
    'DimCustomer' AS table_name, COUNT(*) AS total_rows
FROM dbo.DimCustomer

UNION ALL

SELECT 'DimProduct', COUNT(*) FROM dbo.DimProduct

UNION ALL

SELECT 'DimLocation', COUNT(*) FROM dbo.DimLocation

UNION ALL

SELECT 'DimDate', COUNT(*) FROM dbo.DimDate

UNION ALL

SELECT 'FactSales', COUNT(*) FROM dbo.FactSales;
