
-- distinct
select first_name, last_name from employee_demographics union
select first_name, last_name from employee_salary;

-- not distinct --
select first_name, last_name from employee_demographics union all
select first_name, last_name from employee_salary;


select first_name,
last_name, 
'Expensive' as Label 
from employee_salary
where salary>60000 union
select first_name, 
last_name, 
'old' as label 
from employee_demographics 
where age >50