
-- 05. DIMENSION DUPLICATE CHECKS

-- 1. Check duplicate customers
SELECT
    customer_id,
    COUNT(*) AS occurrences
FROM dbo.DimCustomer
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- 2. Check duplicate products
SELECT
    product_id,
    product_name,
    COUNT(*) AS occurrences
FROM dbo.DimProduct
GROUP BY product_id, product_name
HAVING COUNT(*) > 1;


-- 3. Check duplicate locations
SELECT
    country,
    state,
    city,
    market,
    region,
    COUNT(*) AS occurrences
FROM dbo.DimLocation
GROUP BY
    country,
    state,
    city,
    market,
    region
HAVING COUNT(*) > 1;


-- 4. Check duplicate dates
SELECT
    full_date,
    COUNT(*) AS occurrences
FROM dbo.DimDate
GROUP BY full_date
HAVING COUNT(*) > 1;
