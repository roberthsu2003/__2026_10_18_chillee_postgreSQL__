SELECT name, salary
FROM staff 
WHERE salary = (SELECT MAX(salary) FROM staff);