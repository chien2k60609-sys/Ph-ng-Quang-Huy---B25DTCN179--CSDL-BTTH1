CREATE DATABASE btth1;
USE btth1;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) CHECK(price > 0),
    stock INT CHECK(stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK(quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902', 'Ha Noi', 'Normal'),
('Le Van C', '0903', 'HCM', 'VIP'),
('Pham Thi D', '0904', 'Da Nang', 'Normal'),
('Hoang Van E', '0905', 'Ha Noi', 'Normal'),
('Do Thi F', '0906', 'Hai Phong', 'Normal'),
('Bui Van G', '0907', 'Hue', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Iphone 15', 'Electronics', 20000000, 10),
('Samsung TV', 'Electronics', 15000000, 5),
('Laptop Dell', 'Electronics', 18000000, 3),
('Milk', 'Food', 30000, 50),
('Bread', 'Food', 20000, 0),
('Apple', 'Food', 40000, 100),
('Shampoo', 'Personal Care', 80000, 20),
('Soap', 'Personal Care', 15000, 40),
('Toothpaste', 'Personal Care', 30000, 25),
('Orange Juice', 'Food', 50000, 60);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,1,20000000),
(1,4,2,60000),
(2,2,1,15000000),
(2,5,1,20000),
(2,6,3,120000),
(3,3,1,18000000),
(3,7,2,160000),
(4,8,2,30000),
(4,9,1,30000),
(4,10,2,100000),
(5,1,2,40000000),
(5,6,1,40000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;