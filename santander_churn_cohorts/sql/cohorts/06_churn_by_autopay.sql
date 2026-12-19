SELECT CASE WHEN b.автоплатёж = 1 THEN 'текущий счёт + автоплатёж' ELSE 'другая пара' END AS набор,
       count(*) AS клиентов, round(100.0*avg(f.обнулился), 1) AS обнулились_проц
FROM base b JOIN fut f USING (ncodpers) WHERE b.p1 = 2
GROUP BY 1 ORDER BY 2 DESC;
