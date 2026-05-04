CREATE DATABASE RetailDB;
USE RetailDB;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    gender CHAR(1) CHECK (gender IN ('M','F')),
    registration_date DATE NOT NULL
);
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    phone_number VARCHAR(20),
    registration_date DATE NOT NULL
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    sale_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers VALUES
(1,'Naila Shams','naila.shams@gmail.com','Lahore','F',CURDATE()),
(2,'Usman Butt','usmanbutt@gmail.com','Lahore','M',CURDATE()),
(3,'Saha Fahad','sahafahad@gmail.com','Islamabad','F',CURDATE()),
(4,'Noor Khan','noorkhan@gmail.com','Karachi','F',CURDATE()),
(5,'Bilal Khan','bilalkhan@gmail.com','Lahore','M',CURDATE()),
(6,'Sania Nadeem','sanianadeem@gmail.com','Abbottabad','F',CURDATE()),
(7,'Muskan Shahid','muskanshahid@gmail.com','Quetta','F',CURDATE()),
(8,'Hamnah Arif','hamnaharif@gmail.com','Pindi','F',CURDATE()),
(9,'Saleem Ahmed','saleemahmed@gmail.com','Lahore','M',CURDATE()),
(10,'Hanan Butt','hananbutt@gmail.com','Pindi','M',CURDATE()),
(11,'Manan Chaudhary','manan.20@gmail.com','Lahore','M',CURDATE()),
(12,'Fatima Amir','fatimaamir@gmail.com','Islamabad','F',CURDATE()),
(13,'Yousaf Raza','yousafraza@gmail.com','Pindi','M',CURDATE()),
(14,'Sami Dar','samidar@gmail.com','Lahore','M',CURDATE()),
(15,'Hamza Butt','hamzabutt@gmail.com','Lahore','M',CURDATE()),
(16,'Zainab Ashraf','zainabashraf@gmail.com','Islamabad','F',CURDATE()),
(17,'Muhammad Asif','muhammadasif@gmail.com','Karachi','M',CURDATE());
INSERT INTO Suppliers VALUES
(1,'Home Furniture','homefurniture@gmail.com','Lahore','03982741111',CURDATE()),
(2,'Fashion Point','fashionpoint@gmail.com','Karachi','03022222221',CURDATE()),
(3,'Daily Grocery','dailygrocery@gmail.com','Islamabad','03033333334',CURDATE()),
(4,'Electro World','electroworld@gmail.com','Lahore','03044444447',CURDATE()),
(5,'Style Shoes','styleshoes@gmail.com','Karachi','03059827559',CURDATE()),
(6,'Fresh Mart','freshmart@gmail.com','Islamabad','03066827466',CURDATE()),
(7,'Urban Wear','urbanwear@gmail.com','Lahore','03098376773',CURDATE()),
(8,'Watches','watches@gmail.com','Pindi','03088888899',CURDATE()),
(9,'Home Needs','homeneeds@gmail.com','Faisalabad','03093784652',CURDATE()),
(10,'Grocery King','groceryking@gmail.com','Multan','03100983726',CURDATE()),
(11,'Cloth House','clothhouse@gmail.com','Lahore','03091201211',CURDATE()),
(12,'Digital Zone','digitalzone@gmail.com','Karachi','03122298376',CURDATE()),
(13,'Food Bazaar','foodbazaar@gmail.com','Islamabad','03133326445',CURDATE()),
(14,'Luxury Brands','luxurybrands@gmail.com','Islamabad','03149824644',CURDATE()),
(15,'Jewellery Point','jewellerypoint@gmail.com','Peshawar','03150192555',CURDATE());
INSERT INTO Products VALUES
(201,'Sofa Set','Furniture',85000,6,TRUE,1),
(202,'Dining Table','Furniture',65000,5,TRUE,1),
(203,'Men Shirt','Clothing',2800,30,TRUE,7),
(204,'Women Dress','Clothing',4200,20,TRUE,2),
(205,'Leather Shoes','Footwear',7500,15,TRUE,5),
(206,'Running Shoes','Footwear',6200,18,TRUE,5),
(207,'Wall Clock','Home Decor',3500,25,TRUE,9),
(208,'Wrist Watch','Accessories',15500,10,TRUE,8),
(209,'Gold Ring','Jewellery',120000,4,TRUE,15),
(210,'Diamond Necklace','Jewellery',250000,2,TRUE,15),
(211,'Rice 10kg','Grocery',5200,35,TRUE,3),
(212,'Cooking Oil 5L','Grocery',4600,40,TRUE,6),
(213,'LED TV 50-inch','Electronics',98000,8,TRUE,12),
(214,'Microwave Oven','Electronics',43000,6,TRUE,4),
(215,'Tea Pack','Grocery',1800,50,TRUE,13);
INSERT INTO Sales VALUES
(3001,1,201,1,'2023-01-04'),
(3002,2,203,2,'2024-01-06'),
(3003,3,204,1,'2024-01-08'),
(3004,4,205,2,'2024-01-10'),
(3005,5,206,1,'2024-01-12'),
(3006,6,207,3,'2025-01-14'),
(3007,7,208,1,'2025-01-16'),
(3008,8,211,4,'2025-01-18'),
(3009,9,212,2,'2025-02-01'),
(3010,10,213,1,'2025-02-03'),
(3011,11,214,2,'2025-02-05'),
(3012,12,215,3,'2026-02-07'),
(3013,13,203,2,'2026-02-09'),
(3014,14,205,3,'2026-02-11'),
(3015,15,208,2,'2026-02-13');
SELECT DISTINCT city, gender
FROM Customers
ORDER BY city, gender;
SELECT product_name, price,
       price * 0.9 AS discounted_price
