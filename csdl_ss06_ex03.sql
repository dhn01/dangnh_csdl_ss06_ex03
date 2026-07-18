-- Create table customer
CREATE TABLE customer
(
    id     SERIAL PRIMARY KEY,
    name   VARCHAR(100),
    email  VARCHAR(100),
    phone  VARCHAR(20),
    points INT
);

-- Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO customer (name, email, phone, points)
VALUES ('Nguyễn Văn An', 'nguyenvanan@gmail.com', '0912345678', 1200),
       ('Trần Thị Bình', 'tranbinh@gmail.com', '0987654321', 850),
       ('Lê Minh Cường', 'lecuong@gmail.com', '0901122334', 1500),
       ('Phạm Thu Hà', NULL, '0933445566', 600),
       ('Đỗ Hoàng Nam', 'hoangnam@gmail.com', '0977889900', 2300),
       ('Vũ Quỳnh Anh', 'quynhanh@gmail.com', '0944556677', 1800),
       ('Nguyễn Đức Long', 'duclong@gmail.com', '0966123456', 950);

-- Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name
from customer;

-- Tìm các khách hàng chưa có email (IS NULL)
select *
from customer
where email is null;

-- Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select *
from customer
order by points desc
limit 3 offset 1;

-- Sắp xếp danh sách khách hàng theo tên giảm dần
select *
from customer
order by name desc;