# 🔍 Gold Layer Data Quality Checks

## 📌 Overview

This script performs Data Quality validation on the Gold Layer of the Airbnb Analytics Data Warehouse.

The objective is to ensure data accuracy, consistency, completeness, uniqueness, and referential integrity before integrating the data into Power BI.

## 🧪 Data Quality Checks

The script covers five Gold Layer tables:

- **dim_listing** – Listing and host attributes validation.
- **dim_date** – Date keys and calendar attributes validation.
- **fact_listing** – Listing metrics and business rules validation.
- **fact_calendar** – Daily availability and pricing validation.
- **fact_reviews** – Review records and reviewer information validation.

### Validation Categories

- Row Count Reconciliation
- NULL Value Validation
- Duplicate Detection
- Primary and Foreign Key Validation
- Business Rules Validation
- Silver-to-Gold Mapping Validation
- Cross-Table Referential Integrity

## 🛠️ Technologies

- Microsoft SQL Server
- T-SQL
- Data Warehouse
- Medallion Architecture

## ▶️ Execution

1. Open SQL Server Management Studio (SSMS).
2. Connect to the SQL Server instance.
3. Open `gold_quality_checks.sql`.
4. Execute the script.
5. Review the validation results.

## 🎯 Expected Outcome

Ensure that Gold Layer tables contain reliable, consistent, and analytics-ready data for Power BI reporting.

**Author:** ABDULHAFIZ JURAEV  
**Project:** Airbnb Analytics Data Warehouse
