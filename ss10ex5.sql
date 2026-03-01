-- Tạo bảng orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);
-- Tạo bảng order_logs
CREATE TABLE order_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id)
);
-- Tạo Trigger 
DELIMITER $$

CREATE TRIGGER after_order_status_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO order_logs (
            order_id,
            old_status,
            new_status,
            log_date
        )
        VALUES (
            OLD.id,
            OLD.status,
            NEW.status,
            NOW()
        );
    END IF;
END $$

DELIMITER ;
-- KIỂM THỬ
-- Thêm đơn hàng mới
INSERT INTO orders (customer_name, total_amount, status)
VALUES ('Nguyen Van A', 2500000, 'Pending');
-- Cập nhật trạng thái từ Pending sang Shipping
UPDATE orders
SET status = 'Shipping'
WHERE id = 1;
-- Cập nhật tên khách hàng 
UPDATE orders
SET customer_name = 'Nguyen Van B'
WHERE id = 1;
SELECT * FROM order_logs; 