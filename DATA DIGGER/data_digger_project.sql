CREATE DATABASE DataDigger;
USE DataDigger;


CREATE TABLE customers
(cst_id INT PRIMARY KEY,
name VARCHAR(30),
email VARCHAR(30),
address VARCHAR(200));

INSERT INTO customers
(cst_id, name, email, address)
VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Rahul', 'rahul@gmail.com', 'Surat'),
(3, 'Priya', 'priya@gmail.com', 'Rajkot'),
(4, 'John', 'john@gmail.com', 'Mumbai'),
(5, 'Alice', 'alice2@gmail.com', 'Junagadh');

select * from customers;

UPDATE customers
SET address ='vadodra'
WHERE cst_id = 1;

DELETE FROM customers
WHERE cst_id =5;

SELECT * FROM customers
WHERE name ='Alice';

SELECT * FROM customers;








CREATE TABLE orders
(order_id INT PRIMARY KEY, 
cst_id INT,
order_date DATE,
totalamount DECIMAL(10,2),
FOREIGN KEY(cst_id)
REFERENCES customers(cst_id));

INSERT INTO Orders
(order_id, cst_id, order_date, totalamount)
VALUES
(101, 1, CURDATE(), 125000),
(102, 2, CURDATE() - INTERVAL 5 DAY, 3600),
(103, 3, CURDATE() - INTERVAL 10 DAY, 55000),
(104, 4, CURDATE() - INTERVAL 40 DAY, 1600),
(105, 1, CURDATE() - INTERVAL 2 DAY, 1000);


SELECT * from orders
WHERE cst_id = 1;

UPDATE orders
SET totalamount=130000
WHERE order_id =101;

DELETE FROM orders
WHERE order_id=105;

SELECT * FROM orders 
WHERE order_date BETWEEN
CURDATE() - INTERVAL 30 DAY AND CURDATE();

SELECT
MAX(totalamount) as highest_amount,
MIN(totalamount) as lowest_amount,
AVG(totalamount) as avrg_amount
from orders;














CREATE TABLE products
(product_id INT PRIMARY KEY,
product_name VARCHAR(100),
price DECIMAL(10,2),
stock INT);

INSERT INTO Products
(product_id, product_name, price, stock)
VALUES
(1, 'Laptop', 55000, 10),
(2, 'Mobile', 15000, 20),
(3, 'Headphones', 1200, 15),
(4, 'Keyboard', 800, 25),
(5, 'Mouse', 500, 0);

SELECT * FROM products ORDER BY price DESC;

UPDATE products
SET price=180000
WHERE product_id =2;

DELETE from products
WHERE stock=0;

select * from products
WHERE price BETWEEN 500 AND 2000;

SELECT * FROM products
WHERE price = (select MIN(price) FROM products);















CREATE TABLE OrderDetails(
    od_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

INSERT INTO OrderDetails
(od_id, order_id, product_id, quantity, subtotal)
VALUES
(201, 101, 1, 2, 110000),
(202, 101, 2, 1, 15000),
(203, 102, 3, 3, 3600),
(204, 103, 1, 1, 55000),
(205, 104, 4, 2, 1600);

SELECT * from OrderDetails
WHERE order_id = 101;

select sum(subtotal) as total_revenue FROM
OrderDetails;

SELECT p.product_id, p.product_name,
SUM(OD.quantity) as total_ordered
FROM OrderDetails OD JOIN products p 
ON OD.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_ordered DESC
LIMIT 3;


SELECT product_id,
COUNT(*)as times_sold 
FROM OrderDetails
WHERE product_id = 1
GROUP BY product_id;


