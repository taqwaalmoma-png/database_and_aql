create database  first_task_database;


CREATE TABLE customers_ (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    phone_number VARCHAR(50),
    email VARCHAR(50) UNIQUE
);



CREATE TABLE drivers_ (
    driver_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(50)
);



CREATE TABLE addresses_ (
    address_id INT PRIMARY KEY,
    customer_id INT,
    city VARCHAR(50),
    street VARCHAR(50),
    building_number INT,

    FOREIGN KEY (customer_id)
    REFERENCES customers_(customer_id)
);



CREATE TABLE restaurant_ (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50)
);



CREATE TABLE items_ (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    price DECIMAL(10,2),
    restaurant_id INT,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurant_(restaurant_id)
);

CREATE TABLE orders_ (
    order_id INT PRIMARY KEY,
    order_date DATE,
    payment_status VARCHAR(50),
    customer_id INT,
    address_id INT,
    driver_id INT,
    restaurant_id INT,

    FOREIGN KEY (customer_id)
    REFERENCES customers_(customer_id),

    FOREIGN KEY (address_id)
    REFERENCES addresses_(address_id),

    FOREIGN KEY (driver_id)
    REFERENCES drivers_(driver_id),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurant_(restaurant_id)
);




INSERT INTO customers_
(customer_id, first_name, last_name, phone_number, email)
VALUES
(1, 'Ahmad', 'Ali', '0791111111', 'ahmad@gmail.com'),
(2, 'Sara', 'Khaled', '0792222222', 'sara@gmail.com'),
(3, 'Omar', 'Hassan', '0793333333', 'omar@gmail.com'),
(4, 'Lina', 'Mohammad', '0794444444', 'lina@gmail.com');


INSERT INTO drivers_
(driver_id, first_name, last_name, phone_number)
VALUES
(1, 'Khaled', 'Ahmad', '0781111111'),
(2, 'Yazan', 'Omar', '0782222222'),
(3, 'Sami', 'Ali', '0783333333'),
(4, 'Rami', 'Hasan', '0784444444');



INSERT INTO addresses_
(address_id, customer_id, city, street, building_number)
VALUES
(1, 1, 'Amman', 'University Street', 10),
(2, 2, 'Irbid', 'Al-Hassan Street', 20),
(3, 3, 'Amman', 'Mecca Street', 30),
(4, 4, 'Zarqa', 'King Abdullah Street', 40);


INSERT INTO restaurant_
(restaurant_id, restaurant_name)
VALUES
(1, 'Pizza House'),
(2, 'Burger King'),
(3, 'Healthy Food'),
(4, 'Italian Kitchen');


INSERT INTO items_
(item_id, item_name, price, restaurant_id)
VALUES
(1, 'Margherita Pizza', 5.50, 1),
(2, 'Cheese Burger', 4.00, 2),
(3, 'Chicken Salad', 3.75, 3),
(4, 'Pasta Alfredo', 6.00, 4);


INSERT INTO orders_
(order_id, order_date, payment_status,
 customer_id, address_id, driver_id, restaurant_id)
VALUES
(1, '2026-12-01', 'Paid', 1, 1, 1, 1),
(2, '2026-12-02', 'Pending', 2, 2, 2, 2),
(3, '2026-12-03', 'Paid', 3, 3, 3, 3),
(4, '2026-12-04', 'Paid', 4, 4, 4, 4);


SELECT * FROM customers_;
SELECT * FROM restaurant_;
SELECT * FROM orders_;
SELECT * FROM drivers_;
SELECT * FROM items_;
SELECT * FROM addresses_;
