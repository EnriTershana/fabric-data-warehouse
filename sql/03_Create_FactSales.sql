
-- 03. CREATE FACT SALES TABLE

DROP TABLE IF EXISTS dbo.FactSales;

CREATE TABLE dbo.FactSales AS
SELECT
    ROW_NUMBER() OVER (ORDER BY s.row_id) AS sales_key,
    s.row_id,
    s.order_id,
    d.date_key,
    c.customer_key,
    p.product_key,
    l.location_key,
    s.ship_date,
    s.ship_mode,
    s.order_priority,
    s.sales,
    s.quantity,
    s.discount,
    s.profit,
    s.shipping_cost
FROM dbo.stg_RawOrders s
INNER JOIN dbo.DimCustomer c
    ON s.customer_id = c.customer_id
INNER JOIN dbo.DimProduct p
    ON s.product_id = p.product_id
    AND s.product_name = p.product_name
INNER JOIN dbo.DimLocation l
    ON s.country = l.country
    AND s.state = l.state
    AND s.city = l.city
    AND s.market = l.market
    AND s.region = l.region
INNER JOIN dbo.DimDate d
    ON s.order_date = d.full_date;
