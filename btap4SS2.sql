/*
Hai giải pháp DDL
Giải pháp 1: ALTER trực tiếp (đơn giản)
ALTER TABLE Users
MODIFY Phone VARCHAR(15);
Giải pháp 2: Thêm cột mới + migrate (an toàn production)
ALTER TABLE Users ADD Phone_new VARCHAR(15);
UPDATE Users
SET Phone_new = CAST(Phone AS CHAR);
ALTER TABLE Users DROP COLUMN Phone;
ALTER TABLE Users CHANGE Phone_new Phone VARCHAR(15);
*/


ALTER TABLE Users ADD Phone_new VARCHAR(15);
UPDATE Users
SET Phone_new = CAST(Phone AS CHAR);
ALTER TABLE Users DROP COLUMN Phone;
ALTER TABLE Users CHANGE Phone_new Phone VARCHAR(15);




