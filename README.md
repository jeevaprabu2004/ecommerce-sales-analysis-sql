<div align="center">

# E-Commerce Sales Analysis

### SQL · MySQL 8.0+ · Business Analysis

A practical SQL portfolio project exploring fictional e-commerce data and answering business-focused questions about sales, customers, products, orders, and payments.

<img src="https://img.shields.io/badge/Database-MySQL%208.0%2B-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL"/>
<img src="https://img.shields.io/badge/Language-SQL-336791?style=flat-square" alt="SQL"/>
<img src="https://img.shields.io/badge/Data-Fictional-lightgrey?style=flat-square" alt="Fictional sample data"/>

[Repository](https://github.com/jeevaprabu2004/ecommerce-sales-analysis-sql) · [Author](https://github.com/jeevaprabu2004)

</div>

---

## Project Overview

This project uses a relational database to explore an example online store. SQL queries are used to summarize sales, compare product performance, understand customer activity, and review order and payment information.

**Objective:** Practice SQL database design and turn structured sample data into useful business answers.

## Database Schema

The project works with five related entities:

| Table | Purpose |
|---|---|
| `customers` | Customer details |
| `products` | Product names, categories, and prices |
| `orders` | Order dates and order status |
| `order_items` | Products and quantities within each order |
| `payments` | Payment amounts, methods, and payment status |

## Analysis Highlights

The included query set explores questions such as:

- What is the total revenue from paid orders?
- How does revenue change month by month?
- Which products and categories generate the most sales?
- Who are the highest-spending customers?
- What is the average order value?
- Which customers have not placed an order?
- Which products have never been ordered?
- How do payment methods compare?
- How do products rank within their categories?
- What is the cumulative revenue over time?

## SQL Concepts

<div align="center">

<img src="https://img.shields.io/badge/SELECT%20%26%20FILTER-4479A1?style=flat-square" alt="Select and filter"/>
<img src="https://img.shields.io/badge/JOINS-4479A1?style=flat-square" alt="Joins"/>
<img src="https://img.shields.io/badge/GROUP%20BY-4479A1?style=flat-square" alt="Group by"/>
<img src="https://img.shields.io/badge/CTEs-4479A1?style=flat-square" alt="CTEs"/>
<img src="https://img.shields.io/badge/WINDOW%20FUNCTIONS-4479A1?style=flat-square" alt="Window functions"/>

</div>

- Database and table creation
- Primary keys, foreign keys, and constraints
- INSERT, SELECT, WHERE, ORDER BY, UPDATE, and DELETE
- Aggregate functions and GROUP BY / HAVING
- INNER JOIN and LEFT JOIN
- Subqueries and Common Table Expressions (CTEs)
- CASE expressions and date functions
- Window functions and ranking

## Repository Structure

```text
ecommerce-sales-analysis-sql/
├── database.sql
├── sample_data.sql
├── analysis_queries.sql
├── INSIGHTS.md
└── README.md
```

| File | Description |
|---|---|
| `database.sql` | Creates the database, tables, relationships, and constraints |
| `sample_data.sql` | Inserts fictional customers, products, orders, order items, and payments |
| `analysis_queries.sql` | SQL business analysis queries |
| `INSIGHTS.md` | Notes to help interpret query results |

## Getting Started

### Requirements

- MySQL 8.0 or later
- MySQL Workbench or another MySQL client

### Run the project

Clone the repository:

```bash
git clone https://github.com/jeevaprabu2004/ecommerce-sales-analysis-sql.git
cd ecommerce-sales-analysis-sql
```

Execute the SQL files in this order:

1. `database.sql`
2. `sample_data.sql`
3. `analysis_queries.sql`

You can open each file in MySQL Workbench and execute it, or use the command line:

```bash
mysql -u root -p < database.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < analysis_queries.sql
```

## Data Notes

- All records are fictional and intended for learning.
- Revenue analysis uses payment records marked as `PAID`.
- Payment status and order status are separate fields.
- Results are based on the sample data included in this repository.

## Skills Demonstrated

SQL querying · Relational database design · Data aggregation · Business analysis · MySQL

## Author

**Jeeva Prabu** · ECE Graduate, 2026

[GitHub Profile](https://github.com/jeevaprabu2004) · [LinkedIn](https://www.linkedin.com/in/jeeva-prabu-b79a17353) · [Email](mailto:jeevaprabu2004@gmail.com)

---

<div align="center">

If this project was useful, consider giving the repository a ⭐

</div>
