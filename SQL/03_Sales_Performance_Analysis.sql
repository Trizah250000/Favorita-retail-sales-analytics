USE favorita_retail_analytics;

-- Overall sales performance
SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_units_sold,
    ROUND(AVG(sales), 2) AS average_units_per_record,
    ROUND(MIN(sales), 2) AS minimum_sales,
    ROUND(MAX(sales), 2) AS maximum_sales
FROM sales;

-- Monthly Sales Trends
SELECT
    YEAR(date) AS sales_year,
    MONTH(date) AS sales_month,
    ROUND(SUM(sales), 2) AS total_units_sold
FROM sales
GROUP BY YEAR(date), MONTH(date)
ORDER BY sales_year, sales_month;

-- Top 10 Product Families

SELECT
    family,
    ROUND(SUM(sales), 2) AS total_units_sold,
    ROUND(AVG(sales), 2) AS average_sales_per_record
FROM sales
GROUP BY family
ORDER BY total_units_sold DESC
LIMIT 10;

-- Lowest Performing Product Families

SELECT
    family,
    ROUND(SUM(sales), 2) AS total_units_sold
FROM sales
GROUP BY family
ORDER BY total_units_sold ASC
LIMIT 10;

-- Sales Perfomance by store

SELECT
    store_nbr,
    ROUND(SUM(sales), 2) AS total_units_sold,
    ROUND(AVG(sales), 2) AS average_sales_per_record
FROM sales
GROUP BY store_nbr
ORDER BY total_units_sold DESC;