-- ctes

with cteexam as
(
	select gender, avg(salary) avgsal
    from employee_demographics dem 
    join employee_salary sal on
    sal.employee_id=dem.employee_id
    group by gender
)
select avgsal from cteexam;


with cteexam as
(
	select *
    from employee_demographics dem 
    where birth_date > '1985-01-01'
),
cteexame as 
(
select employee_id,salary
from employee_salary
where salary>50000
)
select *
from cteexam join cteexame on 
cteexam.employee_id = cteexame.employee_id;