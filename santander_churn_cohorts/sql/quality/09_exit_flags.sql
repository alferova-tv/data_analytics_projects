SELECT count(DISTINCT ncodpers) FILTER (WHERE trim(indfall) = 'S') AS умерли,
       count(DISTINCT ncodpers) FILTER (WHERE trim(indrel_1mes) IN ('3','3.0','4','4.0')) AS бывшие,
       count(DISTINCT ncodpers) FILTER (WHERE trim(indrel) = '99') AS ушли_внутри_месяца,
       count(DISTINCT ncodpers) FILTER (WHERE ult_fec_cli_1t IS NOT NULL) AS есть_дата_ухода
FROM t;
