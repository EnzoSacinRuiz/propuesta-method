# Empezar aquí

La versión larga del quickstart: cómo instalarlo, qué va a pasar en cada paso, y los errores que casi todos cometen en la primera corrida.

Si lo que buscas es el método sin herramientas de por medio, ve a [`01-el-metodo.md`](01-el-metodo.md).

---

## Antes de empezar: qué necesitas tener a mano

El método no inventa datos. Si no los tienes, te los va a pedir, y ahí se detiene la cadena hasta que llegues con ellos. Junta esto antes de arrancar y te ahorras la mitad de las idas y vueltas:

**Si vas por el flujo de licitación:**

- El documento del cliente completo, **con sus anexos**. Un TDR sin su cuadro de evaluación es medio TDR.
- Los datos de tu empresa que el documento exige para participar: años de constitución, facturación, certificaciones vigentes, pólizas y sus montos, constancias de trabajos anteriores.
- Los CVs o perfiles del equipo que vas a proponer.

**Si vas por el flujo proactivo:**

- Lo que exista de la idea: notas, la minuta de la reunión donde salió, una presentación del concepto. Si no hay nada escrito, también sirve — el paso 1 se levanta conversando.
- Tus costos unitarios: tarifas por perfil, viáticos, transporte, materiales.

**En los dos casos**, ten a la vista tus tarifas reales. El `costeador` no las adivina: deja la línea marcada `[SIN TARIFA]` y rotula la económica como no enviable hasta que llegue el número.

---

## Instalación

### Opción A — plugin de Claude Code (recomendada)

```bash
claude plugin marketplace add EnzoSacinRuiz/propuesta-method
claude plugin install propuesta-method@propuesta-method
```

El primer comando registra el repositorio como fuente de plugins. El segundo instala el plugin desde ahí. La sintaxis del segundo es `<plugin>@<marketplace>`, y en este caso los dos se llaman igual — no es un error de tipeo.

Comprueba que quedó:

```bash
claude plugin list
```

Deberías ver `propuesta-method` instalado. Trae seis skills: `propuesta`, `decodificador`, `entrevistador`, `estructurador`, `costeador`, `preflight`. No hace falta invocarlas por nombre — se activan solas al describir lo que tienes.

### Opción B — probarlo sin instalar

Útil si quieres mirarlo antes de dejarlo instalado, o si trabajas en una máquina que no es tuya.

```bash
git clone https://github.com/EnzoSacinRuiz/propuesta-method.git
claude --plugin-dir ./propuesta-method
```

Las skills quedan disponibles solo durante esa sesión. Funciona desde cualquier directorio: la ruta que le pasas a `--plugin-dir` es la que manda, no el directorio donde estés parado.

Para una corrida de un solo turno, sin abrir sesión interactiva:

```bash
claude -p --plugin-dir ./propuesta-method "tengo una licitación"
```

### Opción C — cualquier otro LLM

No requiere instalar nada y no requiere Claude Code.

1. Abre `core/orquestador.md` y copia el contenido **entero**. No lo resumas: las reglas de traspaso están en la letra chica y son la mitad del valor.
2. Pégalo como primer mensaje en Claude web, Gemini o el chat de LLM que uses.
3. En el mensaje siguiente, pega el documento del cliente o describe la idea.
4. Cuando el orquestador te pida un archivo —`core/workflows/licitacion.md`, `core/agentes/decodificador.md`— ábrelo y pégalo entero.

Es más trabajo manual y produce los mismos artefactos. La única diferencia real: en Claude Code los archivos se leen solos.

---

## Cómo se arranca

Escribe lo que tengas. No hay comando que memorizar.

- Si ya tienes el documento del cliente, **pégalo en el primer mensaje**. El orquestador reconoce que hay documento, elige el flujo de licitación y arranca sin preguntarte nada.
- Si no tienes documento, escribe algo como "quiero armar una propuesta para un cliente". El orquestador te hará **una sola pregunta**: si el cliente mandó algo escrito o la propuesta nace de una idea tuya. Esa respuesta decide el camino.

Si dices que hay las dos cosas —un documento y además una idea propia— gana licitación. Mientras exista algo escrito por el cliente, ese texto manda sobre lo que se le quiera proponer.

---

## Qué esperar en cada paso

