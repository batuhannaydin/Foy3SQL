/* ---- Veritabanı oluşturma ----

----- Veritabanı oluşturma kodu ----
create database Foy3 on primary 
(
	name = foy3_data,
	filename = 'C:\foy3\foy3_data.mdf',
	size = 8mb,
	maxsize = unlimited,
	filegrowth = 10%
)
log on 
(
	name = foy3_log,
	filename = 'C:\foy3\foy3_log.ldf',
	size = 8mb,
	maxsize = unlimited,
	filegrowth = 10%
)

*/

USE Foy3;
GO

/*
---- Tabloları oluşturma ----
CREATE TABLE birimler (
    birim_id INT PRIMARY KEY NOT NULL,
    birim_ad CHAR(25) NOT NULL
);

CREATE TABLE calisanlar (
    calisan_id INT PRIMARY KEY NOT NULL,
    ad CHAR(25) NULL,
    soyad CHAR(25) NULL,
    maas INT NULL,
    katilmaTarihi DATETIME NULL,
    calisan_birim_id INT NOT NULL,
    FOREIGN KEY (calisan_birim_id) REFERENCES birimler(birim_id)
);

CREATE TABLE unvan (
    unvan_calisan_id INT NOT NULL,
    unvan_calisan CHAR(25) NULL,
    unvan_tarih DATETIME NULL,
    FOREIGN KEY (unvan_calisan_id) REFERENCES calisanlar(calisan_id)
);

CREATE TABLE ikramiye (
    ikramiye_calisan_id INT NOT NULL,
    ikramiye_ucret INT NULL,
    ikramiye_tarih DATETIME NULL,
    FOREIGN KEY (ikramiye_calisan_id) REFERENCES calisanlar(calisan_id)
);

---- Tablolara veri ekleme ----
INSERT INTO birim (birim_id, birim_ad)
VALUES 
(1, 'Yazılım'),
(2, 'Donanım'),
(3, 'Güvenlik');

INSERT INTO calisan (calisan_id, ad, soyad, maas, katilmaTarihi, calisan_birim_id)
VALUES
(1, 'İsmail', 'İşeri', 100000, '2014-02-20', 1),
(2, 'Hami', 'Satılmış', 80000, '2014-06-11', 1),
(3, 'Durmuş', 'Şahin', 300000, '2014-02-20', 2),
(4, 'Kağan', 'Yazar', 500000, '2014-02-20', 3),
(5, 'Meryem', 'Soysaldı', 500000, '2014-06-11', 3),
(6, 'Duygu', 'Akşehir', 200000, '2014-06-11', 2),
(7, 'Kübra', 'Seyhan', 75000, '2014-01-20', 1),
(8, 'Gülcan', 'Yıldız', 90000, '2014-04-11', 3);

INSERT INTO ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih)
VALUES
(1, 5000, '2016-02-20'),
(2, 3000, '2016-06-11'),
(3, 4000, '2016-02-20'),
(1, 4500, '2016-02-20'),
(2, 3500, '2016-06-11');

INSERT INTO unvan (unvan_calisan_id, unvan_calisan, unvan_tarih)
VALUES
(1, 'Yönetici', '2016-02-20'),
(2, 'Personel', '2016-06-11'),
(8, 'Personel', '2016-06-11'),
(5, 'Müdür', '2016-06-11'),
(4, 'Yönetici Yardımcısı', '2016-06-11'),
(7, 'Personel', '2016-06-11'),
(6, 'Takım Lideri', '2016-06-11'),
(3, 'Takım Lideri', '2016-06-11');

---- yazılım veya donanım biriminde çalışanların ad soyad maas bilgileri ----
select ad, soyad, maas from calisan where calisan_birim_id = 1 or calisan_birim_id = 2

---- maas'ı en yüksek olan çalışanların ad soyad ve maas bilgileri ----
select * from calisan order by maas desc

---- Hangi birimde kaç çalışan var ----
SELECT CONCAT(b.birim_ad, COUNT(c.calisan_id), ' çalışan var') AS sonuc
FROM birim b
JOIN calisan c ON b.birim_id = c.calisan_birim_id
GROUP BY b.birim_ad;

---- birden fazla calisana sahip olan unvanları ve calisan sayisi bilgisi ----
SELECT u.unvan_calisan, COUNT(c.calisan_id) AS calisan_sayisi
FROM calisan c
JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
GROUP BY u.unvan_calisan
HAVING COUNT(c.calisan_id) > 1;

---- maası 50000 ile 100000 arası olan calisanlarin ad soyad ve maas bilgisi ----
select ad, soyad, maas from calisan where maas >= 50000 and maas <= 100000

---- ikramiye hakkı olanların ad soyad birimi unvanı ve ikramiye bilgisi ---- 

SELECT 
    c.ad,
    c.soyad,
    b.birim_ad,
    u.unvan_calisan,
    i.ikramiye_ucret
FROM calisan c
JOIN birim b ON c.calisan_birim_id = b.birim_id
JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
JOIN ikramiye i ON c.calisan_id = i.ikramiye_calisan_id;

---- unvanı yönetici veya müdür olanların ad soyad bilgisi ----
SELECT 
    c.ad,
    c.soyad,
    u.unvan_calisan
FROM calisan c
JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
WHERE u.unvan_calisan IN ('Yönetici', 'Müdür');

---- her birimdeki en yüksek maasli calisanin ad soyad ve maas bilgisi ----
SELECT ad, soyad, maas
FROM (
    SELECT ad, soyad, maas,
           ROW_NUMBER() OVER (PARTITION BY calisan_birim_id ORDER BY maas DESC) AS rn
    FROM calisan
) AS t
WHERE rn = 1;

*/
