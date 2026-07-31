create database ltb2;
use ltb2;
create table customers(
customer_id int primary key auto_increment ,
customer_name varchar(50) not null,
email varchar (100) not null,
phone varchar (15) not null,
address varchar(255 ) not null
);

insert into customers (customer_name, email, phone, address)
VALUES
('Nguyen Van An', 'an01@gmail.com', '0901234001', 'Ha Noi'),
('Tran Thi Binh', 'binh02@gmail.com', '0901234002', 'Hai Phong'),
('Le Van Cuong', 'cuong03@gmail.com', '0901234003', 'Da Nang'),
('Pham Thi Dao', 'dao04@gmail.com', '0901234004', 'Hue'),
('Hoang Van Em', 'em05@gmail.com', '0901234005', 'Can Tho'),
('Do Thi Giang', 'giang06@gmail.com', '0901234006', 'Nha Trang'),
('Bui Van Hung', 'hung07@gmail.com', '0901234007', 'Vung Tau'),
('Dang Thi Hoa', 'hoa08@gmail.com', '0901234008', 'Quang Ninh');

create view view_customer_contact as
select customer_id, customer_name, email, phone from customers;

select * from view_customer_contact;