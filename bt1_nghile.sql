-- Tạo Cơ sở dữ liệu
CREATE DATABASE MiniMart;
USE MiniMart;

-- 1. Tạo bảng Khách hàng
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal' 
);

-- 2. Tạo bảng Sản phẩm
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0 
);

-- 3. Tạo bảng Đơn hàng
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id) 
);

-- 4. Tạo bảng Chi tiết đơn hàng
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Thêm 7 khách hàng (>= 2 VIP, Khách ID 6 & 7 chưa từng mua hàng)
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Hanoi', 'VIP'),
('Tran Thi B', '0902222222', 'HCM', 'VIP'),
('Le Van C', '0903333333', 'Da Nang', 'Normal'),
('Pham Thi D', '0904444444', 'Hue', 'Normal'),
('Hoang Van E', '0905555555', 'Hanoi', 'Normal'),
('Vu Thi F', '0906666666', 'Hai Phong', 'Normal'),
('Dang Van G', '0907777777', 'Can Tho', 'VIP');

-- Thêm 10 sản phẩm (3 danh mục, SP ID 5 có stock = 0)
INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola', 'Do uong', 10.00, 50),
('Pepsi', 'Do uong', 10.00, 40),
('Bia 333', 'Do uong', 15.00, 100),
('Bim bim Oishi', 'Do an vat', 5.00, 20),
('Banh mi Thit', 'Do an vat', 15.00, 0),
('Xuc xich', 'Do an vat', 12.00, 30),
('Nuoc rua chen', 'Do gia dung', 25.00, 15),
('Bot giat Omo', 'Do gia dung', 45.00, 25),
('Khan giay', 'Do gia dung', 10.00, 60),
('Sua tuoi TH', 'Do uong', 8.00, 80);

-- Thêm 5 đơn hàng (Đơn ID 2 bị hủy)
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'completed'),
(1, '2026-04-22', 'cancelled'),
(2, '2026-04-25', 'completed'),
(3, '2026-04-26', 'completed'),
(4, '2026-04-27', 'completed');

-- Thêm 12 chi tiết đơn hàng (Mỗi đơn 2-3 sản phẩm)
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 20.00), 
(1, 4, 1, 5.00),  
(1, 7, 1, 25.00), 
(2, 2, 5, 50.00), 
(2, 10, 2, 16.00),
(3, 8, 1, 45.00), 
(3, 9, 3, 30.00), 
(4, 3, 10, 150.00),
(4, 6, 5, 60.00), 
(5, 1, 1, 10.00), 
(5, 2, 2, 20.00), 
(5, 4, 3, 15.00); 

-- Trừ 5 đơn vị tồn kho của sản phẩm ID 1
UPDATE products
SET stock = stock - 5
WHERE id = 1;