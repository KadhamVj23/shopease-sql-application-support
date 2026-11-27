# ShopEase — SQL Investigation Summary

## 1. Project Overview

ShopEase is a simulated e-commerce application support project built using SQLite and SQL.

The project demonstrates how SQL can be used to investigate common application-support issues involving customer orders, payment attempts, missing payment records, and payment discrepancies.

All records used in this project are fictional sample data.

## 2. Database Overview

The database contains three relational tables:

| Table | Description | Records |
|---|---|---:|
| Customers | Customer information | 5 |
| Orders | Customer order information | 6 |
| Payments | Payment attempts associated with orders | 7 |

### Table Relationships

- Customers.customer_id → Orders.customer_id
- Orders.order_id → Payments.order_id

## 3. Support Investigations

### Ticket 001 — Orders Without Payment Records

**Problem:** Identify orders that do not have associated payment records.

**SQL concepts:** LEFT JOIN, WHERE, IS NULL.

**Finding:** Order 5006 belonging to customer 105 (Meera) has no associated payment record.

**Support observation:** Investigate whether the payment request was initiated, whether the application recorded the transaction, and whether further payment-provider investigation is required.

### Ticket 002 — Orders With Failed and Successful Payment Attempts

**Problem:** Identify orders that have experienced both failed and successful payment attempts.

**SQL concepts:** INNER JOIN, CASE, SUM, GROUP BY, HAVING.

**Finding:** Order 5002 belonging to customer 101 (Rahul) has two payment attempts: one Failed and one Succeeded.

**Support observation:** The successful payment exists despite an earlier failed attempt. Verify the final order and payment state before advising the customer.

### Ticket 003 — Repeated Failed Payment Attempts

**Problem:** Identify orders with at least two failed payment attempts.

**SQL concepts:** INNER JOIN, CASE, SUM, GROUP BY, HAVING.

**Finding:** Order 5005 belonging to customer 104 (Sneha) has two failed payment attempts.

**Support observation:** Investigate repeated failures using available transaction references, application logs, and payment-provider responses.

### Ticket 004 — Successful Payment Amount Mismatch

**Problem:** Identify orders where the successfully collected payment amount differs from the original order amount.

**SQL concepts:** INNER JOIN, CASE, SUM, GROUP BY, HAVING.

**Findings:**
- Order 5004: Order amount 600; successful payment amount 0.
- Order 5005: Order amount 2,200; successful payment amount 0.

**Support observation:** These orders have no successful payment amount recorded. Check their payment statuses and transaction records before determining whether a customer was charged.

Note: This investigation joins orders to existing payment records. Orders without any payment records are investigated separately in Ticket 001.

### Ticket 005 — Customers Without Successful Payments

**Problem:** Identify customers who have placed orders but have zero successful payment attempts across those orders.

**SQL concepts:** LEFT JOIN, CASE, SUM, COUNT DISTINCT, GROUP BY, HAVING.

**Findings:**
- Priya (customer 102): One order, zero successful payment attempts.
- Sneha (customer 104): One order, zero successful payment attempts.
- Meera (customer 105): One order, zero successful payment attempts.

**Support observation:** The investigation includes pending payments, failed payments, and orders without payment records. Further investigation is needed to understand each customer's payment situation.

### Ticket 006 — Multiple Failed Payment Attempts

**Problem:** Identify orders with two or more failed payment attempts.

**SQL concepts:** INNER JOIN, CASE, SUM, GROUP BY, HAVING.

**Finding:** Order 5005 belonging to customer 104 (Sneha) has two failed payment attempts.

**Support observation:** This reinforces the repeated-failure investigation in Ticket 003.

Note: Tickets 003 and 006 use the same underlying investigation logic and identify the same order. They are retained as separate practice exercises, not separate production incidents.

## 4. SQL Concepts Demonstrated

- SELECT and WHERE
- INNER JOIN and LEFT JOIN
- Aggregate functions: COUNT and SUM
- CASE statements
- GROUP BY
- HAVING
- COUNT DISTINCT
- NULL handling
- Conditional aggregation

## 5. Project Scope and Limitations

- The project uses fictional sample data.
- It simulates application-support investigations rather than connecting to a real production application.
- No live payment gateway, customer account, or production system is connected.
- The findings identify records requiring investigation; they do not independently establish whether a financial transaction was settled or whether a customer was actually charged.

## 6. Key Learning Outcome

This project demonstrates how SQL can support application troubleshooting by helping identify missing records, repeated failures, payment status inconsistencies, and discrepancies between order and successful payment amounts.
