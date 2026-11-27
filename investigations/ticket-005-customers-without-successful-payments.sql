-- Ticket 005: Customers without successful payments
--
-- Problem:
-- Identify customers who have placed orders but
-- have zero successful payment attempts across them.
--
-- Investigation approach:
-- Use LEFT JOIN to preserve customers and orders
-- even when payment records are missing.

SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN 1
            ELSE 0
        END
    ) AS successful_payment_attempts

FROM Customers c

LEFT JOIN Orders o
    ON c.customer_id = o.customer_id

LEFT JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY
    c.customer_id,
    c.name

HAVING(
    COUNT(DISTINCT o.order_id) > 0
    AND
    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN 1
            ELSE 0
        END
    ) = 0);
