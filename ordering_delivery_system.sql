create database ordering_delivery_system;


create table customers_(
 customer_id int primary key ,
 first_name varchar(50) not null,
 last_name varchar(50),
 phone_number varchar(50),
 email varchar(50) unique,

);


 create table drivers_(
driver_id int primary key,
first_name varchar(50) not null,
last_name varchar(50),
phone_number varchar(50)
);

create table addresses_ (
address_id int primary key,
customer_id int ,
city varchar(50),
streat varchar (50),
building_number int

);



create table restaurant_(
restaurant_id int primary key,
restaurant_name varchar (50),
restaurant_phone_number varchar(50)

);

create table items_(
item_id int primary key,
item_name varchar(50),
price decimal (10,2),
restaurant_id INT
);



create table orders_(
 order_id int primary key,
 order_date date,
 payment_status varchar(50),
 customer_id int ,
 address_id int ,
 driver_id int, 
 restaurant_id INT
);

CREATE TABLE order_items_ (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders_(order_id),
    FOREIGN KEY (item_id) REFERENCES items_(item_id)
);

alter table items_
add FOREIGN KEY (restaurant_id) REFERENCES restaurant_(restaurant_id);


alter table addresses_
add	FOREIGN KEY (customer_id) REFERENCES customers_ (customer_id);


alter table orders_
add FOREIGN KEY (driver_id) REFERENCES  drivers_ (driver_id), 
FOREIGN KEY (customer_id) REFERENCES  customers_(customer_id), 
FOREIGN KEY (address_id) REFERENCES  addresses_ (address_id),
FOREIGN KEY (restaurant_id)  REFERENCES restaurant_(restaurant_id);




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
(address_id, customer_id, city, streat, building_number)
VALUES
(1, 1, 'Amman', 'University Street', 10),
(2, 2, 'Irbid', 'Al-Hassan Street', 20),
(3, 3, 'Amman', 'Mecca Street', 30),
(4, 4, 'Zarqa', 'King Abdullah Street', 40);


INSERT INTO restaurant_
(restaurant_id, restaurant_name, restaurant_phone_number)
VALUES
(1, 'Pizza House', '0781511111'),
(2, 'Burger King' ,'0782232222'),
(3, 'Healthy Food', '0783333233'),
(4, 'Italian Kitchen', '0784441444');


INSERT INTO items_
(item_id, item_name, price, restaurant_id)
VALUES
(1, 'Margherita Pizza', 5.50, 1),
(2, 'Cheese Burger', 4.00, 2),
(3, 'Chicken Salad', 3.75, 3),
(4, 'Pasta Alfredo', 6.00, 4);


INSERT INTO items_
(item_id, item_name, price, restaurant_id)
VALUES
(5, 'smashi burger ', 5.00, 2),
(6, 'Mansaf ', 8.00, 3);


INSERT INTO orders_
(order_id, order_date, payment_status,
customer_id, address_id, driver_id, restaurant_id)
VALUES
(1, '2026-12-01', 'Paid', 1, 1, 1, 1),
(2, '2026-12-02', 'Pending', 2, 2, 2, 2),
(3, '2026-12-03', 'Paid', 3, 3, 3, 3),
(4, '2026-12-04', 'Paid', 4, 4, 4, 4);

INSERT INTO order_items_
(order_item_id, order_id, item_id, quantity)
VALUES
(1, 1, 1, 2),
(2, 2, 2, 1),
(3, 3, 3, 3),
(4, 4, 4, 1);


select * from customers_;
select * from restaurant_;
select * from orders_;
select * from drivers_;
select * from items_;
select * from order_items_;
select * from addresses_;

--task solution
--1)
SELECT customers_.first_name + customers_.last_name as coustomer_name ,COUNT (orders_.order_id ) AS number_of_order
FROM customers_
LEFT JOIN orders_
ON customers_.customer_id =  orders_.customer_id
GROUP BY customers_.first_name, customers_.last_name
ORDER BY number_of_order DESC;

--2)


SELECT customers_.first_name + customers_.last_name as coustomer_name 
FROM customers_
INNER JOIN orders_
ON customers_.customer_id =  orders_.customer_id
GROUP BY customers_.first_name, customers_.last_name
HAVING COUNT (orders_.order_id ) >  3;


--3)

SELECT customers_.first_name + customers_.last_name as coustomer_name ,  SUM(price * quantity) as total_paid_amount
FROM customers_
JOIN orders_
ON customers_.customer_id =  orders_.customer_id-- ok

JOIN  order_items_
ON orders_.order_id =  order_items_.order_id--ok

JOIN  items_
ON order_items_.item_id = items_.item_id 

GROUP BY customers_.first_name, customers_.last_name
HAVING SUM(price * quantity) >50  ;


select * from items_;
select * from orders_;

select * from order_items_;
select * from customers_;


--4)
SELECT items_.item_name, SUM(quantity) as total_quantity_sold
FROM items_ 
JOIN order_items_
ON items_.item_id =  order_items_.item_id
GROUP BY items_.item_name ;



/*
--1)
SELECT order_id, SUM(price * quantity) AS total_price
FROM order_items_ oi
JOIN items_ i
ON oi.item_id = i.item_id
GROUP BY order_id
HAVING SUM(price * quantity) > (
    SELECT AVG(price)
    FROM items_
);


--2)
select * from items_;

SELECT item_name, price
FROM items_
WHERE price = (
    SELECT MAX(price)
    FROM items_
);

--3)
SELECT first_name, last_name
FROM customers_
WHERE customer_id IN (
    SELECT customer_id
    FROM orders_
    WHERE order_date = (
        SELECT MAX(order_date)
        FROM orders_
    )
);


--4)
SELECT restaurant_name
FROM restaurant_
WHERE restaurant_id IN (
    SELECT restaurant_id
    FROM orders_
);


SELECT TOP 4 restaurant_name
FROM restaurant_ r
JOIN orders_ o
ON r.restaurant_id = o.restaurant_id;


--5)

SELECT DISTINCT first_name, last_name
FROM customers_;


SELECT DISTINCT TOP 3 PERCENT first_name, last_name
FROM customers_;


--6)
SELECT item_name
FROM items_
WHERE item_id NOT IN (
    SELECT item_id
    FROM order_items_
);


SELECT TOP 3 PERCENT item_name
FROM items_
WHERE item_id NOT IN (
    SELECT item_id
    FROM order_items_
);

--7)
SELECT first_name, last_name, order_id
FROM customers_ c
LEFT JOIN orders_ o
ON c.customer_id = o.customer_id;




SELECT TOP 4 PERCENT first_name, last_name, order_id
FROM customers_ c
LEFT JOIN orders_ o
ON c.customer_id = o.customer_id;


--8)
SELECT first_name, last_name, order_id
FROM customers_ c
INNER JOIN orders_ o
ON c.customer_id = o.customer_id;




SELECT TOP 3 PERCENT first_name, last_name, order_id
FROM customers_ c
INNER JOIN orders_ o
ON c.customer_id = o.customer_id;

--9)

SELECT item_name
FROM items_ i
LEFT JOIN order_items_ oi
ON i.item_id = oi.item_id
WHERE oi.item_id IS NULL;



SELECT TOP 3 PERCENT item_name
FROM items_ i
LEFT JOIN order_items_ oi
ON i.item_id = oi.item_id
WHERE oi.item_id IS NULL;

*/


