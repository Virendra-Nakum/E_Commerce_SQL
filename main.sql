CREATE DATABASE IF NOT EXISTS E_Commerce;
USE E_Commerce;

CREATE TABLE Categories(
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Category_name VARCHAR(50) NOT NULL
);

CREATE TABLE Products(
    product_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    Category_ID INT NOT NULL,
    price INT NOT NULL,
    stock_quantity INT NOT NULL,
    date_added DATE NOT NULL,
    FOREIGN KEY (Category_ID) REFERENCES  Categories(Category_ID)
);

CREATE TABLE Customers(
    customers_ID INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE  NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(75) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE Orders(
    order_ID INT AUTO_INCREMENT PRIMARY KEY,
    customers_ID INT NOT NULL,
    orders_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customers_ID) REFERENCES Customers(customers_ID)
);

CREATE TABLE Order_Items(
    order_item_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    product_ID INT NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID),
    FOREIGN KEY (product_ID) REFERENCES Products(product_ID)
);

CREATE TABLE Payments(
    payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID)
);

CREATE TABLE Shipping(
    shipping_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    shipping_date DATE NOT NULL,
    delivery_date DATE NOT NULL,
    shipping_status VARCHAR(40) NOT NULL,
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID)   
);

INSERT INTO Categories (Category_name) VALUES
('Electronics'),('Clothing'),('Books'),('Home Appliances'),('Sports'),
('Beauty'),('Toys'),('Grocery'),('Furniture'),('Stationery');

INSERT INTO Products (name, Category_ID, price, stock_quantity, date_added) VALUES
('Smartphone', 1, 15000, 50, '2026-01-10'),
('Laptop', 1, 45000, 20, '2026-01-15'),
('T-Shirt', 2, 500, 200, '2026-02-01'),
('Jeans', 2, 1200, 120, '2026-02-05'),
('Novel Book', 3, 300, 150, '2026-02-20'),
('Mixer Grinder', 4, 3000, 40, '2026-03-01'),
('Football', 5, 800, 80, '2026-03-12'),
('Face Cream', 6, 450, 100, '2026-03-25'),
('Toy Car', 7, 350, 90, '2026-04-02'),
('Rice 5kg', 8, 400, 300, '2026-04-10');

INSERT INTO Customers (customer_name, email, phone_number, address, registration_date) VALUES
('Rahul Sharma', 'rahul@example.com', '9876543210', 'Delhi', '2026-05-01'),
('Priya Patel', 'priya@example.com', '9876543211', 'Mumbai', '2026-05-03'),
('Amit Verma', 'amit@example.com', '9876543212', 'Delhi', '2026-05-07'),
('Sneha Joshi', 'sneha@example.com', '9876543213', 'Pune', '2026-05-12'),
('Karan Singh', 'karan@example.com', '9876543214', 'Jaipur', '2026-06-01'),
('Neha Gupta', 'neha@example.com', '9876543215', 'Lucknow', '2026-06-10'),
('Vikas Yadav', 'vikas@example.com', '9876543216', 'Patna', '2026-06-18'),
('Anjali Mehta', 'anjali@example.com', '9876543217', 'Ahmedabad', '2026-07-02'),
('Rohit Das', 'rohit@example.com', '9876543218', 'Kolkata', '2026-07-15'),
('Pooja Nair', 'pooja@example.com', '9876543219', 'Chennai', '2026-08-01');

INSERT INTO Orders (customers_ID, orders_date, total_amount, status) VALUES
(1, '2026-09-01', 15000.00, 'Delivered'),
(2, '2026-09-05', 1000.00, 'Delivered'),
(3, '2026-09-10', 900.00, 'Delivered'),
(4, '2026-09-15', 45000.00, 'Delivered'),
(5, '2026-10-01', 3000.00, 'Delivered'),
(6, '2026-10-12', 1600.00, 'Delivered'),
(7, '2026-11-02', 900.00, 'Delivered'),
(8, '2026-11-20', 2400.00, 'Shipped'),
(9, '2026-12-05', 1400.00, 'Shipped'),
(10, '2026-12-10', 1200.00, 'Processing');

