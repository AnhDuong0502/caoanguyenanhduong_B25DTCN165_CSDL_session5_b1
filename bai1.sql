create database restaurant_management;
use restaurant_management;
create table restaurants (
    restaurant_id int auto_increment primary key,
    restaurant_name varchar(100) not null,
    address varchar(255) not null,
    district varchar(50) not null,
    rating decimal(2,1) not null check (rating between 0 and 5)
);
insert into restaurants (restaurant_name, address, district, rating) values
('Quán Ngon 1', '123 Lê Lợi', 'Quận 1', 4.5),
('Quán Ngon 2', '456 Nguyễn Huệ', 'Quận 1', 3.0),
('Quán Ngon 3', '789 Trần Hưng Đạo', 'Quận 3', 4.2),
('Quán Ngon 4', '12 Võ Văn Tần', 'Quận 3', 3.5),
('Quán Ngon 5', '34 Hai Bà Trưng', 'Quận 5', 4.8),
('Quán Ngon 6', '56 Cách Mạng Tháng 8', 'Quận 1', 2.5),
('Quán Ngon 7', '78 Điện Biên Phủ', 'Quận 3', 4.7),
('Quán Ngon 8', '90 Lý Thường Kiệt', 'Quận 10', 4.1);
select restaurant_name,address,rating from restaurants 
where district in('Quận 1','Quận 3') AND rating >4.0;
-- sửa lại câu lệnh where vì ban đầu để or quận 1 và 3 như v thì kể cả những nhà hàng có điểm nhỏ hơn 4.0 vẫn bị lấy ra