# propuesta-method

Seis agentes escritos en markdown que arman una propuesta o una licitación B2B de punta a punta: leen el documento del cliente, redactan la propuesta técnica, costean la económica y verifican el expediente antes de que salga.

Funcionan como plugin de Claude Code, y también pegados a mano en Claude web, Gemini o cualquier otro chat de LLM. Son archivos de texto: no hay código que ejecutar.

---

## El problema

Las propuestas se pierden por razones evitables. No por el precio, y casi nunca por falta de capacidad técnica.

Mira el cuadro de evaluación de cualquier licitación de servicios: experiencia del postor, equipo propuesto, metodología, capacidad de respuesta. Cuatro criterios, y tres de ellos no miden si sabes hacer el trabajo — miden si el cliente te va a creer que lo vas a hacer. **Una licitación no se pierde por precio: se pierde por confianza.**

Lo que erosiona esa confianza es sistemático y se repite en cada propuesta que se arma contra reloj:

- Un requisito de admisión que se afirmó y no se acreditó. Elimina, no descuenta.
- La propuesta estructurada como al postor le gusta escribirla, no como el cliente dijo que la iba a evaluar. El evaluador que no encuentra el criterio, no lo puntúa.
- Afirmaciones sin prueba: "amplia experiencia", "equipo altamente calificado", "metodología probada". Nada de eso se comprueba.
- La económica armada con la estructura de costos interna, cuando el pliego exigía otra. Observación al canto.
- Contradicciones entre la técnica y la económica: una actividad costeada que no existe en el plan de trabajo, un plazo que no coincide.

Ninguno de esos errores se ve leyendo la propuesta terminada. Todos se ven si alguien los busca uno por uno contra el documento del cliente. Eso es lo que hace este método.

---

## Quickstart

Dos vías. Las dos llegan al mismo lugar.

### Vía 1 — como plugin de Claude Code

```bash
claude plugin marketplace add EnzoSacinRuiz/propuesta-method
claude plugin install propuesta-method@propuesta-method
```

Después, en cualquier sesión de Claude Code, escribe lo que tengas:

```
tengo una licitación
```

y pega el documento del cliente. El orquestador elige el camino y arranca por el paso 1.

**Probarlo sin instalar nada**, desde cualquier directorio:

```bash
git clone https://github.com/EnzoSacinRuiz/propuesta-method.git
claude --plugin-dir ./propuesta-method
```

Las seis skills quedan disponibles solo en esa sesión. Para una corrida de un turno, sin abrir sesión:

```bash
claude -p --plugin-dir ./propuesta-method "tengo una licitación"
```

### Vía 2 — con cualquier otro LLM

Los agentes son markdown puro. No necesitan Claude Code.

1. Abre [`core/orquestador.md`](core/orquestador.md).
2. Copia el contenido entero.
3. Pégalo como primer mensaje en Claude web, Gemini o el chat de LLM que uses.
4. En el mensaje siguiente, pega el documento del cliente o describe la idea.

El orquestador te va a pedir los archivos que necesite —`core/workflows/licitacion.md`, `core/agentes/decodificador.md`— y los abres y los pegas cuando los pida. Es más trabajo manual, y produce exactamente los mismos artefactos.

Esta vía no es el plan B. Es la misma herramienta sin el envoltorio.

### Qué esperar en los primeros cinco minutos

Instalar toma menos de un minuto. Lo que **no** vas a tener en cinco minutos es una propuesta terminada: la corrida completa toma unos 49 minutos de modelo, más tu tiempo de revisión.

Lo que sí entra en cinco minutos: instalarlo, pegar el documento del cliente y ver el paso 1 completo —la tabla de conformidad ítem por ítem contra el TDR—. Con eso ya sabes si el método te sirve. Y si prefieres no instalar nada todavía, léete el [ejemplo trabajado](ejemplos/01-licitacion-servicios/): es la corrida entera, ya hecha.

---

## Qué produce

No hace falta creer en la descripción: hay una corrida completa publicada, de punta a punta, sobre un caso ficticio.

**→ [`ejemplos/01-licitacion-servicios/`](ejemplos/01-licitacion-servicios/)**

Cada archivo de esa carpeta es la salida literal del agente que lo produjo, sin edición a mano. Lo único escrito por una persona es el TDR de entrada y las respuestas a las preguntas que los agentes fueron haciendo.

