-- BUSINESS INSIGHTS ANALYSIS

-- 1. Find Average Balance by Country
-- Helps identify countries with high-value customers

SELECT 
    Geography,
    AVG(Balance) AS average_balance
FROM banking_analysis.customers
GROUP BY Geography
ORDER BY average_balance DESC;



-- 2. Find Average Salary by Gender

SELECT 
    Gender,
    AVG(EstimatedSalary) AS average_salary
FROM banking_analysis.customers
GROUP BY Gender;



-- 3. Find Average Credit Score by Gender

SELECT 
    Gender,
    AVG(CreditScore) AS average_credit_score
FROM banking_analysis.customers
GROUP BY Gender;



-- 4. Find Countries Having More Than 2000 Customers
-- HAVING filters grouped results

SELECT 
    Geography,
    COUNT(*) AS total_customers
FROM banking_analysis.customers
GROUP BY Geography
HAVING COUNT(*) > 2000;



-- 5. Find Active vs Inactive Customers

SELECT 
    IsActiveMember,
    COUNT(*) AS total_customers
FROM banking_analysis.customers
GROUP BY IsActiveMember;



-- 6. Find Average Balance of Churned Customers
-- Exited = 1 means customer left bank

SELECT 
    AVG(Balance) AS avg_balance_churned_customers
FROM banking_analysis.customers
WHERE Exited = 1;



-- 7. Find Average Balance of Existing Customers
-- Exited = 0 means customer stayed

SELECT 
    AVG(Balance) AS avg_balance_existing_customers
FROM banking_analysis.customers
WHERE Exited = 0;



-- 8. Find Top 5 Countries with Highest Churned Customers

SELECT 
    Geography,
    COUNT(*) AS churned_customers
FROM banking_analysis.customers
WHERE Exited = 1
GROUP BY Geography
ORDER BY churned_customers DESC
LIMIT 5;