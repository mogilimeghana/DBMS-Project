DROP DATABASE bank_management;
CREATE DATABASE bank_management;
USE bank_management;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200)
);
CREATE TABLE Branch (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    branch_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    opened_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Transactions (
    trans_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    trans_type VARCHAR(20),   -- Deposit / Withdraw
    amount DECIMAL(12,2),
    trans_date DATETIME,
    location VARCHAR(100),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);
CREATE TABLE Loan (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    loan_amount DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    loan_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
CREATE TABLE ATM_Request (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    request_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);
CREATE TABLE Cheque (
    cheque_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    issue_date DATE,
    amount DECIMAL(12,2),
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);
CREATE TABLE Fraud_Alert (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    alert_reason VARCHAR(200),
    alert_date DATETIME,
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

INSERT INTO Customer (name, phone, email, address) VALUES
('Rohit Sharma', '9876543210', 'rohit@gmail.com', 'Mumbai'),
('Priya Mehta', '9822334455', 'priya@gmail.com', 'Pune'),
('Arjun Kumar', '9988776655', 'arjun@gmail.com', 'Delhi');
INSERT INTO Branch (branch_name, location) VALUES
('Main Branch', 'Mumbai'),
('City Branch', 'Pune');
INSERT INTO Account (customer_id, branch_id, account_type, balance, opened_date) VALUES
(1, 1, 'Savings', 150000, '2021-01-10'),
(2, 2, 'Current', 50000, '2022-06-05'),
(3, 1, 'Savings', 80000, '2023-02-20');
INSERT INTO Transactions (account_id, trans_type, amount, trans_date, location) VALUES
(1, 'Deposit', 20000, '2024-01-01 10:00:00', 'Mumbai'),
(1, 'Withdraw', 60000, '2024-01-02 11:00:00', 'Delhi'),
(2, 'Deposit', 15000, '2024-01-03 09:30:00', 'Pune'),
(3, 'Withdraw', 5000, '2024-01-04 15:00:00', 'Mumbai');

INSERT INTO Loan (customer_id, loan_amount, interest_rate, loan_date, status) VALUES
(1, 500000, 8.5, '2023-05-11', 'Approved'),
(2, 200000, 9.2, '2024-01-06', 'Pending');
INSERT INTO ATM_Request (account_id, request_date, status) VALUES
(1, '2024-01-08', 'Approved'),
(2, '2024-01-10', 'Pending');
INSERT INTO Cheque (account_id, issue_date, amount, status) VALUES
(1, '2024-01-05', 45000, 'Cleared'),
(3, '2024-01-06', 120000, 'Pending');  


SELECT * FROM Customer;
SELECT c.name, a.account_type 
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id;
SELECT c.name, a.balance 
FROM Customer c 
JOIN Account a ON c.customer_id = a.customer_id
WHERE a.balance > 100000;
SELECT * FROM Loan;
SELECT c.name, l.loan_amount, l.status
FROM Customer c
JOIN Loan l ON c.customer_id = l.customer_id;
SELECT name 
FROM Customer 
WHERE customer_id NOT IN (SELECT customer_id FROM Loan);
SELECT * FROM Account 
WHERE YEAR(opened_date) = 2023;
SELECT b.branch_name, COUNT(a.account_id) AS total_accounts
FROM Branch b
JOIN Account a ON b.branch_id = a.branch_id
GROUP BY b.branch_name;
SELECT b.branch_name, SUM(a.balance) AS total_balance
FROM Branch b
JOIN Account a ON b.branch_id = a.branch_id
GROUP BY b.branch_name;
SELECT c.name, COUNT(a.account_id) AS total_accounts
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
GROUP BY c.customer_id
HAVING COUNT(a.account_id) > 1;
SELECT * FROM Transactions;
SELECT MAX(amount) AS highest_transaction 
FROM Transactions;
SELECT * FROM Transactions 
WHERE amount > 50000;
SELECT c.name, t.amount, t.trans_date
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
ORDER BY t.trans_date DESC
LIMIT 1;
SELECT c.name, a.balance
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
WHERE a.balance > (SELECT AVG(balance) FROM Account);
SELECT SUM(loan_amount) AS total_loan
FROM Loan
WHERE status = 'Approved';
SELECT c.name, ar.status 
FROM ATM_Request ar
JOIN Account a ON ar.account_id = a.account_id
JOIN Customer c ON a.customer_id = c.customer_id
WHERE ar.status = 'Pending';
