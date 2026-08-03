CREATE DATABASE canteen_db;

USE canteen_db;
CREATE TABLE menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    available ENUM('Yes','No') DEFAULT 'Yes'
);

USE canteen_db;

CREATE TABLE sales (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    total_items INT NOT NULL,
    grand_total DECIMAL(10,2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

drop table admins;

use canteen_db;
create table admins (
    username varchar(50),
    password varchar(50)
);

insert into admins(username, password)
values
('Harsh', 'harsh123'),
('Manager', 'pass456');

ALTER TABLE sales MODIFY order_id INT AUTO_INCREMENT;
ALTER TABLE sales MODIFY order_date DATETIME DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE sales ADD COLUMN items_ordered VARCHAR(255) AFTER customer_name;


ALTER TABLE sales ADD COLUMN status VARCHAR(50) DEFAULT 'Pending';

ALTER TABLE sales ADD COLUMN order_date DATETIME DEFAULT CURRENT_TIMESTAMP AFTER order_id;

INSERT INTO sales (order_date, customer_name, items_ordered, total_items, grand_total, status) 
VALUES 
('2026-08-01 12:00:00', 'Past Customer 1', 'Burger (x1)', 1, 250.00, 'Paid'),
('2026-08-02 14:30:00', 'Past Customer 2', 'Pizza (x1)', 1, 500.00, 'Paid'),
('2026-08-04 09:15:00', 'Future Customer 3', 'Coffee (x2)', 2, 120.00, 'Paid');

select * from admins;