# Ejemplo trabajado — licitación de servicios profesionales

Una corrida completa del método, de punta a punta, sobre un caso inventado. Cada archivo de esta carpeta es la salida literal del agente que lo produjo: **no se editó el contenido a mano**. Lo único escrito por una persona es `00-tdr.md` y las respuestas del usuario a las preguntas que los agentes fueron haciendo.

## Todo acá es ficticio

**Zelbara Alimentos S.A.** (la empresa que convoca) y **Zurimaq Consultores S.A.C.** (la que postula) no existen. Tampoco las personas, los montos, las tarifas ni los servicios previos. El caso se construyó para que se parezca a una licitación real de servicios profesionales, no para documentar una.

## El caso

Una empresa de alimentos con tres plantas y dos centros de distribución saca a concurso privado un servicio de seis meses: diagnóstico, diseño y ejecución de un programa de capacitación y acompañamiento en campo en cultura de seguridad operacional, para 540 personas en cinco sedes. El TDR trae cuatro entregables con plazo, tres requisitos de admisión eliminatorios, un cuadro de evaluación de 100 puntos, una estructura de costos obligatoria en dos componentes, pago a 60 días y exigencia de seguros.

La empresa que postula cumple casi todo. Tiene una brecha real: su póliza de responsabilidad civil está en US$ 100,000 y el TDR exige US$ 200,000. La ampliación está pedida y no emitida.

## Qué produjo cada agente

| Archivo | Paso | Agente | Qué es |
|---|---|---|---|
| `00-tdr.md` | — | **escrito a mano** | El documento del cliente. La única entrada humana del ejemplo. |
| `01-conformidad.md` | 1 | `decodificador` | Tabla de conformidad ítem por ítem, lectura del problema real detrás del pedido, e índice de la propuesta técnica. Corrió dos veces: la primera sin datos del postor, la segunda con ellos. |
| `02b-brief-recursos.md` | intercalado | `entrevistador` | Brief de recursos: jornadas, personal, materiales y logística, con cantidades y sin un solo precio. No estaba en el plan — lo pidió el `estructurador` al descubrir que no podía cerrar las cantidades. |
| `02-propuesta-tecnica.md` | 2 | `estructurador` | Propuesta técnica de seis capítulos más el anexo de plan de trabajo. Corrió dos veces: la primera salió rotulada `NO COSTEABLE TODAVÍA` con siete cantidades faltantes; la segunda, con el brief en la mano, salió sin rótulo. |
| `03-propuesta-economica.md` | 3 | `costeador` | Propuesta económica en los dos componentes que el TDR exige, con hoja de sustento, hitos de pago atados a entregables y riesgos contractuales costeados. Corrió dos veces: la primera salió `CIFRA PARCIAL — NO ENVIABLE` por tres líneas sin tarifa; la segunda, sin rótulo. |
| `04-reporte-preflight.md` | 4 | `preflight` | Verificación de diez ítems contra el TDR y veredicto de una línea. |

## Cómo terminó

El `preflight` cerró con **no se envía**. No es un fracaso del ejemplo: es el ejemplo. Los cuatro hallazgos que lo bloquean son reales y ninguno se ve leyendo la propuesta terminada —

1. Cuatro de los seis requisitos de admisión están **afirmados pero no acreditados en el expediente**. Tenerlos en mano no es tenerlos en el sobre.
2. El Componente B queda en 37.84% del Componente A, contra el tope de 18% que fija el TDR. El propio `costeador` mostró que **ningún recorte de alcance cierra esa brecha**: la salida es una consulta al cliente antes de que cierre el pliego.
3. El compromiso de ampliar la póliza va **sin fecha**, y sin esa constancia no se autoriza el ingreso a las sedes mientras el plazo del primer entregable ya corre.
4. Seis afirmaciones de la propuesta no tienen prueba nombrada.

Además, el `preflight` encontró una contradicción entre dos documentos propios: una línea de impresión costeada en la económica que no existe en el anexo de la técnica.

## Cuánto tomó

**Nueve turnos de conversación, ~49 minutos de trabajo del modelo**, en una sola sesión conducida por el orquestador. El reparto por paso:

| Paso | Turnos | Tiempo |
|---|---|---|
| Paso 1 — `decodificador` (2 corridas) | 2 | ~9 min |
| Paso intercalado — `entrevistador` (entrevista en dos bloques) | 3 | ~13 min |
| Paso 2 — `estructurador` (2 corridas) | incluido arriba | ~10 min |
| Paso 3 — `costeador` (2 corridas) | 2 | ~12 min |
| Paso 4 — `preflight` + cierre de la cadena | 1 | ~5 min |

Los tiempos son de una máquina concreta y un modelo concreto; sirven como orden de magnitud, no como promesa.

## Lo que este ejemplo muestra del método

- **Los rótulos funcionan.** Dos pasos entregaron bloqueados y los dos salieron del bloqueo por la única vía prevista: volver a correr su agente con el dato que faltaba. Ninguno se destrabó escribiendo el dato por encima.
- **El retorno funciona.** El `estructurador` no inventó las horas que le faltaban: derivó al `entrevistador`, que es lo que el método manda, y el paso intercalado quedó registrado como tal.
- **La verificación final tiene con qué morder.** El `preflight` no revisa la propuesta contra su propio criterio: la revisa contra el TDR y contra los gates que heredó de los pasos anteriores.
