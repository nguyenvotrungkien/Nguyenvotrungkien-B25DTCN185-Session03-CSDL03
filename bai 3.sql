create database CUSTOMERS_task3;
use CUSTOMERS_task3;
-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES 
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
(N'Hoàng An E', 'hea@gmail.com', N'TP HCM', '2025-03-01', 'Active');
-- dùng select* trong đây là sai lầm vì bảng có hàng chục cột mà chỉ cần dữ liệu của 2 cột nên sẽ bị lãng phí tài nguyên
-- đồng thời làm chậm, nghẽn cổ chai hệ thống
SELECT FullName, Email FROM CUSTOMERS WHERE City = N'Hà Nội' AND LastPurchaseDate < '2025-10-01' AND Email IS NOT NULL AND Status = 'Active';
-- giải thích dùng select lấy dữ liệu cần thiết và from để lấy nguồn của dữ liệu 
-- dùng where mang những điều kiện như city ở hà nội, không mua hàng 6 tháng 
-- email không được null trạng thái đang kích hoạt 