# PLANTILLA — PROPUESTA ECONÓMICA

> Esqueleto de nueve bloques, más una tabla de rótulos y una hoja de sustento que no viaja al cliente. Lo usa el agente `costeador` (`core/agentes/costeador.md`), que recibe el anexo de plan de trabajo del `estructurador` —o el brief de recursos del `entrevistador`— y lo valoriza.
>
> **Esta plantilla es el fallback, no la regla.** Si el documento del cliente exige una estructura de costos —dos componentes, un formulario, un cuadro con sus propias filas—, **esa estructura manda sobre esta plantilla** en lo que se presenta. La plantilla no desaparece: el cuadro por módulo y categoría se conserva como sustento, porque es lo único que permite defender el número línea por línea cuando el cliente pregunte. Ver el bloque 5.
>
> **Qué no cambia nunca, se use la plantilla o el formato del cliente:** una línea por recurso, sin fusionar; los módulos opcionales cotizados y sumados **aparte** del total base; cada hito de pago atado a un entregable nombrado; los riesgos contractuales cuantificados en vez de absorbidos en silencio; y el margen y la contingencia como líneas propias, nunca repartidos dentro de los precios unitarios.
>
> **Todos los importes de las tablas de ejemplo son inventados** y están escritos en `UM` (unidades monetarias ficticias). No son tarifas de nadie: sirven para mostrar la forma del cuadro, no para calibrar un precio.
>
> Cada bloque trae dos notas: qué va ahí y cuál es el error que se comete normalmente. Bórralas al redactar.

---

## Rótulos y valores literales — dónde va cada uno

> **Qué va aquí.** El único vocabulario permitido para decir que algo falta. Se escriben con estas palabras exactas y en estos lugares exactos: un documento incompleto que no lo parece es peor que uno vacío.
>
> **El error que se comete.** Inventar la forma de decirlo —"pendiente", "por definir", "—", o peor, un `0`—. Un cero se lee como cifra y se suma; `pendiente` en una celda de dinero no se ve al hojear.

| Rótulo o valor | Dónde va, exactamente |
|---|---|
| **CIFRA PARCIAL — NO ENVIABLE** | **Primera línea del documento**, antes del bloque 1, con la lista de qué lo disparó entre paréntesis. Es el rótulo que impide que esto salga al cliente. |
| `SIN TARIFA` | Celda `Precio unitario` del bloque 1, cuando no hay precio para esa línea. |
| `NO CALCULABLE` | Celda `Total` del bloque 1 cuando falta el precio o la cantidad; columna `Cuánto baja el total` del bloque 3; celda `Importe` del bloque 6. |
| `NO CALCULABLE (parcial <importe> — N de M líneas costeables)` | Celda de total de **un módulo** y de la fila **`Subtotal costo directo`** del bloque 2, y de **un componente** del bloque 5, cuando alguna de sus líneas no es calculable. **El paréntesis es obligatorio**: sin él, el resumen no tiene de dónde sumar. Una celda cuyas líneas son todas calculables lleva solo el importe, sin conteo — el conteo vive en la cadena canónica del total. |
| `NO CALCULABLE — 0 de M líneas costeables` | Celda de total de un módulo o componente donde **ninguna** línea es calculable. Sin paréntesis y **sin `parcial 0`**: no hay parcial que mostrar, y el cero no es una cifra que este documento escriba. |
| `SIN FIJAR` | Filas de `Contingencia (%)` y `Margen (%)` del bloque 2, cuando el usuario no dio el porcentaje. |
| `SIN DEFINIR` | Campos de **moneda** e **impuestos** del bloque 8, y del bloque 0 si de ahí venían, cuando el usuario no los declaró. Lleva `la define: <nombre o SIN ASIGNAR>` · `fecha: SIN FIJAR`, y **dispara el rótulo**: cifras sin moneda no son enviables. También es el valor de la columna `Hito` del bloque 6 cuando un módulo no tiene entregable al que atar su costo, y ahí lleva `lo define:`. |
| `NO EXISTE EN EL PLAN DE TRABAJO` · `NO APLICA` | Columnas `Entregable` y `%` de la fila `Hito: SIN DEFINIR` del bloque 6. `NO APLICA` es también el valor de cualquier celda que no corresponda llenar —a diferencia de `SIN DEFINIR`, no dice que algo falte: dice que no aplica—. Nunca `—` ni la celda vacía. |
| **La cadena canónica del total** | Fila final del bloque 2. Ver abajo: es una sola forma, no una combinación libre. |
| `SIN ASIGNAR` · `SIN FIJAR` | Columnas de dueño y de fecha en los bloques 4 y 7, y en la hoja de sustento, cuando no hay a quién asignarlo ni cuándo. Nunca un nombre ni una fecha inventados. |

