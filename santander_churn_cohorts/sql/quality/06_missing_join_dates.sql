SELECT date_trunc('month', fecha_dato) AS месяц, count(*) AS битых_строк,
       count(DISTINCT ncodpers) AS клиентов
FROM t WHERE fecha_alta IS NULL GROUP BY 1 ORDER BY 1;
