-- =============================================================================
-- ZTEX ERP 测试数据脚本
-- Note: LocalDB Latin1 排序规则, varchar 列用英文; nvarchar/text 列可用中文
-- =============================================================================
SET NOCOUNT ON;

-- ── 1. 部门表 ─────────────────────────────────────────────────────────────
PRINT '>>> 插入 部门表...';
IF NOT EXISTS (SELECT 1 FROM [部门表] WHERE [部门编号]='001')
INSERT INTO [部门表] ([部门编号],[部门名称],[英文名称]) VALUES
('001','Sales Dept',      'Sales Department'),
('002','Purchase Dept',   'Purchase Department'),
('003','Finance Dept',    'Finance Department'),
('004','Warehouse Dept',  'Warehouse Department'),
('005','Production Dept', 'Production Department');

-- ── 2. 客户表 ─────────────────────────────────────────────────────────────
PRINT '>>> 插入 客户表...';
IF NOT EXISTS (SELECT 1 FROM [客户表] WHERE [客户编号]='KH001')
INSERT INTO [客户表] ([客户编号],[客户简称],[客户名称],[英文名称],[客户类型],[国别],[客户电话],[电子邮件],[新建日期]) VALUES
('KH001','MONA',   'Mona Trading Inc',            'Mona Trading Inc',            'A','USA','+1-212-555-0101','contact@mona.com',GETDATE()),
('KH002','BELLTON','Bellton Home Furnishing Ltd',  'Bellton Home Furnishing Ltd',  'A','GBR','+44-20-7946-101','info@bellton.co.uk',GETDATE()),
('KH003','NORDIC', 'Nordic Living AB',             'Nordic Living AB',             'A','SWE','+46-8-555-0101', 'order@nordic.se',GETDATE()),
('KH004','SUNRISE','Sunrise Decor LLC',            'Sunrise Decor LLC',            'B','USA','+1-310-555-0202','hello@sunrise.com',GETDATE()),
('KH005','PACBAY', 'Pacific Bay Import Co.',       'Pacific Bay Import Co.',       'A','AUS','+61-2-9555-101', 'sales@pacbay.au',GETDATE());

-- ── 3. 产品表 ─────────────────────────────────────────────────────────────
PRINT '>>> 插入 产品表...';
IF NOT EXISTS (SELECT 1 FROM [产品表] WHERE [产品编号]='FM-108S')
INSERT INTO [产品表] ([产品编号],[产品名称],[英文名称],[产品规格],[数量单位],[海关编码],[颜色]) VALUES
('FM-108S','Linen Blackout Curtain A', 'Faux Linen Blackout Curtain',    '140x260cm', 'PCS','63039200','Beige'),
('FM-200L','Velvet Sofa Cover L',      'Velvet Sofa Protector Cover',    '190x140cm', 'PCS','63041900','Grey'),
('BK-300W','Blackout Curtain Panel W', 'Blackout Window Curtain Panel',  '130x240cm', 'PCS','63039200','White'),
('PW-400S','Decorative Pillow Cover S','Decorative Cushion Cover',       '45x45cm',   'PCS','63049200','Blue'),
('TC-500K','Microfiber Bed Sheet K',   'Microfiber Bed Sheet Set King',  '270x300cm', 'SET','63023100','Ivory'),
('BL-600R','Roman Blind Roll',         'Thermal Roman Blind',            '120x160cm', 'PCS','63039200','Brown');

-- ── 4. 外销合同 (跨6个月, 供趋势图) ──────────────────────────────────────
PRINT '>>> 插入 外销合同...';
IF NOT EXISTS (SELECT 1 FROM [外销合同] WHERE [合同号]='WXH2025090001')
INSERT INTO [外销合同] ([合同号],[日期],[客户编号],[客户简称],[客户名称],[外币币别],[贸易方式],[价格条款],[付款方式],[运输方式],[起运港口],[目的港口],[业务员名称],[合计数量],[合计金额],[完成],[审批ok]) VALUES
('WXH2025090001','2025-09-10','KH001','MONA',   'Mona Trading Inc',           'USD','FOB','FOB','T/T','Sea','SHENZHEN','LOS ANGELES','Alice',500, 12500,1,1),
('WXH2025090002','2025-09-22','KH003','NORDIC', 'Nordic Living AB',            'EUR','FOB','FOB','L/C','Sea','SHANGHAI', 'GOTHENBURG','Bob',  320,  8960,1,1),
('WXH2025100001','2025-10-15','KH002','BELLTON','Bellton Home Furnishing Ltd', 'USD','CIF','CIF','T/T','Sea','GUANGZHOU','SOUTHAMPTON','Bob',  400, 11200,1,1),
('WXH2025110001','2025-11-05','KH004','SUNRISE','Sunrise Decor LLC',           'USD','FOB','FOB','T/T','Air','SHENZHEN','LOS ANGELES','Carol',200,  6200,1,1),
('WXH2025110002','2025-11-20','KH001','MONA',   'Mona Trading Inc',           'USD','CIF','CIF','T/T','Sea','GUANGZHOU','NEW YORK',   'Alice',600, 15000,1,1),
('WXH2025120001','2025-12-08','KH003','NORDIC', 'Nordic Living AB',            'EUR','FOB','FOB','L/C','Sea','SHANGHAI', 'GOTHENBURG','Bob',  800, 18400,0,1),
('WXH2025120002','2025-12-18','KH005','PACBAY', 'Pacific Bay Import Co.',      'USD','FOB','FOB','D/P','Sea','SHANGHAI', 'SYDNEY',    'Carol',300,  7500,0,1),
('WXH2026010001','2026-01-08','KH004','SUNRISE','Sunrise Decor LLC',           'USD','FOB','FOB','T/T','Air','SHENZHEN','LOS ANGELES','Alice',200,  6200,0,1),
('WXH2026010002','2026-01-15','KH002','BELLTON','Bellton Home Furnishing Ltd', 'GBP','FOB','FOB','T/T','Sea','SHENZHEN','FELIXSTOWE', 'Bob',  480, 13440,0,1),
('WXH2026020001','2026-02-05','KH001','MONA',   'Mona Trading Inc',           'USD','CIF','CIF','T/T','Sea','GUANGZHOU','NEW YORK',   'Alice',1200,30000,0,1),
('WXH2026020002','2026-02-14','KH002','BELLTON','Bellton Home Furnishing Ltd', 'GBP','FOB','FOB','T/T','Sea','SHENZHEN','FELIXSTOWE', 'Bob',  600, 15600,0,0),
('WXH2026020003','2026-02-22','KH005','PACBAY', 'Pacific Bay Import Co.',      'USD','FOB','FOB','D/P','Sea','SHANGHAI', 'SYDNEY',    'Carol',400,  9200,0,0);

