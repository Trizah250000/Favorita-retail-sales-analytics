
USE favorita_retail_analytics;

-- 1. Check records in all five tables
SELECT 'sales' AS table_name, COUNT(*) AS total_rows FROM sales
UNION ALL
SELECT 'stores', COUNT(*) FROM stores
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'holidays', COUNT(*) FROM holidays
UNION ALL
SELECT 'oil', COUNT(*) FROM oil;

-- 2. Check number of stores and product families
SELECT COUNT(DISTINCT store_nbr) AS total_stores
FROM sales;

SELECT COUNT(DISTINCT family) AS total_product_families
FROM sales;

-- 3. Check the sales date range
SELECT
    MIN(date) AS first_date,
    MAX(date) AS last_date
FROM sales;
