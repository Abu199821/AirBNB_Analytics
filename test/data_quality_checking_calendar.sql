
USE AirBNB_Analytics;
GO

--======================================================
--              BRONZE.CALENDAR
--              DATA QUALITY CHECKS
--======================================================


--======================================================
-- 1. TABLE OVERVIEW
--======================================================

-- Total rows and date range

SELECT
    COUNT_BIG(*) AS total_rows,
    MIN(date) AS first_date,
    MAX(date) AS last_date
FROM bronze.calendar;


--======================================================
-- 2. WHITESPACE CHECK
--======================================================

-- Checking unwanted spaces in string columns

SELECT *
FROM bronze.calendar
WHERE available <> TRIM(available);


--======================================================
-- 3. NULL VALUE ANALYSIS
--======================================================

SELECT
    COUNT_BIG(*) AS total_rows,

    SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) AS null_listing_id,
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN available IS NULL THEN 1 ELSE 0 END) AS null_available,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price

FROM bronze.calendar;


-- NULL PERCENTAGE ANALYSIS

SELECT
    'listing_id' AS column_name,
    COUNT_BIG(*) AS total_rows,
    SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) AS null_count,
    CAST(
        100.0 * SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0) AS DECIMAL(5,2)
    ) AS null_percentage
FROM bronze.calendar

UNION ALL

SELECT
    'date',
    COUNT_BIG(*),
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END),
    CAST(
        100.0 * SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0) AS DECIMAL(5,2)
    )
FROM bronze.calendar

UNION ALL

SELECT
    'available',
    COUNT_BIG(*),
    SUM(CASE WHEN available IS NULL THEN 1 ELSE 0 END),
    CAST(
        100.0 * SUM(CASE WHEN available IS NULL THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0) AS DECIMAL(5,2)
    )
FROM bronze.calendar

UNION ALL

SELECT
    'price',
    COUNT_BIG(*),
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END),
    CAST(
        100.0 * SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0) AS DECIMAL(5,2)
    )
FROM bronze.calendar;


--======================================================
-- 4. DUPLICATE CHECK
--======================================================

-- Checking duplicates based on listing_id + date

WITH duplicate_check AS
(
    SELECT
        listing_id,
        date,
        COUNT(*) AS duplicate_count
    FROM bronze.calendar
    GROUP BY
        listing_id,
        date
    HAVING COUNT(*) > 1
)
SELECT *
FROM duplicate_check
ORDER BY duplicate_count DESC;


-- Checking duplicate records in detail

WITH duplicate_check AS(
SELECT *,
	ROW_NUMBER() OVER (PARTITION BY listing_id, date ORDER BY listing_id) AS rn
FROM bronze.calendar)
SELECT *FROM duplicate_check
WHERE rn > 1;


--======================================================
-- 5. DATA VALIDATION
--======================================================

-- Checking available column values

SELECT
    available,
    COUNT(*) AS total_records
FROM bronze.calendar
GROUP BY available
ORDER BY available;


-- Checking unexpected available values

SELECT *
FROM bronze.calendar
WHERE available IS NOT NULL
  AND LOWER(TRIM(available)) NOT IN ('t', 'f');


-- Checking invalid or suspicious prices

SELECT *
FROM bronze.calendar
WHERE price < 0 OR price = 0;


--======================================================
-- 6. BUSINESS RULE VALIDATION
--======================================================

-- Checking relationship between availability and price

SELECT
    available,
    COUNT(*) AS total_records,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END)
    AS null_prices,
	SUM(CASE WHEN price IS NOT NULL THEN 1 ELSE 0 END)
    AS available_prices
FROM bronze.calendar
GROUP BY available
ORDER BY available;


-- Available = FALSE but price is NOT NULL

SELECT *
FROM bronze.calendar
WHERE available = 'f'
  AND price IS NOT NULL;


-- Available = TRUE but price IS NULL

SELECT *
FROM bronze.calendar
WHERE available = 't'
  AND price IS NULL;


--======================================================
-- 7. DATE VALIDATION
--======================================================

-- Checking future dates

SELECT *
FROM bronze.calendar
WHERE date > CAST(GETDATE() AS DATE);


-- Checking invalid date range (if date is NULL)

SELECT *
FROM bronze.calendar
WHERE date IS NULL;


-- Checking date distribution by year and month

SELECT
    YEAR(date) AS calendar_year,
    MONTH(date) AS calendar_month,
    DATENAME(MONTH, date) AS month_name,
    COUNT(*) AS total_records

FROM bronze.calendar
WHERE date IS NOT NULL

GROUP BY
    YEAR(date),
    MONTH(date),
    DATENAME(MONTH, date)

ORDER BY
    calendar_year,
    calendar_month;


--======================================================
-- 8. PRICE DISTRIBUTION ANALYSIS
--======================================================
SELECT DISTINCT price
FROM bronze.calendar
WHERE price IS NOT NULL;

SELECT 
	listing_id,
	date,
	CASE WHEN available='f' then 0 ELSE 1 END AS available,
	CAST(REPLACE(REPLACE(price,'$',''),',','') AS DECIMAL(10,2)) AS price
FROM bronze.calendar
