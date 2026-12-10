-- GoogleSQL para BigQuery. Si usas otra cuenta, ajusta el proyecto a uno donde tengas acceso.
-- La tabla se carga desde el cuaderno con los nueve Parquet oficiales a 0.1 Hz.
SELECT
  CAST(unit AS INT64) AS unit,
  CAST(cycle AS INT64) AS cycle,
  COUNT(*) AS n_muestras,
  CAST(MIN(Fc) AS INT64) AS clase_vuelo,
  CAST(MAX(t) - MIN(t) AS INT64) AS duracion_observada_s,
  CAST(MIN(RUL) AS FLOAT64) AS rul,
  AVG(CAST(alt AS FLOAT64)) AS media_alt,
  AVG(CAST(Mach AS FLOAT64)) AS media_mach,
  AVG(CAST(TRA AS FLOAT64)) AS media_tra,
  AVG(CAST(T2 AS FLOAT64)) AS media_t2,
  AVG(CAST(Wf AS FLOAT64)) AS media_wf,
  AVG(CAST(Nf AS FLOAT64)) AS media_nf,
  AVG(CAST(Nc AS FLOAT64)) AS media_nc,
  AVG(CAST(T24 AS FLOAT64)) AS media_t24,
  AVG(CAST(T30 AS FLOAT64)) AS media_t30,
  AVG(CAST(T48 AS FLOAT64)) AS media_t48,
  AVG(CAST(T50 AS FLOAT64)) AS media_t50,
  AVG(CAST(P15 AS FLOAT64)) AS media_p15,
  AVG(CAST(P2 AS FLOAT64)) AS media_p2,
  AVG(CAST(P21 AS FLOAT64)) AS media_p21,
  AVG(CAST(P24 AS FLOAT64)) AS media_p24,
  AVG(CAST(Ps30 AS FLOAT64)) AS media_ps30,
  AVG(CAST(P40 AS FLOAT64)) AS media_p40,
  AVG(CAST(P50 AS FLOAT64)) AS media_p50
FROM `turbofan-proyecto-b-261210.proyecto_turbofan_b.motores_0p1hz`
GROUP BY unit, cycle
ORDER BY unit, cycle;
