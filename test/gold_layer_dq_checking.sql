
/*
================================================================
PROJECT:       Airbnb Analytics Data Warehouse
SCRIPT NAME:   gold_quality_checks.sql
DATABASE:      AirBNB_Analytics
AUTHOR:        ABDULHAFIZ JURAEV
PLATFORM:      Microsoft SQL Server - T-SQL

================================================================
SCRIPT PURPOSE:

    This script performs Data Quality validation on all
    dimension and fact tables in the Gold Layer.

    The objective is to ensure that transformed data from
    the Silver Layer is accurate, complete, consistent,
    unique and reliable for analytical reporting.

    DATA QUALITY TESTING CATEGORIES:

    1. Row Count Reconciliation
    2. NULL Value Validation
    3. Duplicate Detection
    4. Primary Key Validation
    5. Foreign Key Validation
    6. Data Type and Format Validation
    7. Business Rules Validation
    8. Silver-to-Gold Mapping Validation
    9. Cross-Table Referential Integrity

================================================================
TABLES UNDER TEST:

    DIMENSION TABLES:
        - gold.dim_listing
        - gold.dim_date

    FACT TABLES:
        - gold.fact_listing
        - gold.fact_calendar
        - gold.fact_reviews

================================================================
EXPECTED RESULTS:

    - Row counts should reconcile with source data.
    - Primary keys should be unique and NOT NULL.
    - Foreign keys should reference existing dimensions.
    - No unexpected duplicate records should exist.
    - Date keys and date attributes should be valid.
    - Business rules should be respected.
    - Silver-to-Gold mappings should match.
    - Missing source information should be evaluated
      rather than automatically replaced.

================================================================
IMPORTANT:

    This script is READ-ONLY.
    It does not modify or delete existing data.

================================================================
*/


USE AirBNB_Analytics;
GO


/* ============================================================
   1. DIM_LISTING DATA QUALITY CHECKS
============================================================ */


-- 1.1 CHECK: ROW COUNT RECONCILIATION
-- Purpose: Compare Silver and Gold listing record counts.

SELECT
    (SELECT COUNT(*) FROM silver.listings) AS silver_count,
    (SELECT COUNT(*) FROM gold.dim_listing) AS gold_count;


-- 1.2 CHECK: PRIMARY KEY NULL VALIDATION
-- Purpose: Identify missing listing keys.

SELECT *
FROM gold.dim_listing
WHERE listing_key IS NULL
   OR listing_id IS NULL;


-- 1.3 CHECK: DUPLICATE LISTING ID
-- Purpose: Ensure each source listing is represented once.

SELECT
    listing_id,
    COUNT(*) AS duplicate_count
FROM gold.dim_listing
GROUP BY listing_id
HAVING COUNT(*) > 1;


-- 1.4 CHECK: IMPORTANT ATTRIBUTE NULL PROFILING
-- Purpose: Identify missing values in important attributes.

SELECT
    SUM(CASE WHEN listing_name IS NULL THEN 1 ELSE 0 END) AS null_listing_name,
    SUM(CASE WHEN host_id IS NULL THEN 1 ELSE 0 END) AS null_host_id,
    SUM(CASE WHEN property_type IS NULL THEN 1 ELSE 0 END) AS null_property_type,
    SUM(CASE WHEN room_type IS NULL THEN 1 ELSE 0 END) AS null_room_type,
    SUM(CASE WHEN accommodates IS NULL THEN 1 ELSE 0 END) AS null_accommodates
FROM gold.dim_listing;


-- 1.5 CHECK: HOST INFORMATION MAPPING
-- Purpose: Compare host information between Silver and Gold.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing g
    ON s.id = g.listing_id
WHERE
    ISNULL(s.host_id, -1) <> ISNULL(g.host_id, -1)
    OR ISNULL(s.host_since, '19000101') <> ISNULL(g.host_since, '19000101')
    OR ISNULL(s.host_listings_count, -1) <> ISNULL(g.host_listings_count, -1);


-- 1.6 CHECK: HOST ATTRIBUTES MAPPING
-- Purpose: Validate host response and Superhost attributes.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing g
    ON s.id = g.listing_id
