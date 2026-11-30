🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](./README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 📦 Fichas Técnicas de los 4 Proyectos

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">4 Repositorios de Código</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Comandos Verificados</span>

> [!IMPORTANT]
> **Protocolo antes de editar:** lee siempre el `AGENTS.md` propio del repositorio que vayas a modificar y **omite** leer el de los proyectos que no participan en tu tarea actual.

---

## 1. 🛡️ `CicloudBE` — Backend Web API

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">.NET 8</span> <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">C# 12</span> <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">EF Core 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">SQL Server Multitenant</span>

| Atributo | Detalle |
| :--- | :--- |
| **Ubicación** | `/home/flehuar/Proyectos/CICLOUD/CicloudBE` |
| **Reglas IA** | `CicloudBE/AGENTS.md` + `CicloudBE/.agents/rules/{architecture,general,multitenancy}.md` |
| **Proyectos `.csproj`** | `API` · `Bussnies` *(respetar ortografía)* · `IBussnies` · `Repository` · `IRepository` · `Model` · `DbModel` · `UtilGeneral` · `UtilExcel` · `UtilPdf` |
| **Librerías Clave** | **Scrutor** (DI automática `IFoo` ➔ `Foo`), **AutoMapper**, **EPPlus** (Excel), **DinkToPdf / iText7** (PDF) |
| **Compilar (rápido)** | `dotnet build CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo` |
| **Ejecutar API** | `dotnet run --project CicloudBE/API/API.csproj` *(HTTP `5155` / HTTPS `7135`)* |

---

## 2. 💻 `CIcloudFEAngular` — Frontend Web Administrativo

<span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Angular 20</span> <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">TypeScript 5.8</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">PrimeNG 20 + Tailwind 4</span> <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Tema Sakai Claro/Oscuro</span>

| Atributo | Detalle |
| :--- | :--- |
| **Ubicación** | `/home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular` |
| **Reglas IA** | `CIcloudFEAngular/AGENTS.md` + `CIcloudFEAngular/.agents/rules/{general,components,services-api}.md` |
| **Reglas UI Críticas** | Solo **Standalone Components**, `@if` / `@for`, **Signals**; prohibido estilos inline en botones (usar `button.scss` y `dialogs.scss`); soporte obligatorio para `.app-dark` |
| **Carpeta Sensible** | `enviremoment/` *(no renombrar)* |
| **Servidor Dev** | `npm --prefix CIcloudFEAngular run start` |
| **Build Producción** | `npm --prefix CIcloudFEAngular run build` |
| **Tests** | `npm --prefix CIcloudFEAngular run test -- --watch=false` |

---

## 3. 📱 `cicloud_movil` — Aplicación Móvil Multiplataforma

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Kotlin 2.x</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Compose Multiplatform</span> <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Android & iOS</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Koin + Ktor</span>

| Atributo | Detalle |
| :--- | :--- |
| **Ubicación** | `/home/flehuar/Proyectos/CICLOUD/cicloud_movil` |
| **Reglas IA** | `cicloud_movil/AGENTS.md` + `cicloud_movil/.agents/rules/{architecture,compose-ui,general,network}.md` |
| **Reglas Críticas** | Flujo `Composable` ➔ `ViewModel` ➔ `Repository`; cero imports `androidx.compose.*` en `viewmodels/`; mantener `@Serializable` en todos los `models/` (R8/ProGuard) |
| **Build Android Debug** | `cicloud_movil/gradlew -p cicloud_movil :composeApp:assembleDebug --quiet` |

---

## 4. 🔧 `CIcloudMapearDatabase` — Herramienta de Scaffold EF Core

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">.NET 8</span> <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">EF Core 8.0.11 Tools</span>

| Atributo | Detalle |
| :--- | :--- |
| **Ubicación** | `/home/flehuar/Proyectos/CICLOUD/CIcloudMapearDatabase` |
| **Propósito** | Ejecutar *Database-First scaffolding* contra SQL Server (`CICLOUD/` y `GhbClientes/`) antes de sincronizar cambios hacia `CicloudBE/DbModel/` |
| **Guía Operativa** | Ver skill [`cicloud-db-sync`](../../.agents/skills/cicloud-db-sync/SKILL.md) |
| **Compilar** | `dotnet build CIcloudMapearDatabase/MapearBaseDatos.sln --no-restore -v minimal --nologo` |
