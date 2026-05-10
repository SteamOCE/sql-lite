CREATE TABLE IF NOT EXISTS DEPARTMENT (
    EMLOYEE_ID TEXT,
    NAME TEXT,
    DEPARTMENT_ID TEXT,
    MANAGER_ID TEXT,
    SALARY REAL
);

INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES
('100', 'STEVEN KING', '90', '100', 24000),
('101, 'NEENA', '90', '100', 17000),
('102', 'LEX', '90', '102', 17000),
('103', 'BRUCE', '6O', '103', 4800),
('104', 'DIANA', '60', '103', 25000),
('105', 'VALI', '50', '100', 42000),
('1973', 'LUV', '60', '102', 5000),
('106', 'DAVID', '90', '100', 6000);

SELECT department_id AS "Department Code",
    COUNT(*) AS "No of Employees"
FROM DEPARTMENT
GROUP BY department_id;

SELECT department_id, SUM(salary)
FROM DEPARTMENT
GROUP BY department_id

SELECT department_id AS "Department Code",
   COUNT(*) AS "No of Employees",
   SUM(salary) AS "Total Salary"
FROM DEPARTMENT
GROUP BY department_id;

SELECT department_id AS "Department Code",
   SUM(salary) AS "Total Salary"
FROM DEPARTMENT
WHERE MANAGER_ID = '103'
GROUP BY department_id;

SELECT department_id COUNT(*) AS "NO. of Employees"
FROM DEPARTMENT 
GROUP BY department_id
HAVING COUNT(*) > 2;