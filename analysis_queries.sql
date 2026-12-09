-- E-Commerce Sales Analysis | 15 business questions
USE ecommerce_sales;

-- 1. Count customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 2. Count orders
SELECT COUNT(*) AS total_orders FROM orders;

-- 3. Total revenue from paid orders
SELECT ROUND(SUM(amount),2) AS paid_revenue
FROM payments
WHERE payment_status='PAID';

-- 4. Monthly paid revenue
SELECT DATE_FORMAT(payment_date,'%Y-%m') AS sales_month,
       ROUND(SUM(amount),2) AS monthly_revenue
FROM payments
WHERE payment_status='PAID'
GROUP BY DATE_FORMAT(payment_date,'%Y-%m')
ORDER BY sales_month;

-- 5. Revenue by product category (paid orders only)
SELECT p.category,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS category_revenue
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
JOIN payments pay ON pay.order_id=oi.order_id
WHERE pay.payment_status='PAID'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 6. Top 5 products by revenue from paid orders
SELECT p.product_name,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS product_revenue
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
JOIN payments pay ON pay.order_id=oi.order_id
WHERE pay.payment_status='PAID'
GROUP BY p.product_id,p.product_name
ORDER BY product_revenue DESC
LIMIT 5;

-- 7. Top 5 customers by paid spending
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       ROUND(SUM(pay.amount),2) AS total_spending
FROM customers c
JOIN orders o ON o.customer_id=c.customer_id
JOIN payments pay ON pay.order_id=o.order_id
WHERE pay.payment_status='PAID'
GROUP BY c.customer_id,customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- 8. Average order value for paid orders
SELECT ROUND(AVG(amount),2) AS average_order_value
FROM payments
WHERE payment_status='PAID';

-- 9. Number of orders by order status
SELECT order_status,COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 10. Customers who have never placed an order
SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id=c.customer_id
WHERE o.order_id IS NULL;

-- 11. Products that have never been ordered
SELECT p.product_id,p.product_name,p.category
FROM products p
LEFT JOIN order_items oi ON oi.product_id=p.product_id
WHERE oi.order_item_id IS NULL;

-- 12. Number of customers by city
SELECT city,COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC,city;

-- 13. Monthly order volume
SELECT DATE_FORMAT(order_date,'%Y-%m') AS order_month,
       COUNT(*) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY order_month;

-- 14. Top 5 products by units sold on paid orders
SELECT p.product_name,SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
JOIN payments pay ON pay.order_id=oi.order_id
WHERE pay.payment_status='PAID'
GROUP BY p.product_id,p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 15. Category share of paid revenue
WITH category_sales AS (
    SELECT p.category,SUM(oi.quantity*oi.unit_price) AS revenue
    FROM order_items oi
    JOIN products p ON p.product_id=oi.product_id
    JOIN payments pay ON pay.order_id=oi.order_id
    WHERE pay.payment_status='PAID'
    GROUP BY p.category
)
SELECT category,ROUND(revenue,2) AS category_revenue,
       ROUND(100*revenue/SUM(revenue) OVER (),2) AS revenue_percentage
FROM category_sales
ORDER BY category_revenue DESC;

-- Bonus: Payment method performance
SELECT payment_method,payment_status,COUNT(*) AS transaction_count,
       ROUND(SUM(amount),2) AS transaction_amount
FROM payments
GROUP BY payment_method,payment_status
ORDER BY payment_method,payment_status;
