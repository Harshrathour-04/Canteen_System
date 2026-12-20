CREATE DATABASE IF NOT EXISTS canteen_db;
USE canteen_db;

DESCRIBE sales;

USE canteen_db;
ALTER TABLE sales ADD COLUMN status VARCHAR(20) DEFAULT 'Pending' AFTER grand_total;

CREATE TABLE IF NOT EXISTS menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    available ENUM('Yes','No') DEFAULT 'Yes'
);

CREATE TABLE IF NOT EXISTS sales (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    total_items INT NOT NULL,
    grand_total DECIMAL(10,2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS admins;

CREATE TABLE IF NOT EXISTS admins (
    username VARCHAR(10) UNIQUE,
    password VARCHAR(10) NOT NULL
);

INSERT INTO admins (username, password)
VALUES ('harsh', 'harsh');

INSERT INTO admins (username, password)
VALUES ('Manager', 'pass123');

update canteen_db.admins
set password = 'harsh123'
where username = 'harsh';

USE canteen_db;
ALTER TABLE sales ADD COLUMN items_ordered TEXT;