CREATE DATABASE E_Commerce;
USE E_Commerce;

CREATE TABLE Categories (
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Category_name VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    product_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    cat_ID INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    date_added DATE NOT NULL,
    FOREIGN KEY (cat_ID) REFERENCES Categories(Category_ID)
);

CREATE TABLE Customers (
    customers_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    address VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE Orders (
    order_ID INT AUTO_INCREMENT PRIMARY KEY,
    customers_ID INT NOT NULL,
    orders_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (customers_ID) REFERENCES Customers(customers_ID)
);

CREATE TABLE Order_Items (
    order_items_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    product_ID INT NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID),
    FOREIGN KEY (product_ID) REFERENCES Products(product_ID)
);

CREATE TABLE Payments (
    payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50),
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID)
);

CREATE TABLE Shipping (
    shipping_ID INT AUTO_INCREMENT PRIMARY KEY,
    order_ID INT NOT NULL,
    shipping_date DATE NOT NULL,
    delivery_date DATE NOT NULL,
    shipping_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_ID) REFERENCES Orders(order_ID)
);

INSERT INTO Categories (Category_name) VALUES
('Smartphones'), ('Laptops'), ('Audio & Headphones'), ('Smartwatches'), ('Men Clothing'),
('Women Clothing'), ('Footwear'), ('Kitchen Appliances'), ('Home Decor'), ('Furniture'),
('Fiction Books'), ('Academic Books'), ('Fitness Equipment'), ('Skincare'), ('Haircare'),
('Toys & Games'), ('Stationery'), ('Automotive Accessories'), ('Pet Supplies'), ('Groceries');


INSERT INTO Products (name, cat_ID, price, stock_quantity, date_added) VALUES
('Galaxy S24', 1, 74999.00, 25, '2026-01-10'),
('MacBook Air M3', 2, 114900.00, 15, '2026-01-12'),
('Sony WH-1000XM5', 3, 29990.00, 40, '2026-01-15'),
('Apple Watch Series 9', 4, 41900.00, 30, '2026-01-18'),
('Cotton Formal Shirt', 5, 1499.00, 100, '2026-01-20'),
('Silk Saree', 6, 4500.00, 50, '2026-01-22'),
('Running Shoes', 7, 3299.00, 60, '2026-01-25'),
('Air Fryer 4L', 8, 5499.00, 35, '2026-02-01'),
('Ceramic Vase Set', 9, 1299.00, 45, '2026-02-03'),
('Ergonomic Office Chair', 10, 8999.00, 20, '2026-02-05'),
('The Alchemist', 11, 350.00, 120, '2026-02-08'),
('Database System Concepts', 12, 850.00, 80, '2026-02-10'),
('Adjustable Dumbbell Set', 13, 2499.00, 40, '2026-02-12'),
('Vitamin C Serum', 14, 599.00, 90, '2026-02-15'),
('Argan Oil Shampoo', 15, 450.00, 85, '2026-02-18'),
('Wooden Chess Board', 16, 999.00, 55, '2026-02-20'),
('Fountain Pen Set', 17, 750.00, 70, '2026-02-22'),
('Car Vacuum Cleaner', 18, 1899.00, 30, '2026-02-25'),
('Dog Chew Toy', 19, 399.00, 110, '2026-02-28'),
('Organic Green Tea', 20, 299.00, 150, '2026-03-01');


