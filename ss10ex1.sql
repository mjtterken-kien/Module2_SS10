CREATE DATABASE InventoryManagement;
USE InventoryManagement;
-- Tạo bảng products
CREATE TABLE products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(100),
    quantity INT
);
-- Tạo bảng inventoryChanges
CREATE TABLE inventoryChanges (
    changeID INT PRIMARY KEY AUTO_INCREMENT,
    productID INT NOT NULL,
    oldQuantity INT,
    newQuantity INT,
    changeDate DATETIME,
    
    CONSTRAINT fk_inventory_product
        FOREIGN KEY (productID)
        REFERENCES products(productID)
);
-- Tạo Trigger
DELIMITER $$

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.quantity <> NEW.quantity THEN
        INSERT INTO inventoryChanges (
            productID,
            oldQuantity,
            newQuantity,
            changeDate
        )
        VALUES (
            OLD.productID,
            OLD.quantity,
            NEW.quantity,
            NOW()
        );
    END IF;
END $$

DELIMITER ;
-- Kiểm tra trigger
INSERT INTO products (productName, quantity)
VALUES ('Laptop Dell', 10);

UPDATE products
SET quantity = 15
WHERE productID = 1;

SELECT * FROM inventoryChanges;