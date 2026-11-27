
-- Ticket 004: Successful payment amount mismatch
--
-- Problem:
-- Identify orders where the successfully collected
-- payment amount differs from the original order amount.
--
-- Investigation approach:
-- Use CASE inside SUM to include only successful payments.

SELECT
    o.order_id,
    o.customer_id,
    o.amount AS order_amount,

    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN p.amount
            ELSE 0
        END
    ) AS successful_payment_amount

FROM Orders o

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY
    o.customer_id,
    o.order_id,
    o.amount

HAVING
    SUM(
        CASE
            WHEN p.status = 'Succeeded' THEN p.amount
            ELSE 0
        END
    ) <> o.amount;
