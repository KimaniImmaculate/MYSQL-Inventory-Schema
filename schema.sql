-- 1. Create the database
CREATE DATABASE sawmill_inventory;
USE sawmill_inventory;

-- 2. Tables

-- Employees (Those who manage orders)
CREATE TABLE employees (
employee_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
role VARCHAR(50) NOT NULL,
phone VARCHAR(20) UNIQUE
);

-- Suppliers 
CREATE TABLE suppliers(
supplier_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
phone VARCHAR(20),
address VARCHAR(150)
);

-- Categories (For product grouping)
CREATE TABLE categories(
category_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL UNIQUE
);

-- Products
CREATE TABLE products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
unit VARCHAR(20) NOT NULL,
price DECIMAL(10,2) NOT NULL,
supplier_id INT,
category_id INT,
FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Inventory 
CREATE TABLE inventory(
inventory_id INT AUTO_INCREMENT PRIMARY KEY,
product_id INT NOT NULL,
quantity DECIMAL(10,2) NOT NULL,
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Inventory Movements
CREATE TABLE inventory_movements(
movement_id INT AUTO_INCREMENT PRIMARY KEY,
product_id INT NOT NULL,
employee_id INT NOT NULL,
movement_type ENUM('IN', 'OUT') NOT NULL, 
quantity DECIMAL(10,2) NOT NULL,
movement_date DATE NOT NULL,
FOREIGN KEY (product_id) REFERENCES products(product_id),
FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Customers 
CREATE TABLE customers(
customer_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
phone VARCHAR(20),
address VARCHAR(150)
);

-- Orders
CREATE TABLE orders(
order_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT NOT NULL,
employee_id INT,
order_date DATE NOT NULL, 
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Order Items 
CREATE TABLE order_items(
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity DECIMAL(10,2) NOT NULL, 
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Payments
CREATE TABLE payments(
payment_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
amount DECIMAL(10,2) NOT NULL,
payment_date DATE NOT NULL,
method ENUM('CASH', 'MPESA', 'BANK') NOT NULL,
FOREIGN KEY(order_id) REFERENCES orders(order_id)
);