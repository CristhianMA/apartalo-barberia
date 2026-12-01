# Registro de cambios

Todos los cambios importantes de este proyecto, por versión. La versión más reciente va arriba.

## [v1.0] — Sprint 2 (11 – 23 nov 2026)

### Agregado
- Historia `#19` para cobrar el 30% por cancelación intermedia (2 a menos de 24 horas) en reemplazo de la regla anterior del 50% solicitada por Don Rogelio[cite: 12, 13].
- Requisitos no funcionales `RNF-01` (cálculo de tarifas en menos de 5 ms), `RNF-02` (validación defensiva y rechazo de montos/servicios ilegales) y `RNF-03` (cobertura de pruebas unitarias superior al 90%)[cite: 12, 13].
- Seguimiento diario del Sprint 2 en `burndown_sprint2.xlsx` y gráfica `docs/img/burndown_sprint2.png`, junto con `docs/12_burndown_y_herramientas.md`, `docs/13_apartalo_crece.md` y `docs/14_cierre_v1.md`.
- Exportación comparativa `metricas/tablero_s2.tsv` y consultas SQLite en `metricas/consultas_s2.sql` para contrastar el tablero contra `metricas/tablero.tsv`[cite: 10, 11, 12, 13].

### Cambiado
- Política de penalización por cancelación intermedia en Barbería Filo ajustada del 50% al 30%, conservando 0% con 24 h o más de anticipación y 100% con menos de 2 h o inasistencia[cite: 12, 13].
- Escalamiento organizacional documentado para las 34 personas de Apártalo (22 devs, 6 testers, 2 DBA, 2 diseñadores y 2 personas de producto) con estructura híbrida y Scrum de scrums.

### Corregido
- Validación de reglas de cancelación y casos límite mediante pruebas unitarias y criterios de aceptación verificados en el cierre del Sprint 2.

## [v0.1] — Sprint 1 (27 oct – 9 nov 2026)

### Agregado
- Definición inicial de visión, problema, backlog, tablero en GitHub Projects (`apartalo-barberia`) y refinamiento de historias para Barbería Filo[cite: 3, 8].
- Historias y reglas base de tarifas, combos, descuentos, reservas y cancelaciones (`#3` a `#15`), junto con los documentos base del Sprint 1, TDD y métricas iniciales (`metricas/tablero.tsv` y `metricas/consultas.sql`)[cite: 4, 8, 10].