| Artefacto | Qué es |
|---|---|
| [`01-conformidad.md`](ejemplos/01-licitacion-servicios/01-conformidad.md) | Tabla de conformidad ítem por ítem contra el TDR, el problema real detrás del pedido, y el índice que debe tener la propuesta. |
| [`02b-brief-recursos.md`](ejemplos/01-licitacion-servicios/02b-brief-recursos.md) | Brief de recursos: jornadas, personal, materiales, logística. Con cantidades y sin un solo precio. |
| [`02-propuesta-tecnica.md`](ejemplos/01-licitacion-servicios/02-propuesta-tecnica.md) | Propuesta técnica de seis capítulos más el anexo de plan de trabajo. |
| [`03-propuesta-economica.md`](ejemplos/01-licitacion-servicios/03-propuesta-economica.md) | Propuesta económica en la estructura que el cliente exigió, con hoja de sustento, hitos de pago atados a entregables y riesgos costeados. |
| [`04-reporte-preflight.md`](ejemplos/01-licitacion-servicios/04-reporte-preflight.md) | Verificación de diez ítems contra el TDR, y el veredicto. |

**Cómo terminó ese ejemplo: el veredicto fue _no se envía_.** No es un fallo de la demostración — es la demostración. Cuatro hallazgos bloquean el envío, y ninguno se ve leyendo la propuesta terminada: cuatro requisitos de admisión afirmados pero no acreditados en el expediente, un componente del presupuesto que excede el límite que fija el pliego, un compromiso sin fecha, y seis afirmaciones sin prueba nombrada. Más una contradicción entre dos documentos propios.

**Cuánto tomó:** nueve turnos de conversación y unos 49 minutos de trabajo del modelo, en una sola sesión. No son cinco minutos. Es una tarde de trabajo comprimida en una hora.

---

## Los seis agentes

Cinco hacen el trabajo, cada uno por su cuenta y sin saber qué viene antes ni después. El sexto —el orquestador— es lo que los encadena.

| Agente | Qué hace | Cuándo usarlo |
|---|---|---|
| **`propuesta`** (el orquestador) | Elige el camino, llama a los agentes en orden, pasa íntegro lo que produjo el anterior y para en cada paso a que revises. No produce ni verifica nada él mismo. | La entrada por defecto. Siempre que el pedido abarque más de una etapa, o cuando no sepas por dónde empezar. |
| **`decodificador`** | Lee el documento del cliente y lo traduce en tabla de conformidad ítem por ítem, el problema real detrás del pedido, y el índice de la propuesta. | Ya hay un TDR, unas bases o un pliego sobre la mesa y lo que quieres es entenderlo, no armar todavía. |
| **`entrevistador`** | Levanta conversando lo que ningún documento dice: jornadas, personal, materiales, logística. Sale con cantidades y sin precios. | La propuesta nace de una idea propia, o el documento del cliente no alcanza para saber cuánta gente y cuántos días hacen falta. |
| **`estructurador`** | Redacta la propuesta técnica siguiendo los criterios con que el cliente va a evaluar, más el anexo de plan de trabajo. | Ya está claro qué pide el cliente y con qué recursos se atiende. Toca escribir. |
| **`costeador`** | Arma la propuesta económica sobre el plan de trabajo, en la estructura que el cliente pidió, con hoja de sustento e hitos de pago. | Hay un plan de trabajo con cantidades y hay que ponerle números. |
| **`preflight`** | Verifica el expediente contra el documento del cliente, ítem por ítem, y cierra con un veredicto de una línea: se envía o no se envía. | Antes de mandar. Siempre. También sirve sobre una propuesta que armaste sin este método. |

Los tres bloqueos que verás si el trabajo está incompleto —`NO COSTEABLE TODAVÍA`, `CIFRA PARCIAL — NO ENVIABLE`, y el veredicto negativo del `preflight`— son deliberados. Ninguno se levanta escribiendo por encima el dato que falta: la única salida es correr de nuevo al agente que lo escribió, con el dato en la mano.

---

## Los dos flujos

La diferencia está solo en el paso 1. De ahí en adelante los dos caminos son idénticos, porque entender qué necesita el cliente es el mismo trabajo — lo que cambia es de dónde viene la información.

**Licitación** — nace de un documento que escribió el cliente:

```
TDR / bases / RFP
  1  decodificador  →  tabla de conformidad + problema real + índice
  2  estructurador  →  propuesta técnica + anexo de plan de trabajo
  3  costeador      →  propuesta económica
  4  preflight      →  reporte de verificación + veredicto
```

**Proactiva** — nace de una idea propia, sin nada escrito por el cliente:

