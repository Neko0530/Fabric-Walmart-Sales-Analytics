%%sql
-- STEP 3 - SILVER: clean the data
-- turn the text date into a real date, use simple lowercase column names,
-- and give each holiday week a name
CREATE OR REPLACE TABLE silver_walmart_sales AS
SELECT
    CAST(Store AS INT)                        AS store_id,
    TO_DATE(CAST(Date AS STRING), 'dd-MM-yyyy')               AS week_date,
    ROUND(Weekly_Sales, 2)                    AS weekly_sales,
    Holiday_Flag                              AS holiday_flag,
    CASE
        WHEN Holiday_Flag = 0 THEN 'No holiday'
        WHEN MONTH(TO_DATE(CAST(Date AS STRING), 'dd-MM-yyyy')) = 2  THEN 'Super Bowl'
        WHEN MONTH(TO_DATE(CAST(Date AS STRING), 'dd-MM-yyyy')) = 9  THEN 'Labor Day'
        WHEN MONTH(TO_DATE(CAST(Date AS STRING), 'dd-MM-yyyy')) = 11 THEN 'Thanksgiving'
        WHEN MONTH(TO_DATE(CAST(Date AS STRING), 'dd-MM-yyyy')) = 12 THEN 'Christmas'
    END                                       AS holiday_name,
    ROUND((Temperature - 32) * 5 / 9, 1)      AS temperature_c,
    Fuel_Price                                AS fuel_price,
    ROUND(CPI, 2)                             AS cpi,
    Unemployment                              AS unemployment
FROM bronze_walmart_sales
WHERE Weekly_Sales IS NOT NULL;
