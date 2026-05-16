-- FRAUD & RISK ANALYSIS

-- 1. Find Total Fraud Transactions by Gender

SELECT
    gender,
    COUNT(*) AS fraud_transactions

FROM banking_analysis.transactions

WHERE is_fraud = 1

GROUP BY gender;



-- 2. Find Top 10 Highest Fraud Transaction Amounts

SELECT
    trans_num,
    merchant,
    category,
    amt

FROM banking_analysis.transactions

WHERE is_fraud = 1

ORDER BY amt DESC

LIMIT 10;



-- 3. Find Fraud Transactions by Category

SELECT
    category,
    COUNT(*) AS fraud_count

FROM banking_analysis.transactions

WHERE is_fraud = 1

GROUP BY category

ORDER BY fraud_count DESC;



-- 4. Find Average Fraud Transaction Amount

SELECT
    ROUND(AVG(amt), 2) AS avg_fraud_amount

FROM banking_analysis.transactions

WHERE is_fraud = 1;



-- 5. Find States with Highest Fraud Transactions

SELECT
    state,
    COUNT(*) AS fraud_transactions

FROM banking_analysis.transactions

WHERE is_fraud = 1

GROUP BY state

ORDER BY fraud_transactions DESC;



-- 6. Categorize Transactions Based on Amount

SELECT
    trans_num,
    merchant,
    amt,

    CASE
        WHEN amt >= 1000 THEN 'High Transaction'
        WHEN amt >= 500 THEN 'Medium Transaction'
        ELSE 'Low Transaction'
    END AS transaction_category

FROM banking_analysis.transactions;



-- 7. Find Fraud Percentage

SELECT

    ROUND(
        (COUNT(CASE WHEN is_fraud = 1 THEN 1 END) * 100.0)
        / COUNT(*),
        2
    ) AS fraud_percentage

FROM banking_analysis.transactions;