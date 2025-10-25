
CREATE DATABASE ShopDB;
USE ShopDB;

CREATE TABLE Customers(
	id INT PRIMARY KEY IDENTITY(1,1),
	fullname NVARCHAR(100),
	city NVARCHAR(50)
);

CREATE TABLE Products(
	id INT PRIMARY KEY IDENTITY(1,1),
	name NVARCHAR(100),
	price MONEY
);

CREATE TABLE Orders(
	id INT PRIMARY KEY IDENTITY(1,1),
	customerId INT,
	orderDate DATE
);

CREATE TABLE OrderItems(
	id INT PRIMARY KEY IDENTITY(1,1),
	orderId INT,
	productId INT,
	quantity INT
);


INSERT INTO Customers VALUES
('Іван Петренко','Київ'),
('Олена Коваль','Львів'),
('Петро Іванов','Київ');

INSERT INTO Products VALUES
('Телефон',1000),
('Навушники',200),
('Мишка',80),
('Клавіатура',600),
('Флешка',40);

INSERT INTO Orders VALUES
(1,'2025-10-01'),
(1,'2025-10-15'),
(2,'2025-10-05');

INSERT INTO OrderItems VALUES
(1,1,1),
(1,2,2),
(2,4,1),
(3,3,1);


SELECT fullname, COUNT(o.id) AS Кількість_замовлень
FROM Customers c
LEFT JOIN Orders o ON c.id=o.customerId
GROUP BY fullname;


SELECT DISTINCT p.name
FROM Products p
JOIN OrderItems oi ON p.id=oi.productId;


SELECT p.name
FROM Products p
LEFT JOIN OrderItems oi ON p.id=oi.productId
WHERE oi.productId IS NULL;


SELECT fullname, COUNT(o.id) AS замовлень
FROM Customers c
JOIN Orders o ON c.id=o.customerId
WHERE city='Київ'
GROUP BY fullname
HAVING COUNT(o.id)>1;


SELECT fullname, SUM(p.price*oi.quantity) AS Сума
FROM Customers c
JOIN Orders o ON c.id=o.customerId
JOIN OrderItems oi ON o.id=oi.orderId
JOIN Products p ON oi.productId=p.id
GROUP BY fullname;


SELECT fullname, AVG(oi.quantity) AS Середня_кількість
FROM Customers c
JOIN Orders o ON c.id=o.customerId
JOIN OrderItems oi ON o.id=oi.orderId
GROUP BY fullname;


UPDATE Products
SET price = price * 1.1
WHERE price > 500;


DELETE FROM Products WHERE price < 50;


INSERT INTO Customers VALUES('Марія Сидоренко','Одеса');

SELECT p.name, SUM(oi.quantity) AS продано
FROM Products p
JOIN OrderItems oi ON p.id=oi.productId
GROUP BY p.name;
