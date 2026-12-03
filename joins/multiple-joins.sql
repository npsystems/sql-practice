
SELECT e.first_name, 
      e.last_name, 
      d.name AS department, 
      j.title AS job_title 
FROM employees e 
JOIN departments d ON d.id = e.department_id 
JOIN jobs j ON j.id = e.job_id 
ORDER BY e.last_name

