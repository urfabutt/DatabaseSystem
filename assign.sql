DROP DATABASE IF EXISTS FinanceLab;
CREATE DATABASE FinanceLab;
USE FinanceLab;
CREATE TABLE Customers (
    customer_id   INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE,
    city          VARCHAR(80),
    segment       VARCHAR(50)
);

CREATE TABLE Accounts (
    account_id   INT PRIMARY KEY AUTO_INCREMENT,
    customer_id  INT,
    account_type VARCHAR(50),
    balance      DECIMAL(15,2) DEFAULT 0,
    created_at   DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id     INT,
    txn_type       VARCHAR(20),
    amount         DECIMAL(15,2),
    txn_date       DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);
INSERT INTO Customers VALUES
  (1,  'Ali Hassan',   'ali@email.com',     'Karachi',    'Gold'),
  (2,  'Sara Khan',    'sara@email.com',    'Lahore',     'Silver'),
  (3,  'Bilal Ahmed',  'bilal@email.com',   'Islamabad',  'Gold'),
  (4,  'Nida Fatima',  'nida@email.com',    'Karachi',    'Bronze'),
  (5,  'Usman Iqbal',  'usman@email.com',   'Lahore',     'Silver'),
  (6,  'Mehwish Ali',  'mehwish@email.com', 'Rawalpindi', 'Bronze'),
  (7,  'Asad Raza',    'asad@email.com',    'Islamabad',  'Gold'),
  (8,  'Hira Baig',    'hira@email.com',    'Multan',     'Gold'),
  (9,  'Kamran Shah',  'kamran@email.com',  'Peshawar',   'Silver'),
  (10, 'Zara Malik',   'zara@email.com',    'Lahore',     'Bronze');

INSERT INTO Accounts VALUES
  (101, 1,  'Savings', 250000.00, '2020-01-15'),
  (102, 2,  'Current', 180000.00, '2021-03-22'),
  (103, 3,  'Savings', 320000.00, '2019-07-10'),
  (104, 4,  'FD',       75000.00, '2022-11-05'),
  (105, 5,  'Savings',  15000.00, '2020-06-30'),
  (106, 6,  'Current',   9800.00, '2021-09-14'),
  (107, 7,  'Savings', 410000.00, '2018-02-28'),
  (108, 8,  'Savings', 500000.00, '2017-12-01'),
  (109, 9,  'Current',  22000.00, '2023-04-18'),
  (110, 10, 'Savings',  88000.00, '2020-08-25');

INSERT INTO Transactions (account_id, txn_type, amount, txn_date) VALUES
  (101, 'Credit',  5000.00, '2024-11-10'),
  (103, 'Credit',  7000.00, '2024-09-05'),
  (103, 'Debit',   5000.00, '2024-10-15'),
  (105, 'Credit', 10000.00, '2024-01-10'),
  (105, 'Debit',   8000.00, '2024-02-14'),
  (105, 'Credit', 15000.00, '2024-03-20'),
  (105, 'Debit',  12000.00, '2024-04-05'),
  (105, 'Credit', 20000.00, '2024-05-18'),
  (105, 'Debit',   5000.00, '2024-06-22'),
  (105, 'Credit',  9000.00, '2024-07-30'),
  (105, 'Debit',   3000.00, '2024-08-11'),
  (106, 'Credit',  6000.00, '2024-03-01'),
  (106, 'Debit',   3000.00, '2024-04-10'),
  (106, 'Credit',  8000.00, '2024-06-15'),
  (106, 'Debit',   4000.00, '2024-07-20'),
  (106, 'Credit',  7000.00, '2024-09-25'),
  (107, 'Credit',  2000.00, '2023-05-12'),
  (109, 'Debit',   3000.00, '2024-02-08'),
  (109, 'Credit',  5000.00, '2024-04-14'),
  (109, 'Debit',   1000.00, '2024-08-19'),
  (110, 'Credit', 12000.00, '2024-01-20'),
  (110, 'Debit',   7000.00, '2024-03-15'),
  (110, 'Credit', 15000.00, '2024-06-10'),
  (110, 'Debit',   3000.00, '2024-09-05');
WITH AccountStats AS (
    SELECT
        a.account_id,
        a.customer_id,
        a.account_type,
        a.balance,
        COUNT(t.transaction_id) AS txn_count,
        COALESCE(SUM(t.amount),0) AS total_txn_amount,
        COALESCE(AVG(t.amount),0) AS avg_txn_amount
    FROM Accounts a
    LEFT JOIN Transactions t
        ON a.account_id = t.account_id
    GROUP BY a.account_id,a.customer_id,a.account_type,a.balance
),

