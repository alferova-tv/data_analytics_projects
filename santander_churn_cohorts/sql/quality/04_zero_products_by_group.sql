SELECT CASE WHEN fs.m1 <= DATE '2015-06-01' THEN '1. были до июля 2015'
            WHEN fs.m1  = DATE '2015-07-01' THEN '2. добавлены в июле 2015'
            ELSE '3. пришли после июля' END AS группа,
       count(DISTINCT p.ncodpers) AS клиентов,
       round(100.0*count(*) FILTER (WHERE p.n_prod = 0)/count(*), 1) AS строк_без_продуктов_проц
FROM p JOIN fs USING (ncodpers) GROUP BY 1 ORDER BY 1;
