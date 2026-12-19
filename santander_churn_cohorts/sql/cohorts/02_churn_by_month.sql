-- Таблица w используется и в следующем запросе по стажу клиентов.
CREATE OR REPLACE TABLE w AS
SELECT ncodpers, m, n_prod, antiguedad,
       lag(n_prod) OVER (PARTITION BY ncodpers ORDER BY m) AS prev
FROM p;

SELECT datediff('month', mem.cohort, w.m) AS k,
       count(*) FILTER (WHERE w.prev >= 1) AS держателей,
       round(100.0*count(*) FILTER (WHERE w.prev >= 1 AND w.n_prod < w.prev)
             /nullif(count(*) FILTER (WHERE w.prev >= 1), 0), 2) AS потеряли_продукт_проц,
       round(100.0*count(*) FILTER (WHERE w.prev >= 1 AND w.n_prod = 0)
             /nullif(count(*) FILTER (WHERE w.prev >= 1), 0), 2) AS обнулились_проц
FROM mem JOIN w USING (ncodpers) WHERE w.m > mem.cohort
GROUP BY 1 ORDER BY 1;
