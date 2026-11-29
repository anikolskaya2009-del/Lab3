-- LEFT JOIN 
SELECT
    d.department_id,
    d.department_name,
    l.laboratory_id,
    l.laboratory_name
FROM departments d
LEFT JOIN laboratories l
ON d.department_id = l.department_id;
-- RIGHT JOIN
SELECT
    d.department_id,
    d.department_name,
    l.laboratory_id,
    l.laboratory_name
FROM departments d
RIGHT JOIN laboratories l
ON d.department_id = l.department_id;
-- Определение нарушения ссылочной целосности
SELECT *
FROM laboratories l
WHERE NOT EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = l.department_id
);