
-- ShopEase Support Investigation
-- Ticket 001: Orders without payment records
--
-- Problem:
-- Identify orders that do not have any associated
-- payment records.

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.amount AS order_amount,
    p.payment_id,
    p.status AS payment_status

FROM Orders o

LEFT JOIN Payments p
    ON o.order_id = p.order_id

WHERE p.payment_id IS NULL;
