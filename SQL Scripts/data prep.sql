SELECT * FROM banking_analysis.customers;

SELECT * 
FROM banking_analysis.customers
LIMIT 10;

DESCRIBE banking_analysis.customers;

ALTER TABLE banking_analysis.customers
MODIFY COLUMN EstimatedSalary DOUBLE;
