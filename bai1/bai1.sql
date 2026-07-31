create database lt78;
use lt78;
create table customers(
customer_id int primary key auto_increment ,
customer_name varchar(50) not null,
email varchar (100) not null,
phone varchar (15) not null,
address varchar(255 ) not null
);

create unique index id_email on customers( email);
create index id_phone on customers( phone);
select * from customers; 
SHOW INDEX FROM customers;
drop index idemail on customers;