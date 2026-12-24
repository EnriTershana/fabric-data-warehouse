
-- 07. CREATE SALES ANALYSIS VIEW

CREATE OR ALTER VIEW dbo.vw_SalesAnalysis AS
SELECT
    f.order_id,
    d.full_date,
    d.year,
    d.month,
    c.customer_name,
    c.segment,
    p.product_name,
    p.category,
    p.sub_category,
    l.region,
    l.country,
    f.sales,
    f.quantity,
    f.discount,
    f.profit,
    f.shipping_cost
FROM dbo.FactSales f
JOIN dbo.DimDate d
    ON f.date_key = d.date_key
JOIN dbo.DimCustomer c
    ON f.customer_key = c.customer_key
JOIN dbo.DimProduct p
    ON f.product_key = p.product_key
JOIN dbo.DimLocation l
    ON f.location_key = l.location_key;
