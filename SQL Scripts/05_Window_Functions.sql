-- ADVANCED SQL : WINDOW FUNCTIONS


-- 1. Rank Customers Based on Balance
-- RANK() gives ranking to customers
-- Highest balance gets Rank 1

SELECT
    CustomerId,
    Surname,
    Geography,
    Balance,

    RANK() OVER (
        ORDER BY Balance DESC
    ) AS balance_rank

FROM banking_analysis.customers;



-- 2. Row Number for Each Customer by Country
-- ROW_NUMBER() gives unique sequential numbers

SELECT
    CustomerId,
    Surname,
    Geography,

    ROW_NUMBER() OVER (
        PARTITION BY Geography
        ORDER BY CustomerId
    ) AS row_num

FROM banking_analysis.customers;



-- 3. Dense Rank Based on Credit Score
-- DENSE_RANK() avoids skipping rank numbers

SELECT
    CustomerId,
    Surname,
    CreditScore,

    DENSE_RANK() OVER (
        ORDER BY CreditScore DESC
    ) AS credit_rank

FROM banking_analysis.customers;



-- 4. Find Previous Customer Balance Using LAG()
-- LAG() accesses previous row value

SELECT
    CustomerId,
    Surname,
    Balance,

    LAG(Balance) OVER (
        ORDER BY Balance
    ) AS previous_balance

FROM banking_analysis.customers;



-- 5. Find Next Customer Balance Using LEAD()
-- LEAD() accesses next row value

SELECT
    CustomerId,
    Surname,
    Balance,

    LEAD(Balance) OVER (
        ORDER BY Balance
    ) AS next_balance

FROM banking_analysis.customers;