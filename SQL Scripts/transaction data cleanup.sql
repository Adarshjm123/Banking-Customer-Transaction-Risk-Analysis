DESCRIBE banking_analysis.transactions;

ALTER TABLE banking_analysis.transactions
DROP COLUMN `Unnamed: 0`;

DESCRIBE banking_analysis.transactions;