WHERE
    ISNULL(s.host_response_time, '') <> ISNULL(g.host_response_time, '')
    OR ISNULL(s.host_response_rate, -1) <> ISNULL(g.host_response_rate, -1)
    OR ISNULL(s.host_acceptance_rate, -1) <> ISNULL(g.host_acceptance_rate, -1)
    OR ISNULL(s.host_is_superhost, -1) <> ISNULL(g.host_is_superhost, -1);


-- 1.7 CHECK: PROPERTY INFORMATION MAPPING
-- Purpose: Validate neighbourhood, city, country and property types.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing g
    ON s.id = g.listing_id
WHERE
    ISNULL(s.neighbourhood_cleansed, '') <> ISNULL(g.neighbourhood, '')
    OR ISNULL(s.city, '') <> ISNULL(g.city, '')
    OR ISNULL(s.country, '') <> ISNULL(g.country, '')
    OR ISNULL(s.property_type, '') <> ISNULL(g.property_type, '')
    OR ISNULL(s.room_type, '') <> ISNULL(g.room_type, '');


-- 1.8 CHECK: PHYSICAL PROPERTY ATTRIBUTES MAPPING
-- Purpose: Validate location and physical property attributes.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing g
    ON s.id = g.listing_id
WHERE
    ISNULL(s.latitude, -999) <> ISNULL(g.latitude, -999)
    OR ISNULL(s.longitude, -999) <> ISNULL(g.longitude, -999)
    OR ISNULL(s.accommodates, -1) <> ISNULL(g.accommodates, -1)
    OR ISNULL(s.bathrooms, -1) <> ISNULL(g.bathrooms, -1)
    OR ISNULL(s.bedrooms, -1) <> ISNULL(g.bedrooms, -1)
    OR ISNULL(s.beds, -1) <> ISNULL(g.beds, -1);


-- 1.9 CHECK: AMENITIES AND BOOKING MAPPING
-- Purpose: Validate amenities and instant booking attributes.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing g
    ON s.id = g.listing_id
WHERE
    ISNULL(s.amenities, '') <> ISNULL(g.amenities, '')
    OR ISNULL(s.instant_bookable, -1) <> ISNULL(g.instant_bookable, -1);


-- 1.10 CHECK: GEOGRAPHICAL VALIDATION
-- Purpose: Identify invalid latitude and longitude coordinates.

SELECT *
FROM gold.dim_listing
WHERE
    latitude NOT BETWEEN -90 AND 90
    OR longitude NOT BETWEEN -180 AND 180;


/* ============================================================
   2. DIM_DATE DATA QUALITY CHECKS
============================================================ */


-- 2.1 CHECK: ROW COUNT RECONCILIATION
-- Purpose: Compare distinct Silver dates with Gold date records.

SELECT
    (
        SELECT COUNT(*)
        FROM (
            SELECT date FROM silver.calendar
            UNION
            SELECT date FROM silver.reviews
        ) source_dates
    ) AS source_count,
    (SELECT COUNT(*) FROM gold.dim_date) AS gold_count;


-- 2.2 CHECK: PRIMARY KEY NULL VALIDATION
-- Purpose: Identify missing date keys and full dates.

SELECT *
FROM gold.dim_date
WHERE date_key IS NULL
   OR full_date IS NULL;


-- 2.3 CHECK: DUPLICATE DATE KEY
-- Purpose: Ensure every date_key is unique.

SELECT
    date_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_date
GROUP BY date_key
HAVING COUNT(*) > 1;


-- 2.4 CHECK: DATE KEY VALIDATION
-- Purpose: Verify YYYYMMDD date key format.

SELECT *
FROM gold.dim_date
WHERE date_key <> CAST(
    CONVERT(CHAR(8), full_date, 112) AS INT
);


-- 2.5 CHECK: DATE ATTRIBUTES VALIDATION
-- Purpose: Verify derived calendar attributes.

SELECT *
FROM gold.dim_date
WHERE
    [day] <> DAY(full_date)
    OR day_name <> DATENAME(WEEKDAY, full_date)
    OR [week] <> DATEPART(WEEK, full_date)
    OR [month] <> MONTH(full_date)
    OR month_name <> DATENAME(MONTH, full_date)
    OR [quarter] <> DATEPART(QUARTER, full_date)
    OR [year] <> YEAR(full_date);


