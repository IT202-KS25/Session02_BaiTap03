create database DatHang_DB;

use DatHang_DB;

create table CUSTOMERS (
	customer_id int primary key not null,
    customer_name varchar(100) not null
);

create table ORDERS (
	order_id int primary key not null,
    order_date timestamp default current_timestamp,
    order_totalPrice decimal(10,2) not null,
    customer_id int not null,
    foreign key (customer_id) references CUSTOMERS(customer_id)
);