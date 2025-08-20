-- triggers and events

delimiter $$
create trigger employee_insert
	after insert on employee_salary
    for each row
    begin
		insert into employee_demographics(employee_id,first_name,last_name)
        values(NEW.employee_id, NEW.first_name,NEw.last_name);
    end $$
    delimiter ;


-- events intervals


Delimiter $$
create event delete_oldies 
on schedule every 30 second
DO
BEGIN
delete from employee_demographics where age >=60;
END $$
DELIMITER ;

show variables like 'event%';

