# 🚀 `cilcloudAgents` — Centro de Control y Documentación CICLOUD

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">.NET 8 Web API</span> <span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Angular 20 + PrimeNG 20</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Kotlin Multiplatform</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">SQL Server Multitenant</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Orquestador Único</span>

Repositorio raíz de **orquestación de agentes, reglas de ahorro de tokens, skills multi-proyecto y documentación técnica** desde donde se gobierna todo el ecosistema **CICLOUD**.

> [!TIP]
> **Cómo iniciar siempre desde `cilcloudAgents`:**
> - Abre [**`cicloud.code-workspace`**](./cicloud.code-workspace) *(File ➔ Open Workspace from File)* para trabajar con **`cilcloudAgents` como raíz primaria** y acceso directo a los otros 4 repositorios.
> - También existen enlaces simbólicos directos en `/home/flehuar/Proyectos/CICLOUD/{AGENTS.md,.agents}` que apuntan físicamente a esta carpeta, garantizando **cero archivos duplicados** sin importar cómo abras el proyecto.

---

## 🧭 Navegación Rápida de Documentación

| Módulo Documental | Descripción | Acceso Directo |
| :--- | :--- | :---: |
| 🏗️ **Arquitectura General** | Diagrama del ecosistema, flujo de capas, JWT y multitenancy | [**Abrir**](./docs/00-arquitectura-general.md) |
| 🗄️ **Base de Datos (Índice)** | Inventario local y acceso a `CICLOUD_HSP_REG_AYACUCHO` y `GhbClientes` | [**Abrir**](./docs/01-base-de-datos/README.md) |
| 🗂️ **Tablas Tenant (`84`)** | Diccionario completo de tablas, tipos, PKs, FKs e índices | [**Abrir**](./docs/01-base-de-datos/esquema-cicloud-tablas.md) |
| ⚡ **Vistas (`36`) y SPs (`102`)** | Catálogo de vistas, firmas de procedimientos, funciones y triggers | [**Abrir**](./docs/01-base-de-datos/esquema-cicloud-vistas-sps.md) |
| 🏢 **BD Central `GhbClientes`** | Tablas de instituciones, plantillas de reportes, errores y marcaciones | [**Abrir**](./docs/01-base-de-datos/esquema-ghbclientes.md) |
| 🐧 **Carpeta Virtual Fedora** | Configuración Apache (`httpd` + SELinux) y script post-restauración | [**Abrir**](./docs/01-base-de-datos/carpeta-virtual-fedora.md) |
| 🔌 **Contratos API** | Mapa cruzado de 35 módulos Backend ↔ Servicios Angular ↔ Móvil | [**Abrir**](./docs/02-contratos-api/README.md) |
| 📦 **Fichas de Proyectos** | Stack tecnológico, convenciones y comandos rápidos de los 4 repositorios | [**Abrir**](./docs/04-proyectos/README.md) |
| 📐 **Decisiones (ADRs)** | Registro histórico de decisiones arquitectónicas del ecosistema | [**Abrir**](./docs/05-decisiones-adr/README.md) |
| 📋 **Planes de Implementación** | Planes incrementales activos, incluyendo remediación **SonarQube (`45` planes)** | [**Abrir**](./docs/plans/README.md) |

---

## 🗂️ Ecosistema Administrado desde `cilcloudAgents/`

| Repositorio | Rol Principal | Stack Clave | Estado Reglas IA |
| :--- | :--- | :--- | :---: |
| **`../CicloudBE`** | Backend REST API + Reportes Excel/PDF | .NET 8 · C# 12 · EF Core 8 · Scrutor | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 Activo</span> |
| **`../CIcloudFEAngular`** | Portal Web Administrativo (Claro/Oscuro) | Angular 20 · PrimeNG 20 · Tailwind 4 | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 Activo</span> |
| **`../cicloud_movil`** | App Móvil para Colaboradores (Android/iOS) | Kotlin 2 · Compose MP · Koin · Ktor | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 Activo</span> |
| **`../CIcloudMapearDatabase`** | Herramienta de Scaffold Database-First | .NET 8 · EF Core Tools · SQL Server | <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🔵 Orquestado</span> |

---

## 🤖 Skills Incluidas (`.agents/skills/`)

| Skill | Propósito | Archivo |
| :--- | :--- | :--- |
| 🛠️ **`cicloud-fullstack-feature`** | Implementación End-to-End ordenada (`BD` ➔ `BE` ➔ `FE` ➔ `Móvil`) | [`SKILL.md`](./.agents/skills/cicloud-fullstack-feature/SKILL.md) |
| 🔄 **`cicloud-db-sync`** | Scaffold EF Core en Linux y actualización del diccionario de BD | [`SKILL.md`](./.agents/skills/cicloud-db-sync/SKILL.md) |
| 📝 **`cicloud-docs-sync`** | Sincronización de documentación técnica con formato compacto | [`SKILL.md`](./.agents/skills/cicloud-docs-sync/SKILL.md) |
| ✅ **`cicloud-verify-all`** | Compilación selectiva y auditoría de los 5 repositorios Git | [`SKILL.md`](./.agents/skills/cicloud-verify-all/SKILL.md) |

---

## 📜 Scripts Utilitarios (`scripts/`)

| Script | Uso |
| :--- | :--- |
| [**`actualizar-rutas-ghbclientes.sql`**](./scripts/actualizar-rutas-ghbclientes.sql) | Convierte rutas Windows (`C:\Archivos\Cicloud\`) y URLs de producción a Fedora Linux tras restaurar `GhbClientes` |
| [**`configurar-apache-fedora.sh`**](./scripts/configurar-apache-fedora.sh) | Crea directorios en `/srv/cicloud`, permisos SELinux y el `Alias /ArchivoCicloud` en Apache (`httpd`) |
