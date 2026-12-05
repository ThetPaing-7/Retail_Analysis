

-- 1. CREATE SCHEMA
CREATE SCHEMA IF NOT EXISTS retail;

SET search_path TO retail;

-- 2. DROP EXISTING TABLES (FOR RESETTING THE DATABASE)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

-- =====================================================
-- TABLE 1: CUSTOMERS
-- =====================================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE NOT NULL,
    customer_segment VARCHAR(20)
);

-- =====================================================
-- TABLE 2: ORDERS
-- =====================================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    sales_channel VARCHAR(20),
    payment_method VARCHAR(30),
    delivered_date DATE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CHECK (order_status IN (
        'Pending',
        'Processing',
        'Shipped',
        'Delivered',
        'Cancelled',
        'Returned'
    )),

    CHECK (
        delivered_date IS NULL
        OR delivered_date >= order_date
    )
);

-- =====================================================
-- TABLE 3: ORDER_ITEMS
-- =====================================================

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    quantity INT NOT NULL,
    discount_percent NUMERIC(5,2) DEFAULT 0,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CHECK (unit_price >= 0),
    CHECK (quantity > 0),
    CHECK (discount_percent BETWEEN 0 AND 100)
);

-- =====================================================
-- INSERT DATA: CUSTOMERS
-- =====================================================

INSERT INTO customers VALUES
(1, 'James', 'Wilson', 'james@email.com', 'New York', 'USA', '2024-11-15', 'Premium'),
(2, 'Sarah', 'Johnson', 'sarah@email.com', 'London', 'UK', '2024-12-02', 'Regular'),
(3, 'Michael', 'Brown', 'michael@email.com', 'Toronto', 'Canada', '2025-01-10', 'Premium'),
(4, 'Emily', 'Davis', 'emily@email.com', 'Sydney', 'Australia', '2025-01-18', 'Regular'),
(5, 'Daniel', 'Miller', 'daniel@email.com', 'New York', 'USA', '2025-01-25', 'VIP'),
(6, 'Olivia', 'Taylor', 'olivia@email.com', 'Manchester', 'UK', '2025-02-03', 'Regular'),
(7, 'William', 'Anderson', 'william@email.com', 'Toronto', 'Canada', '2025-02-12', 'Premium'),
(8, 'Sophia', 'Thomas', 'sophia@email.com', 'Melbourne', 'Australia', '2025-02-20', 'Regular'),
(9, 'Benjamin', 'Moore', 'benjamin@email.com', 'Chicago', 'USA', '2025-03-01', 'VIP'),
(10, 'Isabella', 'Martin', 'isabella@email.com', 'London', 'UK', '2025-03-08', 'Regular'),
(11, 'Lucas', 'Jackson', 'lucas@email.com', 'Vancouver', 'Canada', '2025-03-15', 'Premium'),
(12, 'Mia', 'White', 'mia@email.com', 'Sydney', 'Australia', '2025-03-22', 'Regular'),
(13, 'Henry', 'Harris', 'henry@email.com', 'Boston', 'USA', '2025-04-01', 'Regular'),
(14, 'Charlotte', 'Martin', 'charlotte@email.com', 'Birmingham', 'UK', '2025-04-09', 'Premium'),
(15, 'Alexander', 'Thompson', 'alex@email.com', 'Ottawa', 'Canada', '2025-04-15', 'VIP'),
(16, 'Amelia', 'Garcia', 'amelia@email.com', 'Brisbane', 'Australia', '2025-04-20', 'Regular'),
(17, 'Ethan', 'Martinez', 'ethan@email.com', 'Los Angeles', 'USA', '2025-05-02', 'Premium'),
(18, 'Grace', 'Robinson', 'grace@email.com', 'Leeds', 'UK', '2025-05-10', 'Regular'),
(19, 'Noah', 'Clark', 'noah@email.com', 'Calgary', 'Canada', '2025-05-18', 'Regular'),
(20, 'Ava', 'Lewis', 'ava@email.com', 'Perth', 'Australia', '2025-06-01', 'Regular');

-- =====================================================
-- INSERT DATA: ORDERS
-- =====================================================

