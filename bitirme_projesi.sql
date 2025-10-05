
USE OnlineAlisverisDB;
GO


DELETE FROM Siparis_Detay;
DELETE FROM Siparis;
DELETE FROM Urun;
DELETE FROM Kategori;
DELETE FROM Satici;
DELETE FROM Musteri;

--  Musteri ekleme kýsmý
INSERT INTO Musteri (Ad, Soyad, Email, Sehir) VALUES
('melikenur','yildirim','melikenur.yildirim@example.com','Ýstanbul'),
('hafsanur','yildirim','hafsanur.yildirim@example.com','Tekirdað'),
('sudenur','yildirim','sudenur.yildirim@example.com','Ýzmir');

-- kategori eklenmesi
INSERT INTO Kategori (Ad) VALUES 
('Elektronik'),
('Giyim'),
('Ev & Yaþam');


INSERT INTO Satici (Ad, Adres) VALUES
('YSatici','Ýstanbul'),
('XSatici','Ankara');


INSERT INTO Urun (Ad, Fiyat, Stok, KategoriID, SaticiID) VALUES
('Kablosuz Kulaklýk', 1500, 500, 1, 1),   
('Kot Pantolon', 1250, 300, 2, 2),        
('Mutfak Robotu', 3000, 100, 3, 1);       


INSERT INTO Siparis (MusteriID, OdemeTuru) VALUES (1, 'Kredi Kartý');
INSERT INTO Siparis (MusteriID, OdemeTuru) VALUES (2, 'Kapýda Ödeme');


-- Pelin  2 adet kulaklýk alýyor
INSERT INTO Siparis_Detay (SiparisID, UrunID, Adet, Fiyat) VALUES
(1, 1, 2, 1500);

-- Selin  1 adet pantolon alýyor
INSERT INTO Siparis_Detay (SiparisID, UrunID, Adet, Fiyat) VALUES
(2, 2, 1, 1250);


UPDATE S
SET ToplamTutar = (SELECT SUM(Adet * Fiyat) 
                   FROM Siparis_Detay 
                   WHERE SiparisID = S.SiparisID)
FROM Siparis S;

-- Stok güncelleme
UPDATE U
SET Stok = U.Stok - SD.Adet
FROM Urun U
JOIN Siparis_Detay SD ON U.UrunID = SD.UrunID;


SELECT * FROM Musteri;
SELECT * FROM Urun;
SELECT * FROM Siparis;
SELECT * FROM Siparis_Detay;




USE OnlineAlisverisDB;
GO

INSERT INTO Siparis (MusteriID, OdemeTuru) VALUES (3, 'Havale');

DECLARE @LastSiparisID INT = SCOPE_IDENTITY();


INSERT INTO Siparis_Detay (SiparisID, UrunID, Adet, Fiyat) VALUES
(@LastSiparisID, 3, 1, 3000);

UPDATE S
SET ToplamTutar = (SELECT SUM(Adet * Fiyat) 
                   FROM Siparis_Detay 
                   WHERE SiparisID = S.SiparisID)
FROM Siparis S
WHERE S.SiparisID = @LastSiparisID;

-- Stok güncelleme
UPDATE U
SET Stok = U.Stok - SD.Adet
FROM Urun U
JOIN Siparis_Detay SD ON U.UrunID = SD.UrunID
WHERE SD.SiparisID = @LastSiparisID;


SELECT * FROM Siparis;
SELECT * FROM Siparis_Detay;
SELECT * FROM Urun;