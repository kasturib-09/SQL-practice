CREATE DATABASE bankdb1 ;
USE bankdb1 ;

CREATE TABLE employees(
emp_id INT AUTO_INCREMENT PRIMARY KEY,
fname VARCHAR(100),
lname VARCHAR(100),
desig VARCHAR(100) DEFAULT 'Probation',
dept VARCHAR(100),
salary DECIMAL(10,2)
);

INSERT INTO employees(emp_id, fname, lname, desig, dept, salary) VALUES
(101, "Raju", "Rastogi", "Manager", "Loan", 37000),
(102, "Sham", "Mohan", "Cashier", "Cash", 32000),
(103, "Baburao", "Apte", "Associate", "Loan", 25000),
(104, "Paul", "Philip", "Accountant", "Account", 45000),
(105, "Alex", "Watt", "Associate", "Deposit", 35000),
(106, "Rick", "Watt", "Manager", "Account", 65000),
(107, "Leena", "Jhonson", "Lead", "Cash", 25000),
(108, "John", "Paul", "Manager", "IT", 75000),
(109, "Alex", "Watt", "Probation", "Loan", 40000);

INSERT INTO employees(salary) VALUES
(37000),
(32000),
(25000),
(45000),
(35000),
(65000),
(25000),
(75000),
(40000);

ALTER TABLE employees
ADD COLUMN salary text; 

SELECT * FROM employees;
SELECT emp_id, name FROM employees;
SELECT * FROM employees WHERE dept="Loan";
SELECT * FROM employees WHERE emp_id=101;
SELECT emp_id, name FROM employees WHERE emp_id=101;
UPDATE employees SET dept='IT' WHERE emp_id=103;
DELETE FROM employees WHERE name="Sham";

DROP table employees;
 
CREATE DATABASE stores1;
use stores1;

 CREATE TABLE authors(auth_id INT AUTO_INCREMENT PRIMARY KEY, auth_name VARCHAR(50));
 INSERT INTO authors(auth_name) VALUES ('Raju'), ('Sham'), ('Baburao'), ('Paul');
 
 CREATE TABLE books(book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(50), ratings INT,
 au_id INT, FOREIGN KEY (au_id) REFERENCES authors(auth_id) ON DELETE CASCADE);
 
INSERT INTO books(title, ratings, au_id) VALUES
('Story of Raju', 5, 1),
('Story of Baburao', 4, 3),
('Raju - The Great Man', 2, 1),
('Love story by Sham', 1, 2);

SELECT * FROM authors;
SELECT * FROM books;

DROP TABLE books;

USE bankdb1;

DELIMITER $$
CREATE PROCEDURE emp_info()
BEGIN
 SELECT * FROM employees ORDER BY salary;
END$$
DELIMITER ;

SELECT emp_id FROM employees WHERE fname= "Sham";

DELIMITER $$
CREATE PROCEDURE get_empid(IN p_fname VARCHAR(50))
BEGIN
 SELECT emp_id FROM employees
 WHERE fname= p_fname;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE get_sum_by_dept(IN p_dept VARCHAR(50), OUT p_sum DECIMAL(10,2) )
BEGIN
 SELECT SUM(salary) INTO p_sum FROM employees
 WHERE dept= p_dept;
END$$
DELIMITER ;

-- USER DEFINED FUNCTION
DELIMITER $$
CREATE FUNCTION emp_name_max_salary() RETURNS VARCHAR(50) DETERMINISTIC NO SQL READS SQL DATA
BEGIN
DECLARE v_max INT;
DECLARE v_emp_name VARCHAR(50);

 SELECT MAX(salary) INTO v_max FROM employees;
 SELECT fname INTO v_emp_name FROM employees WHERE salary = v_max;
 
 return v_emp_name;
END$$
DELIMITER ;

SELECT * FROM employees;

-- WINDOW FUNCTIONS
SELECT emp_id, fname, dept, salary, MAX(salary) OVER(PARTITION BY dept) AS sum_salary FROM employees;
SELECT emp_id, dept, salary, ROW_NUMBER()  OVER(PARTITION BY dept) AS row_no FROM employees;
SELECT emp_id, dept, salary, RANK()  OVER(ORDER BY salary) AS rank_sal FROM employees;
SELECT emp_id, dept, salary, DENSE_RANK()  OVER(ORDER BY salary) AS rank_sal FROM employees;
SELECT emp_id, dept, salary, LAG(salary)  OVER() AS lag_sal FROM employees;
SELECT emp_id, dept, salary, LEAD(salary)  OVER() AS lead_sal FROM employees;
SELECT emp_id, dept, salary, salary - LEAD(salary)  OVER(ORDER BY salary DESC) AS diff_sal FROM employees;
SELECT emp_id, dept, salary, salary - LAG(salary)  OVER(ORDER BY salary DESC) AS diff_sal FROM employees;





