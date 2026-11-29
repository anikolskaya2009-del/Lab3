-- LEFT JOIN 
SELECT
    d.*,
    l.*
FROM departments d
LEFT JOIN laboratories l
    ON d.department_id = l.department_id;
-- RIGHT JOIN
SELECT
    d.*,
    l.*
FROM departments d
RIGHT JOIN laboratories l
    ON d.department_id = l.department_id;

-- Определение нарушения ссылочной целосности
SELECT
    l.*,
    d.*
FROM laboratories l
LEFT JOIN departments d
    ON l.department_id = d.department_id
WHERE d.department_id IS NULL;