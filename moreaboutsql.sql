create database windowFunctions;
use windowFunctions;

CREATE TABLE employees (
    emp_no INT PRIMARY KEY AUTO_INCREMENT,
    department VARCHAR(20),
    salary INT
);
 
INSERT INTO employees (department, salary) VALUES
('engineering', 80000),
('engineering', 69000),
('engineering', 70000),
('engineering', 103000),
('engineering', 67000),
('engineering', 89000),
('engineering', 91000),
('sales', 59000),
('sales', 70000),
('sales', 159000),
('sales', 72000),
('sales', 60000),
('sales', 61000),
('sales', 61000),
('customer service', 38000),
('customer service', 45000),
('customer service', 61000),
('customer service', 40000),
('customer service', 31000),
('customer service', 56000),
('customer service', 55000);
 
 
 -- OVER()                      -- gives every row in answers like avg in every row
SELECT emp_no, department, salary, AVG(salary) OVER() FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary, 
    MIN(salary) OVER(),
    MAX(salary) OVER()
FROM employees;
    
    
-- SELECT 
--     emp_no, department, salary, MIN(salary), MAX(salary)
-- FROM
--     employees;
 
		-- over (BY partition)
        
	SELECT 
    emp_no, 
    department, 
    salary, 
    AVG(salary) OVER(PARTITION BY department) AS dept_avg,
    AVG(salary) OVER() AS company_avg
FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary, 
    COUNT(*) OVER(PARTITION BY department) as dept_count
FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary, 
    SUM(salary) OVER(PARTITION BY department) AS dept_payroll,
    SUM(salary) OVER() AS total_payroll
FROM employees;

	-- order by with window funtion
SELECT 
    emp_no, 
    department, 
    salary, 
    SUM(salary) OVER(PARTITION BY department ORDER BY salary) AS rolling_dept_salary,
    SUM(salary) OVER(PARTITION BY department) AS total_dept_salary
FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary, 
    MIN(salary) OVER(PARTITION BY department ORDER BY salary DESC) as rolling_min
FROM employees;

	-- rank, row_number,dense rank
SELECT 
    emp_no, 
    department, 
    salary,
    ROW_NUMBER() OVER(PARTITION BY department ORDER BY SALARY DESC) as dept_row_number,
    RANK() OVER(PARTITION BY department ORDER BY SALARY DESC) as dept_salary_rank,
    RANK() OVER(ORDER BY salary DESC) as overall_rank,
    DENSE_RANK() OVER(ORDER BY salary DESC) as overall_dense_rank,
    ROW_NUMBER() OVER(ORDER BY salary DESC) as overall_num
FROM employees ORDER BY overall_rank;

	-- NTILE
SELECT 
    emp_no, 
    department, 
    salary,
    NTILE(4) OVER(PARTITION BY department ORDER BY salary DESC) AS dept_salary_quartile,
	NTILE(4) OVER(ORDER BY salary DESC) AS salary_quartile
FROM employees;

	-- frist_value
SELECT 
    emp_no, 
    department, 
    salary,
    FIRST_VALUE(emp_no) OVER(PARTITION BY department ORDER BY salary DESC) as highest_paid_dept,
    FIRST_VALUE(emp_no) OVER(ORDER BY salary DESC) as highest_paid_overall
FROM employees;

		-- lead and lag
SELECT 
    emp_no, 
    department, 
    salary,
    salary - LAG(salary) OVER(ORDER BY salary DESC) as salary_diff
FROM employees;
 
SELECT 
    emp_no, 
    department, 
    salary,
    salary - LAG(salary) OVER(PARTITION BY department ORDER BY salary DESC) as dept_salary_diff
FROM employees;

-- OVER() → defines the window (rows function can see).
-- PARTITION BY → divides rows into groups for independent calculation.
-- ORDER BY → defines order inside each partition.
-- LAG()/LEAD() → look backward/forward.
-- FIRST_VALUE() → first value in the ordered partition.
-- NTILE(n) → splits rows into n groups.
-- RANK()/DENSE_RANK()/ROW_NUMBER() → different ways to number rows.

show tables;
select * from employees;




-- HERE WE ARE WRITE SQL MODES
select @@Session.sql_mode;         -- also we have select @@global.sql_mode; if we run this we restart or automatic reatrt mysql global means all files 
-- session mode only current file or current mode; 

-- these are all modes we can changes
-- output --> ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION

SELECT 5/0;
show warnings;
-- OUTPUT --> null

SET SESSION SQL_MODE = 'ERROR_FOR_DIVISION_BY_ZERO';
SHOW warnings;

SELECT 5/0;
show warnings;

select * from employees;

INSERT INTO employees (department, salary)
VALUES ('marketing', 1/0);
select * from employees;

SET SESSION sql_mode = '';

INSERT INTO employees (department, salary)
VALUES ('marketing', 1/0);

select * from employees;



	-- ONLY_FULL_GROUP_BY
set session sql_mode = 'ONLY_FULL_GROUP_BY';

select department,salary ,avg(salary)
from employees
group by department;

SET SESSION sql_mode = '';

select department,salary ,avg(salary)
from employees
group by department;




--      ---------  -- - - - - - - - - ---- - - -- - - - - - - - - -  --------------------------------------- ----------

-- triggers
use windowFunctions;

select * from employees;

DELIMITER //
CREATE TRIGGER must_salary
	BEFORE INSERT ON employees FOR EACH ROW
		BEGIN 
			IF NEW.salary < 0
		THEN 
			SIGNAL SQLSTATE '45000'
				SET MESSAGE_TEXT = 'MUST BE GREATER THEN 0';
			END IF;
		END;
//
		-- triggers can debugging hard !
-- drop trigger trigger_name;  

INSERT INTO employees(department,salary)
values('marketing',-50000);



 



