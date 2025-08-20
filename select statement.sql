select DISTINCT
employee_id,
first_name, 
salary,
salary+10000 as newsal
from 
parks_and_recreation.employee_salary;