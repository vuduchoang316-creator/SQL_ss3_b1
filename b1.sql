-- lỗi đuổi việc của thanh niên này là khi update hắn ta quên xét nơi để sửa , hắn không dùng where để chỉ định đến đồ điện tứ nên dẫn tới toàn bộ các mặt hảng bị giảm 10%
-- sửa lại : 
use product_database;

create table products(
	pro_id int primary key ,
    pro_name varchar(100),
    category varchar(50),
    OriginalPrice decimal(10,2)
);
insert into products (pro_id , pro_name,category,OriginalPrice)
values 
(1,'Iphone 15' , 'Electronics' , 20000000),
(2, 'Samsung Refrigerator' , 'Electronics',15000000),
(3, 'Water Spinach' , 'Food' , 10000),
(4, 'Filltered Fresh Milk 4' , 'Food' , 28000);

update products 
set OriginalPrice = OriginalPrice * 0.9
where category = 'Electronics';