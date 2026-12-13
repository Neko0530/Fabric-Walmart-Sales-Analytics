%%sql
-- STEP 5 - GOVERNANCE: data quality checks, saved as a table so the report can show them
CREATE OR REPLACE TABLE dq_checks AS
SELECT 'Rows loaded from the file' AS check_name,
       COUNT(*) AS result,
       'Should be 6,435' AS expected,
       CASE WHEN COUNT(*) = 6435 THEN 'Pass' ELSE 'Fail' END AS status
FROM bronze_walmart_sales
UNION ALL
SELECT 'Rows with missing sales',
       COUNT(*), 'Should be 0',
       CASE WHEN COUNT(*) = 0 THEN 'Pass' ELSE 'Fail' END
FROM bronze_walmart_sales WHERE Weekly_Sales IS NULL
UNION ALL
SELECT 'Rows with negative sales',
       COUNT(*), 'Should be 0',
       CASE WHEN COUNT(*) = 0 THEN 'Pass' ELSE 'Fail' END
FROM silver_walmart_sales WHERE weekly_sales < 0
UNION ALL
SELECT 'Duplicate store + week rows',
       COUNT(*) - COUNT(DISTINCT store_id, week_date), 'Should be 0',
       CASE WHEN COUNT(*) = COUNT(DISTINCT store_id, week_date) THEN 'Pass' ELSE 'Fail' END
FROM silver_walmart_sales
UNION ALL
SELECT 'Dates that failed to convert',
       COUNT(*), 'Should be 0',
       CASE WHEN COUNT(*) = 0 THEN 'Pass' ELSE 'Fail' END
FROM silver_walmart_sales WHERE week_date IS NULL
UNION ALL
SELECT 'Number of stores',
       COUNT(DISTINCT store_id), 'Should be 45',
       CASE WHEN COUNT(DISTINCT store_id) = 45 THEN 'Pass' ELSE 'Fail' END
FROM silver_walmart_sales;

SELECT * FROM dq_checks;
