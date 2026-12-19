# 📂 SQL Scripts

## 📌 Overview

This directory contains SQL scripts for building and managing the Airbnb Data Warehouse using the Medallion Architecture.

The scripts are organized into three layers: Bronze, Silver, and Gold. Each layer contains scripts for table creation and data loading.

## 🏗️ Data Warehouse Layers

### 🥉 Bronze Layer

Responsible for initializing the database structure, storing raw data, and loading source data.

**Scripts:**
- `01_init_database.sql` – Create the database and initialize all three schemas: Bronze, Silver, and Gold.
- `02_ddl_bronze.sql` – Create Bronze tables.
- `03_proc_load_bronze.sql` – Create and execute the Bronze loading stored procedure.

### 🥈 Silver Layer

Responsible for cleaning, transforming, and standardizing data from the Bronze Layer.

**Scripts:**
- `01_ddl_silver_layer.sql` – Create Silver tables.
- `02_load_silver_layer.sql` – Load and transform data from Bronze to Silver.

### 🥇 Gold Layer

Responsible for preparing business-ready data using a dimensional data model.

**Scripts:**
- `01_ddl_gold_tables.sql` – Create Gold dimension and fact tables.
- `02_gold_load_tables.sql` – Load transformed data into Gold tables.

## 📂 Folder Structure

```text
scripts/
│
├── bronze/
│   ├── 01_init_database.sql
│   ├── 02_ddl_bronze.sql
│   └── 03_proc_load_bronze.sql
│
├── silver/
│   ├── 01_ddl_silver_layer.sql
│   └── 02_load_silver_layer.sql
│
└── gold/
    ├── 01_ddl_gold_tables.sql
    └── 02_gold_load_tables.sql
```

## ⚙️ Technologies

- Microsoft SQL Server
- T-SQL
- Stored Procedures
- Medallion Architecture
- Dimensional Data Modeling

## 🚀 Execution Order

1. Initialize the database and create all three schemas.
2. Create Bronze tables and load raw data.
3. Create Silver tables and load transformed data.
4. Create Gold tables and load analytical data.

## 🎯 Project Objective

Build a structured Data Warehouse that transforms raw Airbnb data into clean, consistent, and business-ready data for analytical reporting.

---

**👤 Author:** ABDULHAFIZ JURAEV  
**📦 Project:** Airbnb Analytics Data Warehouse  
**🛠️ Platform:** Microsoft SQL Server · T-SQL

⭐ *From Raw Data to Business-Ready Insights.*
