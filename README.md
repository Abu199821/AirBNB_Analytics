# Airbnb Analytics | End-to-End Data Warehouse

An end-to-end Data Warehouse project built using **Microsoft SQL Server** and **Power BI**, designed to transform raw Airbnb data into clean, structured, and analytics-ready datasets.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold layers)** and demonstrates a complete data pipeline, from raw data ingestion to business intelligence and reporting.

## Project Architecture

![Airbnb Data Warehouse Architecture](docs/data-warehouse-architecture.png)

**Data Flow:**

`Data Sources → Import → Bronze → Silver → Gold → Power BI`

## Technologies Used

- **Microsoft SQL Server** – Database management and data warehouse development
- **T-SQL** – Data extraction, transformation, and loading (ETL)
- **SQL Server Management Studio (SSMS)** – SQL development and database management
- **Power BI** – Data visualization and interactive dashboards
- **CSV** – Source data format

## Data Sources

The project uses an Airbnb dataset containing three main CSV files:

| File | Description |
|---|---|
| `listings.csv` | Airbnb property and host information |
| `calendar.csv` | Daily availability and pricing information |
| `reviews.csv` | Customer reviews and reviewer information |

## Data Warehouse Architecture

### 1. Data Ingestion (Import)

The process begins by importing raw CSV files into SQL Server.

- Load source data into the database.
- Preserve the original source structure.
- Prepare datasets for the Bronze Layer.

### 2. Bronze Layer – Raw Data

The Bronze Layer stores raw data as it is received from the source files.

**Main tables:**
- `bronze.listings`
- `bronze.calendar`
- `bronze.reviews`

**Key principles:**
- Preserve original source data.
- Perform minimal transformations.
- Maintain data traceability.

### 3. Silver Layer – Cleansed Data

The Silver Layer is responsible for cleaning, standardizing, and validating the raw data.

**Main tables:**
- `silver.listings`
- `silver.calendar`
- `silver.reviews`

**Key transformations:**
- Handle missing and NULL values.
- Remove unwanted whitespace.
- Standardize data formats and data types.
- Convert numeric and date values.
- Standardize Boolean values.
- Perform data quality checks.
- Validate data consistency.

### 4. Gold Layer – Analytics-Ready Data

The Gold Layer will contain business-ready datasets designed for analytical queries and reporting.

**Planned data model:**
- `gold.dim_listing`
- `gold.dim_date`
- `gold.fact_calendar`
- `gold.fact_reviews`

**Main objectives:**
- Build analytical data models.
- Apply business logic.
- Create fact and dimension tables.
- Prepare aggregated datasets for reporting.
- Optimize data for analytical workloads.

### 5. Power BI – Data Visualization

The final stage will connect Power BI to the Gold Layer to build interactive dashboards.

**Planned analytical areas:**
- Listing distribution and property types.
- Host performance analysis.
- Pricing and availability trends.
- Customer review analysis.
- Geographic distribution of Airbnb listings.

## Project Goals

- Build an end-to-end Data Warehouse using SQL Server.
- Understand and implement Medallion Architecture.
- Develop practical ETL processes using T-SQL.
- Apply data cleaning and data quality techniques.
- Design analytical fact and dimension tables.
- Build interactive Power BI dashboards.
- Develop real-world Data Analyst and Data Engineering skills.

## Project Status

| Component | Status |
|---|---|
| Data Import | Completed |
| Bronze Layer | Completed |
| Silver Layer | Completed |
| Gold Layer | Planned |
| Power BI Dashboard | Planned |

## Repository Structure

```text
Airbnb-Analytics/
│
├── datasets/
│   ├── listings.csv
│   ├── calendar.csv
│   └── reviews.csv
│
├── docs/
│   └── data-warehouse-architecture.png
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── powerbi/
│
└── README.md
```

## Author

**Junior Data Analyst | SQL | Python | Excel**

This project is part of my practical journey toward becoming a Data Analyst, focusing on SQL, data warehousing, ETL development, and business intelligence.
