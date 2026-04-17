create database ShopManager;
use ShopManager;

create table Categories(
category_id int auto_increment primary key,
category_name varchar(100)
);

create table Products (
product_id int ,
product_name varchar(100),
price decimal(12,2) not null check (price > 0),
stock int,
category_id int,
foreign key(category_id) references Categories(category_id)


);

insert into Categories (category_id,category_name)
values 
	  (1,'điện tử '),
      (2,'thời trang');


insert into Products (product_id,product_name,price,stock)
values
     (1,' iPhone 15' ,25000000 , 10 ,  1 ),
     (2,' Samsung s23' ,20000000 , 5 , 1 ),
     (3,' Áo sơ mi nam' ,200000 ,50 ,  2 ),
	 (4,' Giày thể thao ' ,1200000 ,20 ,  2);

 SET SQL_SAFE_UPDATES = 0;
 update Products
 set price = 25000000
 where product_name = 'iPhone 15';
 update Products
 set stock = stock + 10
 where product_id = 1;
 
 delete from Products
where product_id = 4;
delete from Products
where price < 1000000;

select * from Products;
select stock > 15
from Products;
select price >= 1000000
and price <= 25000000
from Products;
select product_name != 'iPhone 15'
and stock > 0
from Products;
select category_id != 1
and price > 500000
from Products;
 
