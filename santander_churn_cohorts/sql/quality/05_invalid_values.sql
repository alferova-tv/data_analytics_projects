SELECT count(*) FILTER (WHERE TRY_CAST(trim(age) AS INT) IS NULL) AS age_нечисло,
       min(TRY_CAST(trim(age) AS INT)) AS age_min,
       max(TRY_CAST(trim(age) AS INT)) AS age_max,
       count(*) FILTER (WHERE TRY_CAST(trim(antiguedad) AS INT) IS NULL) AS antiguedad_нечисло,
       min(TRY_CAST(trim(antiguedad) AS INT)) AS antiguedad_min,
       count(*) FILTER (WHERE TRY_CAST(trim(antiguedad) AS INT) = -999999) AS antiguedad_999999,
       count(*) FILTER (WHERE fecha_alta IS NULL) AS fecha_alta_пусто,
       count(*) FILTER (WHERE TRY_CAST(trim(age) AS INT) IS NULL
                          AND TRY_CAST(trim(antiguedad) AS INT) IS NULL
                          AND fecha_alta IS NULL) AS все_три_сразу
FROM t;
