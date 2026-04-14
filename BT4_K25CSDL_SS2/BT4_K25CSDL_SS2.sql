-- Them cot moi tam thoi
ALTER TABLE USERS ADD COLUMN Phone_New VARCHAR(15);

-- Copy du lieu va bu vao so 0
UPDATE USERS 
SET Phone_New = CONCAT('0', Phone);

-- Xóa cột INT bị lỗi
ALTER TABLE USERS DROP COLUMN Phone;

-- Đổi tên cột mới từ 'Phone_New' thành 'Phone'
ALTER TABLE USERS RENAME COLUMN Phone_New TO Phone; 