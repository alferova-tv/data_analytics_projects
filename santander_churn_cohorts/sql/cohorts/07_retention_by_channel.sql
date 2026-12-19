WITH m2 AS (SELECT * FROM mem WHERE cohort <= DATE '2015-10-01'),
     ch AS (SELECT m2.ncodpers, arg_min(p.canal, p.m) AS канал,
                   arg_min(p.segmento, p.m) AS сегмент
            FROM m2 JOIN p USING (ncodpers) GROUP BY 1),
     k6 AS (SELECT m2.ncodpers, max(CASE WHEN p.n_prod >= 1 THEN 1 ELSE 0 END) AS активен
            FROM m2 JOIN p ON p.ncodpers = m2.ncodpers AND p.m = m2.cohort + INTERVAL 6 MONTH
            GROUP BY 1)
SELECT coalesce(ch.канал, '(пусто)') AS канал, count(*) AS клиентов,
       round(100.0*avg(k6.активен), 1) AS активны_через_6_мес_проц,
       mode(ch.сегмент) AS преобладающий_сегмент
FROM ch JOIN k6 USING (ncodpers)
GROUP BY 1 HAVING count(*) >= 300
ORDER BY 2 DESC LIMIT 8;
