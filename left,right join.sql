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

