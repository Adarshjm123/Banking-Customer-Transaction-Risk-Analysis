-- SQL VIEWS


-- 1. Create View for High Value Customers
-- View stores a reusable SQL query

CREATE VIEW high_value_customers AS

SELECT
    CustomerId,
    Surname,
    Geography,
    Balance

FROM banking_analysis.customers

WHERE Balance > 100000;



-- View the created high value customers view

SELECT *
FROM high_value_customers;



-- 2. Create View for Churned Customers

CREATE VIEW churned_customers AS

SELECT
    CustomerId,
    Surname,
    Geography,
    Balance,
    Exited

FROM banking_analysis.customers

WHERE Exited = 1;



-- View churned customers

SELECT *
FROM churned_customers;



-- 3. Create View for Active Customers

CREATE VIEW active_customers AS

SELECT
    CustomerId,
    Surname,
    Geography

FROM banking_analysis.customers

WHERE IsActiveMember = 1;



-- View active customers

SELECT *
FROM active_customers;