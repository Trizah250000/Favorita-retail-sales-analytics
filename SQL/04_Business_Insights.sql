USE favorita_retail_analytics;

-- Compare sales records with and without recorded promotions
SELECT
    CASE
        WHEN onpromotion > 0 THEN 'Promotion recorded'
        ELSE 'No promotion recorded'
    END AS promotion_status,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_units_sold,
    ROUND(AVG(sales), 2) AS average_units_sold
FROM sales
GROUP BY promotion_status;

-- Compare sales performance across store types
SELECT
    st.type AS store_type,
    COUNT(DISTINCT s.store_nbr) AS number_of_stores,
    ROUND(SUM(s.sales), 2) AS total_units_sold,
    ROUND(AVG(s.sales), 2) AS average_units_per_record
FROM sales s
JOIN stores st
    ON s.store_nbr = st.store_nbr
GROUP BY st.type
ORDER BY total_units_sold DESC;

-- Transactions and Sales Perfomance
-- Examine sales volume relative to customer transactions
SELECT
    st.type AS store_type,
    SUM(t.transactions) AS total_transactions,
    ROUND(SUM(d.daily_sales), 2) AS total_units_sold,
    ROUND(
        SUM(d.daily_sales) / NULLIF(SUM(t.transactions), 0), 2
    ) AS units_per_transaction
FROM (
    SELECT
        date,
        store_nbr,
        SUM(sales) AS daily_sales
    FROM sales
    GROUP BY date, store_nbr
) d
JOIN transactions t
    ON d.date = t.date
    AND d.store_nbr = t.store_nbr
JOIN stores st
    ON d.store_nbr = st.store_nbr
GROUP BY st.type
ORDER BY total_units_sold DESC; 

-- Compare daily sales on holiday and non-holiday dates
WITH holiday_dates AS (
    SELECT DISTINCT date
    FROM holidays
),
daily_sales AS (
    SELECT
        date,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY date
)
SELECT
    CASE
        WHEN h.date IS NOT NULL THEN 'Holiday'
        ELSE 'Non-holiday'
    END AS day_type,
    COUNT(*) AS number_of_days,
    ROUND(SUM(d.total_sales), 2) AS total_units_sold,
    ROUND(AVG(d.total_sales), 2) AS average_daily_sales
FROM daily_sales d
LEFT JOIN holiday_dates h
    ON d.date = h.date
GROUP BY day_type;

-- Compare monthly sales volume with average oil prices
WITH monthly_sales AS (
    SELECT
        YEAR(date) AS sales_year,
        MONTH(date) AS sales_month,
        SUM(sales) AS total_units_sold
    FROM sales
    GROUP BY YEAR(date), MONTH(date)
),
monthly_oil AS (
    SELECT
        YEAR(date) AS oil_year,
        MONTH(date) AS oil_month,
        AVG(dcoilwtico) AS average_oil_price
    FROM oil
    GROUP BY YEAR(date), MONTH(date)
)
SELECT
    ms.sales_year,
    ms.sales_month,
    ROUND(ms.total_units_sold, 2) AS total_units_sold,
    ROUND(mo.average_oil_price, 2) AS average_oil_price
FROM monthly_sales ms
LEFT JOIN monthly_oil mo
    ON ms.sales_year = mo.oil_year
    AND ms.sales_month = mo.oil_month
ORDER BY ms.sales_year, ms.sales_month;