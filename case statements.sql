-- case statements -- if else --

select first_name, age,
case 
when age>=50 then 'old'
when age<40 then 'young'
end
from employee_demographics;


-- pay increase
-- <50k 5%
-- >50k 7%
-- Finance dep 10% bonus

select *, 
case
when salary <50000 then salary*1.05
when salary > 50000 then salary*1.07
end as payincrease, 
case 
when dept_id = 6 then (salary*1/10)
end as bonus
from employee_salary;
