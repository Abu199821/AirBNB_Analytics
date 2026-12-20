# 🏠 Airbnb Analytics – End-to-End Data Warehouse

**👤 Author:** ABDULHAFIZ JURAEV  
**📦 Project:** Airbnb Analytics – End-to-End Data Warehouse  
**🛠️ Platform:** Microsoft SQL Server · T-SQL · Power BI

## 🚀 Project Overview

This project demonstrates the development of an end-to-end **Data Warehouse** using Microsoft SQL Server and the **Medallion Architecture**.

The project transforms raw Airbnb datasets into structured, cleansed, and analytics-ready data through three processing layers: Bronze, Silver, and Gold.

The main objective is to build a reliable Data Warehouse, implement ETL pipelines, ensure data quality, design a dimensional data model, and ultimately deliver business insights through Power BI dashboards.

## 🏗️ Data Warehouse Architecture

![Airbnb Data Warehouse Architecture](docs/data-warehouse-architecture.png)

**🔄 Data Flow:**

`📂 CSV Files → 📥 Data Import → 🥉 Bronze → 🥈 Silver → 🥇 Gold → 📊 Power BI`

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| 🗄️ Microsoft SQL Server | Data Warehouse development |
| 💻 T-SQL | Data transformation and ETL processes |
| 🔧 SQL Server Management Studio | Database development and management |
| 📊 Power BI | Data visualization and reporting |
| 📁 CSV | Source data format |
| 🏛️ Medallion Architecture | Data processing architecture |
| ⭐ Star Schema | Dimensional data modeling |

---

## 📂 Data Sources

The project uses an Airbnb dataset consisting of three CSV files:

| Dataset | Description |
|---|---|
| 🏠 `listings.csv` | Property details, host information, and listing attributes |
| 📅 `calendar.csv` | Daily availability and pricing information |
| ⭐ `reviews.csv` | Customer reviews and reviewer information |

---

## 🏛️ Data Warehouse Architecture

### 1. 📥 Data Ingestion – Import

The process starts by importing the original CSV datasets into Microsoft SQL Server.

**Key Activities:**
- Import CSV files into SQL Server.
- Prepare source data for the Bronze Layer.
- Preserve the original source structure.

### 2. 🥉 Bronze Layer – Raw Data

The Bronze Layer stores raw data imported from the original CSV files.

**Tables:**
- `bronze.listings`
- `bronze.calendar`
- `bronze.reviews`

**Key Activities:**
- Load raw datasets into SQL Server.
- Preserve source data.
- Maintain data traceability.
- Implement Bronze loading procedures.

### 3. 🥈 Silver Layer – Cleansed and Standardized Data

The Silver Layer transforms raw data into clean, consistent, and structured datasets.

**Tables:**
- `silver.listings`
- `silver.calendar`
- `silver.reviews`

**Key Transformations:**
- Handle missing and NULL values.
- Remove unwanted whitespace.
- Standardize data formats.
- Convert data types.
- Clean numeric and date values.
- Standardize Boolean values.
- Apply data validation rules.
- Perform Silver Layer Data Quality Checks.

**ETL Implementation:**
- Develop stored procedures for data loading.
- Implement error handling using `TRY...CATCH`.
- Monitor ETL execution duration.
- Validate transformed data before loading into Gold.

### 4. 🥇 Gold Layer – Business-Ready Data

The Gold Layer organizes cleansed Silver data into analytical tables using a dimensional data model based on the **Star Schema**.

**Dimension Tables:**
- `gold.dim_listing`
- `gold.dim_date`

**Fact Tables:**
- `gold.fact_listing`
- `gold.fact_calendar`
- `gold.fact_reviews`

**Key Activities:**
- Design fact and dimension tables.
- Define primary keys and foreign key relationships.
- Implement surrogate keys.
- Transform Silver data into analytical structures.
- Apply business logic.
- Load data through the Gold ETL stored procedure.
- Validate relationships and data consistency.

**Gold Layer Data Quality:**

Data Quality validation includes:

- Row Count Reconciliation
- NULL Value Validation
- Duplicate Detection
- Primary Key Validation
- Foreign Key Validation
- Business Rules Validation
- Silver-to-Gold Mapping Validation
- Cross-Table Referential Integrity

### 5. 📊 Power BI – Business Intelligence

The Gold Layer serves as the source for Power BI reporting and visualization.

**Planned Analytical Areas:**
- 🏠 Listing distribution and property types.
- 👤 Host performance and listing distribution.
- 💰 Pricing and revenue-related metrics.
- 📅 Availability and seasonal trends.
- ⭐ Customer reviews and ratings.
- 🌍 Geographic distribution of Airbnb listings.

---

## ⚙️ ETL Process

The project follows a structured ETL workflow:

1. **Extract:** Import source CSV files into SQL Server.
2. **Load:** Store original records in the Bronze Layer.
3. **Transform:** Clean, standardize, and validate data in the Silver Layer.
4. **Model:** Organize data into fact and dimension tables in the Gold Layer.
5. **Validate:** Perform Data Quality Checks across the Data Warehouse.
6. **Visualize:** Connect Power BI to the Gold Layer for analytical reporting.

---

## 🎯 Project Objectives

- 🏗️ Build an end-to-end Data Warehouse.
- 🥉 Implement Medallion Architecture.
- ⚙️ Develop ETL pipelines using T-SQL.
- 🧹 Apply data cleaning and standardization techniques.
- 🔍 Implement Data Quality validation.
- 📐 Design a Star Schema dimensional model.
- 🔗 Establish primary and foreign key relationships.
- 📊 Develop interactive Power BI dashboards.
- 🚀 Apply practical Data Engineering and Business Intelligence concepts.

---
## 📌 Project Status

| Component | Status |
|---|---|
| 📥 Data Import | ✅ Completed |
| 🥉 Bronze Layer | ✅ Completed |
| 🥈 Silver Layer | ✅ Completed |
| 🥇 Gold Layer – Data Modeling | ✅ Completed |
| ⚙️ Gold ETL Process | ✅ Completed |
| 🔍 Gold Data Quality Checks | ✅ Completed |
| 📊 Power BI Dashboard | 🔜 Upcoming |

---

## 📁 Repository Structure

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

---

## 📚 Key Learning Outcomes

Through this project, I have gained practical experience in:

- Data Warehouse architecture and Medallion Architecture.
- SQL Server database development.
- ETL pipeline development using T-SQL.
- Data cleaning and transformation.
- Stored procedures and error handling.
- Data Quality validation techniques.
- Dimensional data modeling and Star Schema.
- Fact and Dimension table design.
- Referential integrity and surrogate keys.
- Preparing analytical datasets for Power BI.

---

⭐ **Building data solutions, one layer at a time.**
