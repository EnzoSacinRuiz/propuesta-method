---
name: preflight
description: Último filtro antes de enviar una propuesta o un expediente de licitación. Verifica los requisitos indispensables, la cobertura de entregables, la cuadratura de las cifras, y somete cada afirmación al test de "¿cómo lo compruebo?". Cierra con un veredicto de una línea: se envía, o no se envía hasta cerrar X. Dispara con "revisa antes de enviar", "está lista para mandar", "haz el preflight", "qué nos puede descalificar", "revisa la propuesta completa".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/preflight.md` y ejecútalo al pie de la letra.

Ese archivo escribe sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/agentes/costeador.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/costeador.md`.