**La cadena canónica del total — tres partes, en este orden exacto:**

> `[TOTAL SIN MARGEN] · [TOTAL SIN CONTINGENCIA] · <nombre> <importe> — <N> de <M> líneas costeables`

1. **Rótulos de porcentaje faltante**, en este orden y separados por ` · `. Van **delante**, nunca pospuestos ni entre paréntesis. Cada uno se omite si ese porcentaje está fijado.
2. **Nombre e importe:** `TOTAL BASE` si las M líneas son costeables; `SUBTOTAL PARCIAL` si solo algunas; y si ninguna, la parte entera es `SUBTOTAL PARCIAL: NO CALCULABLE` — **nunca `0`**.
3. **Conteo:** `N de M líneas costeables`, siempre, incluso cuando N = M.

**Las tres partes se aplican juntas, sin excepción por el caso extremo.** Que la parte 2 sea `SUBTOTAL PARCIAL: NO CALCULABLE` no libera de la parte 1: si margen y contingencia están `SIN FIJAR`, sus rótulos van delante igual. La cadena completa de ese caso es `TOTAL SIN MARGEN · TOTAL SIN CONTINGENCIA · SUBTOTAL PARCIAL: NO CALCULABLE — 0 de M líneas costeables`.

Ejemplo de la forma, con importe inventado: `TOTAL SIN MARGEN · TOTAL SIN CONTINGENCIA · SUBTOTAL PARCIAL 25 700 UM — 5 de 6 líneas costeables`.

---

## 0. Antes de llenar nada — la estructura exigida

> **Qué va aquí.** Nada que viaje al cliente. Es la comprobación que decide la forma de todo lo demás: ¿el documento del cliente exige una estructura de costos propia? ¿Cuántos componentes? ¿Con qué nombres exactos? ¿En qué moneda? ¿Con impuestos incluidos o sin ellos?
>
> **El error que se comete.** Llenar el cuadro por módulo, mandarlo, y descubrir que el cliente pedía dos componentes con nombres fijos. Salirse del formato exigido es el motivo de descarte más barato que existe: no discute tu precio, discute que no leíste.

---

## 1. Cuadro de costos

> **Qué va aquí.** Una fila por recurso, agrupadas por módulo y, dentro de cada módulo, por categoría en este orden: `PERSONAL` → `PRODUCCIÓN Y MATERIALES` → `LOGÍSTICA Y VIÁTICOS` → `HERRAMIENTAS Y SERVICIOS`. Las cuatro categorías van con **texto exacto**, tal como llegaron del anexo: son la coincidencia literal que permite cruzar el cuadro contra el plan de trabajo.
>
> **El error que se comete.** Resumir. Dos líneas del anexo con proveedor distinto que se fusionan en una sola dejan al cliente sin poder discutir una y aceptar la otra, y a ti sin poder recortar sin rehacer el cuadro. Si el anexo trae treinta líneas, este cuadro trae **al menos** treinta filas.
>
> **El error inverso, menos visible.** Dejar en una sola fila una línea del anexo que mezcla unidades —`unidad: por viaje · incluye pasaje y alojamiento`—: obliga a inventar un precio compuesto que nadie puede verificar. Esa línea **se descompone** en una fila por unidad, cada una conservando su línea de origen y **heredando su dueño**. Por eso el cuadro puede tener más filas que el anexo, y por eso el conteo se reconcilia con cuatro números: **líneas del anexo + filas por descomposición + filas agregadas = filas del cuadro**. Una fila **agregada** es la de un recurso que el anexo omitió y para el que **el usuario** dio tarifa o cantidad —la dirección del proyecto es el caso clásico—: va declarada, con el dato que la origina y quién lo dio. Si el número lo pone quien costea, no hay fila.

**Mapeo desde el anexo de plan de trabajo (o desde el brief de recursos), columna por columna:**

