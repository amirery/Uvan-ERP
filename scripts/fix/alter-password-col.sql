USE ZTEX;
-- BCrypt hashes are 60 chars; expand 密码 column to varchar(100) to support both BCrypt and legacy MD5
ALTER TABLE [用户表] ALTER COLUMN [密码] varchar(100) NULL;
SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = N'用户表' AND COLUMN_NAME = N'密码';