-- 2.6 CHECK: WEEKEND FLAG VALIDATION
-- Purpose: Ensure Saturday and Sunday are marked as weekends.

SELECT *
FROM gold.dim_date
WHERE weekend_flag <>
    CASE
        WHEN DATENAME(WEEKDAY, full_date) IN ('Saturday', 'Sunday')
        THEN 1
        ELSE 0
    END;


-- 2.7 CHECK: SOURCE DATE COMPLETENESS
-- Purpose: Ensure all source dates exist in Gold dimension.

SELECT source_dates.date
FROM (
    SELECT date FROM silver.calendar
    UNION
    SELECT date FROM silver.reviews
) source_dates
LEFT JOIN gold.dim_date g
    ON source_dates.date = g.full_date
WHERE g.date_key IS NULL;


/* ============================================================
   3. FACT_LISTING DATA QUALITY CHECKS
============================================================ */


-- 3.1 CHECK: ROW COUNT RECONCILIATION
-- Purpose: Compare Silver listings and Gold fact records.

SELECT
    (SELECT COUNT(*) FROM silver.listings) AS silver_count,
    (SELECT COUNT(*) FROM gold.fact_listing) AS gold_count;


-- 3.2 CHECK: NULL VALUES
-- Purpose: Profile missing values in important fact columns.

SELECT
    SUM(CASE WHEN listing_key IS NULL THEN 1 ELSE 0 END) AS null_listing_key,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price,
    SUM(CASE WHEN minimum_nights IS NULL THEN 1 ELSE 0 END) AS null_minimum_nights,
    SUM(CASE WHEN maximum_nights IS NULL THEN 1 ELSE 0 END) AS null_maximum_nights,
    SUM(CASE WHEN availability_365 IS NULL THEN 1 ELSE 0 END) AS null_availability,
    SUM(CASE WHEN number_of_reviews IS NULL THEN 1 ELSE 0 END) AS null_number_of_reviews
FROM gold.fact_listing;


-- 3.3 CHECK: DUPLICATE LISTING KEY
-- Purpose: Ensure one fact record exists per listing.

SELECT
    listing_key,
    COUNT(*) AS duplicate_count
FROM gold.fact_listing
GROUP BY listing_key
HAVING COUNT(*) > 1;


-- 3.4 CHECK: LISTING FOREIGN KEY
-- Purpose: Ensure every fact listing references a valid dimension.

SELECT f.*
FROM gold.fact_listing f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 3.5 CHECK: PRICE VALIDATION
-- Purpose: Identify negative prices and fees.

SELECT *
FROM gold.fact_listing
WHERE price < 0
    OR cleaning_fee < 0
    OR extra_people < 0;


-- 3.6 CHECK: BUSINESS RULE VALIDATION
-- Purpose: Validate night restrictions and annual availability.

SELECT *
FROM gold.fact_listing
WHERE minimum_nights < 0
    OR maximum_nights < 0
    OR minimum_nights > maximum_nights
    OR availability_365 NOT BETWEEN 0 AND 365;


-- 3.7 CHECK: REVIEW METRICS VALIDATION
-- Purpose: Validate review counts, ratings and monthly reviews.

SELECT *
FROM gold.fact_listing
WHERE number_of_reviews < 0
    OR reviews_per_month < 0
    OR review_scores_rating NOT BETWEEN 0 AND 100;


-- 3.8 CHECK: SILVER TO GOLD MAPPING
-- Purpose: Verify listing measures were transferred correctly.

SELECT s.id
FROM silver.listings s
INNER JOIN gold.dim_listing d
    ON s.id = d.listing_id
INNER JOIN gold.fact_listing f
    ON d.listing_key = f.listing_key
