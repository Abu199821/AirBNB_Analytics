/*Script Purpose: Bronze Layer – Table Creation
This script creates a reusable Stored Procedure named bronze.create_bronze_tables to automatically create three Bronze tables:
	1.bronze.listings
	2.bronze.calendar
	3.bronze.reviews
The procedure checks whether tables already exist, drops them, and recreates them with the required column structures.
All raw source columns are preserved in the Bronze layer without unnecessary transformations. Data cleaning, column selection, and data type conversions will be performed in the Silver layer.
Execution:
EXEC bronze.create_bronze_tables;

Note: Executing the procedure drops existing tables and deletes their data before recreating them.
*/


	IF OBJECT_ID('bronze.calendar','U') IS NOT NULL
		DROP TABLE bronze.calendar;


	CREATE TABLE bronze.calendar(
	listing_id NVARCHAR(50),
	date DATE,
	available BIT,
	price DECIMAL(10,2) NULL)




	
	IF OBJECT_ID('bronze.reviews','U') IS NOT NULL
		DROP TABLE bronze.reviews;


	CREATE TABLE bronze.reviews(
	listing_id NVARCHAR(50),
	id NVARCHAR(50),
	date DATE,
	reviewer_id NVARCHAR(50),
	reviewer_name NVARCHAR(50),
	comments NVARCHAR(MAX) NULL )


	

	IF OBJECT_ID('bronze.listings','U') IS NOT NULL
		DROP TABLE bronze.listings;


	
	CREATE TABLE bronze.listings
	(
		id                              NVARCHAR(100) NULL,
		listing_url                     NVARCHAR(1000) NULL,
		scrape_id                       NVARCHAR(100) NULL,
		last_scraped                    NVARCHAR(100) NULL,
		name                            NVARCHAR(MAX) NULL,
		summary                         NVARCHAR(MAX) NULL,
		space                           NVARCHAR(MAX) NULL,
		description                     NVARCHAR(MAX) NULL,
		experiences_offered             NVARCHAR(255) NULL,
		neighborhood_overview           NVARCHAR(MAX) NULL,
		notes                           NVARCHAR(MAX) NULL,
		transit                         NVARCHAR(MAX) NULL,
		thumbnail_url                   NVARCHAR(1000) NULL,
		medium_url                      NVARCHAR(1000) NULL,
		picture_url                     NVARCHAR(1000) NULL,
		xl_picture_url                  NVARCHAR(1000) NULL,
		host_id                         NVARCHAR(100) NULL,
		host_url                        NVARCHAR(1000) NULL,
		host_name                       NVARCHAR(255) NULL,
		host_since                      NVARCHAR(100) NULL,
		host_location                   NVARCHAR(500) NULL,
		host_about                      NVARCHAR(MAX) NULL,
		host_response_time              NVARCHAR(100) NULL,
		host_response_rate              NVARCHAR(100) NULL,
		host_acceptance_rate            NVARCHAR(100) NULL,
		host_is_superhost               NVARCHAR(50) NULL,
		host_thumbnail_url              NVARCHAR(1000) NULL,
		host_picture_url                NVARCHAR(1000) NULL,
		host_neighbourhood              NVARCHAR(255) NULL,
		host_listings_count             NVARCHAR(100) NULL,
		host_total_listings_count       NVARCHAR(100) NULL,
		host_verifications              NVARCHAR(MAX) NULL,
		host_has_profile_pic            NVARCHAR(50) NULL,
		host_identity_verified          NVARCHAR(50) NULL,
		street                          NVARCHAR(500) NULL,
		neighbourhood                   NVARCHAR(255) NULL,
		neighbourhood_cleansed          NVARCHAR(255) NULL,
		neighbourhood_group_cleansed    NVARCHAR(255) NULL,
		city                            NVARCHAR(255) NULL,
		state                           NVARCHAR(255) NULL,
		zipcode                         NVARCHAR(100) NULL,
		market                          NVARCHAR(255) NULL,
		smart_location                  NVARCHAR(255) NULL,
		country_code                    NVARCHAR(50) NULL,
		country                         NVARCHAR(255) NULL,
		latitude                        NVARCHAR(100) NULL,
		longitude                       NVARCHAR(100) NULL,
		is_location_exact               NVARCHAR(50) NULL,
		property_type                   NVARCHAR(255) NULL,
		room_type                       NVARCHAR(100) NULL,
		accommodates                    NVARCHAR(100) NULL,
		bathrooms                       NVARCHAR(100) NULL,
		bedrooms                        NVARCHAR(100) NULL,
		beds                            NVARCHAR(100) NULL,
		bed_type                        NVARCHAR(100) NULL,
		amenities                       NVARCHAR(MAX) NULL,
		square_feet                     NVARCHAR(100) NULL,
		price                           NVARCHAR(100) NULL,
		weekly_price                    NVARCHAR(100) NULL,
		monthly_price                   NVARCHAR(100) NULL,
		security_deposit                NVARCHAR(100) NULL,
		cleaning_fee                    NVARCHAR(100) NULL,
		guests_included                 NVARCHAR(100) NULL,
		extra_people                    NVARCHAR(100) NULL,
		minimum_nights                  NVARCHAR(100) NULL,
		maximum_nights                  NVARCHAR(100) NULL,
		calendar_updated                NVARCHAR(100) NULL,
		has_availability                NVARCHAR(50) NULL,
		availability_30                 NVARCHAR(100) NULL,
		availability_60                 NVARCHAR(100) NULL,
		availability_90                 NVARCHAR(100) NULL,
		availability_365                NVARCHAR(100) NULL,
		calendar_last_scraped           NVARCHAR(100) NULL,
		number_of_reviews               NVARCHAR(100) NULL,
		first_review                    NVARCHAR(100) NULL,
		last_review                     NVARCHAR(100) NULL,
		review_scores_rating            NVARCHAR(100) NULL,
		review_scores_accuracy          NVARCHAR(100) NULL,
		review_scores_cleanliness       NVARCHAR(100) NULL,
		review_scores_checkin           NVARCHAR(100) NULL,
		review_scores_communication     NVARCHAR(100) NULL,
		review_scores_location          NVARCHAR(100) NULL,
		review_scores_value             NVARCHAR(100) NULL,
		requires_license                NVARCHAR(50) NULL,
		license                         NVARCHAR(255) NULL,
		jurisdiction_names              NVARCHAR(MAX) NULL,
		instant_bookable                NVARCHAR(50) NULL,
		cancellation_policy             NVARCHAR(100) NULL,
		require_guest_profile_picture   NVARCHAR(50) NULL,
		require_guest_phone_verification NVARCHAR(50) NULL,
		calculated_host_listings_count  NVARCHAR(100) NULL,
		reviews_per_month               NVARCHAR(100) NULL
	);


