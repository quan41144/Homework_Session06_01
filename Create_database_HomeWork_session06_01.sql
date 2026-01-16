-- Create database Homework_session06_01
create database Homework_session06_01;
-- Create table product
create table product(
	id serial primary key,
	name varchar(100),
	category varchar(50),
	price numeric(10,2),
	stock int
);
-- Thêm 5 sản phẩm vào bảng bằng lệnh INSERT
insert into product(name, category, price, stock) values
('iPhone 15 Pro Max', 'Điện thoại', 29990000, 15),
('Áo thun Cotton', 'Thời trang', 150000, 200),
('Tai nghe Bluetooth Sony', 'Phụ kiện', 2500000, 45),
('Nồi chiên không dầu', 'Gia dụng', 1800000, 30),
('Giày chạy bộ Nike', 'Giày dép', 3200000, 12);

-- Hiển thị danh sách toàn bộ sản phẩm
select * from product;

-- Hiển thị 3 sản phẩm có giá cao nhất
select * from product
order by price desc limit 3 offset 0;

-- Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
select * from product
where category = 'Điện tử' and price < 10000000;

-- Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select * from product
order by stock asc;