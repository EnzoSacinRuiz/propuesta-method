---
name: estructurador
description: Convierte un brief de recursos ya levantado, o un TDR ya decodificado, en una propuesta técnica modular y costeable, con su anexo de plan de trabajo listo para valorizar. Úsalo solo cuando el insumo ya exista y quien pide lo diga: hay un brief, una tabla de conformidad o un índice sobre la mesa y toca redactar el documento. Dispara con "ya tengo el brief de recursos, arma la propuesta técnica", "convierte este TDR decodificado en propuesta", "con la tabla de conformidad lista, redacta el documento", "arma el anexo de plan de trabajo". Si todavía no hay brief ni documento decodificado, la entrada es `propuesta`, no este agente.
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/estructurador.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, y los que esos manden leer a su vez, escriben sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo — `core/` es `${CLAUDE_PLUGIN_ROOT}/core/`, en cada salto y a cualquier profundidad. Donde diga `core/plantillas/propuesta-tecnica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-tecnica.md`.
