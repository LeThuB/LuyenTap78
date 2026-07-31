create database ltb3e;
use ltb3e;
create table products(
product_id int auto_increment primary key,
product_name varchar(50) not null,
price decimal (10,2) not null check (price >0),
stock int check (stock > 0)
);

INSERT INTO products (product_name, price, stock) VALUES
('Laptop Dell Inspiron', 15990000.00, 20),
('Laptop HP Pavilion', 17490000.00, 15),
('Laptop Lenovo IdeaPad', 14990000.00, 18),
('Chuot Logitech M185', 249000.00, 100),
('Ban phim Logitech K120', 299000.00, 80),
('Man hinh Samsung 24 inch', 3290000.00, 25),
('Man hinh LG 27 inch', 4890000.00, 18),
('Tai nghe Sony WH-CH520', 1290000.00, 30),
('Tai nghe Bluetooth JBL', 990000.00, 40),
('Loa Bluetooth Anker', 1490000.00, 22),
('USB Kingston 64GB', 199000.00, 150),
('SSD Kingston 500GB', 1299000.00, 35),
('O cung HDD Seagate 1TB', 1399000.00, 28),
('RAM Kingston 8GB DDR4', 699000.00, 60),
('RAM Corsair 16GB DDR4', 1499000.00, 45),
('May in Canon LBP2900', 2890000.00, 12),
('Webcam Logitech C270', 599000.00, 26),
('Router TP-Link AX1800', 1599000.00, 20),
('Ban phim co Akko 3087', 1899000.00, 16),
('Chuot Gaming Razer DeathAdder', 990000.00, 24);

delimiter $$
create procedure get_high_value_products ()
begin 
select * from products where price >1000000;
end$$
delimiter ;

call  get_high_value_products ();