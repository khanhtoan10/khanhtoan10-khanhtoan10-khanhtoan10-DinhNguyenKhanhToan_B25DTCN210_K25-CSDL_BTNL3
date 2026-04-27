CREATE DATABASE btnl3;
USE btnl3;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255),
    price DECIMAL(10, 2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    total_amount DECIMAL(10, 2),
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

SELECT 
    SUM(total_amount) AS Tong_Doanh_Thu_He_Thong
FROM Orders
WHERE status = 'completed';

SELECT 
    c.category_name AS 'Tên Danh Mục',
    COUNT(p.product_id) AS 'Số lượng SP',
    ROUND(AVG(p.price), 2) AS 'Giá trung bình'
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

SELECT 
    cus.customer_name AS 'Tên khách',
    SUM(ord.total_amount) AS 'Tổng tiền đã chi'
FROM Customers cus
JOIN Orders ord ON cus.customer_id = ord.customer_id
WHERE ord.status = 'completed'
GROUP BY cus.customer_id, cus.customer_name
HAVING SUM(ord.total_amount) > 500000;

SELECT 
    product_name AS 'Tên sản phẩm', 
    price AS 'Giá bán'
FROM Products
WHERE price > (SELECT AVG(price) FROM Products)
ORDER BY price DESC;