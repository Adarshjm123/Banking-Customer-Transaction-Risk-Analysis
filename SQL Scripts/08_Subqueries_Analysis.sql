-- ============================================
-- SUBQUERIES ANALYSIS
-- ============================================


-- 1. Find Customers Having Balance Greater Than Average Balance

SELECT
    CustomerId,
    Surname,
    Balance

FROM banking_analysis.customers

WHERE Balance >
(
    SELECT AVG(Balance)
    FROM banking_analysis.customers
);



-- 2. Find Customers with Highest Credit Score

SELECT
    CustomerId,
    Surname,
    CreditScore

FROM banking_analysis.customers

WHERE CreditScore =
(
    SELECT MAX(CreditScore)
    FROM banking_analysis.customers
);



-- 3. Find Customers with Lowest Balance

SELECT
    CustomerId,
    Surname,
    Balance

FROM banking_analysis.customers

WHERE Balance =
(
    SELECT MIN(Balance)
    FROM banking_analysis.customers
);



-- 4. Find Customers Older Than Average Age

SELECT
    CustomerId,
    Surname,
    Age

FROM banking_analysis.customers

WHERE Age >
(
    SELECT AVG(Age)
    FROM banking_analysis.customers
);



-- 5. Find Customers from Country Having Highest Average Balance

SELECT
    CustomerId,
    Surname,
    Geography,
    Balance

FROM banking_analysis.customers

WHERE Geography =
(
    SELECT Geography

    FROM banking_analysis.customers

    GROUP BY Geography

    ORDER BY AVG(Balance) DESC

    LIMIT 1
); 