-- ── 5. 外销合同明细 ───────────────────────────────────────────────────────
PRINT '>>> 插入 外销合同明细...';
IF NOT EXISTS (SELECT 1 FROM [外销合同明细] WHERE [合同号]='WXH2026020001')
INSERT INTO [外销合同明细] ([合同号],[序号],[产品编号],[产品名称],[颜色],[产品数量],[数量单位],[产品单价],[总金额]) VALUES
('WXH2026020001','01','FM-108S','Linen Blackout Curtain A', 'Beige',600,'PCS',15.00, 9000.00),
('WXH2026020001','02','BK-300W','Blackout Curtain Panel W', 'White',600,'PCS',17.50,10500.00),
('WXH2026020002','01','FM-200L','Velvet Sofa Cover L',      'Grey', 300,'PCS',24.00, 7200.00),
('WXH2026020002','02','PW-400S','Decorative Pillow Cover S','Blue', 300,'PCS', 8.00, 2400.00),
('WXH2026020003','01','TC-500K','Microfiber Bed Sheet K',   'Ivory',200,'SET',26.00, 5200.00),
('WXH2026020003','02','BL-600R','Roman Blind Roll',         'Brown',200,'PCS',20.00, 4000.00);

-- ── 6. 入库单 ─────────────────────────────────────────────────────────────
PRINT '>>> 插入 入库单...';
IF NOT EXISTS (SELECT 1 FROM [入库单] WHERE [入库单号]='RKD2025090001')
INSERT INTO [入库单] ([入库单号],[日期],[仓库],[仓库名称],[产品类型],[工厂简称],[订单号],[业务员名称],[完成]) VALUES
('RKD2025090001','2025-09-18','A','Main Warehouse','Curtain', 'ZTEX','WXH2025090001','Alice',1),
('RKD2025100001','2025-10-25','A','Main Warehouse','Curtain', 'ZTEX','WXH2025100001','Bob',  1),
('RKD2025110001','2025-11-28','A','Main Warehouse','Curtain', 'ZTEX','WXH2025110001','Carol',1),
('RKD2025120001','2025-12-20','A','Main Warehouse','Textile', 'ZTEX','WXH2025120001','Bob',  1),
('RKD2026010001','2026-01-15','A','Main Warehouse','Curtain', 'ZTEX','WXH2026010001','Alice',1),
('RKD2026020001','2026-02-10','A','Main Warehouse','Curtain', 'ZTEX','WXH2026020001','Alice',0),
('RKD2026020002','2026-02-18','B','Annex Warehouse','Textile','ZTEX','WXH2026020002','Bob',  0),
('RKD2026020003','2026-02-24','A','Main Warehouse','Bedding', 'ZTEX','WXH2026020003','Carol',0);

-- ── 7. 入库单明细 ─────────────────────────────────────────────────────────
PRINT '>>> 插入 入库单明细...';
IF NOT EXISTS (SELECT 1 FROM [入库单明细] WHERE [入库单号]='RKD2026020001' AND [序号]='01')
INSERT INTO [入库单明细] ([入库单号],[序号],[产品编号],[产品名称],[颜色],[数量],[数量单位],[含税单价],[含税金额],[工厂简称]) VALUES
('RKD2026020001','01','FM-108S','Linen Blackout Curtain A', 'Beige',600,'PCS',16.50, 9900.00,'ZTEX'),
('RKD2026020001','02','BK-300W','Blackout Curtain Panel W', 'White',600,'PCS',19.25,11550.00,'ZTEX'),
('RKD2026020002','01','FM-200L','Velvet Sofa Cover L',      'Grey', 300,'PCS',26.00, 7800.00,'ZTEX'),
('RKD2026020002','02','PW-400S','Decorative Pillow Cover S','Blue', 300,'PCS', 9.00, 2700.00,'ZTEX'),
('RKD2026020003','01','TC-500K','Microfiber Bed Sheet K',   'Ivory',200,'SET',28.50, 5700.00,'ZTEX');

