CREATE DATABASE bank_system;
USE bank_system;
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    account_type ENUM('Savings', 'Current') DEFAULT 'Savings',
    balance DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    transaction_type ENUM('Deposit', 'Withdrawal'),
    amount DECIMAL(10,2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
INSERT INTO customers (name, email, phone, address) VALUES
('Arun', 'arun@gmail.com', '9876543210', 'Chennai'),
('Aarav Kumar', 'aarav@gmail.com', '9998887776', 'Bangalore');

INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'Savings', 5000.00),
(2, 'Current', 12000.00);

DELIMITER $$

CREATE TRIGGER after_transaction_insert
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    IF NEW.transaction_type = 'Deposit' THEN
        UPDATE accounts
        SET balance = balance + NEW.amount
        WHERE account_id = NEW.account_id;
    ELSEIF NEW.transaction_type = 'Withdrawal' THEN
        UPDATE accounts
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END$$

DELIMITER ;
INSERT INTO transactions (account_id, transaction_type, amount)
VALUES (1, 'Deposit', 2000.00);

INSERT INTO transactions (account_id, transaction_type, amount)
VALUES (1, 'Withdrawal', 500.00);
SELECT * FROM accounts;
SELECT 
    t.transaction_id,
    c.name AS customer_name,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
ORDER BY t.transaction_date DESC;
DELIMITER $$

CREATE PROCEDURE get_balance(IN acc_id INT)
BEGIN
    SELECT c.name, a.account_type, a.balance
    FROM accounts a
    JOIN customers c ON a.customer_id = c.customer_id
    WHERE a.account_id = acc_id;
END$$

DELIMITER ;

-- To call it:
CALL get_balance(1);
CREATE VIEW customer_accounts AS
SELECT c.customer_id, c.name, a.account_id, a.account_type, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id;
SELECT * FROM customer_accounts;
