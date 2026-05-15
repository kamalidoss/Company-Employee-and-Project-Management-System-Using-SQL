CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    budget DECIMAL(12,2),
    emp_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

INSERT INTO Departments VALUES
(1, 'HR', 'Chennai'),
(2, 'IT', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Marketing', 'Delhi'),
(5, 'Operations', 'Hyderabad');

INSERT INTO Employees VALUES
(101, 'Arun', 50000, '2022-01-15', 2),
(102, 'Divya', 60000, '2021-03-10', 1),
(103, 'Karthik', 75000, '2020-07-22', 2),
(104, 'Meena', 45000, '2023-02-05', 3),
(105, 'Rahul', 55000, '2022-11-18', 1),
(106, 'Priya', 72000, '2020-09-12', 2),
(107, 'Sanjay', 48000, '2023-01-10', 4),
(108, 'Anita', 65000, '2021-06-18', 5),
(109, 'Vikram', 58000, '2022-04-25', 3),
(110, 'Sneha', 53000, '2023-07-30', 1),
(111, 'Manoj', 82000, '2019-12-11', 2),
(112, 'Lakshmi', 47000, '2022-08-19', 4),
(113, 'Ravi', 90000, '2018-03-14', 2),
(114, 'Keerthi', 61000, '2021-11-09', 5),
(115, 'Ajay', 54000, '2023-05-20', 3),
(116, 'Deepa', 76000, '2020-02-17', 2),
(117, 'Kiran', 49500, '2022-09-29', 4),
(118, 'Pooja', 68000, '2021-01-05', 1),
(119, 'Arvind', 73000, '2020-10-21', 5),
(120, 'Nisha', 51000, '2023-03-12', 3);

INSERT INTO Projects VALUES
(201, 'Website Development', 200000, 101),
(202, 'Recruitment Drive', 50000, 102),
(203, 'Mobile App', 300000, 103),
(204, 'Audit System', 150000, 104),
(205, 'Training Program', 40000, 105),
(206, 'Cloud Migration', 400000, 106),
(207, 'SEO Optimization', 80000, 107),
(208, 'ERP Implementation', 500000, 108),
(209, 'Tax Automation', 120000, 109),
(210, 'HR Portal', 95000, 110),
(211, 'AI Chatbot', 350000, 111),
(212, 'Cyber Security', 450000, 113),
(213, 'Data Warehouse', 600000, 116),
(214, 'Brand Campaign', 150000, 112),
(215, 'Inventory Control', 200000, 114),
(216, 'Payroll System', 110000, 115),
(217, 'Mobile Banking', 700000, 119),
(218, 'Customer Analytics', 320000, 118),
(219, 'Performance Tracking', 140000, 117),
(220, 'Digital Marketing', 180000, 107),
(221, 'Internal Audit', 100000, 104),
(222, 'Recruitment Automation', 90000, 102),
(223, 'Server Upgrade', 250000, 101),
(224, 'CRM Integration', 300000, 108),
(225, 'Quality Testing', 130000, 103);

/*Basic INNER JOIN
1. Show employee name and department name.*/

select e.emp_name,d.dept_name
from employees as e
inner join departments as d on e.dept_id=d.dept_id;

-- 2. Show employee name and department location.

select e.emp_name,d.location
from employees as e
inner join departments as d on e.dept_id=d.dept_id;

-- 3.Show employee name and project name.

select e.emp_name,p.project_name
from employees as e
inner join projects as p on e.emp_id=p.emp_id;

-- 4. Show project name and employee salary.

select p.project_name,e.salary
from employees as e
inner join projects as p on e.emp_id=p.emp_id;

-- 5. Show department name and employee hire date.

select e.hire_date,d.dept_name
from employees as e
inner join departments as d on e.dept_id=d.dept_id;

/*3-Table JOIN
1. Show employee name, department name, and project name.*/

select e.emp_name,p.project_name,d.dept_name
from employees as e
inner join projects as p on e.emp_id=p.emp_id
inner join departments as d on e.dept_id =d.dept_id;

-- 2.Show all departments including those without employees.

select e.emp_name,d.dept_name
from departments as d
left join employees as e on d.dept_id=e.dept_id;

-- 3.Show projects even if employee record is missing (RIGHT JOIN).

select e.emp_name,p.project_name
from  employees as e
right join  projects as p on p.emp_id=e.emp_id;

-- 4.Show employees who are not assigned to any project.

select e.emp_name,p.project_name
from  employees as e
left join  projects as p on p.emp_id=e.emp_id;

-- 5. Show employee name, salary, and project budget.

select e.emp_name,e.salary,p.budget
from  employees as e
inner join  projects as p on p.emp_id=e.emp_id;

-- 6. Show department name and total number of projects.

select d.dept_name,count(p.project_id) as total_projects
from departments as d
left join employees as e on d.dept_id = e.dept_id
left join projects as p on e.emp_id = p.emp_id
group by dept_name;

-- 7.Show all employees working in departments located in Bangalore.

select e.emp_name,d.location
from employees as e
left join  departments as d on e.dept_id=d.dept_id
where d.location='bangalore';

-- 8.Show departments that currently have no projects.

select d.dept_name
from departments as d
left join employees as e on d.dept_id=e.dept_id
left join projects as p on e.emp_id=p.emp_id
where p.project_id is null;

use companydb;

-- 1.	Find employees whose salary is greater than the average salary of all employees.

select emp_name, salary from employees 
where salary > (select avg(salary) from employees);

-- 2.	Find employees who earn more than Ravi.

select emp_name,salary from employees
where salary > (select salary from employees where emp_id = 3);

-- 3.	Find employees who joined after Meena.

select emp_name, hire_date from employees 
where hire_date > (select hire_date from employees where emp_id=104) ;

-- 4.Find employees whose salary is greater than the average salary of the IT department.

select emp_name,salary
from employees
where salary > (select avg(salary) from employees where dept_id=2);

CREATE DATABASE CompanyDB;
USE CompanyDB;

-- 2CREATE TABLES
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE,
    PerformanceRating INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- INSERT SAMPLE DATA
INSERT INTO Departments (DeptName, Location) VALUES
('HR', 'Chennai'),
('Finance', 'Bangalore'),
('IT', 'Hyderabad'),
('Marketing', 'Pune');

INSERT INTO Employees (EmpName, DeptID, Salary, JoinDate, PerformanceRating) VALUES
('Aarav', 3, 75000, '2022-06-15', 5),
('Diya', 2, 60000, '2023-02-01', 4),
('Ravi', 1, 45000, '2024-03-20', 3),
('Meena', 3, 82000, '2021-11-10', 5),
('Karan', 4, 50000, '2022-12-25', 2),
('Sneha', 2, 70000, '2023-07-05', 4),
('Vikram', 3, 65000, '2024-01-12', 3);

-- 5.Find employees whose performance rating is higher than the average performance rating of all employees.

select empname,performancerating 
from employees
where performancerating>(select avg(performancerating) from employees);

-- Multirow subquery
-- 1.Find employees who work in departments located in Chennai or Bangalore.

select empname,deptid
from employees 
where deptid in (select deptid from departments where location in ('Chennai'or'Bangalore'));

-- 2.Find employees who work in departments located in Pune.

select empname,deptid
from employees 
where deptid in (select deptid from departments where location = 'Pune');

-- 3.Find employees whose salary is greater than any employee in the Marketing department.

select empname,deptid,salary
from employees 
where salary > any (select salary from employees where deptid=4);

-- 4.	Find employees whose salary is greater than all employees in the HR department.

select empname,deptid,salary
from employees 
where salary > all (select salary from employees where deptid=1);

-- 5.Find employees who belong to departments that have employees with performance rating = 5.

select deptid,deptname
from  departments
where deptid =  exists (select deptid from employees where performancerating=5);

-- 1.Find employees whose salary is greater than the average salary of their department.

select e1.empname,e1.salary,e1.deptid
from employees e1
where e1.salary > (select avg(e2.salary) from employees e2 where e1.deptid=e2.deptid);

-- 2.Find employees who earn the highest salary in their department.

select e1.deptid,e1.empname,e1.salary
from employees e1
where e1.salary = (select max(e2.salary) 
				    from employees e2
					where e1.deptid=e2.deptid);

-- 3.Find employees whose performance rating is higher than the average performance rating in their department.

select e1.empname,e1.performancerating,e1.deptid
from employees e1
where e1.performancerating > (select avg(e2.performancerating) from employees e2 where e1.deptid=e2.deptid);

-- 4.Find employees who joined after the average join date of their department.

select e1.empname,e1.joindate,e1.deptid
from employees e1
where e1.joindate > (select avg(e2.joindate) from employees e2 where e1.deptid=e2.deptid);

-- 5.Find employees whose salary is less than the maximum salary in their department.

select e1.empname,e1.salary,e1.deptid
from employees e1
where e1.salary < (select max(e2.salary) from employees e2 where e1.deptid=e2.deptid);

-- 6.Find employees whose salary is equal to the minimum salary in their department.

select e1.empname,e1.salary,e1.deptid
from employees e1
where e1.salary = (select min(e2.salary) from employees e2 where e1.deptid=e2.deptid);

-- 7.Find departments that have employees earning more than 70000.

SELECT 
    d.deptname
FROM
    departments d
WHERE
    EXISTS( SELECT 
            1
        FROM
            employees e
        WHERE
            e.deptid = d.deptid AND e.salary > 70000);

-- 8.Find employees whose salary is greater than at least one employee in their department.

SELECT e1.empname, e1.salary, e1.deptid
FROM employees e1
WHERE EXISTS (
    SELECT 1
    FROM employees e2
    WHERE e1.deptid = e2.deptid
    AND e1.salary > e2.salary
);

-- 9.Find employees who are the only employee in their department.

select e1.empname,e1.deptid,e1.empid
from employees e1
where not exists ( select 1
					from employees e2 
                    where e1.empid = e2.empid 
                    and e1.deptid<>e2.deptid);

-- 10.Find employees whose salary is greater than the average salary of employees who joined after them.

select e1.empname,e1.salary
from employees e1
where e1.salary > (select avg(e2.salary) from employees e2 where e1.joindate<e2.joindate);


use companydb;

