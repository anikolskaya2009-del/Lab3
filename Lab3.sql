-- LEFT JOIN 
SELECT d.*, l.*
FROM departments d
LEFT JOIN laboratorie l
    ON d.id = l.department_id;
-- RIGHT JOIN
SELECT d.*, l.*
FROM departments d
RIGHT JOIN laboratorie l
    ON d.id = l.department_id;
-- Поиск нарушения ссылочной целосности
SELECT l.*
FROM laboratorie l
LEFT JOIN departments d
    ON l.department_id = d.id
WHERE d.id IS NULL;
