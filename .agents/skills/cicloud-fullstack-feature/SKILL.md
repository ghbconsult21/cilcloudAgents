---
name: cicloud-fullstack-feature
description: >-
  Use this skill when implementing or modifying a cross-project feature in CICLOUD
  that spans two or more repositories (Database/DbModel, CicloudBE, CIcloudFEAngular,
  and/or cicloud_movil).
---

# 🛠️ CICLOUD — Flujo de Funcionalidad Full-Stack

<span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">End-to-End</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">BD ➔ BE ➔ FE ➔ Móvil</span>

Ejecuta cambios transversales en orden estricto para mantener contratos alineados y evitar relecturas innecesarias.

---

## 📋 Secuencia Obligatoria de Implementación

| Fase | Capa / Proyecto | Acciones Clave |
| :---: | :--- | :--- |
| **1** | 🗄️ **Base de Datos** | Consultar [`docs/01-base-de-datos/README.md`](../../../docs/01-base-de-datos/README.md). Si hubo cambios en SQL Server, ejecutar antes la skill **`cicloud-db-sync`**. |
| **2** | 🛡️ **`CicloudBE`** | Leer `CicloudBE/AGENTS.md`. Seguir cadena estricta: `DbModel` ➔ `IRepository`/`Repository` ➔ `IBussnies`/`Bussnies` ➔ `Model/RequestResponse` + AutoMapper ➔ `API/Controllers`. Respetar convención **Scrutor** (`IFoo` ➔ `Foo`) y textos en español. |
| **3** | 💻 **`CIcloudFEAngular`** *(si aplica)* | Leer `CIcloudFEAngular/AGENTS.md`. Actualizar `src/app/models/` ➔ `src/app/service/` ➔ vista Standalone (`@if`/`@for`, Signals, PrimeNG, `button.scss`, `dialogs.scss` y modo `.app-dark`). No inyectar headers manualmente. |
| **4** | 📱 **`cicloud_movil`** *(si aplica)* | Leer `cicloud_movil/AGENTS.md`. Actualizar `models/` (`@Serializable`) ➔ `network/Endpoints.kt` ➔ `repository/` ➔ `viewmodels/` (sin `androidx.compose.*`) ➔ `pages/`/`ui/` ➔ `di/` (Koin). |
| **5** | ✅ **Verificación y Docs** | Compilar solo proyectos tocados con **`cicloud-verify-all`** y actualizar `docs/` con **`cicloud-docs-sync`**. |

> [!WARNING]
> **Nunca** exponer entidades de `DbModel` directamente en endpoints HTTP ni hardcodear nombres de bases de datos.
