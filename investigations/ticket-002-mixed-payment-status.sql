-- ShopEase Support Investigation
-- Ticket 002: Orders with failed and successful payments
--
-- Problem:
-- Identify orders that have experienced both failed
-- and successful payment attempts.
--
-- Investigation approach:
-- Join Orders and Payments, group by order,
-- and use conditional aggregation with HAVING.

SELECT
    o.customer_id,
    o.order_id,
    COUNT(p.payment_id) AS total_payment_attempts,

    SUM(
        CASE
            WHEN p.status = 'Failed' THEN 1
            ELSE 0
        END
    ) AS failed_payment_attempts,

    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN 1
            ELSE 0
        END
    ) AS successful_payment_attempts

FROM Orders o

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY
    o.customer_id,
    o.order_id

HAVING
   ( SUM(
        CASE
            WHEN p.status = 'Failed' THEN 1
            ELSE 0
        END
    ) > 0
    AND
    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN 1
            ELSE 0
        END
    ) > 0);