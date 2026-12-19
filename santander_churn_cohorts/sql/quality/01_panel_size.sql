SELECT count(*) AS строк,
       count(DISTINCT ncodpers) AS клиентов,
       count(DISTINCT (ncodpers, fecha_dato)) AS уникальных_пар
FROM t;
