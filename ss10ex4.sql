-- Tạo bảng employees
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2),
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15)
);
-- Tạo bảng salary_log 
CREATE TABLE salary_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);
-- Thêm 10 bản ghi vào bảng employees
INSERT INTO employees (first_name, last_name, salary, email, phone_number) VALUES
('An', 'Nguyen', 10000000, 'an.nguyen@example.com', '0900000001'),
('Binh', 'Tran', 12000000, 'binh.tran@example.com', '0900000002'),
('Cuong', 'Le', 15000000, 'cuong.le@example.com', '0900000003'),
('Dung', 'Pham', 8000000, 'dung.pham@example.com', '0900000004'),
('Hoa', 'Vo', 9500000, 'hoa.vo@example.com', '0900000005'),
('Khanh', 'Hoang', 20000000, 'khanh.hoang@example.com', '0900000006'),
('Linh', 'Do', 11000000, 'linh.do@example.com', '0900000007'),
('Minh', 'Bui', 13000000, 'minh.bui@example.com', '0900000008'),
('Nga', 'Dang', 9000000, 'nga.dang@example.com', '0900000009'),
('Phong', 'Ly', 17000000, 'phong.ly@example.com', '0900000010');
-- Tạo Trigger 
DELIMITER $$

CREATE TRIGGER trg_after_update_salary
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_log (
            employee_id,
            old_salary,
            new_salary,
            change_date
        )
        VALUES (
            OLD.id,
            OLD.salary,
            NEW.salary,
            NOW()
        );
    END IF;
END $$

DELIMITER ;
