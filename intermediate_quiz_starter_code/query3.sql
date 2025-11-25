
select employee.first_name, employee.last_name, project.title 
from employee
join works_on on employee.id = works_on.eid
join project on works_on.pid = project.id
order by employee.first_name asc;