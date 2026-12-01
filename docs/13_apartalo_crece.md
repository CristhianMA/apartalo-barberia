# 13. Apártalo crece
> Evidencia 2 · Ejercicio 5 · Tema 10 · 🎩 SM de toda la empresa

## 13.1 La estructura

¿Figura 1, Figura 2 o una combinación? Por qué: Una combinación entre la Figura 1 (backlog/núcleo compartido) y la Figura 2 (varios backlogs coordinados bajo dirección de producto). Las 8 aplicaciones comparten un núcleo común (reservas, pagos y cancelaciones), mientras cada cliente pide funciones propias y espera sentir que cuenta con un equipo dedicado; combinar un equipo del núcleo compartido con equipos por línea/variante y backlogs alineados equilibra la reutilización técnica con la cercanía a cada cliente.

![Estructura de Apártalo](img/estructura_apartalo.png)

| Equipo | Integrantes (devs, testers, otros) | Backlog | PO | Qué construye |
|---|---|---|---|---|
| Equipo Núcleo Apártalo | 6 devs, 2 testers (apoyo rotativo de 1 DBA y 1 diseñador) | Backlog del Núcleo Común | Persona de Producto 1 (PO Núcleo) | Reservas, pagos, cancelaciones base y reglas compartidas |
| Equipo Servicios y Citas (Variante Barbería Filo) | 6 devs, 2 testers | Backlog Barbería Filo y Citas | Persona de Producto 2 (PO Clientes / Barbería Filo) | Reglas de Barbería Filo (30% cancelación intermedia, R3, agenda/flujo propio) |
| Equipo Clientes y Variantes B | 5 devs, 1 tester | Backlog Variantes Veterinaria / Taller / Gimnasio | Persona de Producto 2 (coordina prioridades) | Reglas y extensiones específicas de variantes de servicios/salud |
| Equipo Clientes y Variantes C | 5 devs, 1 tester (apoyo rotativo de 1 DBA y 1 diseñador) | Backlog Variantes Salas / Idiomas / Dental / Canchas | Persona de Producto 2 (coordina prioridades) | Reglas y extensiones específicas de variantes restantes |

¿Hay *Product Manager*? ¿Quién? Sí: una de las 2 personas de producto asume el rol de Product Manager / coordinación de producto para alinear la visión global de Apártalo, el núcleo compartido y las prioridades de las variantes, trabajando en dupla con la otra persona de producto para cubrir el detalle de los backlogs.

## 13.2 Los tamaños, justificados

- Regla de Deloitte 1 (más de 10 se divide): Con 22 desarrolladores y 34 personas en total es indispensable dividir en 4 equipos (de entre 6 y 8 integrantes operativos contando devs y testers) en lugar de un solo grupo masivo, evitando que la coordinación se vuelva lenta o caótica.
- Regla de Deloitte 2 (un par de testers por cada 4 o 5 desarrolladores): Tenemos 22 desarrolladores y 6 testers (3 pares de testers), lo que cubre de forma sana la proporción de ~1 tester por cada 3.5–4 desarrolladores y permite asignar 2 testers al Núcleo, 2 al equipo de Barbería Filo y 1 tester a cada uno de los otros dos equipos.
- Otra cifra del Tema 10: Mantener equipos pequeños (idealmente alrededor de 5 a 9 personas por célula ágil) reduce la sobrecarga de comunicación y permite que cada equipo mantenga foco claro en su objetivo de sprint y en su cliente.
- Qué hago con los 2 DBA y los 2 diseñadores: Al haber solo 2 DBA y 2 diseñadores para 4 equipos, se organizan como especialistas compartidos / capítulos transversales: un DBA y un diseñador atienden prioritariamente el Núcleo y la variante de Barbería Filo (por el volumen de reservas/cancelaciones y experiencia de usuario), mientras el segundo par apoya de forma rotativa y bajo demanda (definición/validación previa al sprint) a los otros dos equipos.

## 13.3 Scrum de scrums

- **Quién va:** Un representante técnico/desarrollador o tester por cada uno de los 4 equipos, el SM de toda la empresa y el/los responsables de producto (PO / Product Manager).
- **Cada cuánto:** 2 a 3 veces por semana (o diariamente en sesiones breves de 15 minutos) cuando haya cambios transversales o dependencias entre equipos.
- **Qué se coordina:** Dependencias entre el núcleo común y las variantes, cambios de contrato/API o reglas compartidas, cuellos de botella de pruebas o bases de datos, e impedimentos que cruzan a más de un equipo.
- **Ejemplo con el cambio de mi cliente:** Cuando Don Rogelio pide cambiar la cancelación intermedia (de 2 a menos de 24 horas) del 50% al 30% en Barbería Filo, en el Scrum de scrums se revisa si la función de cálculo de penalización vive o impacta el núcleo compartido de cancelaciones y pagos; así se coordina que la regla acepte parametrización/configuración por variante sin romper a las demás apps que conservan su política previa.

## 13.4 La colaboración, con mis datos

| Medición | Operación | Resultado |
|---|---|---|
| Velocidad del periodo, Sprint 1 | entregados ÷ comprometidos | `(reemplaza con entreg