CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY auto_increment,
    FullName NVARCHAR(100), 
    Email VARCHAR(100),
    City NVARCHAR(50),
    LastPurchaseDate DATE, 
    `Status` VARCHAR(20),   
    Gender NVARCHAR(10) ,
    DateOfBirth DATE,
    Points INT,
    Address NVARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),             -- Lỗi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');   -- Lỗi: Sai thành phố

-- cần quét cả bảng vào trả về tên + email còn hoạt động và có tồn tại
-- select * nếu dùng sẽ làm nó chạy nhiều hơn bởi nó phải quét toàn bộ sẽ làm chậm hoặc sai lệch thông tin 

-- trước hết sẽ dùng select name và email để lấy tên và email
-- tiếp theo where để lọc ra những người ko có email và trạng thái xem có hoạt động hay không 

select FullName, Email 
from CUSTOMERS
where Email is not null and
`Status` = 'Active' and
City = N'Hà Nội';
