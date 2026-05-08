CREATE DATABASE IF NOT EXISTS sales_management_system;
USE sales_management_system;
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender TINYINT NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL
);
CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE IF NOT EXISTS order_details (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    order_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers (full_name, dob, gender, email, phone_number) 
VALUES
('Nguyen Van A','1985-10-04',1,'a@gmail.com','0111111111'),
('Tran Van B','1985-05-06',0,'b@gmail.com','0222222222'),
('Tran Van C','1985-04-07',0,'c@gmail.com','023456789'),
('Tran Van D','1985-03-09',0,'d@gmail.com','0222222227'),
('Tran Van E','1985-02-10',0,'e@gmail.com','0222222224');

INSERT INTO categories(category_name)
VALUES
('Dien tu'),
('Thoi trang'),
('Gia dung'),
('Sach'),
('The thao');

INSERT INTO products(category_id, product_name, product_price)
VALUES
(1, 'Laptop Dell', 22000000),
(1, 'iPhone 15', 28000000),
(2, 'Ao Hoodie', 450000),
(3, 'Noi chien khong dau', 1800000),
(4, 'Sach SQL Co Ban', 120000),
(5, 'Giay Adidas', 2500000);

select * from products;

INSERT INTO orders(customer_id, order_date)
VALUES
(1, '2025-05-01'),
(2, '2025-05-02'),
(3, '2025-05-03'),
(4, '2025-05-04'),
(5, '2025-05-05');

select * from orders;

INSERT INTO order_details (order_id, product_id, quantity, order_price)
VALUES
(1, 1, 1, 22000000),
(1, 5, 2, 5000000),
(2, 2, 1, 28000000),
(3, 3, 3, 1350000),
(4, 4, 2, 240000),
(5, 6, 1, 2500000);

SELECT * FROM products WHERE product_id = 2;

UPDATE products SET product_price = 25000000 
WHERE product_id = 2;

SELECT * FROM customers;
SELECT * FROM order_details;

UPDATE customers SET email = 'vand@gmail.com' 
WHERE customer_id = 2;

SELECT * 
FROM orders o 
INNER JOIN order_details od ON od.order_id = o.order_id;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM order_details WHERE order_price < 0;

-- 1. Lấy danh sách khách hàng gồm họ tên, email và sử dụng 
-- câu lệnh CASE để hiển thị giới tính dưới dạng văn bản 
-- ('Nam' hoặc 'Nữ'). Sử dụng AS để đặt lại tên cột.
SELECT * FROM customers;

SELECT full_name, email, 
	   CASE WHEN gender = 1 THEN 'NAM' ELSE 'NỮ' END AS 'gender'
FROM customers;

-- các câu còn lại về nhà làm tiếp




















