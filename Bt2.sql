DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '090123456';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090123456';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

DROP INDEX idx_phone ON Patients;

SET @start = NOW(6);
DELIMITER //
CREATE PROCEDURE Insert1000()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Test ', i), CONCAT('092', i), FLOOR(RAND()*100), 'HCMC');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL Insert1000();
SET @end = NOW(6);
SELECT TIMEDIFF(@end, @start) AS insert_without_index;

DELETE FROM Patients WHERE Phone LIKE '092%';

CREATE INDEX idx_phone ON Patients(Phone);

SET @start = NOW(6);
CALL Insert1000();
SET @end = NOW(6);
SELECT TIMEDIFF(@end, @start) AS insert_with_index;

DROP INDEX idx_phone ON Patients;
DROP PROCEDURE Insert1000;
DROP PROCEDURE SeedPatients;