%%sql
-- STEP 6 - Business questions in SQL (check these against the dashboard)

-- Total sales by year
SELECT d.year, ROUND(SUM(f.weekly_sales) / 1000000, 1) AS sales_millions
FROM fact_weekly_sales f
JOIN dim_date d ON f.week_date = d.week_date
GROUP BY d.year
ORDER BY d.year;

-- Top 5 stores
SELECT s.store_name, ROUND(SUM(f.weekly_sales) / 1000000, 1) AS sales_millions
FROM fact_weekly_sales f
JOIN dim_store s ON f.store_id = s.store_id
GROUP BY s.store_name
ORDER BY sales_millions DESC
LIMIT 5;

-- Do holiday weeks sell more?
SELECT f.holiday_name, ROUND(AVG(f.weekly_sales), 0) AS avg_weekly_sales
FROM fact_weekly_sales f
GROUP BY f.holiday_name
ORDER BY avg_weekly_sales DESC;
