---
name: cicloud-fullstack-feature
description: >-
  Use this skill when implementing or modifying a cross-project feature in CICLOUD
  that spans two or more repositories (Database/DbModel, CicloudBE, CIcloudFEAngular,
  and/or cicloud_movil).
---

# 🛠️ CICLOUD — Flujo de Funcionalidad Full-Stack (Seguro por Diseño)

<span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">End-to-End</span> <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">BD ➔ BE ➔ FE ➔ Móvil</span> <span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Seguridad Obligatoria</span>

Ejecuta cambios transversales en orden estricto, garantizando contratos alineados, **controles de seguridad en cada capa** y mínimo consumo de tokens.

---

## 📋 1. Secuencia Obligatoria de Implementación

| Fase | Capa / Proyecto | Acciones de Arquitectura y Desarrollo |
| :---: | :--- | :--- |
| **1** | 🗄️ **Base de Datos** | Consultar [`docs/01-base-de-datos/README.md`](../../../docs/01-base-de-datos/README.md). Si hubo cambios en SQL Server, ejecutar antes la skill **`cicloud-db-sync`**. |
| **2** | 🛡️ **`CicloudBE`** | Leer `CicloudBE/AGENTS.md`. Respetar cadena estricta: `DbModel` ➔ `IRepository`/`Repository` ➔ `IBussnies`/`Bussnies` ➔ `Model/RequestResponse` + AutoMapper ➔ `API/Controllers`. Mantener convención **Scrutor** (`IFoo` ➔ `Foo`) y textos en español. |
| **3** | 💻 **`CIcloudFEAngular`** *(si aplica)* | Leer `CIcloudFEAngular/AGENTS.md`. Actualizar `src/app/models/` ➔ `src/app/service/` ➔ vista Standalone (`@if`/`@for`, Signals, PrimeNG, `button.scss`, `dialogs.scss` y modo `.app-dark`). Proteger rutas con `auth-guard.ts`. |
| **4** | 📱 **`cicloud_movil`** *(si aplica)* | Leer `cicloud_movil/AGENTS.md`. Actualizar `models/` (`@Serializable`) ➔ `network/Endpoints.kt` ➔ `repository/` ➔ `viewmodels/` (sin `androidx.compose.*`) ➔ `pages/`/`ui/` ➔ `di/` (Koin). |
| **5** | ✅ **Verificación y Docs** | Revisar checklist de seguridad abajo, compilar solo proyectos tocados con **`cicloud-verify-all`** y actualizar `docs/` con **`cicloud-docs-sync`**. |

---

## 🔐 2. Controles de Seguridad Innegociables por Capa

> [!IMPORTANT]
> Ninguna funcionalidad Full-Stack se considera terminada si omite estos controles de seguridad:

| Capa | Control de Seguridad | Regla Concreta en CICLOUD |
| :--- | :--- | :--- |
| 🛡️ **Backend (Auth & Autorización)** | **`[Authorize]` obligatorio** | Todo nuevo `Controller` o endpoint debe llevar `[Authorize]`. **Prohibido** usar `[AllowAnonymous]` salvo login, versión o webhooks explícitamente autorizados. |
| 🛡️ **Backend (Anti-IDOR / Auditoría)** | **Identidad desde Claims JWT** | Obtener `idUser` e `idPersona` desde `User.FindFirst(ClaimsConstants.IdUser)` / `ClaimsConstants.IdPerson` para auditoría (`user_create`, `user_update`) y filtros de propiedad; **jamás confiar** en IDs de usuario enviados en el body si el usuario actúa en nombre propio. |
| 🗄️ **BD / EF Core (Anti-SQLi)** | **Consultas parametrizadas** | Usar LINQ o `SqlParameter` / `FromSqlInterpolated` al invocar Stored Procedures; **prohibido** concatenar strings en `FromSqlRaw($"...")` o SQL dinámico. |
| 🔀 **Multitenancy** | **Aislamiento de Tenant** | Usar exclusivamente `_CicloudContext` inyectado; validar pertenencia a establecimiento/área (`V_UsuarioEstablecimientoArea`) cuando el módulo restrinja alcance organizacional. |
| 📂 **Archivos y Reportes** | **Anti-Path Traversal y Validación** | En subida de evidencias/Excel, validar extensión permitida, tamaño máximo y limpiar nombres con `Path.GetFileName(...)` (nunca concatenar rutas enviadas por el cliente). |
| 🧱 **API Responses** | **Cero fuga de datos / StackTraces** | Nunca exponer entidades de `DbModel` (hashes de clave, campos internos) ni mensajes crudos de `SqlException` al cliente; devolver DTOs controlados. |
| 💻 **Frontend Angular** | **Guards, Permisos y Anti-XSS** | Proteger rutas nuevas con `authGuard`, respetar opciones de `access.menu_role`, y evitar `[innerHTML]` / `bypassSecurityTrustHtml` con datos no sanitizados. |
| 📱 **Móvil (KMP)** | **Transporte y Logs Seguros** | Usar HTTPS en producción (`environment.prod.properties`), manejar expiración `401` limpiando sesión, y **prohibir** imprimir tokens JWT, contraseñas o PII en logs. |

---

## ✅ 3. Checklist Rápido Pre-Entrega
- [ ] Endpoint protegido con `[Authorize]` y sin `[AllowAnonymous]` accidental.
- [ ] `user_create` / `user_update` / `id_person` tomados del JWT cuando corresponde (prevención de IDOR).
- [ ] Parámetros de entrada validados (DTOs, rangos, nulos, archivos) y errores amigables en español.
- [ ] Llamadas a SPs o vistas 100% parametrizadas y aisladas por tenant (`_CicloudContext`).
- [ ] Rutas protegidas en Angular (`authGuard`) y cero secretos/tokens expuestos en código o logs.
