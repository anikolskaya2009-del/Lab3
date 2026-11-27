SELECT *
FROM departments
RIGHT JOIN laboratorie
ON departments.id = laboratorie.department_id;