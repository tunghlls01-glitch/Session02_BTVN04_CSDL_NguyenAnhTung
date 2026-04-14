CREATE DATABASE session02_btvn04;
USE session02_btvn04;

CREATE TABLE customers(
	customerId INT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT CHECK (age > 0)
);

CREATE TABLE orders(
	orderId INT PRIMARY KEY,
    orderDate DATE DEFAULT (CURRENT_DATE),
    totalPrice DECIMAL(12,2) NOT NULL,
    customerId INT,
    FOREIGN KEY (customerId) REFERENCES customers(customerId)
);