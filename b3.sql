DELIMITER //
CREATE PROCEDURE CalculateDischargeCost(
    IN p_total_cost DECIMAL(12,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    -- Kiểm tra chi phí âm
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET p_final_amount = p_total_cost * 0.2;
            WHEN 'VIP' THEN
                SET p_final_amount = p_total_cost * 0.9;
            WHEN 'THUONG' THEN
                SET p_final_amount = p_total_cost;
            ELSE
                SET p_final_amount = p_total_cost;
        END CASE;
        SET p_message = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;

CALL CalculateDischargeCost(1000000, 'BHYT', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

CALL CalculateDischargeCost(1000000, 'VIP', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

CALL CalculateDischargeCost(1000000, 'THUONG', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

CALL CalculateDischargeCost(-500000, 'VIP', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;