INSERT INTO orders VALUES
(1001, 1, '2025-01-05', 'Delivered', 'Website', 'Credit Card', '2025-01-09'),
(1002, 2, '2025-01-08', 'Delivered', 'Mobile App', 'PayPal', '2025-01-12'),
(1003, 3, '2025-01-12', 'Delivered', 'Website', 'Credit Card', '2025-01-17'),
(1004, 5, '2025-01-15', 'Delivered', 'Mobile App', 'Debit Card', '2025-01-19'),
(1005, 1, '2025-01-22', 'Delivered', 'Website', 'Credit Card', '2025-01-27'),
(1006, 4, '2025-01-25', 'Cancelled', 'Mobile App', 'PayPal', NULL),

(1007, 6, '2025-02-02', 'Delivered', 'Website', 'Debit Card', '2025-02-06'),
(1008, 7, '2025-02-05', 'Delivered', 'Mobile App', 'Credit Card', '2025-02-09'),
(1009, 3, '2025-02-10', 'Delivered', 'Website', 'Credit Card', '2025-02-14'),
(1010, 8, '2025-02-14', 'Returned', 'Mobile App', 'PayPal', NULL),
(1011, 9, '2025-02-18', 'Delivered', 'Website', 'Credit Card', '2025-02-22'),
(1012, 2, '2025-02-25', 'Shipped', 'Mobile App', 'PayPal', NULL),

(1013, 10, '2025-03-03', 'Delivered', 'Website', 'Debit Card', '2025-03-07'),
(1014, 11, '2025-03-07', 'Delivered', 'Mobile App', 'Credit Card', '2025-03-11'),
(1015, 5, '2025-03-12', 'Delivered', 'Website', 'Credit Card', '2025-03-16'),
(1016, 12, '2025-03-15', 'Processing', 'Mobile App', 'PayPal', NULL),
(1017, 9, '2025-03-20', 'Delivered', 'Website', 'Credit Card', '2025-03-24'),
(1018, 1, '2025-03-25', 'Delivered', 'Mobile App', 'Debit Card', '2025-03-29'),

(1019, 13, '2025-04-02', 'Delivered', 'Website', 'Credit Card', '2025-04-06'),
(1020, 14, '2025-04-06', 'Delivered', 'Mobile App', 'PayPal', '2025-04-10'),
(1021, 15, '2025-04-10', 'Delivered', 'Website', 'Credit Card', '2025-04-14'),
(1022, 7, '2025-04-14', 'Cancelled', 'Mobile App', 'Debit Card', NULL),
(1023, 11, '2025-04-19', 'Delivered', 'Website', 'Credit Card', '2025-04-23'),
(1024, 3, '2025-04-25', 'Shipped', 'Mobile App', 'PayPal', NULL),

(1025, 16, '2025-05-03', 'Delivered', 'Website', 'Debit Card', '2025-05-07'),
(1026, 17, '2025-05-07', 'Delivered', 'Mobile App', 'Credit Card', '2025-05-11'),
(1027, 18, '2025-05-12', 'Processing', 'Website', 'PayPal', NULL),
(1028, 15, '2025-05-17', 'Delivered', 'Mobile App', 'Credit Card', '2025-05-21'),
(1029, 5, '2025-05-23', 'Delivered', 'Website', 'Credit Card', '2025-05-27'),
(1030, 19, '2025-05-28', 'Pending', 'Mobile App', 'Debit Card', NULL),

(1031, 20, '2025-06-02', 'Delivered', 'Website', 'Credit Card', '2025-06-06'),
(1032, 17, '2025-06-06', 'Delivered', 'Mobile App', 'PayPal', '2025-06-10'),
(1033, 9, '2025-06-11', 'Delivered', 'Website', 'Credit Card', '2025-06-15'),
(1034, 14, '2025-06-17', 'Shipped', 'Mobile App', 'Debit Card', NULL),
(1035, 2, '2025-06-21', 'Delivered', 'Website', 'PayPal', '2025-06-25');

-- =====================================================
-- INSERT DATA: ORDER_ITEMS
-- =====================================================

INSERT INTO order_items VALUES

-- JANUARY
(1, 1001, 'Laptop', 'Electronics', 1200.00, 1, 5),
(2, 1001, 'Wireless Mouse', 'Accessories', 25.00, 2, 0),
(3, 1002, 'Office Chair', 'Furniture', 180.00, 1, 10),
(4, 1003, 'Smartphone', 'Electronics', 850.00, 1, 0),
(5, 1003, 'Phone Case', 'Accessories', 20.00, 2, 0),
(6, 1004, 'Running Shoes', 'Fashion', 95.00, 2, 15),
(7, 1005, 'Laptop', 'Electronics', 1200.00, 1, 10),
(8, 1005, 'Headphones', 'Electronics', 150.00, 1, 5),
(9, 1006, 'Coffee Maker', 'Home Appliances', 75.00, 1, 0),