FROM Products
WHERE is_active = TRUE AND price > 1000
ORDER BY discounted_price DESC;
SELECT *
FROM Sales
WHERE quantity > 1
  AND DAYOFWEEK(sale_date) BETWEEN 2 AND 4
ORDER BY sale_date DESC, quantity ASC;
SELECT category, COUNT(*) AS total_products,
       SUM(stock_quantity) AS total_stock
FROM Products
GROUP BY category
HAVING COUNT(*) > 2
ORDER BY total_products DESC;
SELECT category, AVG(price) AS avg_price, MAX(price) AS max_price
FROM Products
GROUP BY category
HAVING AVG(price) > 1000
ORDER BY avg_price DESC;
SELECT c.customer_name,
       SUM(s.quantity) AS total_quantity,
       COUNT(s.sale_id) AS total_orders
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_name
ORDER BY total_quantity DESC;
SELECT category,
       MIN(price), MAX(price), AVG(price)
FROM Products
GROUP BY category
HAVING MIN(price) < 5000
ORDER BY AVG(price) DESC;
SELECT product_id,
       SUM(quantity) AS total_quantity,
       COUNT(DISTINCT customer_id) AS distinct_customers
FROM Sales
GROUP BY product_id
HAVING SUM(quantity) > 2
ORDER BY total_quantity DESC;
SELECT product_id,
       SUM(quantity) AS total_units,
       AVG(quantity) AS avg_quantity
FROM Sales
GROUP BY product_id
HAVING SUM(quantity) > 1
ORDER BY total_units DESC, avg_quantity ASC;
SELECT *
FROM Sales
WHERE quantity > 1
  AND sale_date BETWEEN '2025-01-01' AND '2025-03-01'
  AND sale_id % 2 = 0
ORDER BY sale_date DESC, quantity ASC;
SELECT category,
       SUM(stock_quantity) AS total_stock,
       COUNT(*) AS total_products
FROM Products
GROUP BY category
HAVING SUM(stock_quantity) > 20
ORDER BY total_stock DESC;
SELECT
  CONCAT(
    UPPER(LEFT(customer_name,1)),
    LOWER(SUBSTRING(customer_name,2))
  ) AS formatted_name,
  DATE_FORMAT(registration_date,'%b-%Y') AS reg_month_year
FROM Customers
WHERE registration_date < CURDATE()
ORDER BY registration_date DESC;


SELECT customer_name,
       SUM(quantity) AS total_quantity,
       COUNT(*) AS total_orders
FROM Sales, Customers
WHERE Sales.customer_id = Customers.customer_id
GROUP BY customer_name
HAVING SUM(quantity) > 0
ORDER BY total_quantity DESC;











