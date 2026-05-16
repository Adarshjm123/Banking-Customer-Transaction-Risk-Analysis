# Banking Customer Transaction Risk Analysis using SQL & Power BI

## Project Overview

The Banking Customer Transaction Risk Analysis project focuses on analyzing banking customer behavior, transaction trends, churn patterns, and fraud risks using SQL and Power BI. The project combines customer banking information with transaction-level data to generate business insights and risk-focused analytics.

This project was developed as an end-to-end data analytics portfolio project to demonstrate SQL querying skills, business intelligence reporting, KPI analysis, customer segmentation, and fraud transaction analysis.

The project includes:

* Database creation and data import using MySQL
* Advanced SQL analysis using real-world banking datasets
* Customer behavior and churn analysis
* Fraud and transaction risk analysis
* KPI generation using SQL and DAX
* Interactive Power BI dashboard creation
* Business insight reporting and visualization

---

# Problem Statement

Banks and financial institutions handle large amounts of customer and transaction data daily. Understanding customer behavior, identifying churn patterns, monitoring transaction trends, and detecting fraudulent activities are critical for improving customer retention, reducing financial risk, and supporting strategic business decisions.

Traditional reporting methods often fail to provide quick and actionable insights from large-scale banking datasets. Therefore, this project aims to build a banking analytics solution capable of:

* Monitoring customer churn behavior
* Identifying high-value customers
* Understanding transaction patterns
* Detecting fraud-prone transaction categories
* Analyzing customer demographics and balances
* Generating business KPIs for decision-making

The project uses SQL for backend data analysis and Power BI for visualization and dashboard reporting.

---

# Objectives

The major objectives of this project are:

1. Analyze banking customer information using SQL.
2. Identify churned customers and churn trends.
3. Perform customer segmentation based on account balance.
4. Analyze transaction patterns and merchant behavior.
5. Detect fraud transaction trends and risky categories.
6. Generate KPIs for banking analytics.
7. Implement advanced SQL concepts for real-world business analysis.
8. Build an interactive Power BI dashboard for business reporting.

---

# Datasets Used

## 1. Customer Churn Dataset

This dataset contains banking customer information including:

* Customer ID
* Credit Score
* Geography
* Gender
* Age
* Tenure
* Account Balance
* Number of Products
* Active Membership Status
* Credit Card Ownership
* Estimated Salary
* Churn Status

### Purpose of Dataset

This dataset is used for:

* Customer analysis
* Churn analysis
* Customer segmentation
* Demographic analysis
* Balance analysis
* KPI generation

---

## 2. Credit Card Transaction Dataset

This dataset contains transaction-level banking data including:

* Transaction Number
* Merchant Name
* Transaction Category
* Transaction Amount
* Gender
* State
* City
* Job
* Fraud Indicator
* Transaction Timestamp

### Purpose of Dataset

This dataset is used for:

* Transaction analysis
* Fraud analysis
* Merchant analysis
* Transaction category insights
* State-wise transaction analysis
* Risk analytics

---

# Tools & Technologies Used

| Tool / Technology | Purpose                                 |
| ----------------- | --------------------------------------- |
| MySQL             | Database creation and SQL analysis      |
| MySQL Workbench   | Database management and query execution |
| SQL               | Data analysis and business querying     |
| Power BI          | Dashboard creation and visualization    |
| GitHub            | Project hosting and portfolio showcase  |

---

# Database Design

The project database was created in MySQL under the schema:

```sql
banking_analysis
```

The project includes the following tables:

## Customers Table

Stores customer banking information.

### Important Columns

* CustomerId
* CreditScore
* Geography
* Gender
* Age
* Balance
* IsActiveMember
* EstimatedSalary
* Exited

---

## Transactions Table

Stores transaction-level banking data.

### Important Columns

* trans_num
* merchant
* category
* amt
* gender
* state
* city
* is_fraud

---

# Data Cleaning Performed

Several preprocessing and cleaning operations were performed before analysis.

## Customer Dataset Cleaning

* Verified column datatypes
* Corrected EstimatedSalary datatype
* Removed inconsistencies
* Validated churn status values

## Transaction Dataset Cleaning

* Removed unnecessary indexing column
* Verified transaction amount datatype
* Checked fraud indicator values
* Standardized transaction fields

---

# SQL Concepts Used

The project demonstrates multiple SQL concepts ranging from beginner to advanced levels.

## Basic SQL Concepts

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* DISTINCT

---

## Intermediate SQL Concepts

* Aggregate Functions
* CASE WHEN
* Sorting and Filtering
* Conditional Logic

---

## Advanced SQL Concepts

### Window Functions

* RANK()
* DENSE_RANK()
* ROW_NUMBER()
* LAG()
* LEAD()

### Common Table Expressions (CTEs)

Used for:

* Temporary result creation
* Reusable logic
* Cleaner query structure

