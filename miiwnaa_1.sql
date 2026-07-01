--'Saya, Mirna Ainur Mustika Putri, dengan NIM L0225005,
--bersumpah demi Tuhan YME bahwa saya mengerjakan soal ujian ini berdasarkan
--hasil pencarian dan pemikiran saya sendiri dan tidak berkonsultasi pada teman lain
--melalui media apapun, ataupun mencari jawaban menggunakan bantuan AI. Saya siap
--menerima sanksi moral dan konsekuensi apapun apabila saya terbukti melanggar
--sumpah tersebut'

CREATE DATABASE UJIAN 

USE UJIAN

CREATE TABLE users(
user_id int PRIMARY KEY,
email VARCHAR(100) UNIQUE Not NULL,
name VARCHAR(100) NOT NULL, 
phone_number VARCHAR(15)
);

CREATE TABLE categories(
category_id INT PRIMARY KEY,
category_name VARCHAR(50)
);

CREATE TABLE products(
product_id  INT PRIMARY KEY,
category_id INT,
product_name VARCHAR(100) NOT NULL,
price decimal(10,2) NOT NULL, 
FOREIGN KEY (category_id) REFERENCES categories
);

CREATE TABLE vouchers(
voucher_id INT PRIMARY KEY, 
voucher_code VARCHAR(20) UNIQUE NOT NULL, 
discount_percent  DECIMAL(5,2)
);

CREATE TABLE orders(
order_id INT PRIMARY KEY, 
user_id INT, 
voucher_id INT,   
order_date DATETIME,
FOREIGN KEY (user_id) REFERENCES users, 
FOREIGN KEY (voucher_id) REFERENCES vouchers
);

CREATE TABLE order_details(
order_id INT, 
product_id INT, 
PRIMARY KEY (order_id, product_id), 
quantity INT NOT NULL, 
FOREIGN KEY (order_id) REFERENCES orders, 
FOREIGN KEY (product_id) REFERENCES products
);

CREATE TABLE payments(
payment_id INT PRIMARY KEY, 
order_id INT UNIQUE, 
payment_method VARCHAR(50), 
amount_paid DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id)  REFERENCES orders
);

CREATE TABLE shipping(
shipping_id INT PRIMARY KEY, 
order_id INT UNIQUE, 
address VARCHAR(225) NOT NULL, 
status VARCHAR(50), 
FOREIGN KEY (order_id)  REFERENCES orders
);
