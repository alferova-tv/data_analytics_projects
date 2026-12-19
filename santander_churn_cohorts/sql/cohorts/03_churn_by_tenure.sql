WITH old AS (SELECT ncodpers FROM fs WHERE cohort < DATE '2015-01-01')
SELECT CASE WHEN w.antiguedad < 12 THEN '1. меньше года'
            WHEN w.antiguedad < 36 THEN '2. 1-3 года'
            WHEN w.antiguedad < 72 THEN '3. 3-6 лет'
            WHEN w.antiguedad < 120 THEN '4. 6-10 лет'
            WHEN w.antiguedad IS NULL THEN '6. стаж неизвестен'
            ELSE '5. 10+ лет' END AS стаж,
       count(*) FILTER (WHERE w.prev >= 1) AS месяцев_с_продуктом,
       round(100.0*count(*) FILTER (WHERE w.prev >= 1 AND w.n_prod < w.prev)
             /nullif(count(*) FILTER (WHERE w.prev >= 1), 0), 2) AS теряют_продукт_проц,
       round(100.0*count(*) FILTER (WHERE w.prev >= 1 AND w.n_prod = 0)
             /nullif(count(*) FILTER (WHERE w.prev >= 1), 0), 2) AS обнуляются_проц
FROM w JOIN old USING (ncodpers) WHERE w.prev IS NOT NULL
GROUP BY 1 ORDER BY 1;
