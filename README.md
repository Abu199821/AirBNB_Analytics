**👤 Author:** ABDULHAFIZ JURAEV  
**📦 Project:** Airbnb Analytics – End-to-End Data Warehouse  
**🛠️ Platform:** Microsoft SQL Server · T-SQL · Power BI

## 🚀 Project Overview

This project focuses on building an end-to-end **Data Warehouse** using Microsoft SQL Server and the Medallion Architecture.

The goal is to transform raw Airbnb data into clean, structured, and analytics-ready datasets through multiple data processing layers, eventually delivering business insights through Power BI dashboards.

## 🏗️ Data Warehouse Architecture

![Airbnb Data Warehouse Architecture](docs/data-warehouse-architecture.png)

**🔄 Data Flow:**

`📂 Data Sources → 📥 Import → 🥉 Bronze → 🥈 Silver → 🥇 Gold → 📊 Power BI`

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| 🗄️ Microsoft SQL Server | Data Warehouse development |
| 💻 T-SQL | Data transformation and ETL processes |
| 🔧 SQL Server Management Studio | SQL development and database management |
| 📊 Power BI | Data visualization and reporting |
| 📁 CSV | Source data format |

---

## 📂 Data Sources

The project uses an Airbnb dataset containing three main CSV files:

| Dataset | Description |
|---|---|
| 🏠 `listings.csv` | Property details, host information, and listing attributes |
| 📅 `calendar.csv` | Daily availability and pricing information |
| ⭐ `reviews.csv` | Customer reviews and reviewer information |

---

## 🏛️ Data Warehouse Layers

### 1️⃣ 📥 Data Ingestion – Import

The process begins by importing raw CSV files into Microsoft SQL Server.

**Key Activities:**
- Import CSV datasets into SQL Server.
- Preserve the original source structure.
- Prepare raw datasets for further processing.

### 2️⃣ 🥉 Bronze Layer – Raw Data

The Bronze Layer stores raw data as received from the source files.

**📋 Tables:**
- `bronze.listings`
- `bronze.calendar`
- `bronze.reviews`

**⚙️ Key Principles:**
- Preserve original source data.
- Perform minimal transformations.
- Maintain data traceability.

### 3️⃣ 🥈 Silver Layer – Cleansed Data

The Silver Layer is responsible for cleaning, standardizing, and validating raw data.

**📋 Tables:**
- `silver.listings`
- `silver.calendar`
- `silver.reviews`

**🧹 Key Transformations:**
- Handle missing and NULL values.
- Remove unwanted whitespace.
- Standardize data formats and data types.
- Convert numeric and date values.
- Standardize Boolean values.
- Perform data quality checks.
- Validate data consistency.

### 4️⃣ 🥇 Gold Layer – Analytics-Ready Data

The Gold Layer will transform cleansed data into business-ready datasets designed for analytical queries and reporting.

**📋 Planned Data Model:**
- `gold.dim_listing`
- `gold.dim_date`
- `gold.fact_calendar`
- `gold.fact_reviews`

**🎯 Key Objectives:**
- Design fact and dimension tables.
- Apply business logic.
- Build analytical data models.
- Prepare datasets for reporting.
- Support efficient analytical queries.

### 5️⃣ 📊 Power BI – Data Visualization

Power BI will connect to the Gold Layer to create interactive dashboards and meaningful business insights.

**📈 Planned Analytical Areas:**
- 🏠 Listing distribution and property types.
- 👤 Host performance analysis.
- 💰 Pricing and availability trends.
- ⭐ Customer review analysis.
- 🌍 Geographic distribution of Airbnb listings.

---

## 🎯 Project Objectives

- 🏗️ Build an end-to-end Data Warehouse using SQL Server.
- 🥉 Implement Medallion Architecture.
- ⚙️ Develop ETL processes using T-SQL.
- 🧹 Apply data cleaning and data quality techniques.
- 📐 Design analytical fact and dimension tables.
- 📊 Develop interactive Power BI dashboards.
- 🚀 Strengthen practical Data Analytics and Data Engineering skills.

---

## 📌 Project Status

| Component | Status |
|---|---|
| 📥 Data Import | ✅ Completed |
| 🥉 Bronze Layer | ✅ Completed |
| 🥈 Silver Layer | ✅ Completed |
| 🥇 Gold Layer | 🔜 Planned |
| 📊 Power BI Dashboard | 🔜 Planned |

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

Through this project, I aim to gain practical experience in:

- Data Warehouse architecture.
- ETL development with SQL Server.
- Data cleaning and transformation.
- Data quality validation.
- Dimensional data modeling.
- Business Intelligence and data visualization.

---

⭐ **Building data solutions, one layer at a time.**
