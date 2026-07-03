-- 03.07.2026 --

CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    dept VARCHAR(30),
    gender VARCHAR(10)
);
INSERT INTO Employee VALUES
(1,'Amit Sharma','amit@gmail.com',45000,'HR','Male'),
(2,'Priya Patil','priya@gmail.com',50000,'IT','Female'),
(3,'Rahul Verma','rahul@gmail.com',55000,'Finance','Male'),
(4,'Sneha Joshi','sneha@gmail.com',48000,'Marketing','Female'),
(5,'Rohan Kale','rohan@gmail.com',60000,'IT','Male'),
(6,'Pooja Singh','pooja@gmail.com',52000,'HR','Female'),
(7,'Karan Mehta','karan@gmail.com',65000,'Finance','Male'),
(8,'Neha Desai','neha@gmail.com',47000,'Marketing','Female'),
(9,'Vikas Gupta','vikas@gmail.com',58000,'IT','Male'),
(10,'Anjali More','anjali@gmail.com',49000,'HR','Female'),
(11,'Sagar Patil','sagar@gmail.com',62000,'Finance','Male'),
(12,'Komal Shah','komal@gmail.com',51000,'IT','Female'),
(13,'Arjun Roy','arjun@gmail.com',56000,'Marketing','Male'),
(14,'Riya Jain','riya@gmail.com',53000,'HR','Female'),
(15,'Manish Kumar','manish@gmail.com',61000,'IT','Male'),
(16,'Shweta Rao','shweta@gmail.com',50000,'Finance','Female'),
(17,'Aditya Singh','aditya@gmail.com',57000,'Marketing','Male'),
(18,'Meera Patil','meera@gmail.com',54000,'HR','Female'),
(19,'Nitin Sharma','nitin@gmail.com',63000,'IT','Male'),
(20,'Kavita Joshi','kavita@gmail.com',52000,'Finance','Female'),
(21,'Yash Patel','yash@gmail.com',59000,'Marketing','Male'),
(22,'Pallavi More','pallavi@gmail.com',55000,'HR','Female'),
(23,'Akash Gupta','akash@gmail.com',64000,'IT','Male'),
(24,'Sakshi Jain','sakshi@gmail.com',51000,'Finance','Female'),
(25,'Deepak Verma','deepak@gmail.com',60000,'Marketing','Male');

-- 10 Views Commands --
CREATE VIEW v_all_employee AS
SELECT * FROM Employee;

CREATE VIEW v_it_employee AS
SELECT * FROM Employee
WHERE dept='IT';

CREATE VIEW v_hr_employee AS
SELECT * FROM Employee
WHERE dept='HR';

CREATE VIEW v_female_employee AS
SELECT * FROM Employee
WHERE gender='Female';

CREATE VIEW v_male_employee AS
SELECT * FROM Employee
WHERE gender='Male';

CREATE VIEW v_high_salary AS
SELECT * FROM Employee
WHERE salary > 55000;

CREATE VIEW v_employee_name_email AS
SELECT id,name,email
FROM Employee;

CREATE VIEW v_finance_employee AS
SELECT * FROM Employee
WHERE dept='Finance';

CREATE VIEW v_marketing_employee AS
SELECT * FROM Employee
WHERE dept='Marketing';

CREATE VIEW v_salary_details AS
SELECT name,salary,dept
FROM Employee;

-- 5 Indexes Commands --
CREATE INDEX idx_name
ON Employee(name);

CREATE INDEX idx_email
ON Employee(email);

CREATE INDEX idx_dept
ON Employee(dept);

CREATE INDEX idx_salary
ON Employee(salary);

CREATE INDEX idx_gender
ON Employee(gender);

-- Check Views --
SELECT * FROM v_all_employee;
SELECT * FROM v_it_employee;
SELECT * FROM v_high_salary;

-- Show Indexes --
SHOW INDEXES FROM Employee;