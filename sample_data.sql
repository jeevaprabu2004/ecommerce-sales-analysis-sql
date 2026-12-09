-- E-Commerce Sales Analysis | Sample data
USE ecommerce_sales;

INSERT INTO customers (first_name,last_name,email,city,signup_date) VALUES
('Aarav','Kumar','aarav.kumar@example.com','Chennai','2025-01-05'),
('Diya','Sharma','diya.sharma@example.com','Bengaluru','2025-01-12'),
('Arjun','Patel','arjun.patel@example.com','Hyderabad','2025-02-02'),
('Meera','Iyer','meera.iyer@example.com','Chennai','2025-02-18'),
('Rohan','Das','rohan.das@example.com','Kolkata','2025-03-01'),
('Ananya','Rao','ananya.rao@example.com','Bengaluru','2025-03-11'),
('Vikram','Singh','vikram.singh@example.com','Mumbai','2025-03-20'),
('Ishita','Nair','ishita.nair@example.com','Kochi','2025-04-04'),
('Karthik','Reddy','karthik.reddy@example.com','Hyderabad','2025-04-15'),
('Sara','Khan','sara.khan@example.com','Pune','2025-05-09'),
('Nila','Thomas','nila.thomas@example.com','Coimbatore','2025-05-22'),
('Dev','Mehta','dev.mehta@example.com','Ahmedabad','2025-06-03');

INSERT INTO products (product_name,category,unit_price,stock_quantity) VALUES
('Wireless Mouse','Electronics',799.00,80),
('Mechanical Keyboard','Electronics',2499.00,35),
('USB-C Hub','Electronics',1799.00,45),
('Notebook Pack','Stationery',299.00,150),
('Office Chair','Furniture',6999.00,18),
('Desk Lamp','Furniture',1499.00,40),
('Water Bottle','Lifestyle',499.00,100),
('Backpack','Lifestyle',1299.00,55),
('Bluetooth Speaker','Electronics',2199.00,30),
('Pen Set','Stationery',199.00,200),
('Monitor Stand','Furniture',1899.00,25),
('Webcam','Electronics',2899.00,20),
('Travel Mug','Lifestyle',599.00,70);

INSERT INTO orders (customer_id,order_date,order_status) VALUES
(1,'2025-01-10','DELIVERED'),(2,'2025-01-15','DELIVERED'),
(3,'2025-01-22','SHIPPED'),(4,'2025-02-05','DELIVERED'),
(1,'2025-02-14','DELIVERED'),(5,'2025-02-20','CANCELLED'),
(6,'2025-03-03','DELIVERED'),(7,'2025-03-12','DELIVERED'),
(8,'2025-03-25','PLACED'),(2,'2025-04-02','DELIVERED'),
(9,'2025-04-16','DELIVERED'),(10,'2025-04-27','CANCELLED'),
(3,'2025-05-04','DELIVERED'),(11,'2025-05-18','DELIVERED'),
(4,'2025-05-29','DELIVERED'),(6,'2025-06-06','DELIVERED'),
(7,'2025-06-17','SHIPPED'),(8,'2025-06-24','DELIVERED'),
(9,'2025-07-08','DELIVERED'),(10,'2025-07-19','DELIVERED'),
(12,'2025-07-25','PLACED'),(1,'2025-08-02','DELIVERED'),
(5,'2025-08-14','DELIVERED'),(11,'2025-08-28','CANCELLED');

INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES
(1,1,2,749.00),(1,4,2,279.00),
(2,2,1,2399.00),(2,7,1,449.00),
(3,3,1,1699.00),(3,10,3,179.00),
(4,5,1,6799.00),(4,6,1,1399.00),
(5,8,1,1199.00),(5,10,2,179.00),
(6,9,1,2099.00),
(7,1,1,749.00),(7,3,1,1699.00),
(8,5,1,6799.00),(8,7,2,449.00),
(9,2,1,2399.00),
(10,6,2,1399.00),(10,4,3,279.00),
(11,12,1,2799.00),(11,1,1,749.00),
(12,8,1,1199.00),
(13,9,2,2099.00),(13,10,2,179.00),
(14,7,2,449.00),(14,4,2,279.00),
(15,5,1,6799.00),(15,11,1,1799.00),
(16,2,1,2399.00),(16,3,1,1699.00),
(17,12,1,2799.00),
(18,8,2,1199.00),(18,7,1,449.00),
(19,11,1,1799.00),(19,6,1,1399.00),
(20,9,1,2099.00),(20,1,2,749.00),
(21,5,1,6799.00),
(22,2,1,2399.00),(22,4,4,279.00),
(23,12,1,2799.00),(23,8,1,1199.00),
(24,3,1,1699.00);

-- Payment status is deliberately separate from order status.
INSERT INTO payments (order_id,payment_date,payment_method,payment_status,amount) VALUES
(1,'2025-01-10','UPI','PAID',2056.00),
(2,'2025-01-15','CARD','PAID',2848.00),
(3,'2025-01-22','UPI','PENDING',2236.00),
(4,'2025-02-05','CARD','PAID',8198.00),
(5,'2025-02-14','UPI','PAID',1557.00),
(6,'2025-02-20','CARD','REFUNDED',2099.00),
(7,'2025-03-03','UPI','PAID',2448.00),
(8,'2025-03-12','CARD','PAID',7697.00),
(9,'2025-03-25','COD','PENDING',2399.00),
(10,'2025-04-02','UPI','PAID',3635.00),
(11,'2025-04-16','CARD','PAID',3548.00),
(12,'2025-04-27','UPI','FAILED',1199.00),
(13,'2025-05-04','CARD','PAID',4556.00),
(14,'2025-05-18','UPI','PAID',1456.00),
(15,'2025-05-29','CARD','PAID',8598.00),
(16,'2025-06-06','UPI','PAID',4098.00),
(17,'2025-06-17','CARD','PENDING',2799.00),
(18,'2025-06-24','COD','PAID',2847.00),
(19,'2025-07-08','CARD','PAID',3198.00),
(20,'2025-07-19','UPI','PAID',3597.00),
(21,'2025-07-25','COD','PENDING',6799.00),
(22,'2025-08-02','UPI','PAID',3515.00),
(23,'2025-08-14','CARD','PAID',3998.00),
(24,'2025-08-28','UPI','REFUNDED',1699.00);

-- Validation: expected row counts are 12 customers, 13 products, 24 orders,
-- 41 order items, and 24 payments.
SELECT 'customers' AS table_name,COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products',COUNT(*) FROM products
UNION ALL SELECT 'orders',COUNT(*) FROM orders
UNION ALL SELECT 'order_items',COUNT(*) FROM order_items
UNION ALL SELECT 'payments',COUNT(*) FROM payments;
