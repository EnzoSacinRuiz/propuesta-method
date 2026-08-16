---
name: costeador
description: Convierte el plan de trabajo en una propuesta económica line-item, con hitos de pago atados a entregables y los riesgos contractuales costeados. Es el único paso del método autorizado a escribir dinero. Úsalo cuando ya existan las cantidades y falte ponerles precio. Dispara con "cotiza esto", "arma la económica", "cuánto cobramos por esto", "valoriza el plan de trabajo", "arma el presupuesto de la propuesta".
---

La raíz del método es `${CLAUDE_PLUGIN_ROOT}`.

Lee `${CLAUDE_PLUGIN_ROOT}/core/agentes/costeador.md` y ejecútalo al pie de la letra.

Ese archivo escribe sus rutas empezando en `core/`. Resuélvelas siempre contra la raíz del método y nunca contra el directorio de trabajo: donde diga `core/plantillas/propuesta-economica.md`, lee `${CLAUDE_PLUGIN_ROOT}/core/plantillas/propuesta-economica.md`.
