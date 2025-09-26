
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name TEXT,
    Department TEXT,
    Salary REAL,
    YearsOfService INT
);

INSERT INTO Employees VALUES (101, 'Alice Johnson', 'HR', 60000.00, 5);
INSERT INTO Employees VALUES (102, 'Bob Williams', 'Sales', 75000.00, 3);
INSERT INTO Employees VALUES (103, 'Charlie Brown', 'HR', 62500.00, 8);
INSERT INTO Employees VALUES (104, 'David Lee', 'Sales', 80000.00, 4);
INSERT INTO Employees VALUES (105, 'Eve Davis', 'Engineering', 95000.00, 6);
INSERT INTO Employees VALUES (106, 'Frank White', 'Engineering', 105000.00, 10);
INSERT INTO Employees VALUES (107, 'Grace Hall', 'Sales', 72000.00, 2);
INSERT INTO Employees VALUES (108, 'Henry King', 'HR', 58000.00, 1);
INSERT INTO Employees VALUES (109, 'Ivy Scott', 'Engineering', 110000.00, 7);
INSERT INTO Employees VALUES (110, 'Jack Miller', 'Sales', 65000.00, 1);
SELECT
    Department,
    COUNT(EmployeeID) AS Number_of_Employees,
    SUM(Salary) AS Total_Department_Salary,
    AVG(Salary) AS Average_Department_Salary
FROM
    Employees
GROUP BY
    Department;
    SELECT
    Department,
    MAX(YearsOfService) AS Max_Years_of_Service,
    MIN(YearsOfService) AS Min_Years_of_Service
FROM
    Employees
GROUP BY
    Department;
    SELECT
    COUNT(DISTINCT Department) AS Total_Distinct_Departments
FROM
    Employees;
    SELECT
    Department,
    AVG(Salary) AS Average_Salary
FROM
    Employees
GROUP BY
    Department
HAVING
    Average_Salary > 70000.00;
    SELECT
    Department,
    ROUND(AVG(Salary), 2) AS Avg_Salary_Rounded,
    COUNT(*) AS Employee_Count
FROM
    Employees
GROUP BY
    Department
HAVING
    COUNT(*) >= 3;
    SELECT
    Department,
    MAX(Salary) AS Highest_Salary
FROM
    Employees
GROUP BY
    Department;