WHERE
    ISNULL(s.price, -1) <> ISNULL(f.price, -1)
    OR ISNULL(s.cleaning_fee, -1) <> ISNULL(f.cleaning_fee, -1)
    OR ISNULL(s.extra_people, -1) <> ISNULL(f.extra_people, -1)
    OR ISNULL(s.minimum_nights, -1) <> ISNULL(f.minimum_nights, -1)
    OR ISNULL(s.maximum_nights, -1) <> ISNULL(f.maximum_nights, -1)
    OR ISNULL(s.availability_365, -1) <> ISNULL(f.availability_365, -1)
    OR ISNULL(s.number_of_reviews, -1) <> ISNULL(f.number_of_reviews, -1)
    OR ISNULL(s.review_scores_rating, -1) <> ISNULL(f.review_scores_rating, -1)
    OR ISNULL(s.reviews_per_month, -1) <> ISNULL(f.reviews_per_month, -1)
    OR ISNULL(s.first_review, '19000101') <> ISNULL(f.first_review, '19000101')
    OR ISNULL(s.last_review, '19000101') <> ISNULL(f.last_review, '19000101');


/* ============================================================
   4. FACT_CALENDAR DATA QUALITY CHECKS
============================================================ */


-- 4.1 CHECK: ROW COUNT RECONCILIATION
-- Purpose: Compare Silver calendar and Gold fact records.

SELECT
    (SELECT COUNT(*) FROM silver.calendar) AS silver_count,
    (SELECT COUNT(*) FROM gold.fact_calendar) AS gold_count;


-- 4.2 CHECK: NULL VALUES
-- Purpose: Profile missing listing, date, availability and price.

SELECT
    SUM(CASE WHEN listing_key IS NULL THEN 1 ELSE 0 END) AS null_listing_key,
    SUM(CASE WHEN date_key IS NULL THEN 1 ELSE 0 END) AS null_date_key,
    SUM(CASE WHEN available IS NULL THEN 1 ELSE 0 END) AS null_available,
    SUM(CASE WHEN nightly_price IS NULL THEN 1 ELSE 0 END) AS null_nightly_price
FROM gold.fact_calendar;


-- 4.3 CHECK: DUPLICATE LISTING AND DATE
-- Purpose: Ensure one record per listing per calendar date.

SELECT
    listing_key,
    date_key,
    COUNT(*) AS duplicate_count
FROM gold.fact_calendar
GROUP BY listing_key, date_key
HAVING COUNT(*) > 1;


-- 4.4 CHECK: LISTING FOREIGN KEY
-- Purpose: Validate listing dimension relationships.

SELECT f.*
FROM gold.fact_calendar f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 4.5 CHECK: DATE FOREIGN KEY
-- Purpose: Validate date dimension relationships.

SELECT f.*
FROM gold.fact_calendar f
LEFT JOIN gold.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;


-- 4.6 CHECK: AVAILABLE FLAG
-- Purpose: Ensure availability contains only 0 or 1.

SELECT *
FROM gold.fact_calendar
WHERE available NOT IN (0, 1)
    OR available IS NULL;


-- 4.7 CHECK: NIGHTLY PRICE
-- Purpose: Identify negative nightly prices.

SELECT *
FROM gold.fact_calendar
WHERE nightly_price < 0;


-- 4.8 CHECK: SILVER TO GOLD MAPPING
-- Purpose: Validate listing, date, availability and nightly price.

SELECT
    s.listing_id,
    s.date
FROM silver.calendar s
INNER JOIN gold.dim_listing d
    ON s.listing_id = d.listing_id
INNER JOIN gold.fact_calendar f
    ON d.listing_key = f.listing_key
    AND CAST(CONVERT(CHAR(8), s.date, 112) AS INT) = f.date_key
WHERE
    ISNULL(s.available, -1) <> ISNULL(f.available, -1)
    OR ISNULL(s.price, -1) <> ISNULL(f.nightly_price, -1);


/* ============================================================
   5. FACT_REVIEWS DATA QUALITY CHECKS
============================================================ */


-- 5.1 CHECK: ROW COUNT RECONCILIATION
-- Purpose: Compare Silver reviews and Gold fact records.

SELECT
    (SELECT COUNT(*) FROM silver.reviews) AS silver_count,
    (SELECT COUNT(*) FROM gold.fact_reviews) AS gold_count;


-- 5.2 CHECK: NULL VALUES
-- Purpose: Profile missing review and reviewer information.

