-- 1. Thêm cột mới
ALTER TABLE Users
ADD Phone_new VARCHAR(15);

-- 2. Copy dữ liệu (có thể chạy batch nếu cần)
UPDATE Users
SET Phone_new = CONCAT('0', Phone);

-- 3. Xóa cột cũ
ALTER TABLE Users
DROP COLUMN Phone;

-- 4. Đổi tên cột mới
ALTER TABLE Users
CHANGE Phone_new Phone VARCHAR(15);