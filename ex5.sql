CREATE DATABASE bai5;
USE bai5;

-- 1. Cấu trúc bảng Giỏ hàng (Tạm thời)
CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    ProductID INT, 
    ProductName VARCHAR(50),
    Quantity INT CHECK (Quantity > 0), 
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Add to cart
SELECT CartItemID, Quantity 
FROM CART_ITEMS 
WHERE UserID = 1 AND ProductID = 1;

INSERT INTO CART_ITEMS (UserID, ProductID, ProductName, Quantity)
VALUES (1, 1,'Lốc sữa', 1);

UPDATE CART_ITEMS 
SET Quantity = Quantity + 1 
WHERE UserID = 1 AND ProductID = 1;

-- View cart
SELECT * FROM CART_ITEMS;

-- Update
UPDATE CART_ITEMS
SET Quantity = 5
WHERE ProductName = 'Lốc sữa';

-- DELETE 
DELETE FROM CART_ITEMS
WHERE ProductName = 'Lốc sữa';