SELECT
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS null_review_id,
    SUM(CASE WHEN listing_key IS NULL THEN 1 ELSE 0 END) AS null_listing_key,
    SUM(CASE WHEN date_key IS NULL THEN 1 ELSE 0 END) AS null_date_key,
    SUM(CASE WHEN reviewer_id IS NULL THEN 1 ELSE 0 END) AS null_reviewer_id,
    SUM(CASE WHEN reviewer_name IS NULL THEN 1 ELSE 0 END) AS null_reviewer_name,
    SUM(CASE WHEN comments IS NULL THEN 1 ELSE 0 END) AS null_comments
FROM gold.fact_reviews;


-- 5.3 CHECK: DUPLICATE REVIEW ID
-- Purpose: Ensure each review has a unique identifier.

SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM gold.fact_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;


-- 5.4 CHECK: LISTING FOREIGN KEY
-- Purpose: Ensure each review references an existing listing.

SELECT f.*
FROM gold.fact_reviews f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 5.5 CHECK: DATE FOREIGN KEY
-- Purpose: Ensure each review references an existing date.

SELECT f.*
FROM gold.fact_reviews f
LEFT JOIN gold.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;


-- 5.6 CHECK: REVIEWER INFORMATION
-- Purpose: Identify missing reviewer names and comments.
-- Note: NULL comments are profiled, not automatically errors.

SELECT
    SUM(CASE WHEN reviewer_name IS NULL OR LTRIM(RTRIM(reviewer_name)) = '' THEN 1 ELSE 0 END) AS missing_reviewer_name,
    SUM(CASE WHEN comments IS NULL OR LTRIM(RTRIM(comments)) = '' THEN 1 ELSE 0 END) AS missing_comments
FROM gold.fact_reviews;


-- 5.7 CHECK: SILVER TO GOLD MAPPING
-- Purpose: Verify review ID, listing, date and reviewer information.

SELECT s.id
FROM silver.reviews s
INNER JOIN gold.fact_reviews f
    ON CAST(s.id AS NVARCHAR(255)) = f.review_id
LEFT JOIN gold.dim_listing d
    ON s.listing_id = d.listing_id
WHERE
    d.listing_key IS NULL
    OR d.listing_key <> f.listing_key
    OR CAST(CONVERT(CHAR(8), s.date, 112) AS INT) <> f.date_key
    OR ISNULL(s.reviewer_id, -1) <> ISNULL(f.reviewer_id, -1)
    OR ISNULL(s.reviewer_name, '') <> ISNULL(f.reviewer_name, '')
    OR ISNULL(s.comments, '') <> ISNULL(f.comments, '');


/* ============================================================
   6. CROSS-TABLE REFERENTIAL INTEGRITY CHECKS
============================================================ */


-- 6.1 CHECK: FACT_LISTING TO DIM_LISTING
-- Purpose: Identify fact records without a valid listing dimension.

SELECT f.listing_key
FROM gold.fact_listing f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 6.2 CHECK: FACT_CALENDAR TO DIM_LISTING
-- Purpose: Validate calendar listing relationships.

SELECT f.listing_key
FROM gold.fact_calendar f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 6.3 CHECK: FACT_CALENDAR TO DIM_DATE
-- Purpose: Validate calendar date relationships.

SELECT f.date_key
FROM gold.fact_calendar f
LEFT JOIN gold.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;


-- 6.4 CHECK: FACT_REVIEWS TO DIM_LISTING
-- Purpose: Validate review listing relationships.

SELECT f.listing_key
FROM gold.fact_reviews f
LEFT JOIN gold.dim_listing d
    ON f.listing_key = d.listing_key
WHERE d.listing_key IS NULL;


-- 6.5 CHECK: FACT_REVIEWS TO DIM_DATE
-- Purpose: Validate review date relationships.

SELECT f.date_key
FROM gold.fact_reviews f
LEFT JOIN gold.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;


/*
================================================================
END OF GOLD LAYER DATA QUALITY VALIDATION

All test results should be reviewed and documented.

Zero returned rows generally indicate successful validation.
NULL profiling and row count checks must be evaluated separately.

================================================================
*/
