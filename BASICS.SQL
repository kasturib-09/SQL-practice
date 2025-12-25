create table employees(
employee_id int primary key auto_increment,
first_name varchar(50) not null,
last_name varchar(50) not null,
hire_date date ,
email varchar(100) unique,
phone_number varchar(100) unique,
salary decimal(10,2) CHECK (salary > 0.0),
employee_status enum('active', 'on leave', 'terminated') default 'active',
created_at timestamp default CURRENT_TIMESTAMP,
updated_at timestamp default current_timestamp on update current_timestamp
);


INSERT INTO employees(
first_name,
last_name,
email,
phone_number,
salary)
VALUES(
'JOHN',
'SMITH',
'john.smith@company.com',
'+1-123-456-7890',
75000.0
);

select * from employees;
select * from departments;
 
 
CREATE TABLE departments(
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(100) NOT NULL,
location VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE current_timestamp
);

ALTER TABLE employees
add column description text;

ALTER TABLE employees
ADD COLUMN emergency_contact VARCHAR(100);

ALTER TABLE employees
ADD CHECK (emergency_contact REGEXP '[A-Za-z]+: [0-9+-]+$');

ALTER TABLE employees
modify COLUMN department_id INT not null;

alter table employees add foreign key (department_id) references departments(department_id); 

INSERT INTO departments(department_name,location) VALUES
('IT','Building A'),
('HR','Building B'),
('Sales','Building C');


drop table employees,departments;



