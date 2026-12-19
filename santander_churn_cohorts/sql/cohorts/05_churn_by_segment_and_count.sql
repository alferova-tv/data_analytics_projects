SELECT coalesce(b.segmento, '(пусто)') AS сегмент,
       CASE WHEN b.p1 = 1 THEN '1 продукт' WHEN b.p1 = 2 THEN '2 продукта'
            ELSE '3 и больше' END AS набор,
       count(*) AS клиентов, round(100.0*avg(f.обнулился), 1) AS обнулились_проц
FROM base b JOIN fut f USING (ncodpers)
GROUP BY 1, 2 ORDER BY 1, 2;