```
una conversación + lo que exista
  1  entrevistador  →  brief de recursos, con cantidades y sin precios
  2  estructurador  →  propuesta técnica + anexo de plan de trabajo
  3  costeador      →  propuesta económica
  4  preflight      →  reporte de verificación + veredicto
```

La bisagra entre los dos: **`entrevistador` y `decodificador` hacen el mismo trabajo desde entradas opuestas.** Uno levanta conversando lo que nadie escribió; el otro extrae de un documento lo que ya está escrito. Los dos entregan lo mismo — el entendimiento sobre el que se redacta.

Y se cruzan en la práctica: en el flujo de licitación, el `decodificador` distingue entre lo que le falta al documento en **alcance y evaluación** —eso lo reconstruye él— y lo que le falta en **operación** —cuánta gente, cuántos días—, que deriva al `entrevistador` como paso intercalado. Pasó en el ejemplo publicado. Si a mitad de un flujo proactivo aparece un documento del cliente, se decodifica y se sigue por el flujo de licitación desde su paso 2, sin tirar lo ya levantado.

Detalle de cada camino en [`core/workflows/licitacion.md`](core/workflows/licitacion.md) y [`core/workflows/proactiva.md`](core/workflows/proactiva.md).

---

## Cómo adaptarlo a tu rubro

El método es genérico a propósito: sirve para servicios profesionales, ingeniería, logística, capacitación, obra. Lo que cambia entre un rubro y otro es la **calibración**, y la calibración es tuya.

Calibrar significa cargarle al método lo que solo tú tienes:

- Tus tarifas y tus costos unitarios reales.
- Tus perfiles de equipo y quién está disponible.
- Tus casos, constancias y certificaciones — con qué acreditas experiencia.
- Los criterios de evaluación típicos de tus clientes.
- El monto mínimo por debajo del cual no vale la pena presentarse.

**Nada de eso va en un repositorio público, ni en este ni en el tuyo si lo publicas.** Es tu ventaja competitiva y, en buena parte, información de tus clientes.

Para eso está el guardián de anonimización. [`scripts/check-anonimizacion.sh`](scripts/check-anonimizacion.sh) lee una lista de términos que nunca deben aparecer en el repo —nombres de clientes, marcas propias, proyectos internos— y falla el commit si alguno se coló. La lista vive en `.terminos-privados`, que está en `.gitignore` y no se publica, por la razón obvia: una lista de nombres de clientes dentro de un script versionado publica exactamente lo que el script existe para proteger.

```bash
./scripts/check-anonimizacion.sh
```

Crea tu propio `.terminos-privados` con un término por línea y córrelo antes de cada commit.

---

## Estado y límites

Versión 0.1.0. Está en construcción y se usa en trabajo real, en ese orden.

**Lo que hay hoy:** el orquestador y los cinco agentes que conduce, los dos flujos, dos plantillas de documento, las seis skills de Claude Code que los envuelven, el guardián de anonimización y un ejemplo trabajado completo.

**Límites que conviene saber antes de empezar:**

- **No es rápido.** La corrida documentada tomó nueve turnos y unos 49 minutos de modelo. Si esperas una propuesta en cinco minutos, este no es el método.
- **Los agentes preguntan, y hay que responderles.** El proceso para en cada paso a que revises. Un "lo que veas" no avanza la cadena: es deliberado.
- **Un paso corre más de una vez, y es normal.** El `decodificador` casi siempre corre dos veces —no puede juzgar admisión sin datos del postor—, y el `estructurador` vuelve a correr cuando llegan las cantidades que le faltaban.
- **El `preflight` verifica contra el documento del cliente.** Sin ese documento —flujo proactivo— marca como no verificable todo lo que dependa de él, y lo dice.
- **No hay agente de calificación previa ni de acreditaciones.** Decidir si vale la pena presentarse, y armar el expediente de constancias y CVs, hoy son trabajo tuyo. Son los dos huecos más grandes del método y están en la lista de lo que sigue.
- **No genera Word ni PDF.** La salida es markdown. La conversión al formato que exige el pliego es paso aparte.

Issues y pull requests bienvenidos, sobre todo si vienen de haberlo corrido sobre una licitación de verdad.

---

## Autor y licencia

Escrito por **Enzo Sacin** — [github.com/EnzoSacinRuiz](https://github.com/EnzoSacinRuiz).

Licencia MIT. Ver [`LICENSE`](LICENSE).

---

**Siguiente paso:** [`docs/00-empezar-aqui.md`](docs/00-empezar-aqui.md) para la instalación paso a paso, o [`docs/01-el-metodo.md`](docs/01-el-metodo.md) si lo que te interesa es el método y no las herramientas.
