-- 08. VALIDATE SALES ANALYSIS VIEW

-- 1. Preview
SELECT TOP 10 *
FROM dbo.vw_SalesAnalysis;


-- 2. Row count and totals must match FactSales
SELECT 'fact' AS source, COUNT(*) AS row_count, SUM(sales) AS sales, SUM(profit) AS profit
FROM dbo.FactSales
UNION ALL
SELECT 'view', COUNT(*), SUM(sales), SUM(profit)
FROM dbo.vw_SalesAnalysis;
