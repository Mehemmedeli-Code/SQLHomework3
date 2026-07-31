CREATE DATABASE HomeworkSQL3

USE HomeworkSQL3


CREATE TABLE Depots
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    ZipCode NVARCHAR(20) NOT NULL
);


CREATE TABLE Medicines
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Manufacturer NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);


CREATE TABLE Pharmacies
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    ZipCode NVARCHAR(20) NOT NULL
);


CREATE TABLE DepotMedicines
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DepotId INT NOT NULL,
    MedicineId INT NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT FK_DepotMedicines_Depots
        FOREIGN KEY (DepotId)
        REFERENCES Depots(Id),

    CONSTRAINT FK_DepotMedicines_Medicines
        FOREIGN KEY (MedicineId)
        REFERENCES Medicines(Id)
);


CREATE TABLE PharmaciesMedicines
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    PharmacyId INT NOT NULL,
    MedicineId INT NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT FK_PharmaciesMedicines_Pharmacies
        FOREIGN KEY (PharmacyId)
        REFERENCES Pharmacies(Id),

    CONSTRAINT FK_PharmaciesMedicines_Medicines
        FOREIGN KEY (MedicineId)
        REFERENCES Medicines(Id)
);


INSERT INTO Depots (Name, City, ZipCode)
VALUES
('Central Depot', 'Baku', '1000'),
('North Depot', 'Baku', '1100'),
('Ganja Depot', 'Ganja', '2000');



INSERT INTO Medicines (Name, Manufacturer, Price)
VALUES
('Aspirin', 'Bayer', 5.50),
('Paracetamol', 'Johnson', 3.20),
('Nurofen', 'Reckitt', 8.90),
('Vitamin C', 'Solgar', 12.50),
('Amoxicillin', 'Sandoz', 15.00);



INSERT INTO Pharmacies (Name, City, ZipCode)
VALUES
('Central Pharmacy', 'Baku', '1000'),
('Sehiyye Pharmacy', 'Baku', '1100'),
('Ganja Pharmacy', 'Ganja', '2000');



INSERT INTO DepotMedicines (DepotId, MedicineId, Quantity)
VALUES
(1, 1, 100),
(1, 2, 200),
(2, 3, 150),
(2, 4, 80),
(3, 5, 120);


INSERT INTO PharmaciesMedicines (PharmacyId, MedicineId, Quantity)
VALUES
(1, 1, 20),
(1, 2, 5),
(2, 3, 15),
(2, 4, 8),
(3, 5, 25);



CREATE VIEW vw_AllMedicines
AS
SELECT
    m.Name AS [Medicine Name],
    m.Price AS [Price],
    m.Manufacturer AS [Manufacturer],
    p.Name AS [Pharmacy Name],
    d.Name AS [Depot Name]
FROM Medicines m
JOIN PharmaciesMedicines pm
    ON m.Id = pm.MedicineId
JOIN Pharmacies p
    ON pm.PharmacyId = p.Id
JOIN DepotMedicines dm
    ON m.Id = dm.MedicineId
JOIN Depots d
    ON dm.DepotId = d.Id;


SELECT *
FROM vw_AllMedicines
ORDER BY [Medicine Name] ASC;



CREATE VIEW vw_MedicinesLessThan10
AS
SELECT
    m.Id AS [Medicine Id],
    m.Name AS [Medicine Name],
    m.Manufacturer AS [Manufacturer],
    m.Price AS [Price],

    p.Id AS [Pharmacy Id],
    p.Name AS [Pharmacy Name],
    p.City AS [City],
    p.ZipCode AS [ZipCode],

    pm.Quantity AS [Quantity]

FROM Medicines m

JOIN PharmaciesMedicines pm
    ON m.Id = pm.MedicineId

JOIN Pharmacies p
    ON pm.PharmacyId = p.Id

WHERE pm.Quantity < 10;


SELECT *
FROM vw_MedicinesLessThan10;


CREATE NONCLUSTERED INDEX IX_Medicines_Manufacturer
ON Medicines(Manufacturer);


CREATE NONCLUSTERED INDEX IX_Pharmacies_City
ON Pharmacies(City);


SELECT *
FROM Medicines
ORDER BY Name ASC;


SELECT *
FROM Medicines
ORDER BY Price DESC;



EXEC sp_helpindex 'Medicines';

EXEC sp_helpindex 'Pharmacies';
