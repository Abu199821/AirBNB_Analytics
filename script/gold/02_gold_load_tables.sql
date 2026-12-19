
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


        --===============================================
        -- LOADING DIM_LISTING
        --===============================================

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


        --===============================================
        -- LOADING DIM_DATE
        --===============================================

        INSERT INTO gold.dim_date (
				date_key,
				full_date,
				day ,
				day_name ,
				week ,
				month ,
				month_name ,
				quarter ,
				year ,
				weekend_flag )
		SELECT distinct
			-- date key ni qilish qoldi bunda faqat
			date as full_date,
			DAY(date) as day,
			DATENAME(WEEKDAY,date) as day_name,
			DATEPART(WEEK,date) as week,
			MONTH(date) as month,
			DATENAME(MONTH,date) as month_name,
			DATEPART(QUARTER,date) as quarter,
			YEAR(date) year,
			CASE WHEN DATENAME(WEEKDAY,date)='Saturday' or DATENAME(WEEKDAY,date)='Sunday' THEN	1 
			ELSE 0 END AS weekend_flag

		FROM silver.calendar


        --===============================================
        -- LOADING FACT_LISTING
        --===============================================

        -- We will add this section later.


        --===============================================
        -- LOADING FACT_CALENDAR
        --===============================================

        -- We will add this section later.


        --===============================================
        -- LOADING FACT_REVIEWS
        --===============================================

        -- We will add this section later.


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