| Del anexo que recibes | A este cuadro |
|---|---|
| `Módulo` | `Módulo`, idéntico. No se renombra: el nombre es la clave de cruce con la propuesta técnica. |
| `Categoría` | `Categoría`, texto exacto, una de las cuatro. |
| `Descripción del recurso` | `Descripción`. |
| `Observaciones` | **No viaja como columna al cliente, pero no se pierde.** De ahí sale la `Unidad`, de ahí sale la marca de fija/variable/opcional, y de ahí salen las cifras económicas del cliente que dimensionan la línea (el monto mínimo de una póliza exigida, por ejemplo). Se conserva en la hoja de sustento. |
| `Tiempo` | Alimenta `Unidad` y `Cantidad` según cómo esté escrita la línea. |
| `Cantidad` | `Cantidad`, idéntica. Nunca se ajusta para que el total cierre. |
| *(no existe en el anexo)* | `Precio unitario` — columna nueva. |
| *(no existe en el anexo)* | `Total` = `Cantidad` × `Precio unitario`. |

`Precio unitario` y `Total` son las **dos únicas columnas** que agrega esta etapa. Todo lo demás viaja igual.

| Módulo | Categoría | Descripción | Unidad | Cantidad | Precio unitario | Total |
|---|---|---|---|---|---|---|
|  | (una de las 4, texto exacto) |  | (hora / día / unidad / m² / mes) |  |  |  |

**Cada `Precio unitario` lleva su marca de origen** en la hoja de sustento —`[TARIFA]`, `[DERIVADO: base]`, `[COTIZACIÓN: proveedor y fecha]`, `[PROVISIONAL: fuente]`, `[SIN TARIFA]`— porque un número sin origen no se puede defender ni corregir. Las marcas no viajan al cliente; el cuadro que se envía lleva solo las cifras.

**Una línea sin precio no se borra:** va con `SIN TARIFA` en `Precio unitario` y `NO CALCULABLE` en `Total`, con esas palabras. Una línea sin cantidad va igual, con `Cantidad` vacía y `NO CALCULABLE` en `Total`. Borrar la línea para que el cuadro se vea completo es la forma más rápida de ganar un contrato con un costo que nadie presupuestó.

---

## 2. Resumen por módulo

> **Qué va aquí.** El cuadro de arriba colapsado a una fila por módulo, con los fijos sumando el **subtotal base** y los opcionales **fuera de esa suma**, cada uno con su propio total. Debajo, como filas propias: gestión —si no viene ya como línea de `PERSONAL` en el anexo—, contingencia y margen.
>
> **El error que se comete.** Repartir el margen y la contingencia dentro de los precios unitarios para que el cuadro se vea "limpio". Un margen escondido en el precio unitario no se puede recortar cuando el cliente negocia: obliga a rehacer el cuadro entero o a ceder a ciegas. Y un opcional sumado dentro del total base convierte una oferta negociable en una oferta cara.

**Módulos fijos**

| Módulo | Total |
|---|---|
| (uno por módulo fijo) | (el importe, o `NO CALCULABLE (parcial … — N de M líneas costeables)` si alguna de sus líneas no lo es) |
| **Subtotal costo directo** |  |
| Contingencia (%) | (el importe, o `SIN FIJAR`) |
| Margen (%) | (el importe, o `SIN FIJAR`) |
| **Total** | (la cadena canónica completa) |

**El nombre de la última fila lo decide el conteo, no el criterio de quien redacta**, y se escribe con la cadena canónica de arriba — los rótulos de porcentaje faltante delante, el nombre y el importe en medio, el conteo al final. `TOTAL BASE` solo cuando las M líneas del cuadro son costeables: tienen cantidad **y** tienen precio.

**Módulos opcionales — no incluidos en el total del resumen**

| Módulo opcional | Qué agrega | Total |
|---|---|---|
|  |  |  |
| **Total opcionales (si se contratan todos)** |  |  |

Los dos totales se muestran siempre por separado, y también su suma, nombrada como lo que es: *"el total del resumen —se llame `TOTAL BASE` o `SUBTOTAL PARCIAL`— más los opcionales, si el cliente contrata los tres"*. Nunca un solo número que los mezcle sin decirlo.

---

## 3. Palancas de recorte costeadas

> **Qué va aquí.** Obligatorio **cuando el anexo no trajo ningún módulo opcional** y trajo palancas de recorte dentro de los módulos fijos. Cada palanca se valoriza: cuánto baja el total si se acciona, y qué se pierde a cambio. Es la herramienta con la que el cliente ajusta presupuesto sin descartar la propuesta.
>
> **El error que se comete.** Dejar las palancas sin monto. Una palanca sin cifra no es una opción, es una invitación a que el cliente pida un descuento sobre el total — y ahí el recorte sale del margen en vez de salir del alcance.

