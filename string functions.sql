-- string functions

SELECT length('wardah');

SELECT UPPER('wardah');

SELECT Lower('wardah');

select trim('wardah    ') as trimmed;

select ltrim('     wardah    ') as trimmed;

select rtrim('wardah    ') as trimmed;

select first_name, 
LEFT(first_name,4),
RIGHT(first_name,4),
SUBSTRING(first_name,3,2),
SUBSTRING(birth_date, 1,4) as birth_year
 from employee_demographics;
 
 
 select first_name, replace(first_name, 'a', 'e') as updated_name from employee_demographics;
 
 
 select first_name, locate('a',first_name) from employee_demographics;
 
 
 select first_name, last_name, concat(first_name, " ", last_name) as full_name from employee_demographics;