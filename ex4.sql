CREATE DATABASE bai4;
USE bai4;

-- Phân tích, đề xuất: Cách 1: Tạo ra bảng khác để lưu trữ dữ liệu đã xóa, Cách 2: Xóa mềm

-- So sánh, lựa chọn: 
-- Giải phóng dung lượng ổ cứng: Cách 2
-- Tốc độ truy vấn: Cách 1
-- Tính toàn vẹn lịch sử tính toán: Cách 2
-- Lựa chọn cách 2

-- Triển khai

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted BIT DEFAULT 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
(N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),           
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');


SET SQL_SAFE_UPDATES = 0;
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT * FROM ORDERS WHERE IsDeleted = 0;

SELECT * FROM ORDERS WHERE Status = 'Canceled';