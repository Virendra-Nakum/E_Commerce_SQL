# 1. Title
E-Commerce Relational Database Management System (MySQL)

---

## 2. Subtitle
Comprehensive Relational Schema Design, Normalized Sample Dataset, Transaction Lifecycle Management, and Analytical SQL Query Suite for Modern Retail Operations

---

## 3. Overview
The **E-Commerce Relational Database Management System (`E_Commerce`)** is a complete, production-inspired SQL database project built in **MySQL 8.0+**. It models the end-to-end operational workflow of an online retail store—from product catalog organization and customer onboarding to multi-item order processing, payment tracking, and shipment fulfillment.

Beyond schema creation and data seeding (with 20 realistic records per entity), this repository serves as a comprehensive SQL reference covering **12 core database modules**:
* **Data Definition Language (DDL):** Normalized 3NF schema design with Primary Keys, Foreign Keys, `UNIQUE` constraints, and strict `NOT NULL` data integrity rules.
* **Data Manipulation Language (DML):** Bulk data seeding, relational `UPDATE` joins for real-time inventory deduction, and safe cascading cleanup via multi-table `DELETE` operations.
* **Data Query Language (DQL):** Analytical reporting using multi-table joins, nested subqueries, window functions, conditional `CASE` segmentation, and date/string transformations.

---

## 4. Database Schema & Entity-Relationship Architecture

### 4.1 Entity-Relationship Diagram (ERD)
```text
+----------------+       1:N       +-------------------+

|   Categories   |---------------->|     Products      |
|----------------|                 |-------------------|
| PK Category_ID |                 | PK product_ID     |
|    Category_name|                | FK cat_ID         |
+----------------+                 |    name, price    |

                                   |    stock_quantity |
                                   +-------------------+
                                             | 1
                                             |
                                             | N
+----------------+       1:N       +-------------------+       1:N       +-------------------+

|   Customers    |---------------->|      Orders       |---------------->|    Order_Items    |
|----------------|                 |-------------------|                 |-------------------|
| PK customers_ID|                 | PK order_ID       |                 | PK order_items_ID |
|    name, email |                 | FK customers_ID   |                 | FK order_ID       |
|    phone_number|                 |    orders_date    |                 | FK product_ID     |
|    address     |                 |    total_amount   |                 |    quantity       |
|    reg_date    |                 |    status         |                 |    subtotal       |
+----------------+                 +-------------------+                 +-------------------+

                                      | 1           | 1
                                      |             |
                         +------------+             +------------+

                         | 1                                     | 1
                         v                                       v
               +-------------------+                   +-------------------+

               |     Payments      |                   |     Shipping      |
               |-------------------|                   |-------------------|
               | PK payment_ID     |                   | PK shipping_ID    |
               | FK order_ID       |                   | FK order_ID       |
               |    payment_date   |                   |    shipping_date  |
               |    payment_method |                   |    delivery_date  |
               |    payment_status |                   |    shipping_status|
               +-------------------+                   +-------------------+
```

### 4.2 Detailed Table Specifications

#### 1. `Categories`
Stores high-level product classifications to prevent data redundancy.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `Category_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique identifier for each product category |
| `Category_name` | `VARCHAR(50)` | `NOT NULL` | Name of the category (e.g., Smartphones, Furniture) |

#### 2. `Products`
Maintains the store's product inventory, pricing, and category mapping.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `product_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique identifier for each product |
| `name` | `VARCHAR(50)` | `NOT NULL` | Product display name |
| `cat_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Categories(Category_ID)` |
| `price` | `DECIMAL(10, 2)` | `NOT NULL` | Unit retail price in INR (₹) |
| `stock_quantity` | `INT` | `NOT NULL` | Current available warehouse inventory |
| `date_added` | `DATE` | `NOT NULL` | Date the product was listed in the catalog |

#### 3. `Customers`
Stores registered customer profiles and contact information.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `customers_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique identifier for each customer |
| `name` | `VARCHAR(50)` | `NOT NULL` | Full name of the customer |
| `email` | `VARCHAR(50)` | `UNIQUE, NOT NULL` | Customer's unique email address |
| `phone_number` | `VARCHAR(20)` | `NOT NULL` | International format phone number (e.g., `+91...`) |
| `address` | `VARCHAR(100)` | `NOT NULL` | Full shipping/billing street address |
| `registration_date` | `DATE` | `NOT NULL` | Account creation date |

#### 4. `Orders`
Tracks customer purchase headers, order totals, and fulfillment lifecycle status.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `order_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique identifier for each order |
| `customers_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Customers(customers_ID)` |
| `orders_date` | `DATE` | `NOT NULL` | Date the order was placed |
| `total_amount` | `DECIMAL(10, 2)` | `NOT NULL` | Total payable order value in INR (₹) |
| `status` | `VARCHAR(50)` | `NOT NULL` | Order state (`Pending`, `Confirmed`, `Shipped`, `Delivered`, `Cancelled`) |

