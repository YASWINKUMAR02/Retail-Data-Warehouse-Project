# Retail Data Warehouse and Business Intelligence Project

## Overview

This project demonstrates the implementation of a retail data warehouse using MySQL and Power BI. The solution follows a standard ETL workflow by extracting data from a retail sales dataset, transforming it into a star schema, and developing interactive dashboards for business reporting.

The objective of this project is to understand dimensional modeling, SQL-based ETL processes, and business intelligence reporting.

---

## Technology Stack

- MySQL
- SQL
- Power BI
- Git
- GitHub

---

## Dataset

- Sample Superstore Dataset
- Source: Kaggle

---

## Project Architecture

```
CSV Dataset
      │
      ▼
Staging Database
      │
      ▼
ETL Process
      │
      ▼
Data Warehouse
      │
      ▼
Power BI Dashboard
```

---

## Data Warehouse Design

### Staging

- stg_orders

### Dimension Tables

- dim_customer
- dim_product
- dim_region
- dim_date

### Fact Table

- fact_sales

The warehouse follows a Star Schema where the fact table stores transactional sales data and the dimension tables provide descriptive business attributes.

---

## ETL Process

1. Imported raw retail data into the staging database.
2. Performed data validation and quality checks.
3. Loaded dimension tables using transformed staging data.
4. Populated the fact table by joining dimension keys.
5. Implemented a full refresh loading strategy.

---

## SQL Features Implemented

### Window Functions

- Running Total
- RANK()
- DENSE_RANK()
- ROW_NUMBER()

### Views

- vw_customer_360
- vw_product_sales
- vw_region_sales

### Stored Procedure

- refresh_fact_sales()

### Trigger

- trg_fact_sales_insert

---

## Power BI Dashboard

The dashboard includes:

- Sales Overview
- Sales Trend Analysis
- Category-wise Sales
- Region-wise Sales
- KPI Cards
- Interactive Filters
- <img width="1826" height="1044" alt="image" src="https://github.com/user-attachments/assets/e713c7ed-d97e-4c81-b721-f3b95b82f7df" />


---

## Project Structure

```
Retail-Data-Warehouse-Project
│
├── data
├── sql
├── powerbi
├── screenshots
├── docs
└── README.md
```

---

## Key Learning Outcomes

- ETL Process
- Data Warehousing
- Star Schema Design
- SQL Query Optimization
- Window Functions
- Views
- Stored Procedures
- Triggers
- Power BI Data Modeling
- Dashboard Development

---

## Future Enhancements

- Automate data loading using Python
- Implement Incremental ETL
- Schedule ETL using Apache Airflow
- Migrate the warehouse to Databricks or Snowflake
- Deploy interactive dashboards to Power BI Service

---

## Author

**YaswinKumar N**

Final Year B.E. Computer Science and Engineering (AI & ML)

Sri Krishna College of Technology
