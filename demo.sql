SET NAMES utf8;
INSERT INTO first_type_table VALUES (1,'学习生活'),(2,'数码配件'),(3,'运动出行');
INSERT INTO second_type_table VALUES (11,1,'教科书'),(12,1,'桌面照明'),(21,2,'键盘'),(22,2,'耳机'),(31,3,'球拍'),(32,3,'背包');
INSERT INTO user_table(id,name,photo_url,role_id,status_id) VALUES(1,'模拟卖家','/statics/image/photos/default/default.svg',1,1);
INSERT INTO good_table(id,name,photo_url,first_type_id,second_type_id,`describe`,upload_date,prise,status_id,user_id) VALUES
(1,'阅读台灯','/statics/image/samples/0.svg',1,12,'模拟商品 · 阅读台灯，仅用于本地界面演示。','2024-05-19 10:00:00',28,1,1),
(2,'机械键盘','/statics/image/samples/1.svg',2,21,'模拟商品 · 机械键盘，仅用于本地界面演示。','2024-05-18 10:00:00',65,1,1),
(3,'算法导论','/statics/image/samples/2.svg',1,11,'模拟商品 · 算法导论，仅用于本地界面演示。','2024-05-17 10:00:00',36,1,1),
(4,'折叠台灯','/statics/image/samples/3.svg',1,12,'模拟商品 · 折叠台灯，仅用于本地界面演示。','2024-05-16 10:00:00',18,1,1),
(5,'线性代数','/statics/image/samples/4.svg',1,11,'模拟商品 · 线性代数，仅用于本地界面演示。','2024-05-15 10:00:00',12,1,1),
(6,'羽毛球拍','/statics/image/samples/5.svg',3,31,'模拟商品 · 羽毛球拍，仅用于本地界面演示。','2024-05-14 10:00:00',40,1,1),
(7,'双肩背包','/statics/image/samples/6.svg',3,32,'模拟商品 · 双肩背包，仅用于本地界面演示。','2024-05-13 10:00:00',32,1,1),
(8,'蓝牙耳机','/statics/image/samples/7.svg',2,22,'模拟商品 · 蓝牙耳机，仅用于本地界面演示。','2024-05-12 10:00:00',55,1,1),
(9,'备用台灯','/statics/image/samples/0.svg',1,12,'模拟商品 · 备用台灯，仅用于本地界面演示。','2024-05-11 10:00:00',9,2,1);
