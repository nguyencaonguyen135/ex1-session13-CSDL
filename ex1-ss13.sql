UPDATE Appointments 
SET appointment_date = '2025-01-15 09:00:00' 
WHERE appointment_id = 104;

-- 1. Viết mã lệnh SQL để xóa (DROP) trigger cũ
DROP TRIGGER IF EXISTS PreventPastAppointments;

-- 2. Viết lại mã lệnh tạo mới (CREATE) trigger đúng logic
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Sửa OLD thành NEW để so sánh chính xác ngày giờ mới yêu cầu với thời điểm hiện tại
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;