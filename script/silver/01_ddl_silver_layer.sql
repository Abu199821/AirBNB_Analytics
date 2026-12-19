

/*
==============================================================
SCRIPT PURPOSE:
    Create Silver Layer tables for the Airbnb Analytics
    Data Warehouse.

    1. Create silver.calendar table.
    2. Create silver.reviews table.
    3. Create silver.listings table.
    4. Define appropriate data types for cleaned data.

NOTE:
    Existing tables will be dropped and recreated.
==============================================================
*/

CREATE OR ALTER PROCEDURE silver.create_silver_tables
AS
BEGIN

    --======================================================
    --              silver.calendar
    --======================================================

    IF OBJECT_ID('silver.calendar', 'U') IS NOT NULL
        DROP TABLE silver.calendar;

    CREATE TABLE silver.calendar
    (
        listing_id INT,
        date DATE,
        available BIT,
        price DECIMAL(10,2)
    );


    --======================================================
    --              silver.reviews
    --======================================================

    IF OBJECT_ID('silver.reviews', 'U') IS NOT NULL
        DROP TABLE silver.reviews;

    CREATE TABLE silver.reviews
    (
        listing_id INT,
        id INT,
        date DATE,
        reviewer_id INT,
        reviewer_name NVARCHAR(255),
        comments NVARCHAR(MAX)
    );


    --======================================================
    --              silver.listings
    --======================================================

    IF OBJECT_ID('silver.listings', 'U') IS NOT NULL
        DROP TABLE silver.listings;

    CREATE TABLE silver.listings
    (
        id INT,
        host_id BIGINT,
        host_since DATE,
        host_response_time NVARCHAR(50),
        host_response_rate DECIMAL(5,2),
        host_acceptance_rate DECIMAL(5,2),
        host_is_superhost BIT,
        host_listings_count INT,
        neighbourhood_cleansed NVARCHAR(150),
        city NVARCHAR(100),
        country NVARCHAR(100),
        latitude DECIMAL(9,6),
        longitude DECIMAL(9,6),
        property_type NVARCHAR(100),
        room_type NVARCHAR(50),
        accommodates INT,
        bathrooms DECIMAL(5,2),
        bedrooms INT,
        beds INT,
        amenities NVARCHAR(MAX),
        price DECIMAL(10,2),
        cleaning_fee DECIMAL(10,2),
        extra_people DECIMAL(10,2),
        minimum_nights INT,
        maximum_nights INT,
        availability_365 INT,
        instant_bookable BIT,
        number_of_reviews INT,
        first_review DATE,
        last_review DATE,
        review_scores_rating DECIMAL(5,2),
        reviews_per_month DECIMAL(6,2),
        name NVARCHAR(225)
    );

END;
