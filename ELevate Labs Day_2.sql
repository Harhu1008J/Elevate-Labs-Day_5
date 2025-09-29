USE ecommerce_db;

-- 1. INSERT DATA

INSERT INTO users (name, email, phone) VALUES
('Alice Johnson', 'alice@example.com', '9876543210'),
('Bob Smith', 'bob@example.com', NULL),   
('Charlie Brown', 'charlie@example.com', '9998887777');

INSERT INTO categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Books');

INSERT INTO products (name, price, stock, category_id) VALUES
('Smartphone', 15000.00, 50, 1), 
('Laptop', 55000.00, 20, 1),
('T-Shirt', 500.00, 100, 2),     
('Novel', 300.00, 200, 3);       

INSERT INTO orders (user_id, status) VALUES
(1, 'Pending'),
(2, 'Shipped'),
(3, DEFAULT);   

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 15000.00),  
(1, 3, 1, 500.00),    
(2, 2, 1, 55000.00),  
(3, 4, 3, 300.00);    

INSERT INTO payments (order_id, amount, method, status) VALUES
(1, 30500.00, 'Credit Card', 'Success'),
(2, 55000.00, 'UPI', 'Success'),
(3, 900.00, NULL, 'Pending');  

-- 2. UPDATE DATA

UPDATE products
SET stock = stock - 2
WHERE product_id = 1;

UPDATE users
SET phone = '8887776666'
WHERE user_id = 2;

UPDATE orders
SET status = 'Shipped'
WHERE order_id = 1;

-- 3. DELETE DATA

DELETE FROM products
WHERE product_id = 3;  

DELETE FROM orders
WHERE order_id = 3;


-- 4. CHECK CLEAN DATA

SELECT * FROM users;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;
