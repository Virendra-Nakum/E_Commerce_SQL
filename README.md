# 🛒 E-Commerce Database Project
### A beginner-friendly MySQL project for managing products, customers, orders, payments, and shipping.

---

## 📖 Project Overview
This project builds a relational database for a small e-commerce store.
It stores product categories, products, customers, orders, order items, payment details, and shipping information.
The SQL script creates the database, creates tables with primary and foreign keys, inserts sample data, and runs analysis queries.
The project is designed for practicing MySQL database design and data analysis.
The database is named `E_Commerce`.

---

## 🧩 Projects Included
**E-Commerce Database Setup** — creates the database and its related tables.
**Sample Store Data** — adds example categories, products, customers, orders, payments, and shipments.
**SQL Query Practice** — demonstrates these topics:
- 🧱 Creating tables and linking them with foreign keys
- 📝 Inserting, updating, and deleting records
- 🔎 Filtering, sorting, and limiting query results
- ➕ Using SQL operators and conditions
- 📊 Grouping records and using aggregate functions
- 🔗 Joining related tables
- 🧩 Writing subqueries
- 📅 Working with dates and time functions
- 🔤 Cleaning and changing text values
- 📈 Using window functions and ranking
- 🏷️ Categorizing results with `CASE`

---

### Entity-Relationship Diagram (ERD)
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

## 🛠️ Technologies Used
- **MySQL** — database management system used to create and query the database.
- **SQL** — language used for table definitions, sample data, and analysis.
- **MySQL Workbench** — recommended graphical application for running the script.
- **MySQL Command Line Client** — an alternative way to run SQL statements.
MySQL 8.0 or later is recommended because the script uses window functions such as `RANK()` and `SUM() OVER`.

---

## 📦 Installation & Requirements
Before running the project, install:
- MySQL Server.
- MySQL Workbench or the MySQL Command Line Client.
- MySQL 8.0 or later for window function queries.
- The project SQL file saved as `main.sql`.
You need permission to create a database in your MySQL server.

> ⚠️ The script uses `CREATE DATABASE IF NOT EXISTS E_Commerce`. It will keep an existing database with that name. If the tables already exist, table creation can fail; use a fresh database or remove the existing tables before rerunning the setup.

---

## ▶️ How to Run the Project
### Using MySQL Workbench
- Start MySQL Workbench and connect to your server.
- Open the `main.sql` file.
- Run the script from the beginning.
- Check the output panel for errors.
- Review each query result after the sample data is inserted.

### Using the MySQL Command Line
- Open a terminal and connect to your MySQL server.
- Select and execute the contents of `main.sql`.
- The script creates and selects the `E_Commerce` database.
- Run individual query sections again when you want to study their results.

### Suggested Learning Steps
- Start with the `CREATE TABLE` statements and identify each primary key.
- Follow the foreign keys to understand how the tables relate.
- Review the sample `INSERT` statements.
- Run simple `SELECT` queries before exploring joins and subqueries.
- Change a filter or sort order and compare the output.

---

## 🗃️ Project Structure
Save the SQL script and this README with the filenames shown here:
```text 
├── README.md 
├── main.sql  
└── output.txt 
```
The SQL was provided as pasted text rather than a separate `.sql` file.
Save that script as **`main.sql`** so its filename matches these instructions.
Keep both files together in the same project folder.

---

## ✨ Key Features
- Seven related tables: `Categories`, `Products`, `Customers`, `Orders`, `Order_Items`, `Payments`, and `Shipping`.
- Primary keys identify rows, and foreign keys connect related records.
- Sample data includes ten categories, ten products, ten customers, and ten orders.
- Product and category analysis using joins and grouping.
- Customer spending and order analysis using aggregates and subqueries.
- Payment, order, and shipping details can be viewed together through joins.
- Date queries use `DATE_SUB`, `MONTH`, `MONTHNAME`, `DATEDIFF`, and `DATE_FORMAT`.
- Text queries use `UPPER`, `TRIM`, `NULLIF`, and `COALESCE`.
- Window queries demonstrate spending rank, monthly cumulative revenue, and running order totals.
- `CASE` examples assign customer loyalty levels and product labels.

---

## 🎯 Learning Outcomes
By working through this project, a beginner can practice how to:
- Create and select a MySQL database.
- Define tables with columns, data types, and constraints.
- Use primary keys and foreign keys to model relationships.
- Insert and update sample records.
- Delete records using conditions and subqueries.
- Filter and sort rows with `WHERE`, `ORDER BY`, and `LIMIT`.
- Combine tables with `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Group data and calculate sums, averages, and counts.
- Use subqueries to find customers and products based on conditions.
- Format dates and clean text values.
- Calculate rankings and running totals with window functions.
- Use `CASE` to create category labels from values.

---

## ℹ️ Useful Project Information
- **Database name:** `E_Commerce`.
- **SQL file name for this project:** `main.sql`.
- **Tables:** Categories, Products, Customers, Orders, Order_Items, Payments, and Shipping.
- **Relationships:** A category can have many products; a customer can have many orders; an order can have order items, payment information, and shipping information.
- The script updates product 10's `stock_quantity` to `45000`. Check whether this value is intentional before running the update.
- A delete query removes payment rows for orders older than one month from the current date. Check the date condition and consider backing up data before rerunning that part.
- The sample data has ten orders, so some higher thresholds in the product and customer `CASE` categories may never appear.
- Query outputs depend on the data and the date when the script is run.

---

## 👤 Author Details
- ** Virendra Nakum **
 