-- ── 8. 出库单 ─────────────────────────────────────────────────────────────
PRINT '>>> 插入 出库单...';
IF NOT EXISTS (SELECT 1 FROM [出库单] WHERE [出库单号]='CKD2025110001')
INSERT INTO [出库单] ([出库单号],[日期],[仓库],[仓库名称],[产品类型],[工厂简称],[订单号],[业务员名称],[完成]) VALUES
('CKD2025110001','2025-11-30','A','Main Warehouse','Curtain','ZTEX','WXH2025090001','Alice',1),
('CKD2025120001','2025-12-22','A','Main Warehouse','Curtain','ZTEX','WXH2025100001','Bob',  1),
('CKD2026010001','2026-01-20','A','Main Warehouse','Curtain','ZTEX','WXH2025110001','Carol',1),
('CKD2026020001','2026-02-12','A','Main Warehouse','Curtain','ZTEX','WXH2026020001','Alice',0),
('CKD2026020002','2026-02-20','B','Annex Warehouse','Textile','ZTEX','WXH2026020002','Bob', 0);

-- ── 9. 出库单明细 ─────────────────────────────────────────────────────────
PRINT '>>> 插入 出库单明细...';
IF NOT EXISTS (SELECT 1 FROM [出库单明细] WHERE [出库单号]='CKD2026020001' AND [序号]='01')
INSERT INTO [出库单明细] ([出库单号],[序号],[产品编号],[产品名称],[颜色],[数量],[数量单位],[工厂简称]) VALUES
('CKD2026020001','01','FM-108S','Linen Blackout Curtain A','Beige',600,'PCS','ZTEX'),
('CKD2026020001','02','BK-300W','Blackout Curtain Panel W','White',600,'PCS','ZTEX'),
('CKD2026020002','01','FM-200L','Velvet Sofa Cover L',     'Grey', 300,'PCS','ZTEX');

-- ── 10. 发货单 ────────────────────────────────────────────────────────────
PRINT '>>> 插入 发货单...';
IF NOT EXISTS (SELECT 1 FROM [发货单] WHERE [发货单号]='FHD2025100001')
INSERT INTO [发货单] ([发货单号],[日期],[客户简称],[客户名称],[出货箱数],[出货日期],[业务员],[部门名称]) VALUES
('FHD2025100001','2025-10-20','MONA',   'Mona Trading Inc',           50, '2025-10-25','Alice','Sales Dept'),
('FHD2025110001','2025-11-15','BELLTON','Bellton Home Furnishing Ltd', 30, '2025-11-20','Bob',  'Sales Dept'),
('FHD2025120001','2025-12-10','NORDIC', 'Nordic Living AB',            80, '2025-12-15','Bob',  'Sales Dept'),
('FHD2025120002','2025-12-24','SUNRISE','Sunrise Decor LLC',           20, '2025-12-28','Carol','Sales Dept'),
('FHD2026010001','2026-01-12','MONA',   'Mona Trading Inc',           60, '2026-01-18','Alice','Sales Dept'),
('FHD2026020001','2026-02-08','MONA',   'Mona Trading Inc',           120,'2026-02-15','Alice','Sales Dept'),
('FHD2026020002','2026-02-19','BELLTON','Bellton Home Furnishing Ltd', 60, '2026-02-25','Bob',  'Sales Dept'),
('FHD2026020003','2026-02-25','PACBAY', 'Pacific Bay Import Co.',      40, '2026-03-05','Carol','Sales Dept');

-- ── 11. 发货单明细 ────────────────────────────────────────────────────────
PRINT '>>> 插入 发货单明细...';
IF NOT EXISTS (SELECT 1 FROM [发货单明细] WHERE [发货单号]='FHD2026020001')
INSERT INTO [发货单明细] ([发货单号],[序号],[产品条码],[花型中文名称],[产品规格],[箱数],[数量],[单价],[金额]) VALUES
('FHD2026020001','01','FM-108S','Linen Blackout Curtain A','140x260cm',60,600,15.00, 9000.00),
('FHD2026020001','02','BK-300W','Blackout Curtain Panel W','130x240cm',60,600,17.50,10500.00),
('FHD2026020002','01','FM-200L','Velvet Sofa Cover L',     '190x140cm',30,300,24.00, 7200.00),
('FHD2026020002','02','PW-400S','Decorative Pillow Cover S','45x45cm', 30,300, 8.00, 2400.00),
('FHD2026020003','01','TC-500K','Microfiber Bed Sheet K',  '270x300cm',20,200,26.00, 5200.00);

PRINT '>>> 全部完成!';
