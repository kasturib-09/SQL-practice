CREATE DATABASE company;
use company;

CREATE TABLE Employees(
id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
department VARCHAR(50),
salary DECIMAL(10,2),
hire_date DATE
); 

INSERT INTO employees (first_name, last_name, department, salary, hire_date) VALUES
('John', 'Doe', 'HR', 60000.00, '2022-05-10'),
('Jane', 'Smith', 'IT', 75000.00, '2021-08-15'),
('Alice', 'Johnson', 'Finance', 82000.00, '2019-03-20'),
('Bob', 'Williams', 'IT', 72000.00, '2020-11-25'),
('Charlie', 'Brown', 'Marketing', 65000.00, '2023-01-05');

SELECT * FROM Employees; 
SELECT first_name as 'First Name', last_name as 'Last Name', department as 'Department' FROM Employees;
SELECT * FROM Employees WHERE department="IT" ORDER BY salary DESC; 
SELECT * FROM Employees limit 2;
SELECT distinct department FROM Employees; 

SELECT concat(first_name,' ',last_name) as 'Full Name', YEAR(hire_date), ROUND(salary,1) FROM Employees WHERE salary > 70000 ;

SELECT avg(salary) FROM Employees; 
SELECT * FROM Employees WHERE salary > (SELECT avg(salary) FROM Employees);

SELECT first_name, last_name FROM Employees WHERE department= 'IT' UNION
SELECT first_name, last_name FROM Employees WHERE department= 'HR';

 SELECT count(*), department FROM Employees GROUP BY department; 
 
 SELECT now() as 'time';
select 5*2;
 SELECT length('HELLO');
 SELECT 5<3;

SELECT '100' < '2' ;
SELECT 100 < '2' ;
SELECT 100 < '2fcjh' 



