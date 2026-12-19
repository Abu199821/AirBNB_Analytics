
/*
==============================================================
SCRIPT PURPOSE:
    Create the Gold Layer tables for Airbnb Analytics using
    a Star Schema data warehouse architecture.

    1. Create dimension tables:
       - gold.dim_listing
       - gold.dim_date

    2. Create fact tables:
       - gold.fact_listing
       - gold.fact_calendar
       - gold.fact_reviews

    3. Define Primary Keys (PK) and Foreign Keys (FK).

    4. Establish relationships between dimension and fact tables.

    5. Prepare the Gold Layer for analytical reporting
       and Power BI dashboard development.

==============================================================
*/

CREATE OR ALTER PROCEDURE gold.create_gold_tables
AS
BEGIN

    --======================================================
    -- DROP EXISTING TABLES
    --======================================================

    IF OBJECT_ID('gold.fact_calendar', 'U') IS NOT NULL
        DROP TABLE gold.fact_calendar;

    IF OBJECT_ID('gold.fact_reviews', 'U') IS NOT NULL
        DROP TABLE gold.fact_reviews;

    IF OBJECT_ID('gold.fact_listing', 'U') IS NOT NULL
        DROP TABLE gold.fact_listing;

    IF OBJECT_ID('gold.dim_date', 'U') IS NOT NULL
        DROP TABLE gold.dim_date;

    IF OBJECT_ID('gold.dim_listing', 'U') IS NOT NULL
        DROP TABLE gold.dim_listing;


    --======================================================
    -- CREATE DIMENSION TABLES
    --======================================================


    --======================================================
    -- 1. gold.dim_listing
    --======================================================

    CREATE TABLE gold.dim_listing
    (
        listing_key INT IDENTITY(1,1),
        listing_id INT,
        listing_name NVARCHAR(255),
        host_id BIGINT,
        host_since DATE,
        host_response_time NVARCHAR(50),
        host_response_rate DECIMAL(5,2),
        host_acceptance_rate DECIMAL(5,2),
        host_is_superhost BIT,
        host_listings_count INT,
        neighbourhood NVARCHAR(150),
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
        instant_bookable BIT,

        CONSTRAINT PK_dim_listing
            PRIMARY KEY (listing_key),

        CONSTRAINT UQ_dim_listing_listing_id
            UNIQUE (listing_id)
    );


    --======================================================
    -- 2. gold.dim_date
    --======================================================

    CREATE TABLE gold.dim_date
    (
        date_key INT,
        full_date DATE,
        day INT,
        day_name NVARCHAR(20),
        week INT,
        month INT,
        month_name NVARCHAR(20),
        quarter INT,
        year INT,
        weekend_flag BIT,

        CONSTRAINT PK_dim_date
            PRIMARY KEY (date_key),

        CONSTRAINT UQ_dim_date_full_date
            UNIQUE (full_date)
    );


    --======================================================
    -- CREATE FACT TABLES
    --======================================================


    --======================================================
    -- 3. gold.fact_listing
    --======================================================

    CREATE TABLE gold.fact_listing
    (
        listing_key INT,
        price DECIMAL(10,2),
        cleaning_fee DECIMAL(10,2),
        extra_people DECIMAL(10,2),
        minimum_nights INT,
        maximum_nights INT,
        availability_365 INT,
        number_of_reviews INT,
        review_scores_rating DECIMAL(5,2),
        reviews_per_month DECIMAL(6,2),
        first_review DATE,
        last_review DATE,

        CONSTRAINT PK_fact_listing
            PRIMARY KEY (listing_key),

        CONSTRAINT FK_fact_listing_dim_listing
            FOREIGN KEY (listing_key)
            REFERENCES gold.dim_listing(listing_key)
    );


    --======================================================
    -- 4. gold.fact_calendar
    --======================================================

    CREATE TABLE gold.fact_calendar
    (
        listing_key INT,
        date_key INT,
        available BIT,
        nightly_price DECIMAL(10,2),

        CONSTRAINT PK_fact_calendar
            PRIMARY KEY (listing_key, date_key),

        CONSTRAINT FK_fact_calendar_dim_listing
            FOREIGN KEY (listing_key)
            REFERENCES gold.dim_listing(listing_key),

        CONSTRAINT FK_fact_calendar_dim_date
            FOREIGN KEY (date_key)
            REFERENCES gold.dim_date(date_key)
    );


    --======================================================
    -- 5. gold.fact_reviews
    --======================================================

    CREATE TABLE gold.fact_reviews
    (
        review_id INT,
        listing_key INT,
        date_key INT,
        reviewer_id INT,
        reviewer_name NVARCHAR(255),
        comments NVARCHAR(MAX),

        CONSTRAINT PK_fact_reviews
            PRIMARY KEY (review_id),

        CONSTRAINT FK_fact_reviews_dim_listing
            FOREIGN KEY (listing_key)
            REFERENCES gold.dim_listing(listing_key),

        CONSTRAINT FK_fact_reviews_dim_date
            FOREIGN KEY (date_key)
            REFERENCES gold.dim_date(date_key)
    );

END;




