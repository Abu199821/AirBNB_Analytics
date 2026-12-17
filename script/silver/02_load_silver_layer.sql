

/*
==============================================================
SCRIPT PURPOSE:
    Load and transform data from Bronze Layer into Silver Layer.

    1. Load Reviews data with whitespace trimming.
    2. Load Calendar data into the Silver Layer.
    3. Track individual and total loading duration.
    4. Handle errors using TRY...CATCH.
    5. Use TRANSACTION to protect the loading process.

NOTE:
    Listings loading will be added later.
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
            TRIM(listing_id),
            TRIM(id),
            date,
            TRIM(reviewer_id),
            TRIM(reviewer_name),
            TRIM(comments)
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
            TRIM(listing_id),
            date,
            available,
            price
        FROM bronze.calendar;

        SET @end_time = GETDATE();

        PRINT 'Calendar loading duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';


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
