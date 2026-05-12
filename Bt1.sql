-- 1. Tạo View bảo mật
CREATE OR REPLACE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WITH CHECK OPTION;

-- 2. Kiểm tra View (các cột nhạy cảm đã bị ẩn)
SELECT * FROM Reception_Patient_View;

-- 3. Cập nhật tuổi hợp lệ (Age > 0) - thành công
UPDATE Reception_Patient_View SET Age = 31 WHERE Patient_ID = 1;

-- 4. Cập nhật tuổi không hợp lệ (Age < 0) - bị chặn
UPDATE Reception_Patient_View SET Age = -5 WHERE Patient_ID = 2;