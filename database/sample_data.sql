
-- ShopEase Sample Data
-- Simulated customer, order and payment records

-- Customers
INSERT INTO Customers
(customer_id, name, email, city)
VALUES
(101, 'Rahul', 'rahul@gmail.com', 'Hyderabad'),
(102, 'Priya', 'priya@gmail.com', 'Bengaluru'),
(103, 'Arjun', 'arjun@gmail.com', 'Hyderabad'),
(104, 'Sneha', 'sneha@gmail.com', 'Chennai'),
(105, 'Meera', 'meera@gmail.com', 'Pune');


-- Orders
INSERT INTO Orders
(order_id, customer_id, order_date, amount, status)
VALUES
(5001, 101, '2026-11-20', 1200, 'Delivered'),
(5002, 101, '2026-11-21', 800, 'Processing'),
(5003, 103, '2026-11-21', 1500, 'Processing'),
(5004, 102, '2026-11-22', 600, 'Pending'),
(5005, 104, '2026-11-23', 2200, 'Confirmed'),
(5006, 105, '2026-11-24', 450, 'Pending');


-- Payments
INSERT INTO Payments
(payment_id, order_id, amount, status, payment_date)
VALUES
(7001, 5001, 1200, 'Succeeded', '2026-11-20'),
(7002, 5002, 800, 'Failed', '2026-11-21'),
(7003, 5002, 800, 'Succeeded', '2026-11-21'),
(7004, 5003, 1500, 'Succeeded', '2026-11-21'),
(7005, 5004, 600, 'Pending', '2026-11-22'),
(7006, 5005, 2200, 'Failed', '2026-11-23'),
(7007, 5005, 2200, 'Failed', '2026-11-23');
