-- your code goes here

-- 1. Customers Table
CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
  
    age INTEGER
);


INSERT INTO Customers (customer_id, age) VALUES
(1,  21),
(2,  23),
(3,  35);


CREATE TABLE items (
    item_id INTEGER PRIMARY KEY,
    item_name varchar(20)
);

-- 3. Sales Table
CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    customer_id INTEGER
    
);


CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    sale_id INTEGER,
    item_id INTEGER,
    quantity INTEGER
    
);



-- Items
INSERT INTO items (item_id, item_name) VALUES
(1, 'x'),
(2, 'y'),
(3, 'z');

-- Sales (some with NULL quantity)
INSERT INTO sales (sale_id, customer_id) VALUES
(1, 1),
(2, 2),
(3, 2),
(4, 2),
(5, 3);

INSERT INTO Orders (order_id, sale_id, item_id, quantity) VALUES
(1, 1, 1, 10),   
(2, 2, 1, 1),   
(3, 2, 2, 1),    
(4, 2, 3, 1),    
(5, 3, 3, 2);  



SELECT 
    c.customer_id AS Customer,
    c.age AS Age,
    i.item_name AS Item,
    o.quantity AS Quantity
FROM customers c
JOIN Orders o ON c.customer_id = o.sale_id      -- if Orders.sale_id = customers.customer_id
JOIN items i ON o.item_id = i.item_id
ORDER BY c.customer_id, i.item_name;



