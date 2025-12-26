CREATE TABLE customers(
   id SERIAL PRIMARY KEY,
   full_name VARCHAR(50) NOT NULL,
   email VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE products (
   id SERIAL PRIMARY KEY,
   name VARCHAR(50) NOT NULL,
   price INT NOT NULL CHECK (price >= 0),
   stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders(
   id SERIAL PRIMARY KEY,
   customer_id INT NOT NULL,
   order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   CONSTRAINT  fkCustomer 
       FOREIGN KEY (customer_id)
	   REFERENCES customers(id)
);

CREATE TABLE order_items(
   order_id INT NOT NULL,
   product_id INT NOT NULL,
   PRIMARY KEY (order_id, product_id),
   quantity INT NOT NULL CHECK (quantity > 0),
   CONSTRAINT  fkOrders 
       FOREIGN KEY (order_id)
	   REFERENCES orders(id),
   CONSTRAINT  fkProducts
       FOREIGN KEY (product_id)
	   REFERENCES products(id)
);

INSERT INTO customers (full_name, email) VALUES
('Lina Ahmad', 'lina@mail.com'),
('Omar Saleh', 'omar@mail.com'),
('Sara Khalil', 'sara@mail.com');

INSERT INTO products (name, price, stock) VALUES
('Laptop', 900, 5),
('Mouse', 25, 20),
('Keyboard', 60, 10),
('Monitor', 300, 7);

INSERT INTO orders (customer_id) VALUES
(1),
(1), 
(2),
(3);

INSERT INTO order_items(order_id, product_id, quantity)
VALUES (1,1,1),(1,2,1),(2,3,1),(2,4,1),(3,1,1),(3,2,1),(4,1,1),(4,2,1);

SELECT
    o.id AS order_id,
    c.full_name AS customer_name,
	SUM(oi.quantity * p.price) AS total_price 
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY o.id,c.full_name
ORDER BY o.id;

SELECT
    c.full_name AS customer_name,
	SUM(oi.quantity * p.price) AS total_spent 
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.full_name

SELECT p.name AS product_name ,
        SUM(oi.quantity) As total_quantity
FROM products p
JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.id,p.name
ORDER BY total_quantity DESC
LIMIT 1;

SELECT
    c.full_name,
    c.email
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;