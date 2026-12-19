WITH k0 AS (SELECT mem.ncodpers, mem.cohort, p.n_prod AS p0
            FROM mem JOIN p ON p.ncodpers = mem.ncodpers AND p.m = mem.cohort),
     k1 AS (SELECT mem.ncodpers, p.n_prod AS p1
            FROM mem JOIN p ON p.ncodpers = mem.ncodpers AND p.m = mem.cohort + INTERVAL 1 MONTH)
SELECT count(*) AS всего,
       count(*) FILTER (WHERE p0 = 0) AS ноль_на_k0,
       count(*) FILTER (WHERE p0 = 0 AND p1 >= 1) AS продукт_появился_на_k1,
       count(*) FILTER (WHERE p0 = 0 AND coalesce(p1, 0) = 0) AS остались_нулевыми
FROM k0 LEFT JOIN k1 USING (ncodpers);