#### 5. `Order_Items`
Junction table resolving the many-to-many relationship between `Orders` and `Products`.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `order_items_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique line-item identifier |
| `order_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Orders(order_ID)` |
| `product_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Products(product_ID)` |
| `quantity` | `INT` | `NOT NULL` | Number of units purchased in this line item |
| `subtotal` | `DECIMAL(10, 2)` | `NOT NULL` | Line-item total (`price * quantity`) |

#### 6. `Payments`
Records payment transactions, gateway methods, and settlement statuses.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `payment_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique payment transaction ID |
| `order_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Orders(order_ID)` |
| `payment_date` | `DATE` | `NOT NULL` | Date payment was initiated/settled |
| `payment_method` | `VARCHAR(50)` | `NOT NULL` | Mode (`UPI`, `Credit Card`, `Debit Card`, `Net Banking`, `Cash on Delivery`) |
| `payment_status` | `VARCHAR(50)` | `NULL` allowed | Status (`Completed`, `Pending`, `Failed`, `Refunded`) |

#### 7. `Shipping`
Tracks warehouse dispatch dates, estimated/actual delivery dates, and courier status.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `shipping_ID` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Unique shipment tracking ID |
| `order_ID` | `INT` | `NOT NULL, FOREIGN KEY` | References `Orders(order_ID)` |
| `shipping_date` | `DATE` | `NOT NULL` | Date package left the warehouse |
| `delivery_date` | `DATE` | `NOT NULL` | Date package was delivered to customer |
| `shipping_status` | `VARCHAR(50)` | `NOT NULL` | Logistics state (`Pending`, `Processing`, `In Transit`, `Delivered`, `Cancelled`) |

---

## 5. Key Features
* **Strict Relational Integrity:** Enforces parent-child dependencies across 7 tables so orphan orders, invalid product categories, or unlinked payments cannot exist.
* **Automated Inventory Deduction:** Uses multi-table `UPDATE ... JOIN` logic to subtract ordered quantities directly from `Products.stock_quantity`.
* **Safe Archival & Purging:** Implements dependency-aware multi-table `DELETE` statements to remove cancelled orders older than 30 days alongside their child records in `Order_Items`, `Payments`, and `Shipping`.
* **Dynamic Loyalty & Product Tiering:** Uses SQL `CASE` expressions to classify customers into `Gold` (> ₹50,000), `Silver` (₹20,000–₹50,000), and `Bronze` tiers, while categorizing products into `Best Seller`, `Popular`, and `Regular`.
* **Cross-Dialect Join Patterns:** Demonstrates `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and MySQL-compatible `FULL OUTER JOIN` emulation via `UNION`.
* **Window Analytics:** Ranks customers by net revenue contribution using `RANK() OVER (...)` without collapsing individual customer rows.

---

## 6. Tech Stack
* **Database Management System:** MySQL 8.0+ (required for Window Functions like `RANK()`)
* **Query Language:** Standard SQL (ANSI SQL + MySQL Date/String Extensions)
* **Supported GUI Tools:** MySQL Workbench, DBeaver, DataGrip, TablePlus, phpMyAdmin
* **CLI Tools:** `mysql` command-line client

---

## 7. Project Structure
```text
E-Commerce-SQL-Project/
│
├── 01_schema.sql           # CREATE DATABASE, USE, and all 7 CREATE TABLE statements with PK/FKs
Use code with caution.
├── 02_seed_data.sql        # 140 sample INSERT records (20 rows across each of the 7 tables)
├── 03_crud_operations.sql  # Stock deduction UPDATE and 30-day cancelled order DELETE scripts
├── 04_analytical_queries.sql # Complete solutions for Clauses, Operators, Joins, Subqueries, Window & CASE
└── README.md               # Full project documentation, ERD, and setup instructions
```

8. Setup & Installation


Prerequisites

• MySQL Server 8.0 or higher installed and running on your local machine or server.
• A MySQL user account with CREATE, INSERT, UPDATE, DELETE, and SELECT privileges.

Step-by-Step Execution

1. Download or clone the repository:
   bash git clone https://github.com cd E-Commerce-SQL-Project    
2. Connect to your MySQL server via terminal:
   bash mysql -u root -p    
3. Execute the schema and seed scripts in order:
   sql SOURCE 01_schema.sql; SOURCE 02_seed_data.sql;    
4. Verify that all 7 tables and 140 rows loaded properly:
   ```sql
