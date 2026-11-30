🏠 [**Inicio**](../README.md) · 🏗️ [**Arquitectura**](./00-arquitectura-general.md) · 🗄️ [**Base de Datos**](./01-base-de-datos/README.md) · 🔌 [**Contratos API**](./02-contratos-api/README.md) · 📦 [**Proyectos**](./04-proyectos/README.md) · 📐 [**ADRs**](./05-decisiones-adr/README.md)

# 🏗️ Arquitectura General — Ecosistema CICLOUD

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Arquitectura en Capas</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Multitenancy por BD</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">JWT Bearer Auth</span>

**CICLOUD** es una plataforma multi-institución de **gestión de recursos humanos, programación horaria asistencial/administrativa, control de marcaciones biométricas, licencias, cambios de turno y reportería oficial (SUSALUD / Excel / PDF)**.

---

## 🌐 Diagrama de Componentes e Integración

```mermaid
flowchart LR
    classDef client fill:#1e3a8a,stroke:#60a5fa,stroke-width:2px,color:#ffffff
    classDef api fill:#065f46,stroke:#34d399,stroke-width:2px,color:#ffffff
    classDef db fill:#581c87,stroke:#c084fc,stroke-width:2px,color:#ffffff
    classDef tool fill:#78350f,stroke:#fbbf24,stroke-width:2px,color:#ffffff

    FE["💻 CIcloudFEAngular<br/>Angular 20 + PrimeNG 20<br/>Portal Web Administrativo"]:::client
    MOV["📱 cicloud_movil<br/>Kotlin + Compose MP<br/>Android & iOS"]:::client
    BE["🛡️ CicloudBE<br/>.NET 8 Web API<br/>Scrutor + AutoMapper + EF Core 8"]:::api
    HTTPD["📂 Carpeta Virtual (/ArchivoCicloud)<br/>IIS (Prod) / Apache httpd (Fedora)"]:::tool
    MAP["🔧 CIcloudMapearDatabase<br/>.NET 8 Scaffold Tool"]:::tool
    DB_TENANT[("🗄️ SQL Server Tenants<br/>CICLOUD_HSP_REG_AYACUCHO<br/>CICLOUD_RIS_PANGOA<br/>CICLOUD_RS_JUNIN")]:::db
    DB_CLI[("🏢 SQL Server Central<br/>GhbClientes")]:::db

    FE -- "HTTPS + JWT + Header Institucion" --> BE
    MOV -- "HTTPS + JWT + Header Institucion" --> BE
    BE -- "_CicloudContext (dinámico)" --> DB_TENANT
    BE -- "_dbClientesContext" --> DB_CLI
    BE -- "Genera Excel/PDF temporal" --> HTTPD
    FE -. "Descarga reporte temporal" .-> HTTPD
    MAP -. "Scaffold-DbContext / dotnet ef" .-> DB_TENANT
    MAP -. "Entidades → CicloudBE/DbModel" .-> BE
```

---

## 🧱 Responsabilidades y Flujo Interno por Repositorio

| Repositorio | Rol en la Plataforma | Flujo Interno Obligatorio | Tecnologías Clave |
| :--- | :--- | :--- | :--- |
| 🛡️ **`CicloudBE`** | Reglas de negocio, seguridad JWT, acceso multitenant y generación Excel/PDF | `Controller` ➔ `IBussnies` ➔ `IRepository` ➔ `DbContext` | .NET 8, C# 12, EF Core 8, Scrutor, AutoMapper, EPPlus, iText7 |
| 💻 **`CIcloudFEAngular`** | Administración web de personal, programación mensual, catálogos y reportes | `Standalone Page` + `Signals` ➔ `Service` ➔ `auth-interceptor` | Angular 20, PrimeNG 20, TailwindCSS 4, Sakai (Claro/Oscuro) |
| 📱 **`cicloud_movil`** | App móvil multiplataforma de marcaciones, horarios y consultas del empleado | `@Composable` ➔ `ViewModel` (`StateFlow`) ➔ `Repository` ➔ `Ktor` | Kotlin 2.x, Compose MP, Koin DI, Ktor, `kotlinx.serialization` |
| 🔧 **`CIcloudMapearDatabase`** | Sincronización de entidades C# desde SQL Server (*Database-First*) | `SQL Server` ➔ `MapearBaseDatos` ➔ `CicloudBE/DbModel` | .NET 8, EF Core Design / SqlServer |
| 🤖 **`cilcloudAgents`** | Orquestación IA única, control de consumo de tokens, skills y documentación | Raíz orquestadora ➔ Reglas del repo destino ➔ Ejecución quirúrgica | Markdown, Antigravity Rules & Skills, SQL/Bash helpers |

---

## 🔐 Pilares Transversales Innegociables

> [!IMPORTANT]
> Cualquier funcionalidad nueva que cruce capas debe cumplir simultáneamente estos **4 invariantes**:

| # | Pilar | Regla Estricta |
| :---: | :--- | :--- |
| **1** | **Multitenancy Dinámico** | Toda petición envía la cabecera **`Institucion: <id>`**; queda **prohibido** hardcodear nombres de BD en código. |
| **2** | **Aislamiento de Entidades** | `CicloudBE` **jamás** devuelve clases de `DbModel/` en un Controller; siempre mapea a DTOs (`Model/RequestResponse`). |
| **3** | **Autenticación Dual** | Login Web en rutas estándar de `AuthController` y Login Móvil dedicado en **`POST /api/Auth/movil`**. |
| **4** | **Español Integral** | Toda UI, mensajes `TitleMessage`/`TextMessage`, validaciones y comentarios nuevos van estrictamente en **español**. |
