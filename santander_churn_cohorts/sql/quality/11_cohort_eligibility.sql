SELECT count(DISTINCT ncodpers) FILTER (WHERE cohort < DATE '2015-01-01') AS усечены_слева,
       count(DISTINCT ncodpers) FILTER (WHERE cohort >= DATE '2015-01-01') AS внутри_окна,
       count(DISTINCT ncodpers) FILTER (WHERE cohort IS NULL) AS без_даты_подключения,
       count(DISTINCT ncodpers) FILTER (WHERE m1 = cohort
             AND cohort BETWEEN DATE '2015-07-01' AND DATE '2016-04-01') AS годятся_для_когорт
FROM fs;
