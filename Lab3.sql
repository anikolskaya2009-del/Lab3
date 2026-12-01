-- Удаление внешнего ключа
ALTER TABLE laboratorie
DROP CONSTRAINT fk_laboratorie_department;
-- Запись
INSERT INTO laboratorie
(id, laboratory_name, activity_type, manager,
 workplaces, project_equipment, department_id, floor)
VALUES
(999, 'Тестовая лаборатория', 'Исследования',
 'Иванов', 10, TRUE, 999, 1);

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
-- Удаляем запись
DELETE FROM laboratorie
WHERE department_id = 999;
-- возвращаем ключ
ALTER TABLE laboratorie
ADD CONSTRAINT fk_laboratorie_department
FOREIGN KEY (department_id)
REFERENCES departments(id);
