WITH sp AS (SELECT ncodpers, count(*) AS месяцев,
                   datediff('month', min(m), max(m)) + 1 AS окно
            FROM p GROUP BY 1)
SELECT count(*) AS клиентов,
       count(*) FILTER (WHERE месяцев < окно) AS с_дырками,
       round(100.0*count(*) FILTER (WHERE месяцев < окно)/count(*), 2) AS доля_проц
FROM sp;