INSERT INTO Customers (name, email, phone_number, address, registration_date) VALUES
('Aarav Patel', 'aarav.patel@example.com', '+919876543201', '12 Park Colony, Jamnagar, Gujarat', '2025-11-01'),
('Diya Sharma', 'diya.sharma@example.com', '+919876543202', '45 CG Road, Ahmedabad, Gujarat', '2025-11-05'),
('Rohan Verma', 'rohan.verma@example.com', '+919876543203', '78 Bandra West, Mumbai, Maharashtra', '2025-11-10'),
('Ananya Nair', 'ananya.nair@example.com', '+919876543204', '23 Indiranagar, Bengaluru, Karnataka', '2025-11-12'),
('Kabir Singh', 'kabir.singh@example.com', '+919876543205', '90 Connaught Place, New Delhi, Delhi', '2025-11-15'),
('Meera Joshi', 'meera.joshi@example.com', '+919876543206', '34 Alkapuri, Vadodara, Gujarat', '2025-11-18'),
('Vikram Mehta', 'vikram.mehta@example.com', '+919876543207', '56 Vesu, Surat, Gujarat', '2025-11-20'),
('Priya Iyer', 'priya.iyer@example.com', '+919876543208', '11 Adyar, Chennai, Tamil Nadu', '2025-11-25'),
('Arjun Reddy', 'arjun.reddy@example.com', '+919876543209', '88 Jubilee Hills, Hyderabad, Telangana', '2025-12-01'),
('Sneha Kulkarni', 'sneha.k@example.com', '+919876543210', '67 Koregaon Park, Pune, Maharashtra', '2025-12-05'),
('Devansh Shah', 'devansh.shah@example.com', '+919876543211', '19 Kalawad Road, Rajkot, Gujarat', '2025-12-10'),
('Kavya Menon', 'kavya.menon@example.com', '+919876543212', '42 MG Road, Kochi, Kerala', '2025-12-15'),
('Aditya Rao', 'aditya.rao@example.com', '+919876543213', '15 Salt Lake, Kolkata, West Bengal', '2025-12-20'),
('Neha Gupta', 'neha.gupta@example.com', '+919876543214', '29 Malviya Nagar, Jaipur, Rajasthan', '2025-12-25'),
('Siddharth Jain', 'sid.jain@example.com', '+919876543215', '73 Vijay Nagar, Indore, Madhya Pradesh', '2026-01-02'),
('Pooja Desai', 'pooja.desai@example.com', '+919876543216', '81 Ranjit Nagar, Jamnagar, Gujarat', '2026-01-05'),
('Manish Tiwari', 'manish.t@example.com', '+919876543217', '50 Gomti Nagar, Lucknow, Uttar Pradesh', '2026-01-08'),
('Riya Chatterjee', 'riya.c@example.com', '+919876543218', '33 Ballygunge, Kolkata, West Bengal', '2026-01-12'),
('Karan Malhotra', 'karan.m@example.com', '+919876543219', '64 Sector 17, Chandigarh', '2026-01-15'),
('Nandini Bose', 'nandini.b@example.com', '+919876543220', '27 Civil Lines, Nagpur, Maharashtra', '2026-01-18');


INSERT INTO Orders (customers_ID, orders_date, total_amount, status) VALUES
(1, '2026-10-10', 74999.00, 'Cancelled'),
(2, '2026-10-15', 114900.00, 'Delivered'),
(3, '2026-10-20', 29990.00, 'Cancelled'),
(4, '2026-10-25', 41900.00, 'Delivered'),
(5, '2026-11-01', 2998.00, 'Delivered'),
(6, '2026-11-05', 4500.00, 'Cancelled'),
(7, '2026-11-10', 3299.00, 'Delivered'),
(8, '2026-11-12', 5499.00, 'Delivered'),
(9, '2026-11-18', 2598.00, 'Shipped'),
(10, '2026-11-22', 8999.00, 'Delivered'),
(11, '2026-11-25', 700.00, 'Cancelled'),
(12, '2026-11-28', 850.00, 'Delivered'),
(13, '2026-12-01', 2499.00, 'Shipped'),
(14, '2026-12-03', 1198.00, 'Confirmed'),
(15, '2026-12-05', 450.00, 'Delivered'),
(16, '2026-12-08', 999.00, 'Shipped'),
(17, '2026-12-10', 1500.00, 'Confirmed'),
(18, '2026-12-12', 1899.00, 'Pending'),
(19, '2026-12-14', 798.00, 'Confirmed'),
(20, '2026-12-15', 598.00, 'Pending');


INSERT INTO Order_Items (order_ID, product_ID, quantity, subtotal) VALUES
(1, 1, 1, 74999.00),
(2, 2, 1, 114900.00),
(3, 3, 1, 29990.00),
(4, 4, 1, 41900.00),
(5, 5, 2, 2998.00),
(6, 6, 1, 4500.00),
(7, 7, 1, 3299.00),
(8, 8, 1, 5499.00),
(9, 9, 2, 2598.00),
(10, 10, 1, 8999.00),
(11, 11, 2, 700.00),
(12, 12, 1, 850.00),
(13, 13, 1, 2499.00),
(14, 14, 2, 1198.00),
(15, 15, 1, 450.00),
(16, 16, 1, 999.00),
(17, 17, 2, 1500.00),
(18, 18, 1, 1899.00),
(19, 19, 2, 798.00),
(20, 20, 2, 598.00);


