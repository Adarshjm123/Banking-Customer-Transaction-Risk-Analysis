-- KEY PERFORMANCE INDICATORS (KPIs)



-- 1. Total Number of Customers

SELECT
    COUNT(*) AS total_customers
FROM banking_analysis.customers;



-- 2. Total Churned Customers

SELECT
    COUNT(*) AS churned_customers
FROM banking_analysis.customers
WHERE Exited = 1;



-- 3. Customer Churn Rate Percentage
-- ROUND() limits decimal places

SELECT
    ROUND(
        (COUNT(CASE WHEN Exited = 1 THEN 1 END) * 100.0)
        / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM banking_analysis.customers;



-- 4. Average Customer Balance

SELECT
    ROUND(AVG(Balance), 2) AS average_balance
FROM banking_analysis.customers;



-- 5. Average Customer Credit Score

SELECT
    ROUND(AVG(CreditScore), 2) AS average_credit_score
FROM banking_analysis.customers;



-- 6. Total Active Customers

SELECT
    COUNT(*) AS active_customers
FROM banking_analysis.customers
WHERE IsActiveMember = 1;



-- 7. Total Customers with Credit Card

SELECT
    COUNT(*) AS customers_with_credit_card
FROM banking_analysis.customers
WHERE HasCrCard = 1;



-- 8. Highest Account Balance

SELECT
    MAX(Balance) AS highest_balance
FROM banking_analysis.customers;



-- 9. Lowest Account Balance

SELECT
    MIN(Balance) AS lowest_balance
FROM banking_analysis.customers;