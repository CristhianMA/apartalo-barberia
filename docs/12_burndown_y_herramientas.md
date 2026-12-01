# 12. El burndown y las herramientas
> Evidencia 2 · Ejercicio 4 · Temas 12, 13 y 14

## Parte A — El burndown del Sprint 2 · 🎩 SM

Archivo: `burndown_sprint2.xlsx` (commits diarios: al menos 5)

![Burndown del Sprint 2](img/burndown_sprint2.png)

- **Perfil de Layton al que se parece:** Avance gradual con cierre adelantado (inicia ligeramente por encima de la línea ideal en los primeros días, cruza por debajo en el Día 4 y llega a 0 horas en el Día 7).
- **Justificación con días concretos:** En el Día 1 se mantuvieron las 15 h restantes (frente a 13.3 h ideales) y en el Día 2 bajaron a 14 h (frente a 11.7 h ideales); a partir del Día 3 (11 h) y Día 4 (8 h, ya por debajo de los 8.3 h ideales) el ritmo avanzó más rápido hasta llegar a 5 h en el Día 5, 2 h en el Día 6 y 0 h en el Día 7, conservándose en 0 h en los Días 8 y 9.
- **Decisión del PO sobre el alcance (si aplica):** No fue necesario recortar ni ampliar el alcance del sprint: las 15 horas comprometidas cupieron dentro de la capacidad disponible y se completaron antes del cierre del Día 9.
- **Impedimento y qué hizo el SM:** Durante los Días 1 y 2 hubo menos reducción de horas por acomodar tiempos entre actividades académicas/laborales y revisar la lógica del cambio R2; el SM concentró el trabajo en bloques enfocados entre los Días 3 y 7 para cerrar todas las tareas a tiempo.

## Parte B — Mi proyecto en otras herramientas

### Tabla de equivalencias

| Concepto | En mi GitHub Project | En TFS | En HP Agile Manager |
|---|---|---|---|
| Product backlog | Vista de backlog / Issues sin asignar a sprint | Product Backlog Items (PBI) / Backlog en Work | Backlog / Release Backlog |
| Historia de usuario | Issues con formulario/etiqueta de Historia de usuario | User Story (`Work Item`) | User Story / Backlog Item |
| Tarea | Checklist en el cuerpo del issue o sub-issues | Task vinculada a una User Story | Task / Sub-task |
| Sprint / iteración | Campo de iteración (`Sprint 1`, `Sprint 2`) | Iteration Path (`Sprint 1`, `Sprint 2`) | Sprint / Release Cycle |
| Release (versión) | Tags / Releases de GitHub (`v0.1`, `v1.0`) | Releases / Builds / Tags | Release / Version |
| Capacidad del equipo | No nativo en el tablero; se lleva en planeación/Excel | Pestaña `Capacity` por integrante y actividad | Capacidad por equipo / sprint |
| Tablero de tareas | Vista `Board` agrupada por estado/columna | Taskboard del sprint | Kanban / Sprint Board |
| Burndown | No nativo; se lleva en `burndown_sprint2.xlsx` | Gráfica Burndown automática del sprint | Burndown Chart del sprint |
| Velocidad esperada | Calculada en planeación (`10_sprint2_planeacion.md`) | Métrica / Velocity del equipo | Velocity del release/equipo |
| Tablero de indicadores (*dashboard*) | Vistas filtradas + consultas SQL (`consultas_s2.sql`) | Dashboards / Queries en Azure Boards | Dashboards y reportes de avance/calidad |

Lo que no existe en alguna herramienta y cómo lo resolví: En GitHub Project no viene un cálculo nativo de capacidad por actividad ni una gráfica de burndown automática integrada al tablero, por lo que llevé la capacidad en la planeación del Sprint 2 y el burndown diario en `burndown_sprint2.xlsx`, exportando su gráfica a `docs/img/burndown_sprint2.png`.

### Matriz de decisión para Apártalo

| Criterio | Peso | Excel | Jira Cloud | Azure DevOps Services | GitHub Projects |
|---|:-:|:-:|:-:|:-:|:-:|
| Propósito (funciones de Scrum) | 20 | 2 | 5 | 4 | 4 |
| Políticas y seguridad | 20 | 2 | 4 | 4 | 5 |
| Equipos distribuidos | 15 | 2 | 5 | 5 | 5 |
| Costo y licencias | 15 | 4 | 3 | 3 | 4 |
| Soporte e integración | 15 | 2 | 4 | 4 | 5 |
| Curva de aprendizaje | 15 | 4 | 3 | 3 | 4 |
| **Puntaje ponderado** | **100** | **2.85** | **4.05** | **3.90** | **4.50** |

Operación de la opción ganadora:
- **GitHub Projects:** `(20*4 + 20*5 + 15*5 + 15*4 + 15*5 + 15*4) / 100 = (80 + 100 + 75 + 60 + 75 + 60) / 100 = 450 / 100 = 4.50`
- *(Comparativa: Jira Cloud = `4.05`, Azure DevOps Services = `3.90`, Excel = `2.85`)*

**Frase para el director:** Elegir GitHub Projects permite mantener el código, los issues, los flujos de trabajo y la coordinación remota en una sola plataforma de bajo costo sin exponer datos sensibles de pacientes en herramientas externas.

**Riesgo:** Que el equipo dependa de hojas externas (como Excel o SQL) para métricas avanzadas como burndown o capacidad si no se estandariza su actualización periódica.