---
name: propuesta
description: Conduce el armado completo de una propuesta o licitación B2B, de principio a fin. Elige el flujo según si hay un documento del cliente o es una propuesta propia, y va llamando a los agentes en orden hasta el control final. Es la entrada por defecto del método: úsalo siempre que el pedido abarque más de una etapa, o cuando no esté claro por dónde empezar. Dispara con "arma una propuesta", "tengo una licitación", "llegó un TDR", "nos invitaron a un concurso", "me pidieron una propuesta técnica y económica", "hay que cotizar este trabajo y no hay nada armado todavía", "por dónde empiezo con esta propuesta".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/orquestador.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, y los que esos manden leer a su vez, escriben sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo — `core/` es `${CLAUDE_PLUGIN_ROOT}/core/`, en cada salto y a cualquier profundidad. Donde diga `core/workflows/licitacion.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/workflows/licitacion.md`.