Cuatro pasos. Entre paso y paso, el orquestador para y espera que confirmes. Cada paso te va a mostrar el **artefacto completo**, no un resumen — si te llega un párrafo diciendo "quedó lista la técnica" sin la técnica, algo se está haciendo mal.

### Paso 1 — entender qué se pide

**Con documento del cliente → `decodificador`.** Entrega tres cosas: la tabla de conformidad ítem por ítem, la lectura del problema real detrás del pedido, y el índice que debe tener la propuesta técnica.

**Sin documento → `entrevistador`.** Te entrevista en bloques y entrega un brief de recursos: jornadas, personal, materiales, logística. Con cantidades y **sin un solo precio** — los precios son del paso 3.

**Espera que este paso corra dos veces.** Es lo normal, no una falla: el `decodificador` no puede juzgar si calificas en los requisitos de admisión sin datos de tu empresa, así que la primera corrida marca esos ítems como pendientes, te los pregunta, y la segunda corrida ya los resuelve. En el ejemplo publicado corrió dos veces.

Al cerrar, este paso te va a decir cuántos requisitos indispensables no tienen un sí confirmado. **Eso es una alerta, no un bloqueo**: la cadena sigue, y la alerta viaja hasta el paso 4.

### Paso 2 — redactar la técnica

**`estructurador`.** Entrega la propuesta técnica más el anexo de plan de trabajo. La estructura no es una plantilla genérica: sigue el índice que salió del paso 1, que a su vez sigue los criterios con que el cliente dijo que iba a evaluar. Si no hay documento del cliente, cae a su plantilla propia de ocho secciones y lo dice en el documento.

**Puede salir rotulado `NO COSTEABLE TODAVÍA`.** Pasa cuando el plan de trabajo tiene actividades sin cantidad: no se sabe cuánta gente, cuántos días, cuántas sesiones. El agente no las inventa — deriva al `entrevistador` para levantarlas, y eso se corre como paso intercalado. En el ejemplo publicado pasó exactamente eso: la primera corrida salió con siete cantidades faltantes; la segunda, con el brief en la mano, salió sin rótulo.

### Paso 3 — costear

**`costeador`.** Entrega la propuesta económica más la hoja de sustento, con los hitos de pago atados a entregables.

Dos cosas que hace distinto a una hoja de cálculo:

- **Respeta la estructura de costos que el cliente exigió**, aunque internamente el cálculo sea otro. Si el pliego pide dos componentes, salen dos componentes.
- **Cuesta los riesgos contractuales.** Pago a 60 días, penalidades, seguros exigidos: todo eso tiene precio y aparece.

**Puede salir rotulado `CIFRA PARCIAL — NO ENVIABLE`** si hay líneas marcadas `[SIN TARIFA]`. El agente no pone un precio que no tiene. La única forma de sacarle el rótulo es volver a correrlo con la tarifa.

### Paso 4 — verificar antes de enviar

**`preflight`.** Verifica el expediente contra el documento del cliente, ítem por ítem, y cierra con un veredicto de una línea: se envía o no se envía.

No verifica contra su propio criterio. Verifica contra el documento del cliente y contra los conteos de cierre que heredó de los pasos anteriores. Si un paso llegó sin ese conteo —porque el artefacto se armó por fuera del método— lo escribe como `sin gate de origen`, y eso solo ya impide el veredicto positivo.

**Que el veredicto sea "no se envía" es un resultado útil, no un fracaso.** Significa que encontró algo que te habría costado la licitación. Enviar igual es decisión tuya, y queda registrada como tuya, con el ítem abierto nombrado.

### Al cerrar

El orquestador entrega tres piezas en un turno propio: la lista de artefactos producidos, un conteo de cierre en números, y el veredicto copiado tal cual del `preflight`.

---

## Cuánto va a tomar

**Nueve turnos de conversación y unos 49 minutos de trabajo del modelo**, en la corrida completa que está publicada en `ejemplos/01-licitacion-servicios/`. El reparto: ~9 min el paso 1, ~13 min la entrevista intercalada, ~10 min la técnica, ~12 min la económica, ~5 min la verificación y el cierre.

