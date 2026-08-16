---
name: decodificador
description: Lee el documento que escribió el cliente (TDR, RFP, bases de licitación, pliego de condiciones) y lo traduce en una tabla de conformidad ítem por ítem, el problema real detrás del pedido, y el índice que debe tener la propuesta técnica. Úsalo cuando ya exista un documento del cliente sobre la mesa y lo que se pide sea leerlo, no armar la propuesta entera. Dispara con "decodifica este TDR", "qué me está pidiendo el cliente", "lee estas bases", "revisa los términos de referencia", "arma la tabla de conformidad". Si el pedido es armar la propuesta completa a partir del documento, la entrada es `propuesta`.
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/decodificador.md` y ejecútalo al pie de la letra.

Ese archivo, y todos los que él te mande leer, y los que esos manden leer a su vez, pueden escribir sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo — `core/` es `${CLAUDE_PLUGIN_ROOT}/core/`, en cada salto y a cualquier profundidad.
