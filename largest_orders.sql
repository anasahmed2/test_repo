-- LeetCode 586: Customer Placing the Largest Number of Orders
-- Returns the single customer with the most orders.

SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(*) DESC
LIMIT 1;

-- ---------------------------------------------------------------
-- Test: run in a transaction so the temp table is discarded.
-- Expected: customer_number = 3, test_passed = true
-- ---------------------------------------------------------------
BEGIN;

CREATE TEMP TABLE Orders (
    order_number    INT PRIMARY KEY,
    customer_number INT
);

INSERT INTO Orders (order_number, customer_number) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 3),
(5, 3),   -- customer 3 has 3 orders, the unique maximum
(6, 1);   -- customer 1 has 2 orders

SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Self-check: true if the query returns exactly customer 3
SELECT ARRAY(
    SELECT customer_number
    FROM Orders
    GROUP BY customer_number
    ORDER BY COUNT(*) DESC
    LIMIT 1
) = ARRAY[3] AS test_passed;

ROLLBACK;