INSERT INTO Order_Items (order_ID, product_ID, quantity, subtotal) VALUES
(1, 1, 1, 15000.00),
(2, 3, 2, 1000.00),
(3, 5, 3, 900.00),
(4, 2, 1, 45000.00),
(5, 6, 1, 3000.00),
(6, 7, 2, 1600.00),
(7, 8, 2, 900.00),
(8, 4, 2, 2400.00),
(9, 9, 4, 1400.00),
(10, 10, 3, 1200.00);

INSERT INTO Payments (order_ID, payment_date, payment_method, payment_status) VALUES
(1, '2026-09-01', 'UPI', 'Paid'),
(2, '2026-09-05', 'Credit Card', 'Paid'),
(3, '2026-09-10', 'Cash on Delivery', 'Paid'),
(4, '2026-09-15', 'Net Banking', 'Paid'),
(5, '2026-10-01', 'UPI', 'Paid'),
(6, '2026-10-12', 'Debit Card', 'Paid'),
(7, '2026-11-02', 'UPI', 'Paid'),
(8, '2026-11-20', 'Credit Card', 'Paid'),
(9, '2026-12-05', 'Cash on Delivery', 'Pending'),
(10, '2026-12-10', 'UPI', 'Paid');

INSERT INTO Shipping (order_ID, shipping_date, delivery_date, shipping_status) VALUES
(1, '2026-09-02', '2026-09-05', 'Delivered'),
(2, '2026-09-06', '2026-09-09', 'Delivered'),
(3, '2026-09-11', '2026-09-14', 'Delivered'),
(4, '2026-09-16', '2026-09-20', 'Delivered'),
(5, '2026-10-02', '2026-10-05', 'Delivered'),
(6, '2026-10-13', '2026-10-16', 'Delivered'),
(7, '2026-11-03', '2026-11-06', 'Delivered'),
(8, '2026-11-21', '2026-12-18', 'In Transit'),
(9, '2026-12-06', '2026-12-20', 'In Transit'),
(10, '2026-12-11', '2026-12-22', 'Packed');

UPDATE Products SET stock_quantity=45000 WHERE product_ID=10;
DELETE FROM Payments WHERE order_ID IN (SELECT order_ID FROM Orders 
WHERE orders_date < DATE_SUB(CURDATE(), INTERVAL 1 MONTH));

-- 2. SQL Clauses

SELECT * FROM Orders WHERE orders_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
SELECT * FROM Products ORDER BY price DESC LIMIT 5;

SELECT c.customers_ID, c.customer_name, COUNT(o.order_ID) AS total_orders FROM Customers c
JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.customer_name
HAVING COUNT(o.order_ID) > 3;

-- 3. SQL Operators

SELECT o.* FROM Orders o JOIN Payments p ON o.order_ID = p.order_ID 
WHERE o.status = 'Pending' AND p.payment_status = 'Paid';

SELECT * FROM Products WHERE stock_quantity= 0 ;

SELECT DISTINCT c.* FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE YEAR(c.registration_date) > 2022 OR o.total_amount > 10000;

-- 4. Grouping Data

SELECT * FROM Products ORDER BY price DESC;

SELECT c.customers_ID, c.customer_name, COUNT(o.order_ID) AS order_count
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.customer_name
ORDER BY order_count DESC;
 
SELECT cat.Category_ID, cat.Category_name, COALESCE(SUM(oi.subtotal), 0) AS category_revenue
FROM Categories cat
LEFT JOIN Products p ON cat.Category_ID = p.Category_ID
LEFT JOIN Order_Items oi ON p.product_ID = oi.product_ID
GROUP BY cat.Category_ID, cat.Category_name
ORDER BY category_revenue DESC;

-- 5. Aggregate Funcations 

SELECT SUM(total_amount) AS total_store_revenue FROM Orders WHERE status != 'Cancelled';

SELECT p.product_ID, p.name, SUM(oi.quantity) AS total_units_sold FROM Products p
JOIN Order_Items oi ON p.product_ID = oi.product_ID
GROUP BY p.product_ID, p.name ORDER BY total_units_sold DESC LIMIT 1;
 
SELECT AVG(total_amount) AS average_order_value FROM Orders WHERE status != 'Cancelled';

-- 6. Relationships

SELECT o.order_ID, c.customer_name, p.name AS product,
oi.quantity, o.total_amount, pay.payment_method, pay.payment_status
FROM Orders o
JOIN Customers c   ON o.customers_ID = c.customers_ID
JOIN Order_Items oi ON o.order_ID = oi.order_ID
JOIN Products p    ON oi.product_ID = p.product_ID
JOIN Payments pay  ON o.order_ID = pay.order_ID;

