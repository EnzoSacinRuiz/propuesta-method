---
name: preflight
description: Último filtro antes de enviar una propuesta o un expediente de licitación. Verifica los requisitos indispensables, la cobertura de entregables, la cuadratura de las cifras, y somete cada afirmación al test de "¿cómo lo compruebo?". Cierra con un veredicto de una línea: se envía, o no se envía hasta cerrar X. Úsalo cuando el documento ya esté armado y lo que se pida sea revisarlo. Dispara con "revisa antes de enviar", "está lista para mandar", "haz el preflight", "qué nos puede descalificar", "revisa la propuesta completa".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/preflight.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, y los que esos manden leer a su vez, pueden escribir sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo — `core/` es `${CLAUDE_PLUGIN_ROOT}/core/`, en cada salto y a cualquier profundidad.
