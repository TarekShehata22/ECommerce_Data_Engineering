# E-Commerce Data Engineering Project

## Project Overview

An end-to-end E-Commerce Data Warehouse project demonstrating data extraction, transformation, data quality validation, analytical modeling, and business intelligence reporting.

The project integrates data from SQL Server, processes it using Python and PySpark, builds an analytical data warehouse in Snowflake, and delivers interactive business insights through Power BI.

## Architecture

SQL Server → Python ETL → Snowflake → Power BI

Additional PySpark processing demonstrates DataFrame transformations, joins, aggregations, data quality checks, and Parquet export.

## Technology Stack

- Database: Microsoft SQL Server
- Cloud Data Warehouse: Snowflake
- Programming: Python
- Data Processing: Pandas, PySpark
- Data Format: Parquet
- Visualization: Power BI
- Query Language: SQL

## Project Workflow

### 1. Data Source – SQL Server

- Extracted Customers, Products, Orders, and OrderItems.
- Inspected source schemas and data types.
- Validated primary keys and source data quality.

### 2. Python ETL

- Connected Python to SQL Server.
- Extracted source tables using SQLAlchemy and PyODBC.
- Performed data quality checks.
- Loaded data into Snowflake RAW tables.

### 3. Snowflake Data Warehouse

Implemented a layered data warehouse architecture:

- RAW: Stores extracted source data.
- STAGING: Cleans and standardizes source data.
- ANALYTICS: Contains dimensional models for reporting.

### 4. Dimensional Modeling

Designed a Star Schema consisting of:

Dimension Tables:
- DIM_CUSTOMERS
- DIM_PRODUCTS
- DIM_DATE

Fact Table:
- FACT_SALES

The fact table uses one row per order item as its grain and includes sales measures and dimension keys.

### 5. SQL Analytics

Implemented:
- CTEs and subqueries
- JOIN operations
- Window functions
- RANK, DENSE_RANK, and ROW_NUMBER
- Aggregations and business KPIs
- Analytical SQL Views

### 6. PySpark Data Processing

- Extracted source data from SQL Server.
- Performed DataFrame transformations and joins.
- Implemented data quality and primary key validation.
- Calculated sales aggregations.
- Exported and validated processed data in Parquet format.

Note: PySpark processing was executed in local mode using the local machine.

### 7. Power BI Dashboard

Created an interactive dashboard featuring:

- Total Sales
- Total Orders
- Total Quantity
- Average Order Value
- Sales by Product
- Sales by Category
- Daily Sales Trend
- Sales by Customer
- Orders by Status
- Country and Order Status filters

## Data Quality & Validation

The project includes:
- Null value checks
- Duplicate record checks
- Primary key uniqueness validation
- Referential integrity checks
- Fact table grain validation
- Sales calculation validation
- Parquet export and read-back validation

## Project Results

| Metric | Result |
|---|---:|
| Customers | 5 |
| Products | 5 |
| Orders | 5 |
| Order Items | 8 |
| Fact Sales Records | 8 |
| Total Recorded Sales | 74,500 |
| Unique Order Items | 8 |

Total recorded sales include all order statuses, including cancelled orders.

## Repository Structure

ECommerce_Data_Engineering/
├── 01_SQL/
├── 02_Python_ETL/
├── 03_PySpark/
├── 04_PowerBI/
├── 05_Documentation/
├── 06_Output/
└── README.md

## Project Objective

The objective of this project is to demonstrate practical Data Engineering skills through an end-to-end workflow, covering data extraction, ETL development, data warehousing, dimensional modeling, data processing, SQL analytics, and business intelligence.