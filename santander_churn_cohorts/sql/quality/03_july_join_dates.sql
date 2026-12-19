WITH july AS (SELECT ncodpers FROM fs WHERE m1 = DATE '2015-07-01')
SELECT year(p.cohort) AS год_подключения, count(*) AS клиентов
FROM july JOIN p USING (ncodpers)
WHERE p.m = DATE '2015-07-01'
GROUP BY 1 ORDER BY 2 DESC LIMIT 8;
