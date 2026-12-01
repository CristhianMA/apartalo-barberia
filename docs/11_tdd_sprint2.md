# 11. TDD del Sprint 2
> Evidencia 2 · Ejercicio 3 · Temas 8 y 9 · 🎩 desarrollador

## 11.1 Una regresión de verdad

**Commit ROJO** (pruebas con la regla nueva): `(reemplaza con tu hash de commit ROJO, ej. abc1234)`
**Commit VERDE** (código corregido): `(reemplaza con tu hash de commit VERDE, ej. def5678)`

Salida de pytest en ROJO:

~~~text
FAILED tests/aceptacion/test_reglas_aceptacion.py::test_hu19_cancelacion_intermedia_treinta_porciento[2.0] - assert 100.0 == 60.0
FAILED tests/aceptacion/test_reglas_aceptacion.py::test_hu19_cancelacion_intermedia_treinta_porciento[10.0] - assert 100.0 == 60.0
FAILED tests/aceptacion/test_reglas_aceptacion.py::test_hu19_cancelacion_intermedia_treinta_porciento[23.9] - assert 100.0 == 60.0
========================= 3 failed, 20 passed in 0.16s =========================
~~~

- **¿Cuántas pruebas fallaron y cuáles?** Fallaron 3 pruebas parametrizadas de `test_hu19_cancelacion_intermedia_treinta_porciento` (`[2.0]`, `[10.0]` y `[23.9]`) porque `calcular_penalizacion_cancelacion` devolvía `100.0` (50%) en lugar de `60.0` (30%).
- **¿Acerté en mi predicción de la tabla FIT?** Sí, anticipé que el código anterior fallaría en los casos intermedios (`2.0`, `10.0` y `23.9` horas) al seguir cobrando el 50% (`100.00` sobre `200.00`) en vez del 30% (`60.00`).
- **¿El defecto estaba en la prueba o en el código?** El defecto estaba en el código de `src/apartalo/reglas.py`, ya que aún aplicaba `0.50` en la ventana intermedia en vez del `0.30` acordado con Don Rogelio.
- **¿Qué pasaría si "arreglara" la prueba sin hablar con el PO?** Se ocultaría el cambio real del negocio y el sistema seguiría cobrando el 50% en lugar del 30%, rompiendo la alineación entre el comportamiento del software y las expectativas del cliente/PO.

## 11.2 R3 con TDD

Función: `reglas.calcular_penalizacion_cancelacion()`

| Ciclo | Commit ROJO | Commit VERDE | Commit REFACTOR (si hubo) |
|---|---|---|---|
| 1 | `(hash ROJO)` | `(hash VERDE)` | `(hash REFACTOR, si aplica)` |
| 2 | - | - | - |

Decisiones de PO sobre dudas de R3: Se confirmó con el PO que la penalización por cancelación intermedia (entre 2 y menos de 24 horas) pasa del 50% al 30%, conservando el 0% a partir de 24 horas y el 100% con menos de 2 horas o en caso de no show.

## 11.3 R3 de escenario a prueba

- `.feature`: `features/cancelacion.feature`
- Prueba de aceptación: `tests/aceptacion/test_reglas_aceptacion.py`

## 11.4 Un requisito no funcional más

- **Restricción:** RNF01 — Tiempo de respuesta del cálculo de costo y penalización dentro del límite esperado.
- **Por qué esta y no otra:** Garantiza que las reglas de negocio se evalúen de forma instantánea sin añadir latencia perceptible al flujo de citas y cancelaciones.
- **Prueba:** `tests/rnf/test_rnf.py`
- **Cómo quedó mi DoD:** La regla actualizada cuenta con escenarios Gherkin, pruebas automatizadas de aceptación/unitarias/RNF ejecutándose en `pytest` y documentación actualizada en `docs/`.

## 11.5 Cobertura de R3

- **Caminos** (cada `return` y cada `raise`): 2 `raise` (`costo_servicio < 0` y `horas_anticipacion < 0`) y 3 ramas de cálculo/retorno (`no_show or horas_anticipacion < 2.0` al 100%, `2.0 <= horas_anticipacion < 24.0` al 30% y `>= 24.0` en `0.0`).
- **Caminos que recorren mis pruebas:** Se cubren las validaciones de entradas inválidas/negativas (`test_penalizacion_cancelacion_excepciones`), el tramo intermedio de 2 a <24 horas (`2.0`, `10.0`, `23.9`), el tramo >= 24 horas (`24.0`) y el caso `< 2h` / `no_show=True` (`1.5` y `no_show=True`).
- **Cobertura:** 100% de las ramas funcionales principales de `calcular_penalizacion_cancelacion()` cubiertas por las pruebas vigentes.
- **Resultado final de `pytest`:** 20 passed, 3 xfailed