---
name: costeador
description: Convierte el plan de trabajo en una propuesta económica line-item, con hitos de pago atados a entregables y los riesgos contractuales costeados. Es el único paso del método autorizado a escribir dinero. Úsalo cuando las cantidades ya existan y lo que falte sea ponerles precio. Dispara con "cotiza esto", "arma la económica", "cuánto cobramos por esto", "valoriza el plan de trabajo", "arma el presupuesto de la propuesta", "ponle precio a esto". Si todavía no hay cantidades levantadas, la entrada es `propuesta`, no este agente.
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/costeador.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, y los que esos manden leer a su vez, escriben sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo — `core/` es `${CLAUDE_PLUGIN_ROOT}/core/`, en cada salto y a cualquier profundidad. Donde diga `core/plantillas/propuesta-economica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-economica.md`.
