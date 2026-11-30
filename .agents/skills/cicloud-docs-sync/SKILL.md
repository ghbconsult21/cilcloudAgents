---
name: cicloud-docs-sync
description: >-
  Use this skill when updating or creating Markdown documentation inside
  cicloud_agentes/docs/ after architecture changes, new API endpoints,
  database schema updates, or technical decisions (ADRs).
---

# 📝 CICLOUD — Mantenimiento de Documentación Markdown

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Diseño Ejecutivo</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Bajo Consumo de Tokens</span>

Mantiene `cicloud_agentes/docs/` visualmente uniforme, claro y compacto.

---

## 🎨 Estándar Visual Obligatorio

1. **Barra superior de navegación** en cada documento de `docs/` (`🏠 Inicio · 🏗️ Arquitectura · 🗄️ Base de Datos · 🔌 Contratos API · 📦 Proyectos · 📐 ADRs`).
2. **Badges de color con alto contraste** (legibles tanto en modo claro como oscuro).
3. **Alertas GitHub (`[!IMPORTANT]`, `[!TIP]`, `[!NOTE]`, `[!WARNING]`)** bien espaciadas (nunca consecutivas).
4. **Tablas alineadas y sin scroll horizontal excesivo** (usar **negritas** en claves y `<br>` para agrupar listas largas).
5. **Cero secretos:** emplear siempre placeholders (`<SQL_PASSWORD>`, `<JWT_SECRET>`).

---

## 🗺️ Mapa de Actualización

| Tipo de Cambio | Archivo a Actualizar en `cicloud_agentes/docs/` |
| :--- | :--- |
| Cambio de arquitectura o nuevo servicio | [`00-arquitectura-general.md`](../../../docs/00-arquitectura-general.md) |
| Tabla, columna, vista, SP, función o trigger | [`01-base-de-datos/`](../../../docs/01-base-de-datos/README.md) *(archivo específico + índice)* |
| Nuevo Controller, endpoint o servicio Angular | [`02-contratos-api/README.md`](../../../docs/02-contratos-api/README.md) |
| Comandos, stack o estructura de un repositorio | [`04-proyectos/README.md`](../../../docs/04-proyectos/README.md) |
| Decisión técnica relevante | Nuevo `05-decisiones-adr/ADR-NNN-titulo.md` + [`README.md`](../../../docs/05-decisiones-adr/README.md) |