INSERT INTO Payments (order_ID, payment_date, payment_method, payment_status) VALUES
(1, '2026-10-10', 'Credit Card', 'Refunded'),
(2, '2026-10-15', 'UPI', 'Completed'),
(3, '2026-10-20', 'Debit Card', 'Refunded'),
(4, '2026-10-25', 'Net Banking', 'Completed'),
(5, '2026-11-01', 'UPI', 'Completed'),
(6, '2026-11-05', 'Credit Card', 'Refunded'),
(7, '2026-11-10', 'UPI', 'Completed'),
(8, '2026-11-12', 'Debit Card', 'Completed'),
(9, '2026-11-18', 'UPI', 'Completed'),
(10, '2026-11-22', 'Credit Card', 'Completed'),
(11, '2026-11-25', 'UPI', 'Failed'),
(12, '2026-11-28', 'Cash on Delivery', 'Completed'),
(13, '2026-12-01', 'UPI', 'Completed'),
(14, '2026-12-03', 'Debit Card', 'Completed'),
(15, '2026-12-05', 'UPI', 'Completed'),
(16, '2026-12-08', 'Net Banking', 'Completed'),
(17, '2026-12-10', 'UPI', 'Completed'),
(18, '2026-12-12', 'Cash on Delivery', 'Pending'),
(19, '2026-12-14', 'UPI', 'Completed'),
(20, '2026-12-15', 'Credit Card', 'Pending');


INSERT INTO Shipping (order_ID, shipping_date, delivery_date, shipping_status) VALUES
(1, '2026-10-11', '2026-10-14', 'Cancelled'),
(2, '2026-10-16', '2026-10-19', 'Delivered'),
(3, '2026-10-21', '2026-10-24', 'Cancelled'),
(4, '2026-10-26', '2026-10-29', 'Delivered'),
(5, '2026-11-02', '2026-11-05', 'Delivered'),
(6, '2026-11-06', '2026-11-09', 'Cancelled'),
(7, '2026-11-11', '2026-11-14', 'Delivered'),
(8, '2026-11-13', '2026-11-16', 'Delivered'),
(9, '2026-11-19', '2026-11-23', 'In Transit'),
(10, '2026-11-23', '2026-11-26', 'Delivered'),
(11, '2026-11-26', '2026-11-29', 'Cancelled'),
(12, '2026-11-29', '2026-12-02', 'Delivered'),
(13, '2026-12-02', '2026-12-06', 'In Transit'),
(14, '2026-12-04', '2026-12-08', 'Processing'),
(15, '2026-12-06', '2026-12-09', 'Delivered'),
(16, '2026-12-09', '2026-12-13', 'In Transit'),
(17, '2026-12-11', '2026-12-15', 'Processing'),
(18, '2026-12-13', '2026-12-18', 'Pending'),
(19, '2026-12-15', '2026-12-19', 'Processing'),
(20, '2026-12-16', '2026-12-20', 'Pending');




SELECT * 
FROM Orders
WHERE orders_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);


SELECT * 
FROM Products
ORDER BY price DESC
LIMIT 5;


SELECT c.customers_ID, c.name, COUNT(o.order_ID) AS total_orders
FROM Customers c
JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.name
HAVING COUNT(o.order_ID) > 3;


SELECT o.* 
FROM Orders o
JOIN Payments p ON o.order_ID = p.order_ID
WHERE o.status = 'Pending' 
  AND p.payment_status = 'Paid';


SELECT * 
FROM Products
WHERE NOT stock_quantity = 0;

SELECT DISTINCT c.* 
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE YEAR(c.registration_date) > 2022 
   OR o.total_amount > 10000;



SELECT * 
FROM Products
ORDER BY price DESC;


SELECT c.customers_ID, c.name, COUNT(o.order_ID) AS order_count
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
GROUP BY c.customers_ID, c.name
ORDER BY order_count DESC;
 

SELECT cat.Category_ID, cat.Category_name, COALESCE(SUM(oi.subtotal), 0) AS category_revenue
FROM Categories cat
LEFT JOIN Products p ON cat.Category_ID = p.cat_ID
LEFT JOIN Order_Items oi ON p.product_ID = oi.product_ID
GROUP BY cat.Category_ID, cat.Category_name
ORDER BY category_revenue DESC;


 
 
