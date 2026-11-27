# ShopEase SQL – Application Support Investigation

## Project Overview

ShopEase is a simulated e-commerce application support project built using SQL and SQLite.

The project demonstrates how SQL can be used to investigate common application and payment-related issues, identify unusual records, and prepare findings that can support further technical investigation.

The scenarios are based on realistic application-support situations. All customers, orders, payments, and results in this project are fictional sample data.

## Objectives

- Investigate missing payment records.
- Identify orders with repeated failed payment attempts.
- Detect differences between order amounts and successful payment amounts.
- Find customers whose orders have no successful payment attempts.
- Use SQL queries to support incident investigation and reporting.

## Tools and Technologies

- **Database:** SQLite
- **SQL practice environment:** SQLiteOnline
- **Version control and portfolio:** GitHub

## Database Structure

The project contains three related tables:

| Table | Description |
|---|---|
| Customers | Stores customer details |
| Orders | Stores customer orders |
| Payments | Stores payment attempts and statuses |

### Table Relationships

- `Customers.customer_id` → `Orders.customer_id`
- `Orders.order_id` → `Payments.order_id`

## Project Dataset

The sample database contains:

- 5 customers
- 6 orders
- 7 payment records

The database schema and sample records are available in the `database/` folder.

## Investigation Scenarios

The project contains six SQL investigation exercises.

| Ticket | Investigation | SQL Concepts |
|---|---|---|
| 001 | Orders without payment records | LEFT JOIN, IS NULL |
| 002 | Orders with both failed and successful payment attempts | JOIN, GROUP BY, HAVING, CASE |
| 003 | Orders with repeated failed payment attempts | Conditional aggregation, HAVING |
| 004 | Successful payment amount differs from order amount | SUM, CASE, GROUP BY, HAVING |
| 005 | Customers with orders but no successful payment attempts | LEFT JOIN, COUNT, CASE, HAVING |
| 006 | Orders with multiple failed payment attempts | Conditional aggregation, HAVING |

**Note:** Tickets 003 and 006 intentionally cover the same underlying scenario as additional practice. They are not separate production incidents.

## Key Findings

The investigations identified the following records for further review:

- Order 5006 has no associated payment record.
- Order 5002 has both a failed and a successful payment attempt.
- Order 5005 has two failed payment attempts.
- Orders 5004 and 5005 have no successful payment amount recorded.
- Customers Priya, Sneha, and Meera have orders but no successful payment attempts in the sample dataset.

These are SQL investigation findings, not proof of actual payment settlement, customer charges, or payment-gateway behavior.

For detailed findings, refer to `findings/investigation-summary.md`.

## How to Run the Project

You can run this project using an SQLite-compatible SQL environment such as SQLiteOnline.

1. Create a new SQLite database.
2. Execute `database/schema.sql` to create the tables.
3. Execute `database/sample_data.sql` to insert the fictional sample records.
4. Open the SQL files in the `investigations/` folder.
5. Run each investigation query against the database.

**Important:** Run the schema and sample data scripts only once in a fresh database. Re-running the INSERT statements in an existing database can cause duplicate primary-key errors.

## Repository Structure

```text
ShopEase-SQL-Application-Support/
│
├── README.md
│
├── database/
│   ├── schema.sql
│   └── sample_data.sql
│
├── investigations/
│   ├── ticket-001-missing-payments.sql
│   ├── ticket-002-mixed-payment-status.sql
│   ├── ticket-003-repeated-failed-payments.sql
│   ├── ticket-004-successful-payment-mismatch.sql
│   ├── ticket-005-customers-without-successful-payments.sql
│   └── ticket-006-multiple-failed-attempts.sql
│
└── findings/
    └── investigation-summary.md
```

## SQL Concepts Practiced

- SELECT and WHERE
- Filtering with AND and OR
- NULL handling
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- CASE statements
- Conditional aggregation
- COUNT DISTINCT

## Project Scope and Limitations

This is a learning and portfolio project using a fictional dataset. It does not connect to a live e-commerce application, payment gateway, or production database.

The queries identify records that may require additional investigation. In a real support environment, further validation would be required using application logs, payment-gateway responses, transaction references, and other relevant system evidence.

## Learning Outcome

This project demonstrates practical SQL usage for application-support investigations, including data filtering, joining related records, aggregating payment attempts, and identifying potentially abnormal transaction patterns.

It is intended to demonstrate hands-on SQL practice and problem-solving, not previous production database administration experience.
