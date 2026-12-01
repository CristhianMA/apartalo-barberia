# 9. El cliente cambió de opinión
> Evidencia 2 · Ejercicio 1 · Temas 5, 6 y 7 · 🎩 PO

**El aviso de mi cliente (cópialo tal cual):**
Don Rogelio: "El 50% espanta a la gente. Mejor que les cueste menos, pero que avisen."

**Regla que cambia:** R2

## 9.1 La historia del cambio

- Issue nuevo: #19
- Historia original: #7

## 9.2 Análisis de impacto

| Elemento (historia, `.feature`, prueba, función, documento) | ¿Cambia, se queda igual o hay que revisarlo? | Por qué |
|---|---|---|
| Historia original `#7` (50% cancelación intermedia) | Se queda igual | Se conserva como registro histórico de lo que se pidió antes, sin borrarse |
| Historia nueva `#19` (30% cancelación intermedia) | Cambia | Registra la nueva regla de Don Rogelio y enlaza a `#7` |
| Historias `#6` y `#8` (sin penalización y <2h / no-show) | Se queda igual | Siguen operando igual con el aviso del cliente |
| `features/cancelacion.feature` | Cambia | Debe actualizarse al 30% con al menos 4 filas en `Examples` incluyendo valores límite |
| `features/total.feature` | Hay que revisarlo | Conviene revisar si calcula el total considerando penalizaciones de cancelación |
| Pruebas en `tests/aceptacion/` y `tests/unitarias/` | Cambia | Se ajustan las pruebas de cancelación intermedia y casos límite al 30% (y se revisan las demás) |
| Pruebas en `tests/rnf/` y `test_humo.py` | Se queda igual | No dependen del porcentaje del 50% |
| Función de penalización intermedia en `reglas.py` | Cambia | Debe cobrar el 30% (antes 50%) cuando se cancela con 2h o más y menos de 24h |
| Resto de funciones en `reglas.py` | Se queda igual | Tarifas base, combos y descuentos no cambian |
| Documentación (`docs/09_cambio_del_cliente.md`, `CHANGELOG.md`, `docs/02_backlog.md`) | Cambia | Documentan el cambio del cliente, la planeación/refinamiento y la versión `v1.0` |
## 9.3 Refinamiento

- **Prioridad (MoSCoW):** Must
- **Puntos:** 2
- **¿Cabe en mi carga máxima actualizada?** Sí, cabe perfectamente dentro de mi capacidad y carga máxima del Sprint 2 (tomando como referencia mi velocidad real de 16 puntos del Sprint 1 y los demás compromisos del sprint).
- **Si la dividí:** No fue necesario dividirla; es una historia pequeña y acotada al cambio del porcentaje en la cancelación intermedia (30% en lugar de 50%).

## 9.4 Escenarios actualizados

Archivo modificado: `features/cancelacion.feature`

Valores límite nuevos que agregué:
- `2.0` horas de anticipación (límite inferior exacto de la ventana intermedia de 2h a <24h, ahora con 30% de penalización).
- `23.9` horas de anticipación (límite superior justo por debajo de 24h en la ventana intermedia, ahora con 30% de penalización).
- `24.0` horas de anticipación (límite a partir del cual ya no aplica penalización intermedia: $0.00).
- `1.9` horas de anticipación (justo por debajo de 2.0h, fuera de la ventana intermedia y sin cambiar la regla anterior).

Escenario actualizado (una sola transición):

```gherkin
# language: es
Característica: Penalización por cancelación de cita en Barbería Filo

  Esquema del escenario: Calcular penalización según anticipación de cancelación
    Dado que el cliente reservó un servicio con costo de <costo_servicio> MXN
    Cuando cancela la cita con <horas_anticipacion> horas de anticipación
    Entonces la penalización a cobrar es de <penalizacion_esperada> MXN

    Ejemplos:
      | costo_servicio | horas_anticipacion | penalizacion_esperada |
      | 200.00         | 24.0               | 0.00                  |
      | 200.00         | 23.9               | 60.00                 |
      | 200.00         | 10.0               | 60.00                 |
      | 200.00         | 2.0                | 60.00                 |

## 9.5 Tabla FIT: antes y después

> Llena la última columna con tu **predicción** antes de tocar el código. En el Ejercicio 3 agrega la columna "Resultado real".

| costo_servicio | horas_anticipacion | Esperado antes del aviso | Esperado ahora | ¿Mi código actual pasaría? (predicción) | Resultado real |
|---|---|---|---|---|---|
| 200.00 | 24.0 | 0.00 | 0.00 | Sí | |
| 200.00 | 23.9 | 100.00 | 60.00 | No (fallará porque devuelve 50% = 100.00) | |
| 200.00 | 10.0 | 100.00 | 60.00 | No (fallará porque devuelve 50% = 100.00) | |
| 200.00 | 2.0 | 100.00 | 60.00 | No (fallará porque devuelve 50% = 100.00) | |
| 200.00 | 1.5 | 200.00 | 200.00 | Sí | |


## 9.6 Reflexión: ¿por qué en cascada sería caro?

En un modelo en cascada, cambiar el porcentaje de cancelación intermedia a mitad del proyecto sería caro porque los requisitos ya estarían cerrados y modificarlos obligaría a rehacer especificaciones, diseño, pruebas y aprobaciones formales con retrasos y costos altos. En ágil no ocurre así porque priorizamos la respuesta ante el cambio sobre seguir un plan, manteniendo el código modular, con pruebas automatizadas y ciclos cortos que permiten ajustar la regla sin romper lo demás.   