-- BASIC CUSTOMER DATA ANALYSIS
-- Project: Banking Customer Transaction Risk Analysis
-- Table Used: banking_analysis.customers

-- 1. Find Total Number of Customers
-- COUNT(*) counts all rows in the table

SELECT COUNT(*) AS total_customers
FROM banking_analysis.customers;



-- 2. View Different Countries of Customers
-- DISTINCT removes duplicate country names

SELECT DISTINCT Geography
FROM banking_analysis.customers;


-- 3. Count Customers by Gender
-- GROUP BY groups rows based on Gender
-- COUNT(*) counts customers in each group

SELECT 
    Gender,
    COUNT(*) AS total_customers
FROM banking_analysis.customers
GROUP BY Gender;



-- 4. Check Customer Churn Distribution
-- Exited = 1 means customer left bank
-- Exited = 0 means customer stayed

SELECT 
    Exited,
    COUNT(*) AS total_customers
FROM banking_analysis.customers
GROUP BY Exited;