USE E_Commerce;
SHOW TABLES;SELECT 'Categories' AS Table_Name, COUNT() AS Row_Count FROM Categories
UNION ALL SELECT 'Products', COUNT() FROM Products
UNION ALL SELECT 'Customers', COUNT() FROM Customers
UNION ALL SELECT 'Orders', COUNT() FROM Orders
UNION ALL SELECT 'Order_Items', COUNT() FROM Order_Items
UNION ALL SELECT 'Payments', COUNT() FROM Payments
UNION ALL SELECT 'Shipping', COUNT(*) FROM Shipping;
   ```
5. Run the CRUD and analytical query files:
   sql SOURCE 03_crud_operations.sql; SOURCE 04_analytical_queries.sql;    

9. SQL Tasks Covered

This project implements all 12 functional modules required for complete database mastery:

Module	Topic	SQL Keywords & Functions Used	Business Objective
01	CRUD Operations	INSERT, UPDATE ... JOIN, DELETE ... JOIN	Populate tables, adjust stock on purchase, purge old cancelled orders
02	SQL Clauses	WHERE, GROUP BY, HAVING, LIMIT	Filter recent 6-month orders, top 5 expensive items, repeat buyers (>3 orders)
03	Logical Operators	AND, OR, NOT	Find paid pending orders, in-stock items, post-2022 or >₹10k buyers
04	Sorting & Grouping	ORDER BY DESC, GROUP BY, COALESCE	Rank products by price, count customer orders, calculate category revenue
05	Aggregate Functions	SUM(), AVG(), COUNT()	Compute net store revenue, top-selling product by volume, average order value
06	Keys & Relationships	PRIMARY KEY, FOREIGN KEY, INFORMATION_SCHEMA	Enforce referential integrity across customers, orders, products, and payments
07	Joins	INNER, LEFT, RIGHT, UNION (FULL OUTER)	Combine product categories, unshipped orders, and inactive customers
08	Subqueries	IN, NOT IN, Scalar = Subquery	Identify top spender, post-2022 customer orders, and unsold products
09	Date & Time Functions	MONTH(), MONTHNAME(), DATEDIFF(), DATE_FORMAT()	Analyze monthly order volume, shipping delivery duration, and DD-MM-YYYY formatting
10	String Functions	UPPER(), TRIM(), COALESCE(), NULLIF()	Standardize product names, clean customer names, handle missing emails
11	Window Functions	RANK() OVER (ORDER BY ...)	Rank all customers by cumulative non-cancelled spend
12	CASE Expressions	CASE WHEN ... BETWEEN ... ELSE END	Assign Gold/Silver/Bronze customer tiers and product sales labels


10. Sample Output & Usage


Example 1: Customer Loyalty Tiering (CASE Expression)

sql SELECT c.customers_ID, c.name, COALESCE(SUM(o.total_amount), 0) AS total_spent, CASE WHEN COALESCE(SUM(o.total_amount), 0) > 50000 THEN 'Gold' WHEN COALESCE(SUM(o.total_amount), 0) BETWEEN 20000 AND 50000 THEN 'Silver' ELSE 'Bronze' END AS Loyalty_Status FROM Customers c LEFT JOIN Orders o ON c.customers_ID = o.customers_ID  AND o.status != 'Cancelled' GROUP BY c.customers_ID, c.name ORDER BY total_spent DESC; 
Sample Query Result:

customers_ID	name	total_spent	Loyalty_Status
2	Diya Sharma	114900.00	Gold
4	Ananya Nair	41900.00	Silver
10	Sneha Kulkarni	8999.00	Bronze
8	Priya Iyer	5499.00	Bronze


Example 2: Delivery Turnaround Analysis (DATEDIFF)

sql SELECT shipping_ID, order_ID, shipping_date, delivery_date, DATEDIFF(delivery_date, shipping_date) AS delivery_days FROM Shipping WHERE shipping_status = 'Delivered'; 
Sample Query Result:

shipping_ID	order_ID	shipping_date	delivery_date	delivery_days
2	2	2026-10-16	2026-10-19	3
4	4	2026-10-26	2026-10-29	3
5	5	2026-11-02	2026-11-05	3


11. Author

• Name: [Virendra Nakum]
 
