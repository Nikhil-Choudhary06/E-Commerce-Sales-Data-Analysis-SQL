# E-Commerce Sales Data Analysis using SQL Server

## Project Overview
This project focuses on analyzing e-commerce sales data using Microsoft SQL Server. The project involves exploring raw sales data, identifying data quality issues, cleaning and validating records, and performing Exploratory Data Analysis (EDA) to generate meaningful business insights.
The analysis is performed on approximately **250,000 sales records**.

## Project Objectives
- Explore and understand the raw sales dataset.
- Identify duplicate records and missing values.
- Detect invalid dates and incorrect numeric or financial values.
- Clean and standardize the sales data.
- Validate the cleaned dataset.
- Analyze sales performance, customer behavior, products, and order trends.
- Generate insights that support business decision-making.

## Tools & Technologies
- Microsoft SQL Server 2022
- SQL Server Management Studio (SSMS)
- SQL

## Dataset Information
The dataset contains e-commerce sales and customer-related information, including:
- Order ID, Customer ID, and Product ID
- Order Date, Order Time, and Delivery Date
- Quantity, Unit Price, and Order Value
- Shipping Cost, Coupon Discount, and Total Amount
- Payment Mode and Order Status
- Customer Rating and Review Text
- City, State, and Customer Age

## Project Workflow

### 1. Database Exploration
- Explored the raw dataset.
- Reviewed table structure and column information.
- Checked total records and sample data.
- Understood the available data fields.

### 2. Data Quality Checks
- Identified duplicate records.
- Checked missing and NULL values.
- Examined negative financial values.
- Identified invalid dates and numeric values.
- Checked discount and financial inconsistencies.

### 3. Data Cleaning
- Created a cleaned sales table.
- Standardized text values.
- Handled missing values.
- Checked and transformed data types.
- Added data quality flags for suspicious records.

### 4. Data Validation
- Compared raw and cleaned record counts.
- Checked remaining NULL values.
- Verified duplicate records.
- Reviewed financial inconsistencies.
- Validated the cleaned dataset.

### 5. Exploratory Data Analysis (EDA)
Performed SQL analysis to understand:
- Overall sales performance.
- Total orders, customers, and products.
- Monthly and yearly sales trends.
- Order status distribution.
- Top-performing products.
- Customer purchasing behavior.
- Average order value and revenue trends.

## SQL Concepts Used
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- CASE Statements
- Joins and Subqueries
- Window Functions
- Data Cleaning and Validation
- Date and String Functions

## Repository Structure
```text
E-Commerce-Sales-Data-Analysis-SQL/
│
├── Dataset/
│
├── SQL_Scripts/
│   ├── 01_Database_Exploration.sql
│   ├── 02_Data_Quality_Checks.sql
│   ├── 03_Data_Cleaning.sql
│   ├── 04_Data_Validation.sql
│   └── 05_Exploratory_Data_Analysis.sql
│
├── Documentation/
│   ├── SQL_Results_Screenshots/
│   └── Database_Schema.png
│
└── README.md
```

## Key Learnings

- Working with large datasets in SQL Server.
- Identifying and handling data quality issues.
- Writing SQL queries for data cleaning and analysis.
- Using CTEs and window functions for analytical tasks.
- Validating data before generating business insights.
- Organizing SQL scripts for a structured analytics project.

## Conclusion
This project demonstrates an end-to-end SQL data analysis workflow, from raw data exploration and cleaning to validation and business-focused exploratory analysis.
It helped strengthen my SQL skills and practical understanding of working with real-world-style e-commerce sales data.

## Author
**Nikhil Choudhary**
Aspiring Junior Data Analyst

GitHub: [https://github.com/Nikhil-Choudhary06](https://github.com/Nikhil-Choudhary06)
