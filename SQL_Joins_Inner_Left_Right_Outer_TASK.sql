-- Create Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Orders Table with Foreign Key
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    food VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert 5 Customers
INSERT INTO Customers VALUES
(1, 'Asha', 'Chennai'),
(2, 'Ravi', 'Mumbai'),
(3, 'Kiran', 'Delhi'),
(4, 'Meena', 'Bangalore'),
(5, 'Arjun', 'Hyderabad');

-- Insert 5 Orders (one customer has no order)
INSERT INTO Orders VALUES
(101, 1, 'Pizza'),
(102, 2, 'Burger'),
(103, 3, 'Pasta'),
(104, 1, 'Biryani'),
(105, 4, 'Noodles');

-- INNER JOIN (only customers with orders)
SELECT Customers.name, Orders.food
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- LEFT JOIN (all customers, including no orders)
SELECT Customers.name, Orders.food
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;