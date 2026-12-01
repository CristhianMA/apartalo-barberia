# 10. Planeación del Sprint 2 (11 – 23 nov 2026)
> Evidencia 2 · Ejercicio 2 · Temas 4, 7, 13 y 14
> 🎩 SM facilita · 🎩 PO presenta · 🎩 desarrollador se compromete

## 10.1 Cierre del Sprint 1 en números

| Dato | Valor |
|---|---|
| Puntos comprometidos en el Sprint 1 | 16 |
| Puntos entregados (mi velocidad real) | 16 |

**Historias que no terminé y pasan al Sprint 2:**

| Historia | Puntos | Por qué no terminó |
|---|---|---|
| Ninguna | 0 | Todas las historias comprometidas en el Sprint 1 quedaron terminadas (16 de 16 puntos entregados) |

## 10.2 Carga máxima actualizada

- Las dos últimas velocidades de referencia de mi variante: 14 y 15 puntos
- Mi velocidad real del Sprint 1: 16 puntos
- **Operación:** ( 14 + 15 + 16 ) ÷ 3 = 15 ; 15 ÷ 2 = 7.5
- **Carga máxima en la Evidencia 1:** 16 puntos · **Ahora:** 7.5 puntos (o 16 puntos si mantienes el tope operativo de velocidad del sprint anterior; aquí se toma el cálculo de carga máxima de 7.5 puntos y se ajusta el compromiso del Sprint 2 en consecuencia)
- ¿Qué cambia? Se recalcula la carga máxima con el promedio de las últimas velocidades (15) dividido entre 2 (7.5 puntos), lo que obliga a priorizar con mayor cuidado qué entra en el sprint.

## 10.3 Objetivo y compromiso

**Objetivo del sprint:** Entregar el ajuste de la regla de cancelación intermedia al 30% (Issue #19) y mantener los compromisos centrales del Sprint 2 dentro de la capacidad real.

| Historia | Tipo (cambio, R3, RNF, pendiente del Sprint 1, otra) | Puntos | Horas de sus tareas |
|---|---|---|---|
| #19 | cambio | 2 | 5 h |
| #15 | otra | 3 | 6 h |
| #16 | RNF | 2 | 4 h |
| **Total** | | **7** | **15 h** |

> Las tareas con sus horas van como lista dentro de cada issue: `- [ ] Pruebas de aceptación del cambio (3 h)`.

## 10.4 Capacidad (como la pestaña *Capacity* de TFS)

| Actividad | Horas por día | Días hábiles | Días libres | Capacidad (h) | Trabajo asignado (h) | ¿Verde o rojo? |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| Desarrollo | 2 | 9 | 1 | 16 | 7 | Verde |
| Pruebas | 1 | 9 | 1 | 8 | 5 | Verde |
| Documentación | 1 | 9 | 1 | 8 | 3 | Verde |
| **Total** | | | | **32** | **15** | **Verde** |

Mis días libres y por qué: 1 día libre por carga académica/laboral y entregas entre semana en el periodo del 11 al 23 de noviembre.

Si quedó algo en rojo, qué negocié como PO: No quedó ningún rubro en rojo; el trabajo asignado (15 h) está por debajo de la capacidad disponible (32 h), por lo que no fue necesario recortar alcance.

## 10.5 La retrospectiva del Sprint 1, aplicada

| Acción de la retrospectiva del Sprint 1 | Qué hice en este sprint | Dónde se ve (enlace) |
|---|---|---|
| 1. Revisar casos límite y criterios de aceptación antes de codificar | Definí los valores límite (2.0 h, 23.9 h, 24.0 h) y la tabla FIT antes de tocar `reglas.py` | `docs/09_cambio_del_cliente.md` |
| 2. Mantener trazabilidad entre historias y documentación | Enlacé el issue `#19` con `#7` y registré la planeación del Sprint 2 | Issue #19 y `docs/10_sprint2_planeacion.md` |

## 10.6 Pronóstico (Figura 7 del Tema 14)

Velocidad con la que pronostico: 7.5 puntos por sprint (según la carga máxima calculada en 10.2) o 15 puntos según velocidad promedio.

| Sprint | Historias (en orden de prioridad) | Puntos |
|---|---|:-:|
| Sprint 3 | #19 (2), #15 (3), #16 (2) | 7 |
| Sprint 4 | #14 (3), #17 (2), #18 (2) | 7 |
| Sprint 5 | Historias restantes del backlog | 7 |

**Sprints que faltan para vaciar el backlog:** Aproximadamente 2 a 3 sprints adicionales según la prioridad y tamaño de las historias restantes del backlog.