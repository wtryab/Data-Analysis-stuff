-- stored procedures

delimiter $$

create procedure large_salaries3()
begin 
select * 
from employee_salary 
where salary>=50000;
select * 
from employee_salary 
where salary>=60000;
end $$
delimiter ;

delimiter $$

create procedure large_salaries3(employee_id INT)
begin 
select employee_id, first_name 
from employee_salary sal
where sal.employee_id=employee_id;
end $$
delimiter ;


call large_salaries3(3);

