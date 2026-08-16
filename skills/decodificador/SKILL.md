---
name: decodificador
description: Lee el documento que escribió el cliente (TDR, RFP, bases de licitación, pliego de condiciones) y lo traduce en una tabla de conformidad ítem por ítem, el problema real detrás del pedido, y el índice que debe tener la propuesta técnica. Úsalo cuando ya exista un documento del cliente sobre la mesa. Dispara con "decodifica este TDR", "qué me está pidiendo el cliente", "lee estas bases", "revisa los términos de referencia", "arma la tabla de conformidad".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/decodificador.md` y ejecútalo al pie de la letra.

Ese archivo escribe sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/plantillas/propuesta-tecnica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-tecnica.md`.
