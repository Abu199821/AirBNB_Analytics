# 🏠 Airbnb Analytics – End-to-End Data Warehouse

**👤 Author:** ABDULHAFIZ JURAEV  
**📦 Project:** Airbnb Analytics – End-to-End Data Warehouse  
**🛠️ Platform:** Microsoft SQL Server · T-SQL · Power BI

## 🚀 Project Overview

This project focuses on building an end-to-end Data Warehouse using Microsoft SQL Server and Medallion Architecture.

The goal is to transform raw Airbnb datasets into clean, structured, and analytics-ready data using ETL processes, Data Quality validation, and dimensional data modeling.

## 🏗️ Data Warehouse Architecture

![Airbnb Data Warehouse Architecture](docs/data-warehouse-architecture.png)

`📂 CSV Files → 📥 Import → 🥉 Bronze → 🥈 Silver → 🥇 Gold → 📊 Power BI`

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Data Warehouse development |
| T-SQL | Data transformation and ETL |
| SQL Server Management Studio | Database development |
| Power BI | Data visualization |
| CSV | Source datasets |
| Medallion Architecture | Data processing architecture |
| Star Schema | Dimensional data modeling |

---

## 📂 Data Sources

The project uses three Airbnb datasets:

| Dataset | Description |
|---|---|
| `listings.csv` | Property details and host information |
| `calendar.csv` | Daily availability and pricing |
| `reviews.csv` | Customer reviews and reviewer information |

---

## 🏛️ Data Warehouse Layers

### 1. 🥉 Bronze Layer – Raw Data

**Objective:** Store the original source data in SQL Server.

**Activities:**
- Imported three CSV datasets into SQL Server.
- Created Bronze tables for listings, calendar, and reviews.
- Preserved the original source data structure.
- Implemented stored procedures for loading raw data.

**Result:** Raw Airbnb datasets were successfully loaded into the Bronze Layer.

### 2. 🥈 Silver Layer – Data Cleaning & Transformation

**Objective:** Transform raw data into clean, consistent, and standardized datasets.

**Activities:**
- Created structured Silver tables.
- Handled missing and NULL values.
- Removed unwanted whitespace.
- Standardized data types and formats.
- Converted date, numeric, and Boolean values.
- Applied data cleaning and validation rules.
- Implemented ETL stored procedures with error handling.
- Performed Data Quality Checks to validate the transformed data.

**Result:** Cleaned and standardized datasets were prepared for analytical modeling.

### 3. 🥇 Gold Layer – Dimensional Data Modeling

**Objective:** Transform Silver data into business-ready analytical tables using Star Schema.

**Dimension Tables:**
- `gold.dim_listing`
- `gold.dim_date`

**Fact Tables:**
- `gold.fact_listing`
- `gold.fact_calendar`
- `gold.fact_reviews`

**Activities:**
- Designed Fact and Dimension tables.
- Implemented surrogate keys.
- Established primary and foreign key relationships.
- Transformed Silver data into the Gold data model.
- Developed the Gold ETL stored procedure.
- Loaded data into analytical tables.
- Validated row counts, NULL values, duplicates, key relationships, and Silver-to-Gold data mapping.
- Performed cross-table referential integrity checks.

**Result:** A structured Star Schema Data Warehouse was created, and Gold Layer Data Quality validation was completed.

---

## ⚙️ ETL Workflow

The project follows a structured ETL process:

1. **Extract:** Import Airbnb CSV datasets into SQL Server.
2. **Load:** Store raw data in the Bronze Layer.
3. **Transform:** Clean and standardize data in the Silver Layer.
4. **Model:** Build Fact and Dimension tables in the Gold Layer.
5. **Validate:** Perform Data Quality Checks across the Gold Layer.
6. **Visualize:** Prepare Gold data for Power BI reporting.

---

## 📌 Project Status

| Component | Status |
|---|---|
| Data Import | ✅ Completed |
| Bronze Layer | ✅ Completed |
| Silver Layer | ✅ Completed |
| Gold Layer | ✅ Completed |
| ETL Processes | ✅ Completed |
| Data Quality Checks | ✅ Completed |
| Power BI Dashboard | 🔜 Upcoming |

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

## 🎯 Project Objectives

- Build an end-to-end Data Warehouse.
- Implement Medallion Architecture.
- Develop ETL pipelines using T-SQL.
- Apply data cleaning and transformation techniques.
- Implement Data Quality validation.
- Design a Star Schema dimensional model.
- Prepare analytical data for Power BI.

---

⭐ **Building data solutions, one layer at a time.**