SELECT SUM(total_amount) AS total_store_revenue
FROM Orders
WHERE status != 'Cancelled';

 
SELECT p.product_ID, p.name, SUM(oi.quantity) AS total_units_sold
FROM Products p
JOIN Order_Items oi ON p.product_ID = oi.product_ID
GROUP BY p.product_ID, p.name
ORDER BY total_units_sold DESC
LIMIT 1;

 
SELECT AVG(total_amount) AS average_order_value
FROM Orders
WHERE status != 'Cancelled';
 
 

SELECT TABLE_NAME,
       COLUMN_NAME,
       CONSTRAINT_NAME,
       REFERENCED_TABLE_NAME,
       REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'E_Commerce'
  AND REFERENCED_TABLE_NAME IS NOT NULL;


 
 
SELECT p.product_ID, p.name AS product_name, p.price, c.Category_name
FROM Products p
INNER JOIN Categories c ON p.cat_ID = c.Category_ID;

 
SELECT o.order_ID, o.orders_date, o.total_amount, o.status,
       c.customers_ID, c.name AS customer_name, c.email, c.phone_number
FROM Orders o
LEFT JOIN Customers c ON o.customers_ID = c.customers_ID;

 
SELECT o.*
FROM Shipping s
RIGHT JOIN Orders o ON s.order_ID = o.order_ID
WHERE s.shipping_ID IS NULL OR s.shipping_status = 'Pending';

 
SELECT c.customers_ID, c.name, c.email
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE o.order_ID IS NULL
UNION
SELECT c.customers_ID, c.name, c.email
FROM Customers c
RIGHT JOIN Orders o ON c.customers_ID = o.customers_ID
WHERE c.customers_ID IS NULL;
 


SELECT *
FROM Orders
WHERE customers_ID IN (
    SELECT customers_ID
    FROM Customers
    WHERE YEAR(registration_date) > 2022
);

 
SELECT *
FROM Customers
WHERE customers_ID = (
    SELECT customers_ID
    FROM Orders
    WHERE status != 'Cancelled'
    GROUP BY customers_ID
    ORDER BY SUM(total_amount) DESC
    LIMIT 1
);

 
SELECT *
FROM Products
WHERE product_ID NOT IN (
    SELECT DISTINCT product_ID
    FROM Order_Items
);


 
SELECT MONTH(orders_date) AS order_month,
       MONTHNAME(orders_date) AS month_name,
       COUNT(order_ID) AS total_orders
FROM Orders
GROUP BY MONTH(orders_date), MONTHNAME(orders_date)
ORDER BY order_month;

 
SELECT shipping_ID, order_ID, shipping_date, delivery_date,
       DATEDIFF(delivery_date, shipping_date) AS delivery_days
FROM Shipping;
 

SELECT order_ID,
       DATE_FORMAT(orders_date, '%d-%m-%Y') AS formatted_order_date,
       total_amount,
       status
FROM Orders;
 

 
SELECT product_ID, UPPER(name) AS uppercase_product_name
FROM Products;

 
SELECT customers_ID, TRIM(name) AS trimmed_name
FROM Customers;


SELECT customers_ID, name, COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email
FROM Customers;


 
SELECT c.customers_ID,
       c.name,
       COALESCE(SUM(o.total_amount), 0) AS total_spent,
       RANK() OVER (ORDER BY COALESCE(SUM(o.total_amount), 0) DESC) AS spending_rank
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID AND o.status != 'Cancelled'
GROUP BY c.customers_ID, c.name;



 
 
SELECT c.customers_ID,
       c.name,
       COALESCE(SUM(o.total_amount), 0) AS total_spent,
       CASE
           WHEN COALESCE(SUM(o.total_amount), 0) > 50000 THEN 'Gold'
           WHEN COALESCE(SUM(o.total_amount), 0) BETWEEN 20000 AND 50000 THEN 'Silver'
           ELSE 'Bronze'
       END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o ON c.customers_ID = o.customers_ID 
                  AND o.status != 'Cancelled'
GROUP BY c.customers_ID, c.name
ORDER BY total_spent DESC;

 
SELECT p.product_ID,
       p.name AS product_name,
       COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
       CASE
           WHEN COALESCE(SUM(oi.quantity), 0) > 500 THEN 'Best Seller'
           WHEN COALESCE(SUM(oi.quantity), 0) BETWEEN 200 AND 500 THEN 'Popular'
           ELSE 'Regular'
       END AS product_category
FROM Products p
LEFT JOIN Order_Items oi ON p.product_ID = oi.product_ID
LEFT JOIN Orders o ON oi.order_ID = o.order_ID 
                  AND o.status != 'Cancelled'

 




