-- COMMON TABLE EXPRESSIONS (CTE)

-- 1. Find High Balance Customers Using CTE
-- CTE creates a temporary result set

WITH high_balance_customers AS (

    SELECT
        CustomerId,
        Surname,
        Geography,
        Balance

    FROM banking_analysis.customers

    WHERE Balance > 100000
)

SELECT *
FROM high_balance_customers;



-- 2. Find Average Balance by Country Using CTE

WITH country_balance AS (

    SELECT
        Geography,
        AVG(Balance) AS avg_balance

    FROM banking_analysis.customers

    GROUP BY Geography
)

SELECT *
FROM country_balance
ORDER BY avg_balance DESC;



-- 3. Find Customers with Above Average Credit Score

WITH avg_credit AS (

    SELECT
        AVG(CreditScore) AS average_credit_score

    FROM banking_analysis.customers
)

SELECT
    CustomerId,
    Surname,
    CreditScore

FROM banking_analysis.customers

WHERE CreditScore >
(
    SELECT average_credit_score
    FROM avg_credit
);



-- 4. Find Churned Customers with High Balance

WITH churned_customers AS (

    SELECT
        CustomerId,
        Surname,
        Balance,
        Exited

    FROM banking_analysis.customers

    WHERE Exited = 1
)

SELECT *
FROM churned_customers
WHERE Balance > 100000;



-- 5. Count Customers by Balance Segment Using CTE

WITH customer_segments AS (

    SELECT

        CASE
            WHEN Balance >= 150000 THEN 'High Value'
            WHEN Balance >= 50000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS segment

    FROM banking_analysis.customers
)

SELECT
    segment,
    COUNT(*) AS total_customers

FROM customer_segments

GROUP BY segment;