-- FEBRUARY
(10, 1007, 'Backpack', 'Fashion', 60.00, 2, 0),
(11, 1007, 'Water Bottle', 'Accessories', 15.00, 3, 0),
(12, 1008, 'Smartphone', 'Electronics', 850.00, 1, 5),
(13, 1008, 'Phone Case', 'Accessories', 20.00, 1, 0),
(14, 1009, 'Laptop', 'Electronics', 1200.00, 1, 0),
(15, 1009, 'Wireless Mouse', 'Accessories', 25.00, 1, 0),
(16, 1010, 'Office Chair', 'Furniture', 180.00, 1, 0),
(17, 1011, 'Gaming Monitor', 'Electronics', 320.00, 2, 10),
(18, 1012, 'Desk Lamp', 'Home Appliances', 45.00, 2, 0),

-- MARCH
(19, 1013, 'Running Shoes', 'Fashion', 95.00, 1, 0),
(20, 1013, 'Backpack', 'Fashion', 60.00, 1, 5),
(21, 1014, 'Headphones', 'Electronics', 150.00, 2, 10),
(22, 1015, 'Smartphone', 'Electronics', 850.00, 1, 0),
(23, 1015, 'Phone Case', 'Accessories', 20.00, 2, 0),
(24, 1016, 'Coffee Maker', 'Home Appliances', 75.00, 1, 0),
(25, 1017, 'Gaming Monitor', 'Electronics', 320.00, 1, 5),
(26, 1017, 'Wireless Mouse', 'Accessories', 25.00, 2, 0),
(27, 1018, 'Laptop', 'Electronics', 1200.00, 1, 15),
(28, 1018, 'Office Chair', 'Furniture', 180.00, 1, 10),

-- APRIL
(29, 1019, 'Desk Lamp', 'Home Appliances', 45.00, 2, 0),
(30, 1019, 'Coffee Maker', 'Home Appliances', 75.00, 1, 5),
(31, 1020, 'Smartphone', 'Electronics', 850.00, 1, 10),
(32, 1020, 'Headphones', 'Electronics', 150.00, 1, 0),
(33, 1021, 'Office Chair', 'Furniture', 180.00, 2, 10),
(34, 1022, 'Running Shoes', 'Fashion', 95.00, 1, 0),
(35, 1023, 'Gaming Monitor', 'Electronics', 320.00, 2, 0),
(36, 1023, 'Wireless Mouse', 'Accessories', 25.00, 2, 0),
(37, 1024, 'Laptop', 'Electronics', 1200.00, 1, 5),

-- MAY
(38, 1025, 'Backpack', 'Fashion', 60.00, 2, 10),
(39, 1025, 'Water Bottle', 'Accessories', 15.00, 2, 0),
(40, 1026, 'Smartphone', 'Electronics', 850.00, 1, 5),
(41, 1026, 'Phone Case', 'Accessories', 20.00, 1, 0),
(42, 1027, 'Office Chair', 'Furniture', 180.00, 1, 0),
(43, 1028, 'Laptop', 'Electronics', 1200.00, 1, 10),
(44, 1028, 'Headphones', 'Electronics', 150.00, 1, 5),
(45, 1029, 'Gaming Monitor', 'Electronics', 320.00, 1, 0),
(46, 1029, 'Wireless Mouse', 'Accessories', 25.00, 2, 0),
(47, 1030, 'Coffee Maker', 'Home Appliances', 75.00, 1, 0),

-- JUNE
(48, 1031, 'Running Shoes', 'Fashion', 95.00, 2, 5),
(49, 1031, 'Backpack', 'Fashion', 60.00, 1, 0),
(50, 1032, 'Smartphone', 'Electronics', 850.00, 1, 10),
(51, 1032, 'Headphones', 'Electronics', 150.00, 1, 0),
(52, 1033, 'Laptop', 'Electronics', 1200.00, 1, 5),
(53, 1033, 'Wireless Mouse', 'Accessories', 25.00, 2, 0),
(54, 1034, 'Office Chair', 'Furniture', 180.00, 1, 5),
(55, 1034, 'Desk Lamp', 'Home Appliances', 45.00, 2, 0),
(56, 1035, 'Gaming Monitor', 'Electronics', 320.00, 1, 10),
(57, 1035, 'Phone Case', 'Accessories', 20.00, 3, 0);




