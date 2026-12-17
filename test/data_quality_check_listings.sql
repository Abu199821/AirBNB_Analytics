
--====================================================
--              BRONZE.LISTINGS TABLE
--              DATA QUALITY CHECKS
--====================================================


--====================================================
-- 1. CREATE LISTINGS VIEW
--====================================================

CREATE OR ALTER VIEW listings
AS
SELECT
    id,                         -- GOOD
    host_id,                    -- GOOD
    host_since,
    host_response_time,
    host_response_rate,
    host_acceptance_rate,       -- NEEDS CONVERSION
    host_is_superhost,          -- NEEDS CONVERSION
    host_listings_count,
    neighbourhood_cleansed,
    city,                       -- NEEDS STANDARDIZATION
    country,
    latitude,
    longitude,
    property_type,
    room_type,
    accommodates,
    bathrooms,
    bedrooms,
    beds,
    amenities,
    price,
    cleaning_fee,
    extra_people,
    minimum_nights,             -- NEEDS REVIEW
    maximum_nights,             -- NEEDS REVIEW
    availability_365,
    instant_bookable,
    number_of_reviews,
    first_review,
    last_review,
    review_scores_rating,
    reviews_per_month           -- NEEDS REVIEW
FROM bronze.listings;


--====================================================
-- 2. NULL VALUE CHECKS
--====================================================

SELECT
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS null_id,
    SUM(CASE WHEN host_id IS NULL THEN 1 ELSE 0 END) AS null_host_id,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS null_city,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS null_country,
    SUM(CASE WHEN latitude IS NULL THEN 1 ELSE 0 END) AS null_latitude,
    SUM(CASE WHEN longitude IS NULL THEN 1 ELSE 0 END) AS null_longitude,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price,
    SUM(CASE WHEN property_type IS NULL THEN 1 ELSE 0 END) AS null_property_type,
    SUM(CASE WHEN room_type IS NULL THEN 1 ELSE 0 END) AS null_room_type
FROM listings;

-- PROPERTY_TYPE: 1 NULL VALUE


--====================================================
-- 3. DUPLICATE CHECKS
--====================================================

-- Compare total rows with unique listing IDs

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids
FROM listings;


-- Identify duplicate listing IDs

SELECT
    id,
    COUNT(*) AS duplicate_count
FROM listings
GROUP BY id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


--====================================================
-- 4. VALIDITY CHECKS
--====================================================

-- LATITUDE: MUST BE BETWEEN -90 AND 90

SELECT *
FROM listings
WHERE CAST(latitude AS DECIMAL(20, 10)) < -90
   OR CAST(latitude AS DECIMAL(20, 10)) > 90;


-- LONGITUDE: MUST BE BETWEEN -180 AND 180

SELECT *
FROM listings
WHERE CAST(longitude AS DECIMAL(20, 10)) < -180
   OR CAST(longitude AS DECIMAL(20, 10)) > 180;


-- PRICE: MUST NOT BE NEGATIVE

SELECT *
FROM listings
WHERE CAST(REPLACE(REPLACE(price, '$', ''), ',', '') AS DECIMAL(20, 2)) < 0;


-- CLEANING FEE: MUST NOT BE NEGATIVE

SELECT *
FROM listings
WHERE CAST(REPLACE(REPLACE(cleaning_fee, '$', ''), ',', '') AS DECIMAL(20, 2)) < 0;


-- ACCOMMODATES: MUST NOT BE NEGATIVE

SELECT *
FROM listings
WHERE CAST(REPLACE(REPLACE(accommodates, '$', ''), ',', '') AS DECIMAL(20, 2)) < 0;


-- BEDROOMS, BATHROOMS AND BEDS: MUST NOT BE NEGATIVE

SELECT *
FROM listings
WHERE CAST(bedrooms AS DECIMAL(10, 2)) < 0
   OR CAST(bathrooms AS DECIMAL(10, 2)) < 0
   OR CAST(beds AS DECIMAL(10, 2)) < 0;


-- MINIMUM NIGHTS AND MAXIMUM NIGHTS

SELECT
    MAX(minimum_nights) AS max_minimum_nights,
    MIN(maximum_nights) AS min_maximum_nights
FROM listings;


SELECT *
FROM listings
WHERE maximum_nights <= 0
   OR minimum_nights <= 0;


SELECT
    minimum_nights,
    maximum_nights
FROM listings
WHERE minimum_nights > maximum_nights;

-- TODO:
-- Review maximum_nights values.
-- Values greater than 30 may represent long-term stays.
-- Check the source data before applying standardization.


-- REVIEW SCORES RATING: EXPECTED RANGE 0–100

SELECT *
FROM listings
WHERE review_scores_rating > 100
   OR review_scores_rating < 0;


SELECT
    COUNT(*) AS null_review_scores_rating
FROM listings
WHERE review_scores_rating IS NULL;

-- 647 NULL VALUES


--====================================================
-- 5. HOST RESPONSE AND ACCEPTANCE RATE CHECKS
--====================================================

SELECT DISTINCT
    host_acceptance_rate,
    host_response_rate
FROM listings;

-- TODO:
-- Both columns are stored as text.
-- Replace 'N/A' with NULL.
-- Remove '%' symbols.
-- Convert values to DECIMAL (0–100).


--====================================================
-- 6. AVAILABILITY CHECKS
--====================================================

-- AVAILABILITY_365: EXPECTED RANGE 0–365

SELECT *
FROM listings
WHERE availability_365 IS NULL
   OR availability_365 < 0
   OR availability_365 > 365;


--====================================================
-- 7. REVIEWS PER MONTH CHECKS
--====================================================

