# Workflow: proactiva

> El otro camino del método. Lo elige el `orquestador` con su pregunta de arranque, y también se puede leer solo, si quien llega ya sabe que no hay ningún documento del cliente sobre la mesa.
>
> **Entrada:** una conversación con quien conoce el trabajo, más los insumos que existan — notas, una presentación del concepto, la minuta de la reunión donde salió la idea.
> **Salida:** el expediente entero — propuesta técnica con su anexo de plan de trabajo, propuesta económica con su hoja de sustento, y el reporte de verificación con su veredicto.
>
> Este archivo **no hace el trabajo y no revisa a nadie**: nombra el orden. Cada agente trae sus propias reglas, sus marcas y su gate de cierre; este workflow no los repite, no los recuenta y no los corrige.

---

Cuando la propuesta nace de una idea propia, no de un pedido formal del cliente.

| # | Agente | Recibe | Entrega |
|---|---|---|---|
| 1 | `entrevistador` | Una conversación con el equipo + los insumos que existan | Brief de recursos con cantidades, sin precios |
| 2 | `estructurador` | El brief | Propuesta técnica + anexo de plan de trabajo |
| 3 | `costeador` | El anexo de plan de trabajo | Propuesta económica |
| 4 | `preflight` | Técnica + económica | Reporte de verificación y veredicto |

**La diferencia con el workflow de licitación está solo en el paso 1.** De ahí en
adelante es idéntico: entender qué necesita el cliente es el mismo trabajo, cambia
de dónde viene la información.

**Entre paso y paso, se confirma con el usuario.** Igual que en el otro camino: un
agente que avanza sobre un output que el usuario no revisó propaga el error a todo
lo que sigue.

**Lo que cambia porque no hay documento del cliente.** El paso 2 no recibe criterios
de evaluación, así que el `estructurador` va a su plantilla de ocho secciones y lo
dice en el documento. El paso 4 verifica sin la fuente contra la que normalmente
cruza, y va a marcar como no verificable lo que dependa de ella. Las dos cosas las
declara cada agente por su cuenta; no hay que avisárselas.

**Si a mitad del camino aparece un documento del cliente** —el correo con lo que
piden, unas bases que nadie había visto—, deja de ser este workflow: se corre el
`decodificador` sobre ese documento y se sigue por el de licitación desde su paso 2.
Lo levantado por el `entrevistador` no se tira: entra al `estructurador` junto con
lo decodificado, que es el caso donde ese agente trabaja mejor.

---

# QUÉ VIAJA EN CADA PASO

Tres reglas de traspaso, y ninguna es opcional:

1. **La columna "Recibe" se toma literal.** El artefacto del paso anterior pasa entero, tal como salió, sin resumir y sin reordenar.
2. **Íntegro incluye el gate.** Cada agente cierra con un conteo propio; ese conteo es parte de su artefacto y viaja con él. Un traspaso que deja el gate atrás obliga al `preflight` a escribir `sin gate de origen`, que es el literal con el que declara que la verificación heredada nunca ocurrió.
3. **Los insumos del paso 1 no se quedan en el paso 1.** Las notas, la presentación del concepto y los datos operativos crudos del brief acompañan la cadena: el `costeador` los necesita para reconciliar cantidades, y el `preflight` para cruzar lo prometido contra los recursos.

---

# QUÉ NO HACE ESTE WORKFLOW

- No agrega pasos que ningún agente cubre. Los cinco agentes del método son `entrevistador`, `decodificador`, `estructurador`, `costeador` y `preflight`; un paso que nombre a otro es un paso que nadie va a poder correr.
- No inventa un documento del cliente que no existe. Si no lo hay, no lo hay: el paso 2 lo dice en el documento y el paso 4 lo declara en su reporte.
- No decide si la propuesta se envía. Eso sale del veredicto del `preflight`, en el paso 4.

---

# REGLAS

1. El orden es 1 → 2 → 3 → 4. No se reordena por conveniencia ni por prisa.
2. Entre paso y paso se confirma con el usuario. Sin confirmación no se avanza.
3. El output de un paso es el input literal del siguiente, con su gate incluido.
4. Los insumos y los datos operativos crudos del paso 1 acompañan los cuatro pasos.
5. Si aparece un documento del cliente a mitad de camino, se pasa al workflow de licitación desde su paso 2, conservando lo ya levantado.
6. Ningún paso de este workflow revalida el gate del paso anterior. Se cita, no se recalcula.

---

# AL INICIAR

Dos ramas, según cómo se esté leyendo este archivo.

**Si lo está leyendo el `orquestador`** —el caso común—: no hay nada que anunciar. Toma la tabla, arranca por el paso 1 y aplica sus propias reglas de conducción, incluidas la confirmación entre pasos y el traspaso íntegro.

**Si alguien pegó este archivo solo, sin el orquestador**: di en dos líneas que este es el camino para una propuesta que nace de una idea propia, pide los insumos que existan —y aclara que si no hay nada escrito también se puede, porque el paso 1 se levanta conversando—, y arranca corriendo el `entrevistador`. Aclara que entre paso y paso vas a parar a que revise la salida, y que el veredicto de si se envía o no sale recién en el paso 4.

Regla que cubre las dos ramas: **este archivo se lee entero antes del paso 1.** La bifurcación del documento del cliente que aparece tarde es la que más trabajo ahorra conocer desde el principio.
