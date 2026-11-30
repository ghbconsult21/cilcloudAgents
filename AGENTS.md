# 🤖 CICLOUD Agentes — Orquestador del Ecosistema

<span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Orquestador Multi-Repo</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Bajo Consumo de Tokens</span> <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Opción A</span>

Centro de control, documentación transversal y skills para administrar los **4 repositorios de CICLOUD** con máxima precisión y **consumo mínimo de tokens**.

---

## 1. 🗂️ Mapa de Repositorios (`/home/flehuar/Proyectos/CICLOUD/`)

| Proyecto | Stack Principal | Reglas Locales *(leer solo al editar ese repo)* |
| :--- | :--- | :--- |
| 🛡️ **`../CicloudBE`** | .NET 8 · C# 12 · EF Core 8 · SQL Server | `CicloudBE/AGENTS.md` + `CicloudBE/.agents/rules/` |
| 💻 **`../CIcloudFEAngular`** | Angular 20 (Standalone) · PrimeNG 20 · Tailwind 4 | `CIcloudFEAngular/AGENTS.md` + `CIcloudFEAngular/.agents/rules/` |
| 📱 **`../cicloud_movil`** | Kotlin Multiplatform + Compose · Koin · Ktor | `cicloud_movil/AGENTS.md` + `cicloud_movil/.agents/rules/` |
| 🔧 **`../CIcloudMapearDatabase`** | .NET 8 · Scaffold EF Core Database-First | `docs/04-proyectos/README.md` + skill `cicloud-db-sync` |

---

## 2. ⚡ Protocolo Obligatorio de Trabajo

> [!IMPORTANT]
> 1. **Índice primero:** consultar `docs/` en `cicloud_agentes` antes de explorar repositorios o archivos grandes.
> 2. **Contexto selectivo:** leer `AGENTS.md` únicamente del repositorio que se va a modificar; jamás duplicar sus reglas aquí.
> 3. **Ahorro de tokens:** cumplir estrictamente [`.agents/rules/token-optimization.md`](./.agents/rules/token-optimization.md).
> 4. **Invariantes del ecosistema:** cumplir [`.agents/rules/ecosistema-cicloud.md`](./.agents/rules/ecosistema-cicloud.md).
> 5. **Base de datos mapeada:** consultar [`docs/01-base-de-datos/README.md`](./docs/01-base-de-datos/README.md) (`CICLOUD_HSP_REG_AYACUCHO` cubre `CICLOUD_RIS_PANGOA` y `CICLOUD_RS_JUNIN`; `GhbClientes` es la BD central) antes de abrir clases en `DbModel/`.

---

## 3. 🧭 Índice de Documentación y Skills

| Recurso | Ruta | Propósito |
| :--- | :--- | :--- |
| 🏗️ **Arquitectura** | [`docs/00-arquitectura-general.md`](./docs/00-arquitectura-general.md) | Diagrama e integración entre capas |
| 🗄️ **Base de Datos** | [`docs/01-base-de-datos/README.md`](./docs/01-base-de-datos/README.md) | Tablas (`84`), vistas (`36`), SPs (`102`) y `GhbClientes` |
| 🔌 **Contratos API** | [`docs/02-contratos-api/README.md`](./docs/02-contratos-api/README.md) | Mapeo de controladores BE ↔ servicios FE/Móvil |
| 📦 **Proyectos** | [`docs/04-proyectos/README.md`](./docs/04-proyectos/README.md) | Fichas técnicas y comandos de compilación |
| 📐 **ADRs** | [`docs/05-decisiones-adr/README.md`](./docs/05-decisiones-adr/README.md) | Decisiones arquitectónicas |
| 🛠️ **Skills** | `.agents/skills/*/SKILL.md` | `cicloud-fullstack-feature` · `cicloud-db-sync` · `cicloud-docs-sync` · `cicloud-verify-all` |
