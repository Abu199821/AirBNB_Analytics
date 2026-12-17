
/*
==============================================================
SCRIPT PURPOSE:
    Load and transform data from Bronze Layer into Silver Layer.

    1. Load Listings data with data type conversions.
    2. Load Reviews data with whitespace trimming.
    3. Load Calendar data with data type conversions.
    4. Track individual and total loading duration.
    5. Handle errors using TRY...CATCH.
    6. Use TRANSACTION to protect the loading process.
==============================================================
*/

CREATE OR ALTER PROCEDURE silver.silver_layer_load
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        DECLARE
            @start_time DATETIME,
            @end_time DATETIME,
            @batch_start_time DATETIME,
            @batch_end_time DATETIME;

        SET @batch_start_time = GETDATE();

        BEGIN TRANSACTION;

        PRINT '=============================================';
        PRINT '          Loading Silver Layer';
        PRINT '=============================================';


        --===============================================
        -- LOADING LISTINGS TABLE
        --===============================================

        SET @start_time = GETDATE();

        PRINT 'Truncating table: silver.listings';

        TRUNCATE TABLE silver.listings;

        PRINT 'Inserting data into: silver.listings';

        INSERT INTO silver.listings
        (
            id,
            host_id,
            host_since,
            host_response_time,
            host_response_rate,
            host_acceptance_rate,
            host_is_superhost,
            host_listings_count,
            neighbourhood_cleansed,
            city,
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
            minimum_nights,
            maximum_nights,
            availability_365,
            instant_bookable,
            number_of_reviews,
            first_review,
            last_review,
            review_scores_rating,
            reviews_per_month
        )
        SELECT
            CAST(id AS INT),
            CAST(host_id AS BIGINT),
            CAST(host_since AS DATE),

            NULLIF(TRIM(host_response_time), ''),

            CAST(
                NULLIF(
                    UPPER(REPLACE(TRIM(host_response_rate), '%', '')),
                    'N/A'
                ) AS DECIMAL(5,2)
            ),

            CAST(
                NULLIF(
                    UPPER(REPLACE(TRIM(host_acceptance_rate), '%', '')),
                    'N/A'
                ) AS DECIMAL(5,2)
            ),

            CASE
                WHEN LOWER(TRIM(host_is_superhost)) = 't' THEN 1
                WHEN LOWER(TRIM(host_is_superhost)) = 'f' THEN 0
                ELSE NULL
            END,

            CAST(host_listings_count AS INT),
            NULLIF(TRIM(neighbourhood_cleansed), ''),

            CASE
                WHEN TRIM(city) = N'西雅图'
                  OR TRIM(city) LIKE N'%Seattle%'
                    THEN N'Seattle'
                ELSE NULLIF(TRIM(city), '')
            END,

            NULLIF(TRIM(country), ''),

            CAST(latitude AS DECIMAL(9,6)),
            CAST(longitude AS DECIMAL(9,6)),

            NULLIF(TRIM(property_type), ''),
            NULLIF(TRIM(room_type), ''),

            CAST(accommodates AS INT),
            CAST(bathrooms AS DECIMAL(5,2)),
            CAST(bedrooms AS INT),
            CAST(beds AS INT),

            amenities,

            CAST(
                REPLACE(REPLACE(TRIM(price), '$', ''), ',', '')
                AS DECIMAL(10,2)
            ),

            CAST(
                REPLACE(REPLACE(TRIM(cleaning_fee), '$', ''), ',', '')
                AS DECIMAL(10,2)
            ),

            CAST(
                REPLACE(REPLACE(TRIM(extra_people), '$', ''), ',', '')
                AS DECIMAL(10,2)
            ),

            CAST(minimum_nights AS INT),
            CAST(maximum_nights AS INT),
            CAST(availability_365 AS INT),

            CASE
                WHEN LOWER(TRIM(instant_bookable)) = 't' THEN 1
                WHEN LOWER(TRIM(instant_bookable)) = 'f' THEN 0
                ELSE NULL
            END,

            CAST(number_of_reviews AS INT),
            CAST(first_review AS DATE),
            CAST(last_review AS DATE),
            CAST(review_scores_rating AS DECIMAL(5,2)),
            CAST(reviews_per_month AS DECIMAL(6,2))

        FROM bronze.listings;

        SET @end_time = GETDATE();

        PRINT 'Listings loading duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';


        --===============================================
        -- LOADING REVIEWS TABLE
        --===============================================

        SET @start_time = GETDATE();

        PRINT 'Truncating table: silver.reviews';

        TRUNCATE TABLE silver.reviews;

        PRINT 'Inserting data into: silver.reviews';

        INSERT INTO silver.reviews
        (
            listing_id,
            id,
            date,
            reviewer_id,
            reviewer_name,
            comments
        )
        SELECT
            TRIM(listing_id) as listing_id,
            TRIM(id) as id,
            date,
            TRIM(reviewer_id) as reviewer_id,
            TRIM(reviewer_name) as reviewer_name,
            TRIM(comments) as comments
        FROM bronze.reviews;

        SET @end_time = GETDATE();

        PRINT 'Reviews loading duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';


        --===============================================
        -- LOADING CALENDAR TABLE
        --===============================================

        SET @start_time = GETDATE();

        PRINT 'Truncating table: silver.calendar';

        TRUNCATE TABLE silver.calendar;

        PRINT 'Inserting data into: silver.calendar';

        INSERT INTO silver.calendar
        (
            listing_id,
            date,
            available,
            price
        )
        SELECT
            TRIM(listing_id) as listing_id,
            date,
            available,
            price
        FROM bronze.calendar;

        SET @end_time = GETDATE();

        PRINT 'Calendar loading duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';


        --===============================================
        -- COMMIT TRANSACTION
        --===============================================

        COMMIT TRANSACTION;

        PRINT '=============================================';
        PRINT 'Silver Layer Loading Completed';
        PRINT '=============================================';

        SET @batch_end_time = GETDATE();

        PRINT 'Total loading duration: '
            + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(20))
            + ' seconds';


    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT '=============================================';
        PRINT 'ERROR OCCURRED DURING SILVER LOADING';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR(20));
        PRINT 'Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR(20));
        PRINT '=============================================';

        THROW;

    END CATCH

END;



exec silver.silver_layer_load
