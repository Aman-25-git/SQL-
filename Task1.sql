create database company_db;

use company_db;

create table employees(emp_id INT primary key,
						emp_name varchar(60) NOT NULL,
                        age INT,
						department VARCHAR(30),
						salary DECIMAL(10,2),
						city VARCHAR(30),
						joining_date DATE
);

Alter table employees add column email varchar(100);
alter table employees modify column emp_name varchar(100) not null;
alter table employees drop column age;


insert into employees values (100,'Aman','DS',420000.00,'Hyderabad','2023-01-02','amanchakinala@gmail.com'),
							(101, 'Asha Rao', 'IT', 42000.00, 'Hyderabad', '2023-06-12', 'asha@example.com'),
							(102, 'Ravi Kumar', 'Sales', 28000.00, 'Pune', '2024-01-08', 'ravi@example.com'),
							(103, 'Priya Shah', 'Finance', 55000.00, 'Mumbai', '2022-03-15', 'priya@example.com'),
							(104, 'Arjun Das', 'IT', 62000.00, 'Bengaluru', '2021-09-20', 'arjun@example.com'),
							(105, 'Neha Reddy', 'HR', 30000.00, 'Hyderabad', '2024-07-01', 'neha@example.com'),
							(106, 'Kiran Patel', 'Sales', 36000.00, 'Chennai', '2023-11-06', 'kiran@example.com'),
							(107, 'Meera Nair', 'Marketing', 48000.00, 'Kochi', '2022-05-10', 'meera@example.com'),
							(108, 'Vikram Singh', 'IT', 51000.00, 'Hyderabad', '2023-02-14', 'vikram@example.com'),
							(109, 'Divya Jain', 'Finance', 29000.00, 'Pune', '2025-04-07', 'divya@example.com'),
							(110, 'Sai Teja', 'HR', 33000.00, 'Warangal', '2024-10-21', 'sai@example.com');
                            

update employees set salary=800000.00 where emp_id=100;   
update employees set department = 'CSE' where emp_id=103;
delete from employees where emp_id=110;

select * from employees;
select * from employees where department='IT';
select * from employees where salary>30000;
select * from employees where city='Hyderabad';


select * from employees 
ORDER BY salary DESC, 
emp_id ASC;


SELECT * FROM employees
ORDER BY salary DESC, emp_id ASC
LIMIT 5;

select distinct department from employees order by department;

SELECT emp_name AS employee_name, salary AS employee_salary
FROM employees;

select * from employees order by joining_date asc, emp_id asc; 

SELECT * FROM employees
ORDER BY emp_id ASC
LIMIT 5 OFFSET 1;

