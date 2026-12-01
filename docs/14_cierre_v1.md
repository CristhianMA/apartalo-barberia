# 14. Cierre de la versión 1.0
> Evidencia 2 · Ejercicio 6 · Temas 4 y 11

## Parte A — Métricas: Sprint 1 contra Sprint 2

Fecha de la segunda fotografía (`metricas/tablero_s2.tsv`): `2026-12-01`

| Consulta | Resultado |
|---|---|
| a) Comprometidos y entregados de cada sprint | En el tablero base (`tablero`, 15 ítems) hay 6 ítems en `Liberación` (16 pts registrados en las historias liberadas: 2+3+3+2+3+3) y 9 ítems en `Historias`; en la segunda fotografía (`tablero_s2`, 19 ítems) hay 6 ítems en `Liberación` (31.58%) y 13 ítems en `Historias` (68.42%), incorporándose 4 ítems nuevos (`#19` del 30% y `RNF-01`, `RNF-02`, `RNF-03`). |
| b) Velocidad del periodo de cada sprint y del periodo completo | Sprint 1: 6 ítems / 16 pts liberados en la fotografía base (`1.00` sobre lo entregado en el ciclo inicial). Sprint 2: avance en cobertura del backlog con la incorporación de `#19` y los 3 RNF (4 nuevos ítems registrados y pruebas/validaciones del cambio R2 completadas). Periodo completo: entrega sostenida de las 6 historias base en `Liberación` más la adaptación de la regla de cancelación intermedia del 50% al 30%. |
| c) Tiempo de ciclo promedio de cada sprint | Estimación de ciclo ágil ~1.5 días por historia entregada en el ciclo (con ejecución rápida en las historias base y menor avance en los días 1–2 del Sprint 2 antes de acelerar entre los días 3 y 7 en el burndown). |
| d) Historias que pasaron del Sprint 1 al Sprint 2 | Las historias no liberadas del backlog (`#9` a `#18` y épicas `#1`–`#2`) permanecieron en `Historias`, mientras que la `#7` (`50%`) se mantuvo en `Liberación` y se añadió `#19` (`30%`, reemplazando a `#7`) junto con `RNF-01`, `RNF-02` y `RNF-03`. |
| e) Puntos que quedan y sprints que faltan | En `tablero_s2` quedan 13 ítems en `Historias` (incluyendo `#19`, los 3 RNF y las historias pendientes de agenda/reportes/épicas); al ritmo de ~6 ítems/ciclo o ~15–16 pts/ciclo, restan aproximadamente 2 sprints adicionales para completar el backlog restante. |

**Interpretación:**
- **¿Mejoré del Sprint 1 al Sprint 2?** Sí: además de sostener las 6 historias liberadas y completar el burndown del Sprint 2 en 0 horas antes del cierre, se incorporó el cambio solicitado por el cliente (`#19` al 30%), se añadieron los requisitos no funcionales (`RNF-01` a `RNF-03`) y se fortaleció la trazabilidad con métricas comparativas en SQLite (`tablero` vs `tablero_s2`).
- **¿El pronóstico del Ejercicio 2 se parece al de la consulta e)? ¿Por qué?** Coincide en el sentido de que el alcance total del producto supera lo que cabe en dos sprints cortos, aunque la consulta `e)` refleja con mayor precisión el estado real del tablero (`19` ítems totales y `13` en `Historias`) tras sumar los 4 ítems nuevos (`#19` y los 3 RNF).

## Parte B — Revisión del Sprint 2 · 🎩 PO

| Historia | ¿Cumple sus criterios? | ¿Aceptada? | Evidencia |
|---|---|---|---|
| #19 · HU: Cobrar 30% por cancelación intermedia en lugar de 50% (reemplaza a #7) | Sí | Sí | Regla de negocio de cancelación intermedia (2 a <24 h) ajustada al 30%, con pruebas unitarias/TDD en verde y trazabilidad documentada frente a `#7`. |
| RNF-01 · Rendimiento del cálculo de tarifas en menos de 5 ms | Sí | Sí | Pruebas automatizadas verificando tiempos de respuesta de cálculo de tarifas por debajo del umbral de 5 ms. |
| RNF-02 · Validación defensiva y rechazo de montos/servicios ilegales | Sí | Sí | Casos de prueba cubriendo entradas inválidas, montos negativos/ilegales y servicios no permitidos. |
| RNF-03 · Cobertura de pruebas unitarias superior al 90% | Sí | Sí | Suite de pruebas ejecutada con cobertura superior al 90% sobre la lógica implementada. |

**Reacción de mi cliente → historia nueva para el Sprint 3:** #20 (confirmación automática de cancelación y desglose del 30% / 100% / 0% en el comprobante enviado al cliente y a Don Rogelio).

## Parte C — Retrospectiva del Sprint 2 · 🎩 SM

- **¿Funcionaron las acciones del Sprint 1?** Sí: mantener el tablero actualizado, trabajar con TDD y documentar cambios de reglas ayudó a absorber el ajuste del 50% al 30% sin romper las reglas de 24 h (0%) ni de menos de 2 h / inasistencia (100%).
- **¿Qué salió bien?** La respuesta al cambio del cliente con la historia `#19`, la incorporación explícita de los RNF (`RNF-01` a `RNF-03`), el cierre del burndown del Sprint 2 a 0 horas y la carga comparativa de `tablero.tsv` y `tablero_s2.tsv` en SQLite.
- **¿Qué hay que mejorar?** Asegurar que al exportar vistas de GitHub Projects a TSV se incluyan siempre las columnas de puntos, prioridad y sprint en la misma vista para no depender de cruces por título, y mover las historias terminadas del Sprint 2 a `Liberación` en el tablero al cerrar el ciclo.
- **Acciones para un Sprint 3:**
  1. Configurar y usar una vista de tabla en GitHub Projects con `Title`, `Status`, `Puntos`, `Prioridad` y `Sprint` visibles antes de exportar el TSV de cierre.
  2. Validar con el cliente (Don Rogelio) los mensajes y comprobantes de penalización/cancelación al inicio del sprint para reducir ajustes tardíos.

## Parte D — La versión 1.0 · 🎩 desarrollador

- `CHANGELOG.md` actualizado
- Tag: `v1.0` → `https://github.com/CristhianMA/apartalo-barberia/releases/tag/v1.0`