
-- CUSTOMER SEGMENTATION ANALYSIS

-- 1. Find Top 10 Customers with Highest Balance
-- ORDER BY sorts data in descending order

SELECT 
    CustomerId,
    Surname,
    Geography,
    Balance
FROM banking_analysis.customers
ORDER BY Balance DESC
LIMIT 10;



-- 2. Find Customers Older Than 50

SELECT 
    CustomerId,
    Surname,
    Age,
    Geography
FROM banking_analysis.customers
WHERE Age > 50;



-- 3. Find Customers with Credit Score Greater Than 800

SELECT 
    CustomerId,
    Surname,
    CreditScore
FROM banking_analysis.customers
WHERE CreditScore > 800;



-- 4. Categorize Customers Based on Account Balance
-- CASE WHEN is used for segmentation

SELECT 
    CustomerId,
    Surname,
    Balance,

    CASE
        WHEN Balance >= 150000 THEN 'High Value Customer'
        WHEN Balance >= 50000 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS customer_category

FROM banking_analysis.customers;



-- 5. Count Customers in Each Segment

SELECT 

    CASE
        WHEN Balance >= 150000 THEN 'High Value Customer'
        WHEN Balance >= 50000 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS customer_category,

    COUNT(*) AS total_customers

FROM banking_analysis.customers

GROUP BY customer_category;



-- 6. Find Active Customers Only
-- IsActiveMember = 1 means active customer

SELECT 
    CustomerId,
    Surname,
    Geography
FROM banking_analysis.customers
WHERE IsActiveMember = 1;



-- 7. Find Customers Who Have Credit Card

SELECT 
    CustomerId,
    Surname,
    HasCrCard
FROM banking_analysis.customers
WHERE HasCrCard = 1;