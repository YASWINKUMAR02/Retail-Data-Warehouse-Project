CREATE TABLE audit_sales (
audit_id INT AUTO_INCREMENT PRIMARY KEY,
sales_key INT,
action_type VARCHAR(20),
action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER trg_fact_sales_insert
AFTER INSERT ON fact_sales
FOR EACH ROW
BEGIN
INSERT INTO audit_sales
(sales_key,action_type)
VALUES
(NEW.sales_key,'INSERT');
END $$

DELIMITER ;