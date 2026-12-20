
/*
==============================================================
SCRIPT PURPOSE:
    Load and transform data from Silver Layer into Gold Layer.

    1. Load Listing dimension data.
    2. Load Date dimension data.
    3. Load Listing fact data.
    4. Load Calendar fact data.
    5. Load Reviews fact data.
    6. Handle errors using TRY...CATCH.
    7. Track individual and total loading duration.

==============================================================
*/

CREATE OR ALTER PROCEDURE gold.load_gold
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

        PRINT '=============================================';
        PRINT '             Loading Gold Layer';
        PRINT '=============================================';
		DELETE FROM gold.fact_reviews;
		DELETE FROM gold.fact_calendar;
		DELETE FROM gold.fact_listing;

		DELETE FROM gold.dim_date;
		DELETE FROM gold.dim_listing;

        PRINT '==============================================='
        PRINT '            LOADING GOLD.FACT_CALENDAR         '
        PRINT '==============================================='

        SET @start_time = GETDATE();

        PRINT 'Loading data into: gold.dim_listing';

        INSERT INTO gold.dim_listing
		(
			listing_id,
			listing_name,
			host_id,
			host_since,
			host_response_time,
			host_response_rate,
			host_acceptance_rate,
			host_is_superhost,
			host_listings_count,
			neighbourhood,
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
			instant_bookable
		)
		SELECT
			id,
			name,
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
			instant_bookable
		FROM silver.listings;


        SET @end_time = GETDATE();

        PRINT 'dim_listing loading duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';


        PRINT '==============================================='
        PRINT '            LOADING GOLD.DIM_DATE              '
        PRINT '==============================================='
		SET @start_time = GETDATE();

        PRINT 'Loading data into: gold.dim_date';

		INSERT INTO gold.dim_date (
		date_key,
		full_date,
		day,
		day_name,
		week,
		month,
		month_name,
		quarter,
		year,
		weekend_flag
		)
		SELECT DISTINCT
			CAST(REPLACE(CAST(dates.date AS VARCHAR), '-', '')AS INT),
			dates.date,
			DAY(dates.date),
			DATENAME(WEEKDAY, dates.date),
			DATEPART(WEEK, dates.date),
			MONTH(dates.date),
			DATENAME(MONTH, dates.date),
			DATEPART(QUARTER, dates.date),
			YEAR(dates.date),
			CASE WHEN DATENAME(WEEKDAY, dates.date) IN ('Saturday', 'Sunday') THEN 1 ELSE 0 END
		FROM (
			SELECT date FROM silver.calendar
			UNION
			SELECT date FROM silver.reviews
		) AS dates;

		SET @end_time = GETDATE();
		PRINT 'dim_date loading duration: '+ CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';


        PRINT '==============================================='
        PRINT '            LOADING GOLD.FACT_LISTING          '
        PRINT '==============================================='
	   SET @start_time = GETDATE();

       PRINT 'Loading data into: gold.fact_listing';

       INSERT INTO gold.fact_listing (
		listing_key,
        price,
        cleaning_fee,
        extra_people,
        minimum_nights,
        maximum_nights ,
        availability_365 ,
        number_of_reviews ,
        review_scores_rating,
        reviews_per_month,
        first_review,
        last_review 
	   )
	   SELECT 
	    b.listing_key as listing_key,
		a.price as price,
		a.cleaning_fee as cleaning_fee,
		a.extra_people as extra_people,
		a.minimum_nights as minimum_nights,
		a.maximum_nights as maximum_nights,
		a.availability_365 as availability_365,
        a.number_of_reviews as number_of_reviews,
        a.review_scores_rating as review_scores_rating,
        a.reviews_per_month as reviews_per_month,
        a.first_review as first_review,
        a.last_review as last_review 
	   FROM silver.listings as a
	   INNER JOIN gold.dim_listing as b
	   ON a.id=b.listing_id
	   SET @end_time = GETDATE();
	   PRINT 'fact_listing loading duration: '+ CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';

        PRINT '==============================================='
        PRINT '            LOADING GOLD.FACT_CALENDAR         '
        PRINT '==============================================='
		SET @start_time = GETDATE();

        PRINT 'Loading data into: gold.fact_calendar';
        INSERT INTO gold.fact_calendar (
			listing_key,
			date_key,
			available,
			nightly_price
		)
		SELECT 
			b.listing_key AS listing_key,
			CAST(REPLACE(CAST(date AS NVARCHAR),'-','') AS INT) AS date_key,
			a.available AS available,
			a.price AS nightly_price
		FROM silver.calendar a
		INNER JOIN gold.dim_listing b
		on a.listing_id=b.listing_id

		SET @end_time = GETDATE();
	    PRINT 'fact_calendar loading duration: '+ CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';


        PRINT '==============================================='
        PRINT '            LOADING FACT_REVIEWS               '
        PRINT '==============================================='
		SET @start_time = GETDATE();

        PRINT 'Loading data into: gold.fact_reviews';
        INSERT INTO  gold.fact_reviews (
	    review_id ,
        listing_key ,
        date_key ,
        reviewer_id ,
        reviewer_name ,
        comments 
		)
		SELECT 
		CAST(a.id AS NVARCHAR) AS review_id,
		b.listing_key as listing_key,
	    CAST(REPLACE(CAST(date AS NVARCHAR),'-','') AS INT) AS date_key,
		a.reviewer_id as reviewer_id,
		a.reviewer_name as reviewer_name,
		a.comments as comments
		FROM silver.reviews as a
		left join gold.dim_listing as b
		on a.listing_id=b.listing_id
		
		SET @end_time = GETDATE();
	    PRINT 'fact_reviews loading duration: '+ CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';



        SET @batch_end_time = GETDATE();

        PRINT '=============================================';
        PRINT 'Gold Layer Loading Completed';
        PRINT '=============================================';

        PRINT 'Total loading duration: '
            + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(20))
            + ' seconds';


    END TRY

    BEGIN CATCH

        PRINT '=============================================';
        PRINT 'ERROR OCCURRED DURING GOLD LOADING';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR(20));
        PRINT 'Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR(20));
        PRINT '=============================================';

        THROW;

    END CATCH

END;