-- CHECK NEGATIVE VALUES, NULLS AND UNEXPECTED VALUES

SELECT DISTINCT
    reviews_per_month
FROM listings
WHERE CAST(reviews_per_month AS DECIMAL(10, 2)) < 0
   OR reviews_per_month IS NULL
   OR CAST(reviews_per_month AS DECIMAL(10, 2)) > 10;

-- 627 NULL VALUES


-- BREAK DOWN NULL VALUES BY REVIEW STATUS

SELECT
    CASE
        WHEN number_of_reviews = 0 THEN 'No reviews'
        ELSE 'Has reviews'
    END AS review_status,
    COUNT(*) AS total_count
FROM listings
WHERE reviews_per_month IS NULL
GROUP BY
    CASE
        WHEN number_of_reviews = 0 THEN 'No reviews'
        ELSE 'Has reviews'
    END;


-- IDENTIFY LISTINGS WITH REVIEWS BUT NULL REVIEWS_PER_MONTH

SELECT
    id,
    number_of_reviews,
    reviews_per_month,
    first_review,
    last_review
FROM listings
WHERE reviews_per_month IS NULL
  AND number_of_reviews > 0;


-- TODO:
-- 1. Check whether all 627 NULL values have number_of_reviews = 0.
-- 2. If yes, replace NULL with 0 in Silver.
-- 3. If reviews exist, investigate before replacing NULL.
-- 4. Keep unexplained NULL values unchanged.


--====================================================
-- 8. CONSISTENCY CHECKS
--====================================================

-- FIRST REVIEW MUST NOT BE AFTER LAST REVIEW

SELECT *
FROM listings
WHERE first_review > last_review;


-- HOST SINCE MUST NOT BE IN THE FUTURE

SELECT *
FROM listings
WHERE host_since > GETDATE();


-- INSTANT BOOKABLE: CHECK DISTINCT VALUES

SELECT DISTINCT
    instant_bookable
FROM listings;


-- HOST IS SUPERHOST: CHECK NULL VALUES

SELECT
    COUNT(*) AS null_superhost_values
FROM listings
WHERE host_is_superhost IS NULL;

-- 2 NULL VALUES


-- DISPLAY ROWS WITH NULL SUPERHOST VALUES

SELECT
    id,
    host_id,
    host_is_superhost
FROM listings
WHERE host_is_superhost IS NULL;


-- CHECK WHETHER THE SAME HOST HAS A NON-NULL VALUE

SELECT
    l.id,
    l.host_id,
    o.host_is_superhost AS value_from_other_listing
FROM listings AS l
JOIN listings AS o
    ON l.host_id = o.host_id
   AND o.host_is_superhost IS NOT NULL
WHERE l.host_is_superhost IS NULL;

-- TODO:
-- Check whether the same host_id has a value in another listing.
-- If no reliable value is available, keep NULL.
-- Do not automatically replace NULL with 'f'.


--====================================================
-- 9. CITY AND COUNTRY CONSISTENCY CHECKS
--====================================================

SELECT DISTINCT
    country,
    city
FROM listings;

-- TODO:
-- CITY:
-- 5 variations of Seattle were identified.
-- Some values contain neighbourhood names or Chinese characters.
-- Standardize the city name to 'Seattle' where appropriate.
-- Preserve neighbourhood information separately if needed.
--
-- COUNTRY:
-- Only 'United States' was identified.
-- No standardization required.


--====================================================
-- 10. REVIEW CONSISTENCY CHECKS
--====================================================

-- CHECK RATINGS FOR LISTINGS WITHOUT REVIEWS

SELECT
    review_scores_rating
FROM listings
WHERE number_of_reviews = 0;

-- All listings with zero reviews have NULL ratings.
-- This is expected.
-- Keep NULL values instead of replacing them with 0.


--====================================================
-- 11. STANDARDIZATION CHECKS
--====================================================

-- CITY: UNWANTED SPACES

SELECT *
FROM listings
WHERE TRIM(city) <> city;


-- COUNTRY: UNWANTED SPACES

SELECT *
FROM listings
WHERE TRIM(country) <> country;


-- PROPERTY TYPE: NULL VALUES

SELECT
    COUNT(*) AS null_property_type
FROM listings
WHERE property_type IS NULL;


-- PROPERTY TYPE: UNWANTED SPACES

SELECT *
FROM listings
WHERE TRIM(property_type) <> property_type;


-- PROPERTY TYPE: DISTINCT VALUES

SELECT DISTINCT
    property_type
FROM listings;


-- ROOM TYPE: DISTINCT VALUES

SELECT DISTINCT
    room_type
FROM listings;

-- ROOM TYPE: UNWANTED SPACES

SELECT *
FROM listings
WHERE room_type <> TRIM(room_type);


-- ROOM TYPE: EMPTY STRINGS

SELECT *
FROM listings
WHERE room_type = '';


-- NEIGHBOURHOOD_CLEANSED: DISTINCT VALUES

SELECT DISTINCT
    neighbourhood_cleansed
FROM listings;


-- NEIGHBOURHOOD_CLEANSED: UNWANTED SPACES

SELECT *
FROM listings
WHERE neighbourhood_cleansed <> TRIM(neighbourhood_cleansed);


--====================================================
-- 12. FINAL DATA CLEANING TODO
--====================================================

-- 1. Convert host_response_rate and host_acceptance_rate.
-- 2. Standardize host_is_superhost.
-- 3. Standardize city values.
-- 4. Review minimum_nights and maximum_nights.
-- 5. Investigate reviews_per_month NULL values.
-- 6. Standardize property_type and room_type.
-- 7. Review all remaining NULL values.
-- 8. Create the final listings_clean view in Silver.
```
