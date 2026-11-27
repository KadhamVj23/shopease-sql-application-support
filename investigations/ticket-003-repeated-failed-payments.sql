
-- Ticket 003: Orders with more than one failed payment
--
-- Problem:
-- Identify orders with repeated failed payment attempts.
--
-- Investigation approach:
-- Use conditional aggregation and HAVING to identify
-- orders with at least two failed attempts.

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
