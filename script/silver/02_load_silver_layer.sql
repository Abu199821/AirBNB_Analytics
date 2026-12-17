

CREATE OR ALTER PROCEDURE silver.silver_layer_load
AS
BEGIN
	BEGIN TRY
		DECLARE @start_time DATETIME,
				@end_time DATETIME,
				@batch_start_time DATETIME,
				@batch_end_time DATETIME;
			


		SET @batch_start_time=GETDATE();

		PRINT '=============================================';
		PRINT 'Loading Silver Layer';
		PRINT '=============================================';

		--===============================================
		-- LOADING LISTING TABLE
		--===============================================

		SET @start_time=GETDATE();
		PRINT 'Truncate table silver.listings ';
		TRUNCATE TABLE silver.listings;
		PRINT 'Inserting data into : silver.listings';
		INSERT INTO silver.listings(
		)
		SELECT * FROM silver.listings


		SET @end_time=GETDATE();
		PRINT 'Loading time: ' + CAST( DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+ ' seconds';



		--===============================================
		-- LOADING REVIEWS TABLE
		--===============================================

		SET @start_time=GETDATE();
		PRINT 'Truncate table silver.reviews ';
		TRUNCATE TABLE silver.reviews;
		PRINT 'Inserting data into : silver.reviews ';
		INSERT INTO silver.reviews(
			listing_id,
			id,
			date,
			reviewer_id,
			reviewer_name,
			comments
		)
		SELECT
			TRIM(listing_id) listing_id,
			TRIM(id) id,
			date,
			TRIM(reviewer_id) reviewer_id,
			TRIM(reviewer_name) reviewer_name,
			TRIM(comments) comments
		FROM bronze.reviews
		

		SET @end_time=GETDATE();
		PRINT 'Loading time: ' + CAST( DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+ ' seconds';


		
		--===============================================
		-- LOADING CALENDAR TABLE
		--===============================================

		SET @start_time=GETDATE();
		PRINT 'Truncate table silver.calendar ';
		TRUNCATE TABLE silver.calendar;
		PRINT 'Inserting data into : silver.calendar';
		INSERT INTO silver.calendar(
			listing_id,
			date,
			available,
			price
		)
		SELECT
			trim(listing_id) as listing_id,
			date,
			CASE WHEN available='t' THEN 1 ELSE 0 END AS available,
			CAST(REPLACE(REPLACE(price,'$',''),',','') as DECIMAL(10,2)) AS price
		FROM bronze.calendar

		SET @end_time=GETDATE();
		PRINT 'Loading time: ' + CAST( DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+ ' seconds';
		PRINT 'Silver layer loading Completed';
		SET @batch_end_time=GETDATE();
		PRINT 'Total loading duration : ' + CAST(DATEDIFF(SECOND,@batch_start_time,@batch_end_time) as NVARCHAR)+'seconds';
	END TRY
	BEGIN CATCH
		PRINT '=============================================';
		PRINT 'ERROR OCCURED DURING SILVER LOADING';
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Number'+ CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Line' + CAST(ERROR_LINE() AS NVARCHAR);
		PRINT '=============================================';
		THROW;
	END CATCH
END;


	



