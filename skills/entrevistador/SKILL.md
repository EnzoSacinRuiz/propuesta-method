---
name: entrevistador
description: Entrevista al equipo para levantar el brief de recursos de un trabajo por proyecto — jornadas, personal, materiales y logística, con cantidades y frecuencias, y sin un solo precio. Úsalo cuando el punto de partida sea una conversación y no un documento: hay un encargo verbal o una idea a medio armar y falta el detalle de qué recursos consume. Dispara con "levanta el brief", "qué necesito para cotizar esto", "arma el brief de recursos", "no sé cuánta gente ni cuántos días toma".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/entrevistador.md` y ejecútalo al pie de la letra.

Ese archivo escribe sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/plantillas/propuesta-tecnica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-tecnica.md`.
