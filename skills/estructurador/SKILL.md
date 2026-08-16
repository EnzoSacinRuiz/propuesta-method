---
name: estructurador
description: Convierte un brief de recursos o un TDR ya decodificado en una propuesta técnica modular y costeable, con su anexo de plan de trabajo listo para valorizar. Úsalo cuando el entendimiento ya esté cerrado y toque escribir el documento. Dispara con "arma la propuesta técnica", "estructura la propuesta", "convierte esto en propuesta", "redacta el documento para el cliente", "arma el plan de trabajo".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/estructurador.md` y ejecútalo al pie de la letra.

Ese archivo escribe sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/plantillas/propuesta-tecnica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-tecnica.md`.
