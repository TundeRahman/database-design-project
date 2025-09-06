#-----------------------------------------------------------------------------------------------------------------
# 1. Creation of tables
#-----------------------------------------------------------------------------------------------------------------

CREATE TABLE employee_entity (
    emp_id CHAR (6),
    emp_na VARCHAR (21), 
    email VARCHAR (34), 
    hire_dt DATE, 
    job_title VARCHAR (24), 
    salary INT, 
    department VARCHAR (19), 
    manager VARCHAR (20), 
    start_dt DATE, 
    end_dt DATE, 
    location VARCHAR (10), 
    address VARCHAR (19), 
    city VARCHAR (13), 
    state CHAR (2), 
    education_level VARCHAR (34)
)

CREATE TABLE department_entity (
    department_num SERIAL PRIMARY KEY,
    department VARCHAR (19)
)


CREATE TABLE manager_entity (
    manager_num SERIAL PRIMARY KEY,
    manager VARCHAR (20)
  # department_entity
)


#-----------------------------------------------------------------------------------------------------------------
# 4. Query 1
#-----------------------------------------------------------------------------------------------------------------

SELECT 
	emp_na,
	job_title,
	d.department
FROM employee_entity e
JOIN department_entity d
ON e.department_num = d.department_num
JOIN manager_entity m
ON m.manager_num = e.manager_num

#-----------------------------------------------------------------------------------------------------------------
# 5. Query 2
#-----------------------------------------------------------------------------------------------------------------

INSERT INTO employee_entity(job_title)
VALUES ('Web Programmer');


#-----------------------------------------------------------------------------------------------------------------
# 5. Query 3
#-----------------------------------------------------------------------------------------------------------------

UPDATE employee_entity
SET job_title = web developer
WHERE emp_id IS NULL


#-----------------------------------------------------------------------------------------------------------------
# 7. Query 4
#-----------------------------------------------------------------------------------------------------------------

DELETE FROM employee_entity
WHERE job_title = 'web developer'

#-----------------------------------------------------------------------------------------------------------------
# 8. Query 5
#-----------------------------------------------------------------------------------------------------------------

SELECT 
	COUNT(emp_na) AS num_of_employees,
	d.department
FROM employee_entity e
JOIN department_entity d
ON e.department_num = d.department_num
GROUP BY 2
ORDER BY 1 DESC

#-----------------------------------------------------------------------------------------------------------------
# 8. Query 6
#-----------------------------------------------------------------------------------------------------------------

SELECT 
	job_title,
	department,
	manager,
	start_dt,
	end_dt,
	emp_na
FROM employee_entity
WHERE emp_na = 'Toni Lembeck'
ORDER BY start_dt 

