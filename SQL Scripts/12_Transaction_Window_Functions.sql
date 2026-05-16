-- TRANSACTION WINDOW FUNCTIONS

-- 1. Rank Transactions by Amount
-- Highest amount gets Rank 1

SELECT
    trans_num,
    merchant,
    amt,

    RANK() OVER (
        ORDER BY amt DESC
    ) AS transaction_rank

FROM banking_analysis.transactions;



-- 2. Dense Rank Fraud Transactions

SELECT
    trans_num,
    merchant,
    amt,

    DENSE_RANK() OVER (
        ORDER BY amt DESC
    ) AS dense_transaction_rank

FROM banking_analysis.transactions

WHERE is_fraud = 1;



-- 3. Row Number by Transaction Category

SELECT
    trans_num,
    category,
    amt,

    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY amt DESC
    ) AS row_num

FROM banking_analysis.transactions;



-- 4. Find Previous Transaction Amount Using LAG()

SELECT
    trans_num,
    amt,

    LAG(amt) OVER (
        ORDER BY amt
    ) AS previous_transaction_amount

FROM banking_analysis.transactions;



-- 5. Find Next Transaction Amount Using LEAD()

SELECT
    trans_num,
    amt,

    LEAD(amt) OVER (
        ORDER BY amt
    ) AS next_transaction_amount

FROM banking_analysis.transactions;