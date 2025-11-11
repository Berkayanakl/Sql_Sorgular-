USE FOY3
GO
IF OBJECT_ID('ikramiye', 'U') IS NOT NULL DROP TABLE ikramiye;
IF OBJECT_ID('unvan', 'U') IS NOT NULL DROP TABLE unvan;
IF OBJECT_ID('calisanlar', 'U') IS NOT NULL DROP TABLE calisanlar;
IF OBJECT_ID('birimler', 'U') IS NOT NULL DROP TABLE birimler;
GO
CREATE TABLE birimler (
    birim_id INT PRIMARY KEY,
    birim_ad CHAR(25) NOT NULL
);
CREATE TABLE calisanlar (
    calisan_id INT PRIMARY KEY,
    ad CHAR(25) NOT NULL,
    soyad CHAR(25) NOT NULL,
    maas INT NOT NULL,
    katilmaTarihi DATE NOT NULL,
    calisan_birim_id INT NOT NULL 
);
CREATE TABLE unvan (
    unvan_calisan_id INT NOT NULL, 
    unvan_calisan CHAR(25) NOT NULL,
    unvan_tarih DATETIME NOT NULL
);
CREATE TABLE ikramiye (
    ikramiye_calisan_id INT NOT NULL, 
    ikramiye_ucret INT NOT NULL,
    ikramiye_tarih DATETIME NOT NULL
);
GO
ALTER TABLE calisanlar
ADD CONSTRAINT FK_CalisanBirim
FOREIGN KEY (calisan_birim_id)
REFERENCES birimler (birim_id);
ALTER TABLE unvan
ADD CONSTRAINT FK_UnvanCalisan
FOREIGN KEY (unvan_calisan_id)
REFERENCES calisanlar (calisan_id);
ALTER TABLE ikramiye
ADD CONSTRAINT FK_IkramiyeCalisan
FOREIGN KEY (ikramiye_calisan_id)
REFERENCES calisanlar (calisan_id);
GO
INSERT INTO birimler (birim_id, birim_ad) VALUES (1, 'Yazýlým'), (2, 'Donaným'), (3, 'Güvenlik');
INSERT INTO calisanlar (calisan_id, ad, soyad, maas, katilmaTarihi, calisan_birim_id) VALUES
(1, 'Ýsmail', 'Ýþeri', 100000, '2014-02-20', 1), (2, 'Hami', 'Satýlmýþ', 80000, '2014-06-11', 1), 
(3, 'Durmuþ', 'Þahin', 300000, '2014-02-20', 2),
(4, 'Kaðan', 'Yazar', 500000, '2014-02-20', 3), (5, 'Meryem', 'Soysaldý', 500000, '2014-06-11', 3), 
(6, 'Duygu', 'Akþehir', 200000, '2014-06-11', 2),
(7, 'Kübra', 'Seyhan', 75000, '2014-01-20', 1), (8, 'Gülcan', 'Yýldýz', 90000, '2014-04-11', 3);
INSERT INTO ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih) VALUES
(1, 5000, '2016-02-20'), (2, 3000, '2016-06-11'), (3, 4000, '2016-02-20'),
(1, 4500, '2016-02-20'),
(2, 3500, '2016-06-11');
INSERT INTO unvan (unvan_calisan_id, unvan_calisan, unvan_tarih) VALUES
(1, 'Yönetici', '2016-02-20'), (2, 'Personel', '2016-06-11'), (8, 'Personel', '2016-06-11'),
(5, 'Müdür', '2016-06-11'), (4, 'Yönetici Yardýmcýsý', '2016-06-11'), (7, 'Personel', '2016-06-11'),
(6, 'Takým Lideri', '2016-06-11'), (3, 'Takým Lideri', '2016-06-11');
GO
SELECT * FROM birimler;
SELECT * FROM calisanlar;
SELECT * FROM ikramiye; 
SELECT * FROM unvan; 
