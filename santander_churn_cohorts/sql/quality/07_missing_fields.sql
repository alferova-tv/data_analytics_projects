SELECT round(100.0*count(*) FILTER (WHERE renta IS NULL)/count(*), 2) AS renta,
       round(100.0*count(*) FILTER (WHERE canal IS NULL)/count(*), 2) AS canal_entrada,
       round(100.0*count(*) FILTER (WHERE segmento IS NULL)/count(*), 2) AS segmento,
       round(100.0*count(*) FILTER (WHERE rel IS NULL)/count(*), 2) AS tiprel_1mes
FROM p;