AvgBalance AS (
    SELECT AVG(balance) AS overall_avg
    FROM Accounts
)

SELECT
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type,
    ast.balance,
    ast.txn_count,
    ast.total_txn_amount,
    ROUND(ast.avg_txn_amount,2) AS avg_txn_amount,
    (
        SELECT ROUND(AVG(a2.balance),2)
        FROM Accounts a2
        WHERE a2.account_type = a.account_type
          AND a2.customer_id <> a.customer_id
    ) AS peer_avg_balance,
    CASE
        WHEN ast.txn_count = 0
             AND ast.balance >= 100000
            THEN 'Silent High-Value Account'
        WHEN ast.txn_count = 0
            THEN 'Inactive Account'
        WHEN ast.txn_count <= 2
             AND ast.balance >= (SELECT overall_avg FROM AvgBalance)
            THEN 'Underutilized High Balance Account'
        WHEN ast.avg_txn_amount > 50000
            THEN 'Irregular Large Transactions'
        ELSE 'Normal Activity'
    END AS `Account Flag`
FROM Accounts a
INNER JOIN Customers c
    ON a.customer_id = c.customer_id
LEFT JOIN AccountStats ast
    ON a.account_id = ast.account_id
RIGHT JOIN (SELECT account_id FROM Accounts) all_acc
    ON a.account_id = all_acc.account_id
JOIN Accounts peer
    ON a.account_type = peer.account_type
   AND a.account_id <> peer.account_id
GROUP BY
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type,
    ast.balance,
    ast.txn_count,
    ast.total_txn_amount,
    ast.avg_txn_amount
ORDER BY ast.balance DESC;








WITH CustTxnSummary AS (
    -- Aggregate all transactions per customer across all their accounts
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        c.segment,
        COUNT(DISTINCT a.account_id)   AS total_accounts,
        COUNT(t.transaction_id)        AS txn_count,
        COALESCE(SUM(t.amount),  0)    AS total_txn_amount,
        COALESCE(AVG(t.amount),  0)    AS avg_txn_amount,
        MAX(t.txn_date)                AS last_txn_date
    FROM Customers c
    LEFT JOIN Accounts a     ON c.customer_id = a.customer_id
    LEFT JOIN Transactions t ON a.account_id  = t.account_id
    GROUP BY c.customer_id, c.customer_name, c.city, c.segment
),
SegmentAvg AS (
    -- Average total spend per segment (used as benchmark)
    SELECT
        segment,
        AVG(total_txn_amount) AS seg_avg_txn
    FROM CustTxnSummary
    GROUP BY segment
)
SELECT
    cts.customer_id,
    cts.customer_name,
    cts.city,
    cts.segment,
    cts.total_accounts,
    cts.txn_count,
    ROUND(cts.total_txn_amount, 2) AS total_txn_amount,
    ROUND(cts.avg_txn_amount,   2) AS avg_txn_amount,
    cts.last_txn_date,
    ROUND(sa.seg_avg_txn, 2)       AS segment_avg_txn,
    (
        SELECT c2.customer_name
        FROM CustTxnSummary c2
        WHERE c2.customer_id        != cts.customer_id
          AND c2.segment             = cts.segment
          AND ABS(c2.total_txn_amount - cts.total_txn_amount) < 5000
        LIMIT 1
    ) AS behavior_peer,
    CASE
    WHEN cts.txn_count = 0 THEN
        CONCAT('Ghost Customer: ', cts.segment,
               ' member with zero transactions')
    WHEN cts.total_txn_amount < 
         (SELECT seg_avg_txn
          FROM SegmentAvg
          WHERE segment = cts.segment) * 0.4
         AND cts.segment IN ('Gold', 'Silver')
    THEN
        CONCAT('Underperforming High-Value: ', cts.segment,
               ' member with minimal activity')
    WHEN cts.txn_count >= 5 
         AND cts.avg_txn_amount > 5000
    THEN 'Active Consistent Spender'
    ELSE 'Moderately Active Customer'
END AS `Customer Behavior`
FROM CustTxnSummary cts
INNER JOIN SegmentAvg sa ON cts.segment = sa.segment
LEFT JOIN CustTxnSummary peer
       ON peer.segment      = cts.segment
      AND peer.customer_id != cts.customer_id
ORDER BY cts.segment, cts.total_txn_amount DESC;
