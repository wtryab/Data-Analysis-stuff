select dem.employee_id, age,occupation from employee_demographics dem
inner join
employee_salary sal
	on dem.employee_id=sal.employee_id;


select * from employee_demographics dem
left outer join
employee_salary sal
	on dem.employee_id=sal.employee_id;
    
select * from employee_demographics dem
right outer join
employee_salary sal
	on dem.employee_id=sal.employee_id;
    
    
select dem.employee_id,
dem.first_name as secret,
dem2.employee_id, 
dem2.first_name as santa
from employee_demographics dem
join
employee_demographics dem2
	on dem.employee_id=dem2.employee_id+1;
    
    
select * from employee_demographics dem
inner join
employee_salary sal
	on dem.employee_id=sal.employee_id
    inner join parks_departments deps
    on sal.dept_id=deps.department_id