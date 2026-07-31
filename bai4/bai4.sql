create database ltb4;
use ltb4;
create table customers(
customer_id int primary key auto_increment ,
customer_name varchar(50) not null,
email varchar (100) not null,
phone varchar (15) not null,
address varchar(255 ) not null
);

delimiter $$
create procedure insert_customer (in_customer_name varchar(50), in_email varchar (100), 
in_phone varchar (15), in_address varchar(255 ))
begin 
insert into customers (customer_name, email, phone, address)
values 
(in_customer_name , in_email , in_phone , in_address);
select 'Thêm mới khách hàng thành công' as message;
end $$
delimiter ;

call insert_customer ('Nguyen C', 'c@email.com', '09874635252', 'Hai Phong');
select * from customers;
