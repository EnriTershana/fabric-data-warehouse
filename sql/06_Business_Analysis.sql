
-- 06. BUSINESS ANALYSIS

-- 1. Sales and profit by category
SELECT
    p.category,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit,
    SUM(f.quantity) AS units_sold
FROM dbo.FactSales f
JOIN dbo.DimProduct p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;


-- 2. Sales and profit by year
SELECT
    d.year,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit,
    COUNT(DISTINCT CONCAT(f.order_id, '|', f.customer_key)) AS total_orders
FROM dbo.FactSales f
JOIN dbo.DimDate d
    ON f.date_key = d.date_key
GROUP BY d.year
ORDER BY d.year;


-- 3. Sales and profit by region
SELECT
    l.region,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit,
    COUNT(DISTINCT CONCAT(f.order_id, '|', f.customer_key)) AS total_orders
FROM dbo.FactSales f
JOIN dbo.DimLocation l
    ON f.location_key = l.location_key
GROUP BY l.region
ORDER BY total_sales DESC;


-- 4. Top 10 products by sales
SELECT TOP 10
    p.product_name,
    SUM(f.sales) AS total_sales,
    SUM(f.quantity) AS units_sold
FROM dbo.FactSales f
JOIN dbo.DimProduct p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_sales DESC;


-- 5. Sales and profit by customer segment
SELECT
    c.segment,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit,
    COUNT(DISTINCT CONCAT(f.order_id, '|', f.customer_key)) AS total_orders
FROM dbo.FactSales f
JOIN dbo.DimCustomer c
    ON f.customer_key = c.customer_key
GROUP BY c.segment
ORDER BY total_sales DESC;


-- 6. Monthly sales and profit
SELECT
    d.year,
    d.month,
    d.month_name,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit
FROM dbo.FactSales f
JOIN dbo.DimDate d
    ON f.date_key = d.date_key
GROUP BY
    d.year,
    d.month,
    d.month_name
ORDER BY
    d.year,
    d.month;
