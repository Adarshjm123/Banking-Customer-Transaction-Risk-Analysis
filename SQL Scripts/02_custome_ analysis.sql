
-- CUSTOMER ANALYSIS 1 QUERIES


-- 1. Find Average Customer Age

SELECT 
    AVG(Age) AS average_age
FROM banking_analysis.customers;


-- 2. Find Minimum and Maximum Account Balance

SELECT 
    MIN(Balance) AS minimum_balance,
    MAX(Balance) AS maximum_balance
FROM banking_analysis.customers;


-- 3. Find Average Estimated Salary

SELECT 
    AVG(EstimatedSalary) AS average_salary
FROM banking_analysis.customers;



-- 4. Find Average Credit Score by Country

SELECT 
    Geography,
    AVG(CreditScore) AS average_credit_score
FROM banking_analysis.customers
GROUP BY Geography;



-- 5. Find Total Customers in Each Country

SELECT 
    Geography,
    COUNT(*) AS total_customers
FROM banking_analysis.customers
GROUP BY Geography;



-- 6. Find Average Balance by Gender

SELECT 
    Gender,
    AVG(Balance) AS average_balance
FROM banking_analysis.customers
GROUP BY Gender;



-- 7. Find Churned Customers Count by Country
-- Exited = 1 means customer left the bank

SELECT 
    Geography,
    COUNT(*) AS churned_customers
FROM banking_analysis.customers
WHERE Exited = 1
GROUP BY Geography;