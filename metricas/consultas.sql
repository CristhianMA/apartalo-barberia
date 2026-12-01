-- Ejercicio 6· Consultas sobre la fotografía de tu tablero.
-- La tabla se llama `tablero`. Para ver sus columnas, corre primero:
--     python metricas/cargar_tablero.py metricas/tablero.tsv
-- Termina cada consulta con punto y coma (;). Las líneas que empiezan con -- son comentarios.

-- a) Conteo de ítems en Sprint 2 por estado
SELECT estado, COUNT(*) AS total_items_s2
FROM tablero_s2
GROUP BY estado
ORDER BY total_items_s2 DESC;

-- b) Ítems en 'Liberación' en Sprint 2 y sus puntos registrados en Sprint 1 (vía cruce por título)
SELECT
    s2.titulo,
    s2.estado AS estado_s2,
    CAST(t1.puntos AS INTEGER) AS puntos_s1
FROM tablero_s2 s2
LEFT JOIN tablero t1 ON LOWER(TRIM(s2.titulo)) = LOWER(TRIM(t1.titulo))
WHERE s2.estado = 'Liberación';

-- c) Porcentaje de ítems en 'Liberación' en Sprint 2 vs Sprint 1
SELECT
    (SELECT COUNT(*) FROM tablero_s2 WHERE estado = 'Liberación') AS items_liberacion_s2,
    (SELECT COUNT(*) FROM tablero_s2) AS total_items_s2,
    ROUND(
        (SELECT COUNT(*) FROM tablero_s2 WHERE estado = 'Liberación') * 100.0 /
        NULLIF((SELECT COUNT(*) FROM tablero_s2), 0),
        2
    ) AS porcentaje_liberacion_s2,
    (SELECT COUNT(*) FROM tablero WHERE estado = 'Liberación') AS items_liberacion_s1,
    (SELECT COUNT(*) FROM tablero) AS total_items_s1;

-- d) Estado actual en Sprint 2 comparado con la fotografía de `tablero`
SELECT
    s2.titulo,
    t1.estado AS estado_s1,
    s2.estado AS estado_s2,
    CASE
        WHEN t1.titulo IS NULL THEN 'Nuevo en Sprint 2'
        WHEN COALESCE(t1.estado, '') <> COALESCE(s2.estado, '') THEN 'Cambio de estado'
        ELSE 'Sin cambio de estado'
    END AS situacion
FROM tablero_s2 s2
LEFT JOIN tablero t1 ON LOWER(TRIM(s2.titulo)) = LOWER(TRIM(t1.titulo))
ORDER BY situacion, s2.titulo;

-- e) Subconjunto en Sprint 2: historias de cancelación / cambio R2 (30% vs 50% / #7)
SELECT titulo, estado, url
FROM tablero_s2
WHERE LOWER(titulo) LIKE '%cancel%'
   OR LOWER(titulo) LIKE '%30%'
   OR LOWER(titulo) LIKE '%#7%';