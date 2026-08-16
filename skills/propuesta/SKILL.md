---
name: propuesta
description: Conduce el armado completo de una propuesta o licitación B2B, de principio a fin. Elige el flujo según si hay un documento del cliente o es una propuesta propia, y va llamando a los agentes en orden hasta el control final. Úsalo cuando haya que armar una propuesta y no sepas por dónde empezar, o cuando el pedido abarque más de una etapa. Dispara con "arma una propuesta", "tengo una licitación", "llegó un TDR", "hay que cotizar este trabajo", "me pidieron una propuesta técnica y económica", "nos invitaron a un concurso".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/orquestador.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, escriben sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/workflows/licitacion.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/workflows/licitacion.md`.
