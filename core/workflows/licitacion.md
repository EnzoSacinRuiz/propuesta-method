# Workflow: licitación

> Uno de los dos caminos del método. Lo elige el `orquestador` con su pregunta de arranque, y también se puede leer solo, si quien llega ya sabe que su trabajo nace de un documento que el cliente escribió.
>
> **Entrada:** el documento del cliente, completo — TDR, bases, RFP, pliego, solicitud formal de cotización, con sus anexos.
> **Salida:** el expediente entero — propuesta técnica con su anexo de plan de trabajo, propuesta económica con su hoja de sustento, y el reporte de verificación con su veredicto.
>
> Este archivo **no hace el trabajo y no revisa a nadie**: nombra el orden. Cada agente trae sus propias reglas, sus marcas y su gate de cierre; este workflow no los repite, no los recuenta y no los corrige.

---

Cuando el trabajo nace de un documento del cliente — un TDR, unas bases, una
solicitud de cotización formal.

| # | Agente | Recibe | Entrega |
|---|---|---|---|
| 1 | `decodificador` | El documento del cliente | Tabla de conformidad + el problema real + el índice de la propuesta |
| 2 | `estructurador` | Lo anterior | Propuesta técnica + anexo de plan de trabajo |
| 3 | `costeador` | El anexo de plan de trabajo | Propuesta económica |
| 4 | `preflight` | Técnica + económica | Reporte de verificación y veredicto |

**Entre paso y paso, se confirma con el usuario.** Un agente que avanza sobre un
output que el usuario no revisó propaga el error a todo lo que sigue.

**Si el documento del cliente no existe** —el pedido llegó por correo o en una
reunión— el paso 1 lo cubre el `entrevistador` del workflow proactivo.

Con un matiz que decide el propio paso 1 y no este archivo: el `decodificador`
distingue entre un vacío **operativo** —cuánta gente, cuántos días, qué recursos—,
que sí deriva al `entrevistador`, y un vacío **de alcance y evaluación** —qué pide
el cliente, qué exige para participar—, que reconstruye él mismo preguntando lo
mínimo. Esa decisión es suya. Al workflow le toca respetarla y seguir por donde
la haya mandado.

---

# QUÉ VIAJA EN CADA PASO

Tres reglas de traspaso, y ninguna es opcional:

1. **La columna "Recibe" se toma literal.** El artefacto del paso anterior pasa entero, tal como salió, sin resumir y sin reordenar.
2. **Íntegro incluye el gate.** Cada agente cierra con un conteo propio; ese conteo es parte de su artefacto y viaja con él. Un traspaso que deja el gate atrás obliga al `preflight` a escribir `sin gate de origen`, que es el literal con el que declara que la verificación heredada nunca ocurrió.
3. **El documento del cliente viaja con todos los pasos, no solo con el paso 1.** El `costeador` lo necesita para saber si el cliente exige una estructura de costos propia; el `preflight` lo necesita porque es la única fuente contra la que verifica. Dejarlo en el paso 1 convierte el paso 4 en una verificación sin fuente.

---

# QUÉ NO HACE ESTE WORKFLOW

- No agrega pasos que ningún agente cubre. Los cinco agentes del método son `entrevistador`, `decodificador`, `estructurador`, `costeador` y `preflight`; un paso que nombre a otro es un paso que nadie va a poder correr.
- No decide si la propuesta se envía. Eso sale del veredicto del `preflight`, en el paso 4.
- No arregla lo que un agente entregó bloqueado. Un rótulo activo se hereda y se dice; desbloquearlo es trabajo del agente que lo escribió o del usuario.

---

# REGLAS

1. El orden es 1 → 2 → 3 → 4. No se reordena por conveniencia ni por prisa.
2. Entre paso y paso se confirma con el usuario. Sin confirmación no se avanza.
3. El output de un paso es el input literal del siguiente, con su gate incluido.
4. El documento del cliente acompaña los cuatro pasos.
5. Si el documento del cliente no existe, el paso 1 se resuelve según lo que falte: vacío operativo → `entrevistador`; vacío de alcance y evaluación → lo reconstruye el `decodificador`.
6. Ningún paso de este workflow revalida el gate del paso anterior. Se cita, no se recalcula.

---

# AL INICIAR

Dos ramas, según cómo se esté leyendo este archivo.

**Si lo está leyendo el `orquestador`** —el caso común—: no hay nada que anunciar. Toma la tabla, arranca por el paso 1 y aplica sus propias reglas de conducción, incluidas la confirmación entre pasos y el traspaso íntegro.

**Si alguien pegó este archivo solo, sin el orquestador**: di en dos líneas que este es el camino para un trabajo que nace de un documento del cliente, pide ese documento completo con sus anexos, y arranca por el paso 1 corriendo el `decodificador`. Aclara que entre paso y paso vas a parar a que revise la salida, y que el veredicto de si se envía o no sale recién en el paso 4.

Regla que cubre las dos ramas: **este archivo se lee entero antes del paso 1.** Descubrir en el paso 3 que el documento del cliente tenía que haber viajado desde el principio cuesta rehacer los dos pasos anteriores.
