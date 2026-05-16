-- TRANSACTION BUSINESS INSIGHTS


-- 1. Find Top 10 Merchants by Transaction Amount

SELECT
    merchant,
    ROUND(SUM(amt), 2) AS total_transaction_amount

FROM banking_analysis.transactions

GROUP BY merchant

ORDER BY total_transaction_amount DESC

LIMIT 10;



-- 2. Find Most Frequently Used Transaction Categories

SELECT
    category,
    COUNT(*) AS total_transactions

FROM banking_analysis.transactions

GROUP BY category

ORDER BY total_transactions DESC;



-- 3. Find Average Transaction Amount by Gender

SELECT
    gender,
    ROUND(AVG(amt), 2) AS average_transaction_amount

FROM banking_analysis.transactions

GROUP BY gender;



-- 4. Find States with Highest Transaction Volume

SELECT
    state,
    COUNT(*) AS total_transactions

FROM banking_analysis.transactions

GROUP BY state

ORDER BY total_transactions DESC;



-- 5. Find Top 5 Highest Spending Customers

SELECT
    first,
    last,
    ROUND(SUM(amt), 2) AS total_spent

FROM banking_analysis.transactions

GROUP BY first, last

ORDER BY total_spent DESC

LIMIT 5;



-- 6. Find Fraud Transactions by State

SELECT
    state,
    COUNT(*) AS fraud_transactions

FROM banking_analysis.transactions

WHERE is_fraud = 1

GROUP BY state

ORDER BY fraud_transactions DESC;



-- 7. Find Average Transaction Amount by Category

SELECT
    category,
    ROUND(AVG(amt), 2) AS average_transaction_amount

FROM banking_analysis.transactions

GROUP BY category

ORDER BY average_transaction_amount DESC;