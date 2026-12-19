# 📂 SQL Scripts

## 📌 Overview

This folder contains SQL scripts used to build and manage the Data Warehouse architecture using the Medallion Architecture approach.

The scripts are organized into three layers: Bronze, Silver, and Gold.

## 🏗️ Data Warehouse Layers

### 🥉 Bronze Layer
- Create Bronze schema and tables.
- Load raw data from source files.
- Implement Bronze loading stored procedures.
- Store data in its original format.

### 🥈 Silver Layer
- Create Silver schema and tables.
- Clean and transform raw data.
- Handle NULL values and data inconsistencies.
- Implement Silver loading stored procedures.

### 🥇 Gold Layer
- Create Gold schema and dimensional tables.
- Build Fact and Dimension tables.
- Implement Gold loading stored procedures.
- Prepare business-ready data for analytical reporting.

## 📂 Folder Structure

```text
scripts/
│
├── bronze/
│   ├── ddl_bronze.sql
│   └── proc_load_bronze.sql
│
├── silver/
│   ├── ddl_silver.sql
│   └── proc_load_silver.sql
│
└── gold/
    ├── ddl_gold.sql
    └── proc_load_gold.sql
```

## ⚙️ Technologies

- Microsoft SQL Server
- T-SQL
- Stored Procedures
- Medallion Architecture

## 🎯 Purpose

The purpose of these scripts is to create a structured Data Warehouse, automate data loading processes, and organize data transformations across Bronze, Silver, and Gold layers.

---

**Author:** ABDULHAFIZ JURAEV  
**Project:** Data Warehouse  
**Platform:** Microsoft SQL Server · T-SQL

⭐ *From Raw Data to Business-Ready Insights.*
