
-- TRANSACTION BASIC ANALYSIS


-- 1. View First 10 Rows of Transactions Table

SELECT *
FROM banking_analysis.transactions
LIMIT 10;



-- 2. Find Total Number of Transactions

SELECT
    COUNT(*) AS total_transactions
FROM banking_analysis.transactions;



-- 3. Find Different Transaction Categories

SELECT DISTINCT category
FROM banking_analysis.transactions;



-- 4. Find Total Fraud Transactions
-- is_fraud = 1 means fraud transaction

SELECT
    COUNT(*) AS fraud_transactions
FROM banking_analysis.transactions
WHERE is_fraud = 1;



-- 5. Find Total Non-Fraud Transactions

SELECT
    COUNT(*) AS non_fraud_transactions
FROM banking_analysis.transactions
WHERE is_fraud = 0;



-- 6. Find Average Transaction Amount

SELECT
    ROUND(AVG(amt), 2) AS average_transaction_amount
FROM banking_analysis.transactions;



-- 7. Find Highest and Lowest Transaction Amount

SELECT
    MAX(amt) AS highest_transaction,
    MIN(amt) AS lowest_transaction
FROM banking_analysis.transactions;