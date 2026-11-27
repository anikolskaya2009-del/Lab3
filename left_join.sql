SELECT *
FROM laboratorie
LEFT JOIN departments
ON laboratorie.department_id = departments.id;