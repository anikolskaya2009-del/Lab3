-- Удаление ключа
ALTER TABLE public.laboratories
DROP CONSTRAINT fk_laboratories_departments;
-- Добавление записи
INSERT INTO public.laboratories
(laboratory_id, laboratory_name, activity, manager,
 number_of_workplaces, has_project_equipment, department_id)
VALUES
(100, 'Тестовая лаборатория', 'Тестирование',
 'Иванов И.И.', 5, false, 999);
-- LEFT JOIN: все кафедры и их лаборатории
SELECT *
FROM public.departments d
LEFT JOIN public.laboratories l
    ON d.department_id = l.department_id;

-- RIGHT JOIN: все лаборатории и их кафедры
SELECT *
FROM public.departments d
RIGHT JOIN public.laboratories l
    ON d.department_id = l.department_id;
-- Удаляем запись
DELETE FROM public.laboratories
WHERE laboratory_id = 100;
-- Создаем внешний ключ
ALTER TABLE public.laboratories
ADD CONSTRAINT fk_laboratories_departments
FOREIGN KEY (department_id)
REFERENCES public.departments(department_id);
