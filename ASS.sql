CREATE DATABASE University1414;
USE University1414;

CREATE TABLE DEPARTMENT (
    DeptID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Strength INT NOT NULL,
    Budget DECIMAL(15, 2) NOT NULL
);

CREATE TABLE OFFICER (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Salary DECIMAL(18, 2) NOT NULL,
    DeptID INT NOT NULL,
    Phone DECIMAL(10, 0),
    CONSTRAINT FK_Officer_Department 
        FOREIGN KEY (DeptID) REFERENCES DEPARTMENT(DeptID)
);

INSERT INTO DEPARTMENT (DeptID, Name, Strength, Budget) VALUES
(1, 'Sales', 50, 500000.00),
(2, 'Purchase', 40, 300000.00),
(3, 'HR', 30, 200000.00),
(4, 'IT', 60, 700000.00),
(5, 'Finance', 45, 400000.00);

INSERT INTO OFFICER (EmpID, Name, Salary, DeptID, Phone) VALUES
(101, 'Susan', 60000.00, 1, '9876543210'),
(102, 'Suresha', 65000.00, 1, '9123456789'),
(103, 'Sachin', 70000.00, 2, '9988776655'),
(104, 'Michael', 88000.00, 3, '9876501234'),
(105, 'Sullivan', 75000.00, 4, '9123454321'),
(106, 'Sultan', 72000.00, 5, '9876123456'),
(107, 'John', 55000.00, 1, '9876541230');

SELECT * FROM DEPARTMENT;
SELECT * FROM OFFICER;

-- Q1
SELECT Name
FROM OFFICER
WHERE LENGTH(Name) = 7
  AND Name LIKE 'Su%';

-- Q2
SELECT o.Name AS OfficerName, d.Name AS DepartmentName
FROM OFFICER AS o
INNER JOIN DEPARTMENT AS d ON o.DeptID = d.DeptID
WHERE d.Name = 'Sales';

-- Q3
SELECT Name, Strength
FROM DEPARTMENT
WHERE Strength = (SELECT MAX(Strength) FROM DEPARTMENT);

-- Q4
SELECT o.Name AS OfficerName, d.Name AS DepartmentName, d.Strength
FROM OFFICER AS o
JOIN DEPARTMENT AS d ON o.DeptID = d.DeptID
WHERE d.Strength = (SELECT MAX(Strength) FROM DEPARTMENT);

-- Q5
SELECT o.Name AS OfficerName
FROM OFFICER AS o
JOIN DEPARTMENT AS d ON o.DeptID = d.DeptID
WHERE d.Strength < (
    SELECT MAX(Strength)
    FROM DEPARTMENT
    WHERE Name IN ('Sales', 'Purchase')
);

-- Q6
UPDATE DEPARTMENT d
JOIN OFFICER o ON d.DeptID = o.DeptID
SET d.Strength = 20
WHERE o.Name = 'Sachin';

SELECT * FROM DEPARTMENT;