-- Tạo Trigger xóa
DELIMITER $$

CREATE TRIGGER BeforeProductDelete
BEFORE DELETE ON products
FOR EACH ROW
BEGIN
    IF OLD.quantity > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không thể xóa sản phẩm có số lượng lớn hơn 10';
    END IF;
END $$

DELIMITER ;
-- Thêm dữ liệu test
INSERT INTO products (productName, quantity)
VALUES 
('Chuột Logitech', 5),
('Màn hình Samsung', 20);
-- Trường hợp Xóa sản phẩm có quantity > 10 (lỗi)
DELETE FROM products
WHERE productName = 'Màn hình Samsung';