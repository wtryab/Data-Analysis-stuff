-- window functions

select gender, avg(salary) as avgsal from employee_demographics dem
join employee_salary sal on 
dem.employee_id=sal.employee_id
group by gender;


select dem.first_name, salary, gender, avg(salary) OVER(partition by gender) from employee_demographics dem
join employee_salary sal on 
dem.employee_id=sal.employee_id;


select dem.first_name, salary, gender, 
sum(salary) OVER(partition by gender order by dem.employee_id) 
as rollingtotal 
from employee_demographics dem
join employee_salary sal on 
dem.employee_id=sal.employee_id;

select dem.first_name, salary, gender, 
row_number()over(partition by gender order by salary desc)
from employee_demographics dem
join employee_salary sal on 
dem.employee_id=sal.employee_id;


select dem.first_name, salary, gender, 
row_number()over(partition by gender order by salary desc) as rownum,
rank() over(partition by gender order by salary desc) as ranknum,
dense_rank() over(partition by gender order by salary desc) as ranknum
from employee_demographics dem
join employee_salary sal on 
dem.employee_id=sal.employee_id;




