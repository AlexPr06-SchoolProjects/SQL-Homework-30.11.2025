-- Query 1

SELECT 
	e.name AS [Employee_Name],
	m.name AS [Manager_Name],
	department_id AS [Department]
FROM employees e
JOIN LEFT employees m ON e.id = m.id
;