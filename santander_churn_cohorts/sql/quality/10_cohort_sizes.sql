SELECT cohort AS когорта, count(*) AS клиентов,
       count(*) FILTER (WHERE m1 = cohort) AS видны_с_первого_месяца,
       round(100.0*count(*) FILTER (WHERE m1 = cohort)/count(*), 1) AS доля_проц
FROM fs WHERE cohort >= DATE '2015-01-01'
GROUP BY 1 ORDER BY 1;
