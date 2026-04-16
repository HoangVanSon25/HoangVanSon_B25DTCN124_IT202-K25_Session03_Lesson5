create table users(
	id int primary key auto_increment,
    fullName varchar(100) not null,
    age int check (age > 0) not null
);
create table products(
	id int primary key auto_increment,
    quantity int not null check (quantity > 0),
    product_name varchar (150) not null
);

select * from cart_item;
alter table products
add userID int;

alter table products
add constraint fk_product_user foreign key (userID) references Users(id); 

create table cart_item(
	CartItemId int primary key auto_increment,
    UserID int,
    ProductID int,
    Quantity int,
    AddeDate datetime default current_timestamp,
    foreign key (UserID) references users (id),
    foreign key (ProductID) references products (id)
);

alter table cart_item 
add constraint uq_user_product unique(UserID,ProductID);
show create table cart_item; 
insert into users (fullName, age)
values ('Hoàng Văn Sơn', 20),
	('Nguyễn Như Q', 18);


insert into products (quantity, product_name, userID)
values(10000, 'Bim bim', 1),
	(10000, 'kẹo mút', 2),
	(10000, 'Chíp chíp', 1),
    (10000, 'oto điều khiển', 1),
    (10000, 'flycame', 2);

select *from products;
delete from products;
ALTER TABLE products AUTO_INCREMENT = 1;

select users.fullName as 'Tên khách hàng',
products.product_name as 'Tên sản phẩm'
from users
join products on  users.id = products.userID;
-- add
insert into cart_item (ProductID, UserID, Quantity)
values(1, 1, 2),
	(2, 1, 1),
    (3, 2, 1)
on duplicate key update Quantity = Quantity + 1;
-- View 
select products.product_name,
    cart_item.Quantity,
    cart_item.AddeDate
from cart_item
join products on products.id = cart_item.ProductID
where cart_item.UserID = 1;

-- cập nhật
update cart_item
set Quantity = 5
where UserID = 1 and ProductID = 1;

-- xóa 
delete from cart_item
where ProductID = 1 and UserID = 1;
	






