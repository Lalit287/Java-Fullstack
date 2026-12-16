CREATE DATABASE food_del_db;

USE food_del_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    cusotmer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    RESTURANT_NAME VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id)
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    qunatity INT NOT NULL,

    PRIMARY KEY (order_id, item_id),

    CONSTRAINT fk_orderitems_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_orderotems_item
        FOREIGN KEY (item_id)
        REFERENCES menu_items(item_id)
);

CREATE TABLE payments (
    payement_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(40) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- 1. Customers
INSERT INTO customers (customer_id, cusotmer_name, phone, city) VALUES
(1, 'Aarav Sharma', '9876543210', 'Hyderabad'),
(2, 'Priya Reddy',  '9876543211', 'Chennai'),
(3, 'Rahul Verma',  '9876543212', 'Bangalore'),
(4, 'Sneha Iyer',   '9876543213', 'Chennai'),
(5, 'Kiran Kumar',  '9876543214', 'Hyderabad');

-- 2. Restaurants
INSERT INTO restaurants (restaurant_id, RESTURANT_NAME, city) VALUES
(1, 'Biryani House', 'Hyderabad'),
(2, 'Dosa Corner',   'Chennai'),
(3, 'Pizza Point',   'Bangalore'),
(4, 'Spice Villa',   'Hyderabad');

-- 3. Menu items
INSERT INTO menu_items (item_id, restaurant_id, item_name, price) VALUES
(1, 1, 'Chicken Biryani',      250.00),
(2, 1, 'Veg Biryani',          180.00),
(3, 2, 'Masala Dosa',           90.00),
(4, 2, 'Idli Sambar',           60.00),
(5, 3, 'Margherita Pizza',     299.00),
(6, 3, 'Garlic Bread',         149.00),
(7, 4, 'Paneer Butter Masala', 220.00),
(8, 4, 'Butter Naan',           45.00);

-- 4. Orders
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, status, total_amount) VALUES
(1, 1, 1, '2026-12-01', 'Delivered', 680.00),
(2, 2, 2, '2026-12-02', 'Delivered', 240.00),
(3, 3, 3, '2026-12-05', 'Delivered', 597.00),
(4, 4, 2, '2026-12-08', 'Cancelled',  90.00),
(5, 5, 4, '2026-12-10', 'Delivered', 400.00),
(6, 1, 4, '2026-12-15', 'Preparing', 575.00);

-- 5. Order items
INSERT INTO order_items (order_id, item_id, qunatity) VALUES
(1, 1, 2), (1, 2, 1),
(2, 3, 2), (2, 4, 1),
(3, 5, 1), (3, 6, 2),
(4, 3, 1),
(5, 7, 1), (5, 8, 4),
(6, 7, 2), (6, 8, 3);

-- 6. Payments
INSERT INTO payments (payement_id, order_id, payment_method, payment_status, amount) VALUES
(1, 1, 'UPI',  'Paid',     680.00),
(2, 2, 'Cash', 'Paid',     240.00),
(3, 3, 'Card', 'Paid',     597.00),
(4, 4, 'UPI',  'Refunded',  90.00),
(5, 5, 'Cash', 'Paid',     400.00),
(6, 6, 'Cash', 'Pending',  575.00);

-- Check the data
SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM menu_items;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;
