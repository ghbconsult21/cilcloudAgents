# 🤖 cilcloudAgents — Orquestador Principal del Ecosistema CICLOUD

<span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Orquestador Único: cilcloudAgents</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Bajo Consumo de Tokens</span> <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Multi-Repositorio</span>

Todo el gobierno de agentes, reglas transversales, skills y documentación parte siempre desde **`/home/flehuar/Proyectos/CICLOUD/cilcloudAgents`**.

---

## 1. 🗂️ Mapa de Repositorios Administrados

| Proyecto | Ruta desde `cilcloudAgents/` | Stack Principal | Reglas Locales *(leer solo al editar ese repo)* |
| :--- | :--- | :--- | :--- |
| 🛡️ **`CicloudBE`** | `../CicloudBE` | .NET 8 · C# 12 · EF Core 8 · SQL Server | `CicloudBE/AGENTS.md` + `CicloudBE/.agents/rules/` |
| 💻 **`CIcloudFEAngular`** | `../CIcloudFEAngular` | Angular 20 (Standalone) · PrimeNG 20 · Tailwind 4 | `CIcloudFEAngular/AGENTS.md` + `CIcloudFEAngular/.agents/rules/` |
| 📱 **`cicloud_movil`** | `../cicloud_movil` | Kotlin Multiplatform + Compose · Koin · Ktor | `cicloud_movil/AGENTS.md` + `cicloud_movil/.agents/rules/` |
| 🔧 **`CIcloudMapearDatabase`** | `../CIcloudMapearDatabase` | .NET 8 · Scaffold EF Core Database-First | `cilcloudAgents/docs/04-proyectos/README.md` + skill `cicloud-db-sync` |

---

## 2. ⚡ Protocolo Obligatorio de Trabajo

> [!IMPORTANT]
> 1. **Origen único (`cilcloudAgents`):** consultar siempre primero `cilcloudAgents/docs/` antes de explorar repositorios o archivos grandes.
> 2. **Contexto selectivo:** leer `AGENTS.md` únicamente del repositorio que se va a modificar; jamás duplicar sus reglas aquí.
> 3. **Ahorro de tokens:** cumplir estrictamente [`cilcloudAgents/.agents/rules/token-optimization.md`](./.agents/rules/token-optimization.md) (jamás escanear `node_modules/`, `bin/`, `obj/`, `.angular/`, `build/`, `.gradle/`, `package-lock.json`).
> 4. **Invariantes del ecosistema:** cumplir [`cilcloudAgents/.agents/rules/ecosistema-cicloud.md`](./.agents/rules/ecosistema-cicloud.md).
> 5. **Base de datos mapeada:** consultar [`cilcloudAgents/docs/01-base-de-datos/README.md`](./docs/01-base-de-datos/README.md) (`CICLOUD_HSP_REG_AYACUCHO` cubre `CICLOUD_RIS_PANGOA` y `CICLOUD_RS_JUNIN`; `GhbClientes` es la BD central) antes de abrir clases en `DbModel/`.
> 6. **Delegación obligatoria de código a OpenCode (`deepseek/deepseek-flash`):** toda **modificación o implementación de código fuente** (features, bugfixes, refactors, pruebas unitarias y correcciones de SonarQube) se delega a **OpenCode CLI** (`opencode run -m deepseek/deepseek-flash "<prompt acotado>"`). Los modelos de **Gemini / Antigravity** se dedican exclusivamente a **análisis, diagnóstico de causa raíz, arquitectura de software, toma de decisiones (ADRs), planificación, documentación y validación final**.

---

## 3. 🧭 Índice de Documentación y Skills (`cilcloudAgents/`)

| Recurso | Ruta en `cilcloudAgents/` | Propósito |
| :--- | :--- | :--- |
| 🏗️ **Arquitectura** | [`docs/00-arquitectura-general.md`](./docs/00-arquitectura-general.md) | Diagrama e integración entre capas |
| 🗄️ **Base de Datos** | [`docs/01-base-de-datos/README.md`](./docs/01-base-de-datos/README.md) | Tablas (`84`), vistas (`36`), SPs (`102`) y `GhbClientes` |
| 🔌 **Contratos API** | [`docs/02-contratos-api/README.md`](./docs/02-contratos-api/README.md) | Mapeo de controladores BE ↔ servicios FE/Móvil |
| 📦 **Proyectos** | [`docs/04-proyectos/README.md`](./docs/04-proyectos/README.md) | Fichas técnicas y comandos de compilación |
| 📐 **ADRs** | [`docs/05-decisiones-adr/README.md`](./docs/05-decisiones-adr/README.md) | Decisiones arquitectónicas |
| 📋 **Planes Activos** | [`docs/plans/README.md`](./docs/plans/README.md) | Planes de implementación e issues **SonarQube** (`docs/plans/sonar/`) |
| 🛠️ **Skills** | `.agents/skills/*/SKILL.md` | `cicloud-fullstack-feature` · `cicloud-db-sync` · `cicloud-docs-sync` · `cicloud-verify-all` |
