-- Таблицы base и fut нужны также для сравнения сегментов и автоплатежей.
CREATE OR REPLACE TABLE base AS
SELECT mem.ncodpers, mem.cohort, p.n_prod AS p1,
       coalesce(TRY_CAST(trim(CAST(t.ind_recibo_ult1 AS VARCHAR)) AS INT), 0) AS автоплатёж,
       p.segmento, p.canal
FROM mem
JOIN p ON p.ncodpers = mem.ncodpers AND p.m = mem.cohort + INTERVAL 1 MONTH
JOIN t ON t.ncodpers = mem.ncodpers
      AND date_trunc('month', t.fecha_dato) = mem.cohort + INTERVAL 1 MONTH
WHERE p.n_prod >= 1 AND mem.cohort <= DATE '2015-10-01';

CREATE OR REPLACE TABLE fut AS
SELECT base.ncodpers, max(CASE WHEN p.n_prod = 0 THEN 1 ELSE 0 END) AS обнулился
FROM base JOIN p ON p.ncodpers = base.ncodpers
     AND p.m > base.cohort + INTERVAL 1 MONTH
     AND p.m <= base.cohort + INTERVAL 7 MONTH
GROUP BY 1;

SELECT CASE WHEN b.p1 = 1 THEN '1 продукт' WHEN b.p1 = 2 THEN '2 продукта'
            ELSE '3 и больше' END AS набор,
       count(*) AS клиентов, round(100.0*avg(f.обнулился), 1) AS обнулились_проц
FROM base b JOIN fut f USING (ncodpers) GROUP BY 1 ORDER BY 1;
