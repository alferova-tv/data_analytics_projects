SELECT m AS месяц, count(*) AS клиентов,
       round(100.0*count(*) FILTER (WHERE n_prod = 0)/count(*), 1) AS без_продуктов_проц
FROM p GROUP BY 1 ORDER BY 1;
