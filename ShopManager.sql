create database miniprojectss04;
use miniprojectss04;

create table categories(
	category_id int primary key auto_increment,
    category_name varchar(100) not null unique
);

create table products(
	product_id varchar(5) not null primary key,
    product_name varchar(100) not null unique,
    price decimal(10,2) not null check (price > 0),
    stock int not null check (stock >0),
    category_id int,
    foreign key (category_id) references categories(category_id)
);
insert into categories(category_name)
values ('Điện tử'), ('Thời trang');

insert into products(product_id, product_name, price, stock, category_id)
values ('P0001','iphone15',25000000,10,1),
		('P0002','samsung s23',20000000,5,1),
        ('P0003','áo sơ mi nam',500000,50,2),
        ('P0004','giày thể thao',1200000,20,2);

-- Cập nhật giá của sản phẩm "iPhone 15" lên thành 26,000,000.        
update products
set price = 26000000
where product_id = 'P0001';

-- Tăng số lượng tồn kho (stock) thêm 10 đơn vị cho tất cả các sản phẩm thuộc danh mục "Điện tử"
update products
set stock = stock + 10
where category_id = 1;

-- Xóa sản phẩm có product_id = 4.
delete from products
where product_id = 'P0004';

-- Xóa tất cả các sản phẩm có giá nhỏ hơn 1,000,000.
delete from products
where price < 1000000;

-- Lấy ra tất cả sản phẩm có trong bảng Products.
select p.product_id, p.product_name, p.price, p.stock, p.category_id
from products p;

-- Lấy ra tất cả các danh mục sản phẩm trong bảng Categories
select c.category_id, c.category_name
from categories c;

-- Lấy các danh mục đã có sản phẩm
select p.product_name, p.category_id
from products p;

-- Lấy các sản phẩm gồm các thông tin mã, tên, giá sản phẩm
select p.product_id, p.product_name, p.price
from products p;

-- Lấy ra giá trị sản phẩm lớn nhất, nhỏ nhất, trung bình, tổng
select max(p.price), min(p.price), avg(p.price), sum(p.price)
from products p;









