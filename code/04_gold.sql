%%sql
-- STEP 4 - GOLD: tables for Power BI (a simple star schema)

-- 4a. Fact table: one row per store per week
CREATE OR REPLACE TABLE fact_weekly_sales AS
SELECT * FROM silver_walmart_sales;

-- 4b. Store table: each store gets a size group based on its average weekly sales
CREATE OR REPLACE TABLE dim_store AS
SELECT
    store_id,
    CONCAT('Store ', store_id)               AS store_name,
    ROUND(AVG(weekly_sales), 0)              AS avg_weekly_sales,
    CASE
        WHEN AVG(weekly_sales) >= 1500000 THEN 'Large'
        WHEN AVG(weekly_sales) >= 800000  THEN 'Medium'
        ELSE 'Small'
    END                                      AS store_size
FROM silver_walmart_sales
GROUP BY store_id;

-- 4c. Date table: one row per week
CREATE OR REPLACE TABLE dim_date AS
SELECT DISTINCT
    week_date,
    YEAR(week_date)                          AS year,
    MONTH(week_date)                         AS month_number,
    DATE_FORMAT(week_date, 'MMM')            AS month_name,
    CONCAT('Q', QUARTER(week_date))          AS quarter
FROM silver_walmart_sales;
