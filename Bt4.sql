DROP TABLE IF EXISTS Pharmacy_Inventory;
CREATE TABLE Pharmacy_Inventory (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(100) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT NOT NULL
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'BATCH001', '2025-06-01', 500),
('Paracetamol', 'BATCH002', '2025-08-15', 300),
('Ibuprofen',   'BATCH003', '2025-07-20', 200),
('Amoxicillin', 'BATCH004', '2025-05-10', 400),
('Paracetamol', 'BATCH005', '2025-12-01', 150),
('Ibuprofen',   'BATCH006', '2025-09-25', 100),
('Cetirizine',  'BATCH007', '2026-01-10', 600),
('Paracetamol', 'BATCH008', '2024-12-31', 50);

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date BETWEEN '2025-01-01' AND '2025-12-31';

DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_composite ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date BETWEEN '2025-01-01' AND '2025-12-31';

EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date = '2025-06-01';

SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%cet%';

SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Paracet%';

CREATE FULLTEXT INDEX ft_idx_drug_name ON Pharmacy_Inventory(Drug_Name);

SELECT * FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('cet' IN NATURAL LANGUAGE MODE);