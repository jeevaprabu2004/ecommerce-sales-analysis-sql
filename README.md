# E-Commerce Sales Analysis using MySQL

A beginner-friendly SQL portfolio project that analyzes e-commerce sales, customers, products, orders, and payments using **MySQL**.

## Project objective
Explore sales performance and answer practical business questions using SQL queries. This project demonstrates relational database design, data manipulation, joins, aggregations, subqueries, CTEs, and window functions.

## Tools
- MySQL 8.0+
- MySQL Workbench (or any MySQL client)
- SQL

## Repository files
| File | Description |
|---|---|
| `database.sql` | Creates the database and tables with primary/foreign keys and constraints |
| `sample_data.sql` | Inserts realistic sample customers, products, orders, order items, and payments |
| `analysis_queries.sql` | 15 business analysis queries plus a payment-method bonus query |\n| `INSIGHTS.md` | Guide for interpreting results and writing a portfolio summary |

## How to run
1. Install MySQL 8.0+ and open MySQL Workbench.
2. Run `database.sql` first to create the database and tables.
3. Run `sample_data.sql` to insert the sample records.
4. Run `analysis_queries.sql` to explore the results.

Each SQL file can be opened and executed in MySQL Workbench. Run the files in the order above.

## Business questions answered
1. What is the total revenue from paid orders?
2. How many orders and customers are there?
3. What is the monthly revenue trend?
4. Which products generate the most revenue?
5. Which product categories perform best?
6. Who are the top customers by spending?
7. What is the average order value?
8. How many orders are in each status?
9. Which customers have never placed an order?
10. Which products have never been ordered?
11. What are the best-selling products by quantity?
12. How do payment methods compare?
13. What is each month's revenue compared with the previous month?
14. Which products rank highest within each category?
15. What is the cumulative revenue over time?

## Database relationships
- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.
- An order can have a payment record.

## Notes on the sample data
This is a small, fictional dataset created for learning and demonstration. Revenue calculations use payment records with `payment_status = 'PAID'`. The sample is not real company data. Payment status and order status are separate fields.

## Skills demonstrated
SQL querying, database creation, table relationships, primary and foreign keys, constraints, filtering, sorting, grouping, aggregate functions, joins, subqueries, CTEs, CASE expressions, Common Table Expressions (CTEs), date functions, and window functions.

## Author
**Jeeva Prabu**  
ECE Graduate | 2026  
GitHub: [jeevaprabu2004](https://github.com/jeevaprabu2004)

---
If you find this project useful, feel free to ⭐ the repository.
