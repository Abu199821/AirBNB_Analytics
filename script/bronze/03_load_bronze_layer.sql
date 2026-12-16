
/*
Script Purpose: Bronze Layer – Data Loading

	-- This script creates a reusable stored procedure, bronze.load_bronze, 
	to automate the ingestion of raw Airbnb CSV datasets into the Bronze layer.
	-- The procedure uses BULK INSERT to load the listings, calendar, and reviews datasets 
	into their respective tables. Existing data is truncated before each load to ensure a fresh ingestion.
	-- Execution time is tracked for individual tables and the overall loading process. Error handling 
	is implemented using TRY...CATCH to capture and report failures.

Execution:
EXEC bronze.load_bronze;
Outcome: All three raw datasets are loaded into the Bronze layer, ready for Silver layer transformation.
*/







USE AirBNB_Analytics;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    BEGIN TRY

        DECLARE
            @start_time DATETIME,
            @end_time DATETIME,
            @batch_start_time DATETIME,
            @batch_end_time DATETIME;

        SET @batch_start_time = GETDATE();

        PRINT '==========================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '==========================================================';


        -- =============================================
        -- Loading Listings Table
        -- =============================================

        PRINT '==========================================================';
        PRINT 'Loading bronze.listings';
        PRINT '==========================================================';

        SET @start_time = GETDATE();

        PRINT '>> Truncate table: bronze.listings';

        TRUNCATE TABLE bronze.listings;

        PRINT '>> Inserting data into: bronze.listings';

        BULK INSERT bronze.listings
        FROM 'C:\Users\ABDULKHOFIZ\OneDrive - unime.it\Desktop\AirBNB\Datasets\listings.csv\listings.csv'
        WITH
        (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';


        -- =============================================
        -- Loading Calendar Table
        -- =============================================

        PRINT '==========================================================';
        PRINT 'Loading bronze.calendar';
        PRINT '==========================================================';

        SET @start_time = GETDATE();

        PRINT '>> Truncate table: bronze.calendar';

        TRUNCATE TABLE bronze.calendar;

        PRINT '>> Inserting data into: bronze.calendar';

        BULK INSERT bronze.calendar
        FROM 'C:\Users\ABDULKHOFIZ\OneDrive - unime.it\Desktop\AirBNB\Datasets\calendar.csv\calendar.csv'
        WITH
        (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';


        -- =============================================
        -- Loading Reviews Table
        -- =============================================

        PRINT '==========================================================';
        PRINT 'Loading bronze.reviews';
        PRINT '==========================================================';

        SET @start_time = GETDATE();

        PRINT '>> Truncate table: bronze.reviews';

        TRUNCATE TABLE bronze.reviews;

        PRINT '>> Inserting data into: bronze.reviews';

        BULK INSERT bronze.reviews
        FROM 'C:\Users\ABDULKHOFIZ\OneDrive - unime.it\Desktop\AirBNB\Datasets\reviews.csv\reviews.csv'
        WITH
        (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';


        -- =============================================
        -- Batch Summary
        -- =============================================

        SET @batch_end_time = GETDATE();

        PRINT '==========================================================';
        PRINT 'Bronze Layer Loading Completed';
        PRINT 'Total Load Duration: ' +
              CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==========================================================';

    END TRY

    BEGIN CATCH

        PRINT '==========================================================';
        PRINT 'ERROR OCCURRED DURING BRONZE LOADING';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR);
        PRINT '==========================================================';

        THROW;

    END CATCH
END;
GO


\