| Módulo | Palanca (intensidad / cobertura / frecuencia) | Qué se pierde si se acciona | Cuánto baja el total |
|---|---|---|---|
|  |  |  | (importe, no porcentaje) |

**Cuando la palanca toca una línea que todavía no tiene tarifa o no tiene cantidad**, su monto va `NO CALCULABLE` **con la línea que la bloquea nombrada al lado** — no se fuerza una cifra ni se borra la palanca. Lo que no se acepta es el monto vacío sin esa explicación.

Las palancas **no se descuentan del total del resumen**, se llame como se llame: el total se presenta completo y las palancas van debajo, como alternativas de ajuste con su costo declarado.

---

## 4. Riesgos contractuales costeados

> **Qué va aquí.** Las cuatro familias, siempre las cuatro, aunque alguna no aplique: **penalidades**, **seguros y garantías exigidos**, **plazo de pago** y **condiciones de aceptación** que puedan retener el cobro. Cada una con la cifra que el documento del cliente exige —con su fuente nombrada—, el tratamiento que le diste, y dónde vive ese tratamiento.
>
> **El error que se comete.** Absorberlos en silencio. Un cliente que paga a 90 días está pidiendo que alguien le financie tres meses de operación: si eso no aparece como costo en ningún lado, alguien lo está pagando de su bolsillo sin haberlo decidido. Nombrarlo no encarece la oferta — la hace defendible, y abre la conversación de adelanto o de pago contra hito.

| Riesgo | Qué exige el documento del cliente (con su fuente) | Tratamiento | Dónde vive |
|---|---|---|---|
| Penalidades |  | `costeado` / `aceptado sin costear` / `a negociar` | (línea del cuadro, o nota de la oferta) |
| Seguros y garantías |  |  |  |
| Plazo de pago |  |  |  |
| Condiciones de aceptación |  |  |  |

**Si un riesgo se apoya en la contingencia** —"se cubre con contingencia"— y la contingencia está `SIN FIJAR`, esa dependencia se escribe en la misma fila: un riesgo apoyado en una contingencia que todavía no existe está sin cubrir, no cubierto.

El tratamiento se escribe con uno de esos tres valores literales. `aceptado sin costear` es una decisión legítima —a veces el riesgo es menor que el costo de cubrirlo—, pero es una decisión con dueño, no un olvido.

---

## 5. Presentación en el formato del cliente

> **Qué va aquí.** Solo si el documento del cliente exige una estructura de costos propia. El mismo dinero, reordenado exactamente como el cliente lo pide, con sus nombres y su número de componentes. Debajo, una línea de comprobación: el total de este bloque y el total del bloque 2 —se llame `TOTAL BASE` o `SUBTOTAL PARCIAL`— **son la misma cifra**.
>
> **El error que se comete.** Presentar el cuadro por módulo porque es el que se armó, con una nota que dice "equivalente a lo solicitado". No es equivalente para quien revisa: es un formulario mal llenado, y se descarta antes de leer el número.

_Ejemplo de la forma, con importes inventados — un cliente que pide dos componentes:_

| Componente exigido | Qué incluye | Importe |
|---|---|---|
| Costo único de implementación | Módulos 1 a 3 del cuadro de costos | 100 000 UM |
| Costo mensual de operación | Módulo 4, por mes, durante 12 meses | 5 000 UM/mes |

> Comprobación: 100 000 UM + (5 000 UM × 12) = 160 000 UM, igual al total del bloque 2. La diferencia entre ambos bloques es 0.

Si los dos totales no coinciden, no se ajusta el que se ve peor: se busca la línea que se perdió en la traducción.

**Si el cliente exige una estructura pero su contenido no se pudo confirmar** —el documento la menciona sin definir los componentes, o la pregunta quedó sin respuesta—, este bloque **se escribe igual**, con esa razón, a quién se le preguntó y desde cuándo. No se omite ni se deja en blanco: un bloque ausente se lee como olvido, y este es el bloque cuya ausencia descarta la oferta.

