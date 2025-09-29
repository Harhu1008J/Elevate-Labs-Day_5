use ecommerce_db;

-- 1. INNER JOIN: Users with Orders

SELECT 
    u.user_id, u.name, o.order_id, o.status
FROM 
    users u
INNER JOIN 
    orders o ON u.user_id = o.user_id;


-- 2. LEFT JOIN: All Users and their Orders (if any)

SELECT 
    u.user_id, u.name, o.order_id, o.status
FROM 
    users u
LEFT JOIN 
    orders o ON u.user_id = o.user_id;


-- 3. RIGHT JOIN: All Orders and their Users (MySQL only)

SELECT 
    u.user_id, u.name, o.order_id, o.status
FROM 
    users u
RIGHT JOIN 
    orders o ON u.user_id = o.user_id;


-- 4. FULL OUTER JOIN: All Users and Orders (simulate with UNION)

SELECT 
    u.user_id, u.name, o.order_id, o.status
FROM 
    users u
LEFT JOIN 
    orders o ON u.user_id = o.user_id

UNION

SELECT 
    u.user_id, u.name, o.order_id, o.status
FROM 
    orders o
LEFT JOIN 
    users u ON u.user_id = o.user_id;


-- 5. INNER JOIN: Orders with Payments

SELECT 
    o.order_id, o.status, p.amount, p.method
FROM 
    orders o
INNER JOIN 
    payments p ON o.order_id = p.order_id;


-- 6. LEFT JOIN: Orders and Payment Info (if any)

SELECT 
    o.order_id, o.status, p.payment_id, p.amount
FROM 
    orders o
LEFT JOIN 
    payments p ON o.order_id = p.order_id;


-- 7. Products with Categories (INNER JOIN)

SELECT 
    p.product_id, p.name AS product_name, c.category_name
FROM 
    products p
INNER JOIN 
    categories c ON p.category_id = c.category_id;


-- 8. LEFT JOIN: Products and Categories (even if category is missing)

SELECT 
    p.product_id, p.name AS product_name, c.category_name
FROM 
    products p
LEFT JOIN 
    categories c ON p.category_id = c.category_id;


-- 9. Orders with Order Items and Product Details (Multi-table JOIN)

SELECT 
    o.order_id, u.name AS customer, p.name AS product_name, oi.quantity, oi.price
FROM 
    orders o
JOIN 
    users u ON o.user_id = u.user_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id;


-- 10. Products with or without Orders (LEFT JOIN)

SELECT 
    p.product_id, p.name AS product_name, oi.order_id, oi.quantity
FROM 
    products p
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id;