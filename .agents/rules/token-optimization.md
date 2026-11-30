# ⚡ Reglas de Optimización de Tokens — Ecosistema CICLOUD

> [!IMPORTANT]
> **Meta:** resolver tareas multi-proyecto con precisión reduciendo al mínimo la lectura innecesaria de archivos, volcados de base de datos y salidas extensas de terminal.

---

## 1. 🎯 Búsqueda Quirúrgica Antes de Leer

| Acción | 🟢 Correcto (Bajo Consumo) | 🔴 Incorrecto (Alto Consumo) |
| :--- | :--- | :--- |
| **Ubicar código** | `grep -rn` / `rg` + leer solo el rango de líneas afectado | Abrir archivos completos de cientos de líneas |
| **Consultar BD** | Buscar en `cicloud_agentes/docs/01-base-de-datos/` | Leer decenas de clases en `DbModel/CICLOUD/*.cs` |
| **Ubicar endpoints** | Revisar `docs/02-contratos-api/README.md` | Listar y abrir todos los Controllers de `CicloudBE` |
| **Estado Git** | `git status -s` y `git diff --stat` | `git diff` completo sobre archivos generados o lockfiles |

**Directorios prohibidos para escaneo:** `node_modules/`, `bin/`, `obj/`, `.angular/`, `build/`, `.gradle/`, `.kotlin/`, `.git/`, `.sonar/`, `.sonarqube/`, `package-lock.json`, `*.min.js`, `*.map`.

---

## 2. 🗄️ Base de Datos y Multitenancy (Anti-Duplicación)

- **`CICLOUD_HSP_REG_AYACUCHO`** es la **plantilla canónica documentada** para todos los tenants (`CICLOUD_RIS_PANGOA`, `CICLOUD_RS_JUNIN`, etc.).
- **Prohibido** escanear los 3 tenants por separado salvo reporte explícito de discrepancia en una institución.
- Usar **`GhbClientes`** exclusivamente para datos centrales (instituciones, plantillas de reportes, errores y marcaciones).
- En consultas puntuales a SQL Server local, usar siempre **`TOP 20`** y columnas específicas; jamás volcar tablas completas.

---

## 3. 🧩 Carga Progresiva entre Proyectos y Comandos Compactos

- Si la tarea solo toca Backend, **no leer** archivos de `CIcloudFEAngular` ni `cicloud_movil` (y viceversa).
- Mantener reglas en `.agents/rules/` concisas (`< 4 KB`); detalles extensos van en `docs/` o en `skills/*/references/`.
- Ejecutar compilaciones con banderas silenciosas:
  - **.NET:** `dotnet build --no-restore -v minimal --nologo`
  - **Angular:** `npm --prefix CIcloudFEAngular run build`
  - **Móvil:** `cicloud_movil/gradlew -p cicloud_movil :composeApp:assembleDebug --quiet`
