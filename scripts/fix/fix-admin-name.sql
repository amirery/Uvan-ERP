USE ZTEX;
UPDATE [用户表] SET [姓名] = 'Admin' WHERE [编号] = 'admin';
SELECT [编号], [姓名], [职务], [状态] FROM [用户表] WHERE [编号] = 'admin';
