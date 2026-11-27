
-- Ticket 006: Multiple failed payment attempts
--
-- Problem:
-- Identify orders with two or more failed payment attempts.
--
-- Investigation approach:
-- Group payment attempts by order and filter
-- aggregated failed attempts using HAVING.

SELECT
    o.customer_id,
    o.order_id,

    SUM(
        CASE
            WHEN p.status = 'Failed' THEN 1
            ELSE 0
        END
    ) AS failed_payment_attempts

FROM Orders o

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY
    o.customer_id,
    o.order_id

HAVING
    SUM(
        CASE
            WHEN p.status = 'Failed' THEN 1
            ELSE 0
        END
    ) >= 2;
