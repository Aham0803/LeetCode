# Write your MySQL query statement below
-- select employee_id  from Employees where employee_id not in (select employee_id from Salaries )
-- union
-- select employee_id from Salaries where employee_id not in (select employee_id from Employees)
-- order by employee_id


select e.employee_id
from employees e
LEFT JOIN salaries s
    ON e.employee_id=s.employee_id
    WHERE s.employee_id IS NULL
union 
SELECT s.employee_id
FROM salaries s
LEFT JOIN employees e
    ON s.employee_id=e.employee_id
    WHERE e.employee_id IS NULL

order by employee_id asc