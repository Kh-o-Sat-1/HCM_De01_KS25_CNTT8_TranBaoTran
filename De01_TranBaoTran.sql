CREATE DATABASE sale_management;
USE sale_management;
CREATE TABLE product(
product_id VARCHAR(10) PRIMARY KEY,
product_name VARCHAR(100),
nha_san_xuat VARCHAR(100),
price DECIMAL(12,2),
stock INT
);
CREATE TABLE customer(
custumer_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(15),
address VARCHAR(255)

);
CREATE TABLE order_(
order_id VARCHAR(10) PRIMARY KEY,
customer_id VARCHAR(10),
order_date DATE,
total_amount DECIMAL(15,2),
FOREIGN KEY (customer_id) REFERENCES customer(customer_id)

);
CREATE TABLE order_detail(
order_id VARCHAR(10),
product_id VARCHAR(10),
quantily INT,
price DECIMAL(12,2),
PRIMARY KEY (order_id,product_id),
FOREIGN KEY (order_id) REFERENCES 'order' (order_id),
FOREIGN KEY (product_id) REFERENCES product (product_id)
);
ALTER TABLE order_
ADD note TEXT;
ALTER TABLE product
CHANGE nha_san_xuat nha_san_xuat VARCHAR(100);
DROP TABLE order_detail;
DROP TABLE order_;
INSERT INTO product VALUES
('P01','Macbook Air M2','Apple',25000000,10),
('P02','Iphone 14','Apple',20000000,15),
('P03','SamSung S23','SamSung',18000000,20),
('P01','DELL XSP 13','DELL',22000000,8),
('P01','Asus TUF  Gaming','Asus',15000000,12);
INSERT INTO customer VALUES
('C01','Nguyen Van A','a@gmail.com','0123456789','HCM'),
('C02','Nguyen Thi B','b@gmail.com',NULL,'HN'),
('C03','Le Thi C','c@gmail.com','0987654321','DN'),
('C04','Pham Thi D','d@gmail.com','0112223344','HCM'),
('C05','Tran Thi E','e@mgail.com', NULL,'HN');
INSERT INTO order_ VALUES
('DH001','C01','2026-03-10',45000000,NULL),
('DH002','C03','2026-03-15',18000000,NULL),
('DH003','C04','2026-04-01',22000000,NULL),
('DH004','C01','2026-03-20',20000000,NULL),
('DH005','C03','2026-02-10',15000000,NULL);
INSERT INTO order_detail VALUES
('DH01','P01',1,25000000),
('DH01','P02',1,20000000),
('DH02','P03',1,18000000),
('DH03','P04',1,22000000),
('DH04','P02',1,20000000);
UPDATE product 
SET price = price *1.1
WHERE nha_san_xuat = 'Apple';
DELETE FROM customer
WHERE phone IS NULL;
SELECT *
FROM product 
WHERE price BETWEEN 10000000 AND 20000000;