# Company Employee and Project Management System 🏢

## Objective
The objective of this project is to design and analyze a relational company database using SQL. The project demonstrates employee, department, and project management using joins, subqueries, correlated subqueries, and analytical SQL queries.

---

## Project Description
This project manages three major entities:

1. Departments
2. Employees
3. Projects

The database is designed to establish relationships between departments, employees, and projects while performing advanced SQL operations for business analysis and reporting.

The project demonstrates:
- Relational database design
- JOIN operations
- Aggregate analysis
- Subqueries
- Correlated subqueries
- EXISTS, ANY, and ALL operators
- Employee and project analytics

---

## Database Schema

### Departments Table
Stores department details.

| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| dept_id / DeptID | INT | PRIMARY KEY |
| dept_name / DeptName | VARCHAR(50) | - |
| location | VARCHAR(50) | - |

---

### Employees Table
Stores employee information.

| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| emp_id / EmpID | INT | PRIMARY KEY |
| emp_name / EmpName | VARCHAR(50) | - |
| salary | DECIMAL(10,2) | - |
| hire_date / JoinDate | DATE | - |
| dept_id / DeptID | INT | FOREIGN KEY |
| PerformanceRating | INT | - |

---

### Projects Table
Stores project details assigned to employees.

| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| project_id | INT | PRIMARY KEY |
| project_name | VARCHAR(100) | - |
| budget | DECIMAL(12,2) | - |
| emp_id | INT | FOREIGN KEY |

---

## Features
- Relational database design
- Primary and foreign key implementation
- INNER JOIN, LEFT JOIN, and RIGHT JOIN
- Multi-table JOIN operations
- Aggregate functions and grouping
- Single-row and multi-row subqueries
- Correlated subqueries
- EXISTS, ANY, and ALL operators
- Employee and department analysis
- Salary and performance analysis
- Project allocation analysis

---

## SQL Concepts Covered
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT Statement
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- GROUP BY
- COUNT()
- AVG()
- MAX()
- MIN()
- Subqueries
- Correlated Subqueries
- EXISTS
- ANY
- ALL
- Aggregate Functions
- Foreign Key Constraints

---

## Queries Implemented

### JOIN Queries
- Show employee names with department names
- Display employee names with project names
- Display project budgets and employee salaries
- Show department-wise total projects
- Find employees working in Bangalore departments
- Display departments without projects

### Aggregate & Analytical Queries
- Count total projects by department
- Compare employee salaries with department averages
- Find highest and minimum salary employees
- Analyze employee performance ratings

### Subqueries
- Employees earning more than average salary
- Employees earning more than Ravi
- Employees who joined after Meena
- Employees with salary higher than department averages

### Multi-row Subqueries
- Employees working in departments located in Chennai or Bangalore
- Employees earning more than ALL employees in HR
- Employees earning more than ANY employee in Marketing

### Correlated Subqueries
- Employees with highest salary in their department
- Employees whose salary exceeds department average
- Employees with performance rating above department average
- Employees who joined after average department join date

### EXISTS Queries
- Departments with employees earning above 70000
- Employees earning more than at least one employee in their department
- Employees who are the only employee in their department

---

## Sample Business Questions Solved

1. Which employees are assigned to which projects?
2. Which department has the highest number of projects?
3. Which employees earn above the company average salary?
4. Which departments have no active projects?
5. Which employees have the best performance ratings?
6. Which employees earn the maximum salary in their department?
7. Which departments contain high-performing employees?

---

## Learning Outcomes
By completing this project, you will learn:
- How relational databases are structured
- How to implement relationships using foreign keys
- How JOIN operations combine data from multiple tables
- How subqueries and correlated subqueries work
- How EXISTS, ANY, and ALL operators function
- How SQL is used for business and employee analytics

---

## Conclusion
This project provides practical experience in SQL-based company management systems and business analytics. It demonstrates advanced SQL querying techniques commonly used in enterprise-level employee, department, and project management systems.

---