-- 7. Joins

SELECT p.product_ID, p.name AS product_name, p.price, c.Category_name
FROM Products p
INNER JOIN Categories c ON p.Category_ID = c.Category_ID;

SELECT o.order_ID, o.orders_date, o.total_amount, o.status,
       c.customers_ID, c.customer_name, c.email, c.phone_number
FROM Orders o
LEFT JOIN Customers c ON o.customers_ID = c.customers_ID;

SELECT o.*
FROM Shipping s
RIGHT JOIN Orders o ON s.order_ID = o.order_ID
WHERE s.shipping_ID IS NULL OR s.shipping_status = 'Pending';

SELECT c.customers_ID, c.customer_name, c.email
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE o.order_ID IS NULL
UNION
SELECT c.customers_ID, c.customer_name, c.email
FROM Customers c
RIGHT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE c.customers_ID IS NULL;

-- 8. Subqueries

SELECT *
FROM Orders
WHERE customers_ID IN (
    SELECT customers_ID FROM Customers
    WHERE YEAR(registration_date) > 2022);
 
SELECT * FROM Customers
WHERE customers_ID = (
    SELECT customers_ID FROM Orders WHERE status != 'Cancelled'
    GROUP BY customers_ID ORDER BY SUM(total_amount) DESC LIMIT 1 );

SELECT * FROM Products
WHERE product_ID NOT IN (
    SELECT DISTINCT product_ID FROM Order_Items );

-- 9. Time Functions

SELECT MONTH(orders_date) AS order_month,
MONTHNAME(orders_date) AS month_name, COUNT(order_ID) AS total_orders FROM Orders
GROUP BY MONTH(orders_date), MONTHNAME(orders_date) ORDER BY order_month;
 
SELECT shipping_ID, order_ID, shipping_date, delivery_date,
DATEDIFF(delivery_date, shipping_date) AS delivery_day FROM Shipping;
 
SELECT order_ID, DATE_FORMAT(orders_date, '%d-%m-%Y') 
AS formatted_order_date, total_amount, status FROM Orders;

-- 10. Manipulation Function

SELECT product_ID, UPPER(name) AS uppercase_product_name FROM Products;
SELECT customers_ID, TRIM(customer_name) AS trimmed_name FROM Customers;
SELECT customers_ID, customer_name,
       COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email FROM Customers;

-- 11. Window function

SELECT c.customers_ID,
       c.customer_name,
       SUM(o.total_amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS spending_rank
FROM Customers c
JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.customer_name;

SELECT month,
       monthly_revenue,
       SUM(monthly_revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM (
    SELECT DATE_FORMAT(orders_date, '%Y-%m') AS month,
           SUM(total_amount) AS monthly_revenue
    FROM Orders
    GROUP BY DATE_FORMAT(orders_date, '%Y-%m')
) AS monthly;

SELECT order_ID,
       orders_date,
       total_amount,
       COUNT(*) OVER (ORDER BY orders_date, order_ID) AS running_order_count,
       SUM(total_amount) OVER (ORDER BY orders_date, order_ID) AS running_amount
FROM Orders;

-- 12. CASE Expressions

SELECT c.customers_ID,
       c.customer_name,
       COALESCE(SUM(o.total_amount), 0) AS total_spent,
       CASE
           WHEN COALESCE(SUM(o.total_amount), 0) > 50000 THEN 'Gold'
           WHEN COALESCE(SUM(o.total_amount), 0) BETWEEN 20000 AND 50000 THEN 'Silver'
           ELSE 'Bronze'
       END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.customer_name;

SELECT p.product_ID,
       p.name,
       COALESCE(SUM(oi.quantity), 0) AS units_sold,
       CASE
           WHEN COALESCE(SUM(oi.quantity), 0) > 500 THEN 'Best Seller'
           WHEN COALESCE(SUM(oi.quantity), 0) BETWEEN 200 AND 500 THEN 'Popular'
           ELSE 'Regular'
       END AS Product_Category
FROM Products p
LEFT JOIN Order_Items oi ON p.product_ID = oi.product_ID
GROUP BY p.product_ID, p.name;