Ese número es de una máquina y un modelo concretos. Sirve como orden de magnitud, no como promesa. Lo que sí es estructural: **no son cinco minutos, y ninguna configuración lo va a convertir en cinco minutos.** El método para en cada paso a propósito.

Súmale tu propio tiempo de revisión, que es el que importa. Si vas a confirmar cada paso sin leerlo, no necesitas este método: necesitas un generador de texto.

---

## Los errores más comunes de la primera corrida

### 1. Contestar "lo que veas" cuando el agente pide confirmación

Es el error número uno y produce la sensación de que la herramienta se colgó.

El orquestador solo avanza con una respuesta que **elige** entre tres cosas: seguir con lo que salió, cambiar algo que nombres, o cerrar la cadena ahí. Un "lo que veas", un "ok" sobre un comentario, una pregunta sin dato — nada de eso avanza. El paso queda marcado `confirmación: NO DADA` y se queda donde está.

No es rigidez decorativa: avanzar por descarte es avanzar exactamente en el caso donde no elegiste.

Lo que sí cuenta como elección, y se pierde de vista: **darle el dato que le faltaba.** Si una línea estaba marcada pendiente y le respondes con el número, ya elegiste — el agente vuelve a correr con ese dato y entrega de nuevo.

### 2. Pegar media propuesta y esperar el mismo resultado

"Ya tengo la técnica escrita, córreme solo el costeo" es legítimo y el método lo soporta. Pero ese paso **no queda confirmado**: queda como paso pendiente con la marca `sin gate de origen`, porque no pasó por su agente y no trae conteo de cierre.

Consecuencia concreta: el `preflight` lo va a ver y no va a poder dar el veredicto positivo. No es un castigo — es la diferencia entre un documento verificado y uno que nadie verificó.

### 3. Resumir el artefacto antes de pasarlo al paso siguiente

Tentador cuando el documento es largo. Rompe la cadena.

Cada agente trabaja sobre lo que recibe, no sobre lo que existe. Un artefacto resumido llega con menos filas, menos marcas y menos advertencias que el original, y el daño es invisible justamente porque el agente siguiente hace bien su trabajo sobre lo que le diste. Si quieres un resumen para ti, pídelo — pero el traspaso al agente siguiente va entero igual.

Aplica sobre todo en la **vía C (otro LLM)**, donde el pegado es manual: pega el documento completo aunque tengas que partirlo en dos mensajes.

### 4. Pasar una ruta de archivo en vez del contenido

"El TDR está en `~/Documentos/tdr.pdf`" no es pasar el TDR. En Claude Code el archivo se abre solo; en cualquier otro LLM, no existe. Si el agente parece estar trabajando sin el documento, es porque está trabajando sin el documento.

### 5. Intentar destrabar un rótulo por encima

Ves `CIFRA PARCIAL — NO ENVIABLE` y escribes "ya está, considéralo resuelto". No se resuelve así, y es deliberado: un rótulo solo se levanta corriendo de nuevo el agente que lo escribió, con el dato que faltaba en la mano. Una confirmación tuya habilita avanzar con el bloqueo puesto; no lo limpia.

### 6. Dejar el documento del cliente en el paso 1

Si estás corriendo la vía manual, acuérdate de que el documento del cliente viaja con **los cuatro pasos**, no solo con el primero. El `costeador` lo necesita para saber si hay una estructura de costos obligatoria; el `preflight` lo necesita porque es la única fuente contra la que verifica. Sin él, el paso 4 es una verificación sin fuente.

---

## Si algo no funciona

- **Las skills no aparecen.** Corre `claude plugin list`. Si el plugin no está, repite `claude plugin marketplace add EnzoSacinRuiz/propuesta-method` y mira si el comando reporta error. Con `--plugin-dir`, verifica que la ruta apunte a la carpeta raíz del repo, la que contiene `.claude-plugin/`.
- **Un agente dice que no encuentra `core/...`.** Está resolviendo las rutas contra tu directorio de trabajo en vez de contra la raíz del plugin. Pasa si copiaste un archivo suelto a `~/.claude/skills/` en lugar de instalar el plugin — hazlo por la vía del marketplace o con `--plugin-dir`.
- **La cadena se detuvo y no sabes en qué paso.** Pregúntale al orquestador en qué estado está cada paso. Lleva ese registro y te lo entrega en una tabla.