### Views

Created reusable views such as:

* High Value Customers
* Active Customers
* Churned Customers

### Subqueries

Used for:

* Average comparisons
* Maximum and minimum value analysis
* Nested filtering operations

---

# Customer Analysis Performed

The following customer-focused analysis was performed:

## Customer Distribution Analysis

* Total customers
* Gender distribution
* Geography distribution
* Active vs inactive customers

## Financial Analysis

* Average customer balance
* Highest and lowest balances
* Credit score analysis
* Salary analysis

## Churn Analysis

* Churn rate percentage
* Churn by geography
* Churn by customer segment
* Balance comparison between churned and existing customers

## Customer Segmentation

Customers were categorized into:

* High Value Customers
* Medium Value Customers
* Low Value Customers

based on account balance.

---

# Transaction Analysis Performed

The following transaction-focused analysis was performed:

## Transaction Volume Analysis

* Total transactions
* Transaction categories
* Average transaction amount
* Highest transaction amount

## Merchant Analysis

* Top merchants by transaction volume
* Merchant transaction trends

## State-Wise Analysis

* State transaction volume
* State fraud analysis

## Category Analysis

* Most used transaction categories
* Average amount by category

---

# Fraud & Risk Analysis

Fraud analysis is one of the major highlights of this project.

## Fraud Analysis Performed

* Total fraud transactions
* Fraud percentage
* Fraud by category
* Fraud by state
* Highest fraud transaction amounts
* Fraud transaction segmentation

## Risk-Based Insights

The project identifies:

* High-risk transaction categories
* States with higher fraud occurrences
* High transaction value patterns
* Fraud transaction trends

---

# Key Performance Indicators (KPIs)

The project generated multiple business KPIs.

## Customer KPIs

* Total Customers
* Churn Rate
* Average Balance
* Average Credit Score
* Active Customers

## Transaction KPIs

* Total Transactions
* Fraud Percentage
* Average Transaction Amount
* Highest Transaction Amount

---

# Power BI Dashboard

An interactive Power BI dashboard was created for business reporting.

## Dashboard Features

### Executive KPIs

* Total Customers
* Total Transactions
* Fraud Percentage
* Churn Rate

### Customer Insights

* Customers by Geography
* Average Balance by Gender
* Churn Distribution

### Transaction Insights

* Transaction Categories by Volume
* Fraud Transactions by Category
* Fraud Transactions by State

---

# Business Insights Generated

Some important insights derived from the project include:

* Customer churn percentage analysis
* Fraud transaction identification
* High-value customer detection
* Geography-wise customer distribution
* Transaction category trends
* State-wise fraud concentration
* Customer financial behavior analysis

---

# Project Structure

```text
Banking-Customer-Transaction-Risk-Analysis/
│
├── Dataset
├── SQL Scripts
├── Power BI Dashboard
├── Screenshots
├── ER Diagram
└── README.md
```

---

# ER Diagram

The project includes an ER diagram representing:

* Customers table
* Transactions table
* Database structure
* Analytical data model

---

# Challenges Faced

During the project development, several practical challenges were encountered:

* Importing large transaction datasets
* Datatype inconsistencies
* Power BI and MySQL connection issues
* Fraud filtering and KPI calculations
* Dashboard formatting and alignment

These challenges were resolved through data cleaning, SQL optimization, and Power BI configuration.

---

# Future Enhancements

The project can be enhanced further by:

* Creating relationships between datasets
* Implementing stored procedures
* Adding SQL triggers and indexing
* Developing predictive fraud models using Python
* Building machine learning churn prediction models
* Creating advanced Power BI dashboards with drill-through analytics

---

# Conclusion

The Banking Customer Transaction Risk Analysis project successfully demonstrates the use of SQL and Power BI for solving real-world banking analytics problems.

The project showcases:

* Advanced SQL querying skills
* Business analytics understanding
* Customer and transaction analysis
* Fraud detection analysis
* KPI reporting
* Dashboard development

This project serves as a strong portfolio project for Data Analyst, SQL Analyst, MIS Executive, Reporting Analyst, and Business Analyst roles.

---

# Dataset Links

## Customer Churn Dataset

* Churn Modelling Dataset:
  [https://www.kaggle.com/datasets/shrutimechlearn/churn-modelling](https://www.kaggle.com/datasets/shrutimechlearn/churn-modelling)

## Credit Card Transaction Dataset

* Credit Card Fraud Transaction Dataset:
  [https://www.kaggle.com/datasets/kartik2112/fraud-detection](https://www.kaggle.com/datasets/kartik2112/fraud-detection)

---

# Dashboard Link

Add your Power BI dashboard or GitHub Pages link here after publishing:

# Dashboard Preview

![Dashboard Preview](Screenshots/dashboard.png)

---

# Author

Adarsh J M
