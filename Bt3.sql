SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Invoices i
JOIN Departments d ON i.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Invoices i
JOIN Departments d ON i.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View SET Total_Revenue = 99999 WHERE Dept_Name = 'Nội';