**La comprobación se hace igual cuando el número es un SUBTOTAL PARCIAL**, y entonces los componentes también llevan ese nombre: lo que tiene que coincidir es lo que hay, no lo que falta. Un componente que se presenta como cerrado sobre un cuadro incompleto es exactamente la oferta que después no se puede sostener.

---

## 6. Cronograma de pagos

> **Qué va aquí.** Un hito por cada pago, y cada hito atado a **un entregable nombrado** del plan de trabajo, con la condición que lo dispara. El porcentaje y el importe de cada uno, y la suma que cierra contra el total.
>
> **El error que se comete.** Atar los pagos al calendario —"30% al mes 1, 30% al mes 3"— porque es más fácil de escribir. Un pago atado a un mes se cobra discutiendo; un pago atado a un entregable aprobado se cobra mostrando el acta. Además protege al cliente, y eso se nota al leerlo.

| Hito | Entregable que lo dispara | Condición de pago | % | Importe |
|---|---|---|---|---|
|  | (nombre exacto del entregable) | (aprobación, acta, conformidad) |  |  |
| `SIN DEFINIR` | `NO EXISTE EN EL PLAN DE TRABAJO` | `lo define: <nombre o SIN ASIGNAR>` · `fecha: SIN FIJAR` | `NO APLICA` | (importe del módulo huérfano) |
| **Total** |  |  | **100% de los hitos atados; el importe huérfano va aparte** |  |

**La fila `SIN DEFINIR` existe para el módulo cuyo costo no tiene entregable al que atarse** — pasa seguido, porque los entregables los numera el plan de trabajo y los módulos no siempre coinciden con ellos. Su importe **no se reparte** entre los hitos que sí existen: repartir dinero sin base lo esconde dentro de un cronograma que se ve completo. Por eso el `%` va en `NO APLICA` y el total cierra sobre los hitos atados, no sobre el importe total.

Si el cliente impone su propio esquema de pagos, ese manda —igual que con la estructura de costos— y el efecto de su plazo de pago se refleja en el bloque 4, no se discute aquí.

---

## 7. Supuestos y exclusiones

> **Qué va aquí.** Dos listas separadas. **Supuestos:** lo que se asumió para poder cotizar, con quién lo confirma y para cuándo — cada supuesto dice también qué pasa con el precio si resulta falso. **Exclusiones:** lo que no está incluido, dicho con el nombre de la cosa, no en genérico.
>
> **El error que se comete.** Escribir exclusiones defensivas y vagas —"no incluye gastos no contemplados"— que no excluyen nada y suenan a letra chica. Una exclusión útil nombra lo que un cliente razonable podría haber dado por incluido: los permisos, el traslado del equipo del cliente, la licencia después del primer año.

**Supuestos**

| Supuesto | Qué línea sostiene | Quién lo confirma | Para cuándo | Qué pasa con el precio si es falso |
|---|---|---|---|---|
|  |  |  |  |  |

**Exclusiones**

- (una por línea, nombrando la cosa excluida)

---

## 8. Validez de la oferta

> **Qué va aquí.** Hasta cuándo vale este número, en qué moneda está, si incluye o no impuestos, y qué lo hace caducar antes: una variación de tipo de cambio, una cotización de proveedor con fecha de vencimiento, un cambio de alcance.
>
> **El error que se comete.** Poner una validez larga por cortesía comercial. Una oferta que sigue vigente seis meses después es una oferta que se ejecuta con costos de hace seis meses; la validez corta no es desconfianza, es la única forma de sostener el precio que estás dando.

- **Vigencia:** (número de días desde la fecha de la oferta)
- **Moneda:** (y tipo de cambio de referencia si aplica — o `SIN DEFINIR`, que dispara el rótulo)
- **Impuestos:** (incluidos / no incluidos, dicho explícitamente — o `SIN DEFINIR`, que dispara el rótulo)
- **Qué la deja sin efecto antes:** (cotizaciones vencidas, cambio de alcance, variación cambiaria por encima de lo pactado)

---

## Hoja de sustento — no viaja al cliente

> **Qué va aquí.** Lo que hace defendible el número y no se le manda al cliente: la marca de origen de cada precio unitario, las cifras económicas del cliente que dimensionaron una línea con su fuente, las bases de cada cálculo derivado, y el conteo del gate de cierre del `costeador`.
>
> **El error que se comete.** No producirla. Sin ella, la primera pregunta del cliente —"¿por qué esta línea cuesta esto?"— obliga a rehacer el costeo entero para responder.
