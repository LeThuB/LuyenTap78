create database lt786;
use lt786;
create table products(
product_id int auto_increment primary key,
product_name varchar (50),
stock int,
price decimal(10,2)
);
insert into products(product_name, stock, price)
values 
('may tinh', 5, 3000),
('dien thoai', 3,1000);
create table customers(
customer_id int auto_increment primary key,
customer_name varchar(50)
);
insert into customers( customer_name)
values
('Nguyen B'),
('Nguyen C');
create table orders(
order_id int auto_increment primary key,
customer_id int,
quantity int,
foreign key (customer_id) references customers( customer_id)
);
alter table orders 
add produt_id int; 
alter table orders
rename column produt_id to product_id;
alter table orders 
add constraint 
foreign key (product_id) references products(product_id);

delimiter $$
create procedure add_order (
in_customer_id int, in_product_id int, in_quantity int,
out message varchar(100))
begin 
declare v_stock int;
select stock  into v_stock from products where product_id= in_product_id;
if v_stock < in_quantity then 
set message = 'Khong du so luong de dat hang';
else
insert into orders( customer_id , product_id, quantity)
values
(in_customer_id, in_product_id, in_quantity);
set message = 'Them don hang thanh cong';

update products
set stock = v_stock - in_quantity 
where product_id = in_product_id;
end if;
end $$
delimiter ;

call add_order( 1,2,2,@mes);
select @mes;
select* from orders;
select * from products;

call add_order(2,1,10,@mes);
select @mes;