
-- Query 1
SELECT 
	e.name			AS [Employee_Name],
	m.name			AS [Manager_Name],
	e.department_id AS [Department]
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id
WHERE e.manager_id IS NOT NULL;


-- Query 2
SELECT 
    d.id		AS [Department_ID],
    d.title		AS [Department_Title]
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
WHERE e.id IS NULL;


-- Query 3
SELECT 
	d.title			AS [Department],
	COUNT(e.id)		AS [Employee_Count],
	SUM(e.salary)	AS [Total_Salary],
	AVG(e.salary)	AS [Avg_Salary]

FROM departments d
LEFT JOIN employees e ON d.id = e.department_id
WHERE e.id IS NOT NULL
GROUP BY d.id, d.title;

-- Query 4
SELECT 
	p.title AS [Position],
	COUNT(e.id)		AS [Employee_Count],
	ISNULL(MIN(e.salary), 0) AS [Min_Salary],
	ISNULL(AVG(e.salary), 0) AS [Avg_Salary],
	ISNULL(MAX(e.salary), 0) AS [Max_Salary]
FROM positions p
LEFT JOIN employees e ON p.id = e.position_id
GROUP BY p.id, p.title;

