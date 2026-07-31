CREATE DATABASE lt78b5;
use lt78b5;

create table customers(
customer_id int auto_increment primary key ,
customer_name varchar (50)
);

create table products (
product_id int auto_increment primary key ,
product_name varchar(50),
price decimal (10,2) 
);
create table orders(
order_id int primary key auto_increment,
customer_id int ,
product_id int,
quantity int not null check (quantity > 0),
total_amount decimal(10,2) not null check (total_amount > 0),
status enum ('Pending','Success','Cancel') default 'Pending', 
foreign key (customer_id ) references customers(customer_id),
foreign key (product_id ) references products(product_id)
);

INSERT INTO customers (customer_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D'),
('Hoàng Văn E'),
('Vũ Thị F'),
('Đỗ Văn G'),
('Bùi Thị H'),
('Phan Văn I'),
('Đặng Thị K');

INSERT INTO products (product_name, price) VALUES
('Laptop', 15000000.00),
('Điện thoại', 8000000.00),
('Chuột', 250000.00),
('Bàn phím', 500000.00),
('Tai nghe', 700000.00),
('Màn hình', 3500000.00),
('USB', 200000.00),
('Ổ cứng SSD', 1800000.00),
('Webcam', 900000.00),
('Loa Bluetooth', 1200000.00);

INSERT INTO orders (customer_id, product_id, quantity, total_amount, status) VALUES
(1, 1, 2, 500.00, 'Pending'),
(2, 3, 1, 250.00, 'Success'),
(3, 2, 5, 1250.00, 'Success'),
(4, 5, 3, 900.00, 'Cancel'),
(5, 4, 1, 300.00, 'Pending'),
(6, 7, 4, 1600.00, 'Success'),
(7, 8, 2, 700.00, 'Pending'),
(8, 6, 6, 2400.00, 'Success'),
(9, 9, 3, 1350.00, 'Cancel'),
(10, 10, 2, 800.00, 'Success'),
(1, 5, 1, 350.00, 'Pending'),
(2, 7, 2, 900.00, 'Success'),
(3, 8, 3, 1200.00, 'Pending'),
(4, 2, 4, 1000.00, 'Success'),
(5, 6, 5, 1750.00, 'Cancel'),
(6, 1, 2, 600.00, 'Success'),
(7, 3, 1, 200.00, 'Pending'),
(8, 9, 2, 950.00, 'Success'),
(9, 4, 3, 1050.00, 'Pending'),
(10, 5, 4, 1400.00, 'Success');

create view view_customer_spending as
select c.customer_id, c.customer_name, count(o.order_id) as total_orders ,
sum(o.total_amount) as total_spent from customers as c

join orders as o 
on c.customer_id = o.customer_id 
group by customer_id, customer_name;

select * from view_customer_spending;