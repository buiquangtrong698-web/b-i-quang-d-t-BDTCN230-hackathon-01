CREATE DATABASE HACKATHON;
USE HACKATHON;

-- phần 1
-- bảng Creator
CREATE TABLE Creator (
    creator_id CHAR(5) PRIMARY KEY,
    creator_name VARCHAR(100) NOT NULL,
    creator_email VARCHAR(100),
    creator_phone VARCHAR(15),
    creator_platform VARCHAR(50)
);

-- bảng Studio
CREATE TABLE Studio (
    studio_id CHAR(5) PRIMARY KEY,
    studio_name VARCHAR(100) NOT NULL,
    studio_location VARCHAR(100),
    hourly_price DECIMAL(10,2),
    studio_status VARCHAR(20)
);

-- bảng LiveSession
CREATE TABLE LiveSession (
    session_id INT PRIMARY KEY,
    creator_id CHAR(5),
    studio_id CHAR(5),
    session_date DATE,
    duration_hours INT,
    FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

-- bảng Payment
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    session_id INT,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

-- thêm dữ liệu 
INSERT INTO Creator (creator_id,creator_name,creator_email,creator_phone,creator_platform)
VALUES
('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
('CR02','Tran Thi B','b@live.com','0902222222','Youtube'),
('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
('CR05','Vu Hoang E','e@live.com','0905555555','Shopee live');

INSERT INTO Studio (studio_id, studio_name, studio_location,hourly_price,studio_status)
VALUE 
('ST01','Studio A','Ha Noi',20.00,'Available'),
('ST02','Studio B','HCM',25.00,'Available'),
('ST03','Studio C','Danang',30.00,'Booked'),
('ST04','Studio D','Ha Noi',22.00,'Available'),
('ST05','Studio E','Can Tho',18.00,'Maintenance');

INSERT INTO LiveSession (session_id,creator_id,studio_id,session_date,duration_hours)
VALUE 
(1,'CR01','ST01','2025-05-01',3),
(2,'CR02','ST02','2025-05-02',4),
(3,'CR03','ST03','2025-05-03',2),
(4,'CR01','ST04','2025-05-04',5),
(5,'CR05','ST02','2025-05-05',1);

INSERT INTO Payment (payment_id,session_id,payment_method,payment_amount,payment_date)
VALUE 
(1,1,'Cash',60.00,'2025-05-01'),
(2,2,'Credit Card',100.00,'2025-05-02'),
(3,3,'Bank Transfer',60.00,'2025-05-03'),
(4,4,'Credit Card',110.00,'2025-05-04'),
(5,5,'Cash',25.00,'2025-05-05');

-- Cập nhật creator_platform
UPDATE Creator
SET creator_platform = 'YouTube'
WHERE creator_id = 'CR03';

-- cập nhật studio_status
UPDATE Studio
SET studio_status = 'Available',
    hourly_price = hourly_price * 0.9
WHERE studio_id = 'ST05';

-- Xóa các payment
DELETE FROM Payment
WHERE payment_method = 'Cash'
AND payment_date < '2025-05-03';

-- phần 2
-- Liệt kê studio
 SELECT * 
FROM Studio
WHERE studio_status = 'Available'
AND hourly_price > 20;

-- Lấy thông tin creator
SELECT creator_name, creator_phone
FROM Creator
WHERE creator_platform = 'Tiktok';

-- Hiển thị danh sách studio
SELECT studio_id, studio_name, hourly_price
FROM Studio
ORDER BY hourly_price DESC;

-- Lấy 3 payment đầu tiên
SELECT *
FROM Payment
WHERE payment_method = 'Credit Card'
LIMIT 3;

