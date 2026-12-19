CREATE DATABASE TestPOWERBI;
GO
USE TestPOWERBI;
GO


CREATE TABLE dbo.Employees (
    EmployeeID   INT PRIMARY KEY,
    FirstName    VARCHAR(50),
    LastName     VARCHAR(50),
    Email        VARCHAR(100),
    DepartmentID INT,
    HireDate     DATE,
    Salary       DECIMAL(10,2)
);

CREATE TABLE dbo.emp_bkp (          
    EmployeeID   INT,
    FirstName    VARCHAR(50),
    LastName     VARCHAR(50),
    Email        VARCHAR(100),
    DepartmentID INT,
    HireDate     DATE,
    Salary       DECIMAL(10,2)
);
GO

INSERT INTO dbo.Employees VALUES
(1, 'John',    'Smith',   'john.smith@example.com',    101, '2021-06-15', 75000.00),
(2, 'Jane',    'Doe',     'jane.doe@example.com',      101, '2020-03-10', 85000.00),
(3, 'Michael', 'Johnson', 'michael.johnson@example.com', 101, '2019-11-22', 95000.00),
(4, 'Emily',   'Davis',   'emily.davis@example.com',   103, '2022-01-05', 68000.00),
(5, 'William', 'Brown',   'william.brown@example.com', 102, '2018-07-19', 80000.00);

INSERT INTO dbo.emp_bkp VALUES
(100, 'John',    'Smith',   'john.smith@example.com',    101, '2021-06-15', 75000.00),
(100, 'Jane',    'Doe',     'jane.doe@example.com',      102, '2020-03-10', 85000.00),
(100, 'Michael', 'Johnson', 'michael.johnson@example.com', 101, '2019-11-22', 95000.00),
(100, 'Emily',   'Davis',   'emily.davis@example.com',   103, '2022-01-05', 68000.00),
(100, 'William', 'Brown',   'william.brown@example.com', 102, '2018-07-19', 80000.00),
(1,   'John',    'Smith',   'john.smith@example.com',    101, '2021-06-15', 75000.00),
(2,   'Jane',    'Doe',     'jane.doe@example.com',      102, '2020-03-10', 85000.00),
(3,   'Michael', 'Johnson', 'michael.johnson@example.com', 101, '2019-11-22', 95000.00),
(4,   'Emily',   'Davis',   'emily.davis@example.com',   103, '2022-01-05', 68000.00),
(5,   'William', 'Brown',   'william.brown@example.com', 102, '2018-07-19', 80000.00);
GO

SELECT * FROM dbo.Employees;
SELECT * FROM dbo.emp_bkp;



SELECT
    @@SERVERNAME                          AS ServerName,      -- use this as "Server" in Power BI
    SERVERPROPERTY('MachineName')         AS HostName,
    SERVERPROPERTY('InstanceName')        AS InstanceName,    -- NULL = default instance
    DB_NAME()     